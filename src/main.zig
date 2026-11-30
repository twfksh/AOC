const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const aoc2015 = @import("aoc2015");
const aoc2016 = @import("aoc2016");
const aoc2017 = @import("aoc2017");
const aoc2018 = @import("aoc2018");
const aoc2019 = @import("aoc2019");
const aoc2020 = @import("aoc2020");
const aoc2021 = @import("aoc2021");
const aoc2022 = @import("aoc2022");
const aoc2023 = @import("aoc2023");
const aoc2024 = @import("aoc2024");
const aoc2025 = @import("aoc2025");
const aoc2026 = @import("aoc2026");

const aoc = @import("aoc");

pub fn main(init: std.process.Init) !void {
    // Allocator
    const gpa = init.gpa;

    // In order to do I/O operations need an `Io` instance.
    const io = init.io;

    var stderr_buffer: [1024]u8 = undefined;
    var stderr_file_writer: Io.File.Writer = .init(.stderr(), io, &stderr_buffer);
    const stderr_writer = &stderr_file_writer.interface;

    // Accessing command line arguments:
    const args = try init.minimal.args.toSlice(gpa);
    defer gpa.free(args);

    var filename_buf: [1024]u8 = undefined;
    var filename: []u8 = undefined;
    switch (args.len) {
        1 => {
            try print_usage(stderr_writer);
            return;
        },
        2 => {
            const year = std.fmt.parseInt(u16, args[1], 10) catch |err| {
                try stderr_writer.print("Invalid YEAR: {s}\n", .{args[1]});
                try print_usage(stderr_writer);
                return err;
            };
            const first_day: u8 = 1;
            const last_day: u8 = if (year < 2025) 25 else 12;
            for (first_day..last_day + 1) |day_usize| {
                const day: u8 = @intCast(day_usize);
                for (1..2 + 1) |part_usize| {
                    const part: u8 = @intCast(part_usize);
                    filename = try std.fmt.bufPrint(
                        &filename_buf,
                        "./inputs/{d:4}/{d:02}.inp",
                        .{ year, day },
                    );
                    try run_solution(
                        io,
                        gpa,
                        stderr_writer,
                        year,
                        day,
                        part,
                        filename,
                    );
                }
            }
        },
        3 => {
            const year = std.fmt.parseInt(u16, args[1], 10) catch |err| {
                try stderr_writer.print("Invalid YEAR: {s}\n", .{args[1]});
                try print_usage(stderr_writer);
                return err;
            };
            const day = std.fmt.parseInt(u8, args[2], 10) catch |err| {
                try stderr_writer.print("Invalid DAY: {s}\n", .{args[2]});
                try print_usage(stderr_writer);
                return err;
            };
            for (1..2 + 1) |part_usize| {
                const part: u8 = @intCast(part_usize);
                filename = try std.fmt.bufPrint(
                    &filename_buf,
                    "./inputs/{d:4}/{d:02}.inp",
                    .{ year, day },
                );
                try run_solution(
                    io,
                    gpa,
                    stderr_writer,
                    year,
                    day,
                    part,
                    filename,
                );
            }
        },
        4, 5 => {
            const year = std.fmt.parseInt(u16, args[1], 10) catch |err| {
                try stderr_writer.print("Invalid YEAR: {s}\n", .{args[1]});
                try print_usage(stderr_writer);
                return err;
            };
            const day = std.fmt.parseInt(u8, args[2], 10) catch |err| {
                try stderr_writer.print("Invalid DAY: {s}\n", .{args[2]});
                try print_usage(stderr_writer);
                return err;
            };
            const part = std.fmt.parseInt(u8, args[3], 10) catch |err| {
                try stderr_writer.print("Invalid PART: {s}\n", .{args[3]});
                try print_usage(stderr_writer);
                return err;
            };
            if (args.len <= 4) {
                filename = try std.fmt.bufPrint(
                    &filename_buf,
                    "./inputs/{d:4}/{d:02}.inp",
                    .{ year, day },
                );
            } else {
                filename = try std.fmt.bufPrint(
                    &filename_buf,
                    "{s}",
                    .{args[4]},
                );
            }
            try run_solution(
                io,
                gpa,
                stderr_writer,
                year,
                day,
                part,
                filename,
            );
        },
        else => {},
    }

    try stderr_writer.flush();
}

fn print_usage(writer: *Io.Writer) !void {
    try writer.print("Usage: aoc ", .{});
    try writer.print("<year> ", .{});
    try writer.print("<day> ", .{});
    try writer.print("<part> ", .{});
    try writer.print("[input_file]\n", .{});
    try writer.print(
        "Run the Advent of Code (aoc) puzzle solver for\n" ++
            "that YEAR, DAY, and PART on the specified INPUT_FILE\n\n",
        .{},
    );
    try writer.print("<year> four digit year e.g. 2015\n", .{});
    try writer.print("<day> one or two digit day in the month e.g. 3 or 17\n", .{});
    try writer.print("<part> puzzles part, either 1 or 2\n", .{});
    try writer.print(
        "[input_file] optional path to puzzles input file\n" ++
            "             default: ./inputs/<year>/<day>.inp",
        .{},
    );
    try writer.print("\n", .{});
    try writer.flush();
}

fn run_solution(
    io: Io,
    allocator: Allocator,
    stderr_writer: *Io.Writer,
    year: u16,
    day: u8,
    part: u8,
    filename: []const u8,
) !void {
    const input_str = try std.Io.Dir.readFileAlloc(
        std.Io.Dir.cwd(),
        io,
        filename,
        allocator,
        .unlimited,
    );
    defer allocator.free(input_str);
    switch (year) {
        2015 => try aoc2015.solve(io, allocator, day, part, input_str),
        2016 => try aoc2016.solve(io, allocator, day, part, input_str),
        2017 => try aoc2017.solve(io, allocator, day, part, input_str),
        2018 => try aoc2018.solve(io, allocator, day, part, input_str),
        2019 => try aoc2019.solve(io, allocator, day, part, input_str),
        2020 => try aoc2020.solve(io, allocator, day, part, input_str),
        2021 => try aoc2021.solve(io, allocator, day, part, input_str),
        2022 => try aoc2022.solve(io, allocator, day, part, input_str),
        2023 => try aoc2023.solve(io, allocator, day, part, input_str),
        2024 => try aoc2024.solve(io, allocator, day, part, input_str),
        2025 => try aoc2025.solve(io, allocator, day, part, input_str),
        2026 => try aoc2026.solve(io, allocator, day, part, input_str),
        else => try stderr_writer.print("Invalid YEAR: {d}\n", .{year}),
    }
}
