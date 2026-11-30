# AOC

A template for getting started with Advent of Code

The `src` directory has the structure `src/<year>/<day>/`.
Each of these direcotries contains `part1.zig` and `part2.zig`.
The `part*.zig` contains a function solve, which prepares a stdout writer and provides the gpa-allocator:
```zig
pub fn solve(io: Io, allocator: Allocator, input_str: []const u8) !void {
    _ = allocator;
    _ = input_str;
    var stdout_buffer: [1024]u8 = undefined;
    var stdout_file_writer: Io.File.Writer = .init(.stdout(), io, &stdout_buffer);
    const stdout_writer = &stdout_file_writer.interface;

    try stdout_writer.print("Unsolved!\n", .{});

    try stdout_writer.flush();
}
```

To run the solution run:
```
zig build run -- <year> <day> <part> <path to input file>
```

If no input filename is provided (`zig build run -- <year> <day> <part>`) the input file is automatically taken from `inputs/<year>/<day>.inp`.
If no part (1 or 2) is provided (`zig build run -- <year> <day>`), both are run.
If no day is provided (`zig build run -- <year>`), all days of that year and both parts for each day are run.
If no year is provided the usage is printed:
```
Usage: aoc <year> <day> <part> [input_file]
Run the Advent of Code (aoc) puzzle solver for
that YEAR, DAY, and PART on the specified INPUT_FILE

<year> four digit year e.g. 2015
<day> one or two digit day in the month e.g. 3 or 17
<part> puzzles part, either 1 or 2
[input_file] optional path to puzzles input file
             default: ./inputs/<year>/<day>.inp
```


Tests can be run with `zig build test --summary all`


