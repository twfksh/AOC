const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const day01 = @import("01/root.zig");
const day02 = @import("02/root.zig");
const day03 = @import("03/root.zig");
const day04 = @import("04/root.zig");
const day05 = @import("05/root.zig");
const day06 = @import("06/root.zig");
const day07 = @import("07/root.zig");
const day08 = @import("08/root.zig");
const day09 = @import("09/root.zig");
const day10 = @import("10/root.zig");
const day11 = @import("11/root.zig");
const day12 = @import("12/root.zig");
const day13 = @import("13/root.zig");
const day14 = @import("14/root.zig");
const day15 = @import("15/root.zig");
const day16 = @import("16/root.zig");
const day17 = @import("17/root.zig");
const day18 = @import("18/root.zig");
const day19 = @import("19/root.zig");
const day20 = @import("20/root.zig");
const day21 = @import("21/root.zig");
const day22 = @import("22/root.zig");
const day23 = @import("23/root.zig");
const day24 = @import("24/root.zig");
const day25 = @import("25/root.zig");

pub fn solve(
    io: Io,
    allocator: Allocator,
    day: u8,
    part: u8,
    inp_str: []const u8,
) !void {
    switch (day) {
        1 => try day01.solve(io, allocator, part, inp_str),
        2 => try day02.solve(io, allocator, part, inp_str),
        3 => try day03.solve(io, allocator, part, inp_str),
        4 => try day04.solve(io, allocator, part, inp_str),
        5 => try day05.solve(io, allocator, part, inp_str),
        6 => try day06.solve(io, allocator, part, inp_str),
        7 => try day07.solve(io, allocator, part, inp_str),
        8 => try day08.solve(io, allocator, part, inp_str),
        9 => try day09.solve(io, allocator, part, inp_str),
        10 => try day10.solve(io, allocator, part, inp_str),
        11 => try day11.solve(io, allocator, part, inp_str),
        12 => try day12.solve(io, allocator, part, inp_str),
        13 => try day13.solve(io, allocator, part, inp_str),
        14 => try day14.solve(io, allocator, part, inp_str),
        15 => try day15.solve(io, allocator, part, inp_str),
        16 => try day16.solve(io, allocator, part, inp_str),
        17 => try day17.solve(io, allocator, part, inp_str),
        18 => try day18.solve(io, allocator, part, inp_str),
        19 => try day19.solve(io, allocator, part, inp_str),
        20 => try day20.solve(io, allocator, part, inp_str),
        21 => try day21.solve(io, allocator, part, inp_str),
        22 => try day22.solve(io, allocator, part, inp_str),
        23 => try day23.solve(io, allocator, part, inp_str),
        24 => try day24.solve(io, allocator, part, inp_str),
        25 => try day25.solve(io, allocator, part, inp_str),
        else => {
            var stderr_buffer: [1024]u8 = undefined;
            var stderr_file_writer: Io.File.Writer = .init(.stderr(), io, &stderr_buffer);
            const stderr_writer = &stderr_file_writer.interface;
            try stderr_writer.print("Invalid DAY: {d}\n", .{day});
            try stderr_writer.flush();
        },
    }
}

test {
    @import("std").testing.refAllDecls(@This());
}
