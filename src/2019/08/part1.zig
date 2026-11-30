const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

pub fn solve(io: Io, allocator: Allocator, input_str: []const u8) !void {
    _ = allocator;
    _ = input_str;
    var stdout_buffer: [1024]u8 = undefined;
    var stdout_file_writer: Io.File.Writer = .init(.stdout(), io, &stdout_buffer);
    const stdout_writer = &stdout_file_writer.interface;

    try stdout_writer.print("Unsolved!\n", .{});

    try stdout_writer.flush();
}

test {
    @import("std").testing.refAllDecls(@This());
}
