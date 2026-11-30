#!/bin/bash

wdir=$(pwd)
tmpf=$(mktemp)
outfile=benchmarks.out
rm -rf "${outfile}"

zig build -Doptimize=ReleaseFast || exit 1
for year in $(seq 2015 1 2115); do
    inpdir="${wdir}/inputs/${year}"
    if [ -d "${inpdir}" ]; then
        time_sec_sum[1]=0
        time_sec_sum[2]=0
        printf "%s 00\n" "${year}"
        for day in $(seq -w 01 25); do
            sum_sec=0
            inpfile="${inpdir}/${day}.inp"
            if [ -e "${inpfile}" ]; then
                printf "" >"${tmpf}"
                printf "%4d" "${year}"
                printf " %s" "${day}"
                for part in $(seq 1 1 2); do
                    hyperfine "./zig-out/bin/aoc ${year} ${day} ${part} ${inpfile}" \
                        >"${tmpf}" 2>/dev/null || exit 1
                    time=$(cat "${tmpf}" |
                        grep "Time" |
                        awk '{print $5}')
                    unit=$(cat "${tmpf}" |
                        grep "Time" |
                        awk '{print $6}')
                    scale=1.0
                    case ${unit} in
                    "s")
                        scale=1.0
                        ;;
                    "ms")
                        scale=1000.0
                        ;;
                    "µs")
                        scale=1000000.0
                        ;;
                    esac
                    time_sec=$(bc -l <<<"${time}/${scale}")
                    printf " %12.8f" "${time_sec}"
                    time_sec_sum["${part}"]=$(bc -l <<<"${time_sec_sum[${part}]} + ${time_sec}")
                    printf " %12.8f" "${time_sec_sum[${part}]}"
                    sum_sec=$(bc -l <<<"${time_sec_sum[${part}]} + ${sum_sec}")
                done
                printf " %12.8f" "${sum_sec}"
                printf "\n"
            fi
        done
    fi
done | tee "${outfile}"

rm "${tmpf}"
