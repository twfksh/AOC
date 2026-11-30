const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const part1 = @import("part1.zig");
const part2 = @import("part2.zig");

pub fn solve(
    io: Io,
    allocator: Allocator,
    part: u8,
    inp_str: []const u8,
) !void {
    switch (part) {
        1 => try part1.solve(io, allocator, inp_str),
        2 => try part2.solve(io, allocator, inp_str),
        else => {
            var stderr_buffer: [1024]u8 = undefined;
            var stderr_file_writer: Io.File.Writer = .init(.stderr(), io, &stderr_buffer);
            const stderr_writer = &stderr_file_writer.interface;
            try stderr_writer.print("Invalid PART: {d}\n", .{part});
            try stderr_writer.flush();
        },
    }
}

test {
    @import("std").testing.refAllDecls(@This());
}
