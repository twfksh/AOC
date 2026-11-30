set xrange [1:25]
set yrange [2015:]
set xlabel "Day"
set ylabel "Runtime / 1s"

plot "benchmarks.out" \
          u 2:($3/1+$1) w lp title "part 1"
replot "" u 2:($5/1+$1) w lp title "part 2"
replot "" u 2:($7/1+$1) w lp title "sum"
