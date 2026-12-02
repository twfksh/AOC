const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    /////////////
    // Modules //
    /////////////
    // Add custom modules here
    //const mod_mytool = b.addModule("mytool", .{
    //    .root_source_file = b.path("src/tools/mytool/root.zig"),
    //    .target = target,
    //});

    // Year modules
    const mod_aoc2015 = b.addModule("aoc2015", .{
        .root_source_file = b.path("src/2015/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2016 = b.addModule("aoc2016", .{
        .root_source_file = b.path("src/2016/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2017 = b.addModule("aoc2017", .{
        .root_source_file = b.path("src/2017/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2018 = b.addModule("aoc2018", .{
        .root_source_file = b.path("src/2018/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2019 = b.addModule("aoc2019", .{
        .root_source_file = b.path("src/2019/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2020 = b.addModule("aoc2020", .{
        .root_source_file = b.path("src/2020/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2021 = b.addModule("aoc2021", .{
        .root_source_file = b.path("src/2021/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2022 = b.addModule("aoc2022", .{
        .root_source_file = b.path("src/2022/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2023 = b.addModule("aoc2023", .{
        .root_source_file = b.path("src/2023/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2024 = b.addModule("aoc2024", .{
        .root_source_file = b.path("src/2024/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2025 = b.addModule("aoc2025", .{
        .root_source_file = b.path("src/2025/root.zig"),
        .target = target,
        .imports = &.{},
    });

    const mod_aoc2026 = b.addModule("aoc2026", .{
        .root_source_file = b.path("src/2026/root.zig"),
        .target = target,
        .imports = &.{},
    });

    ////////////////
    // Executable //
    ////////////////
    const exe = b.addExecutable(.{
        .name = "aoc",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "aoc2015", .module = mod_aoc2015 },
                .{ .name = "aoc2016", .module = mod_aoc2016 },
                .{ .name = "aoc2017", .module = mod_aoc2017 },
                .{ .name = "aoc2018", .module = mod_aoc2018 },
                .{ .name = "aoc2019", .module = mod_aoc2019 },
                .{ .name = "aoc2020", .module = mod_aoc2020 },
                .{ .name = "aoc2021", .module = mod_aoc2021 },
                .{ .name = "aoc2022", .module = mod_aoc2022 },
                .{ .name = "aoc2023", .module = mod_aoc2023 },
                .{ .name = "aoc2024", .module = mod_aoc2024 },
                .{ .name = "aoc2025", .module = mod_aoc2025 },
                .{ .name = "aoc2026", .module = mod_aoc2026 },
            },
        }),
    });
    b.installArtifact(exe);

    // Same Executable, but no install step
    // This is just for better checking
    // and build on save by zls
    const exe_check = b.addExecutable(.{
        .name = "aoc",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "aoc2015", .module = mod_aoc2015 },
                .{ .name = "aoc2016", .module = mod_aoc2016 },
                .{ .name = "aoc2017", .module = mod_aoc2017 },
                .{ .name = "aoc2018", .module = mod_aoc2018 },
                .{ .name = "aoc2019", .module = mod_aoc2019 },
                .{ .name = "aoc2020", .module = mod_aoc2020 },
                .{ .name = "aoc2021", .module = mod_aoc2021 },
                .{ .name = "aoc2022", .module = mod_aoc2022 },
                .{ .name = "aoc2023", .module = mod_aoc2023 },
                .{ .name = "aoc2024", .module = mod_aoc2024 },
                .{ .name = "aoc2025", .module = mod_aoc2025 },
                .{ .name = "aoc2026", .module = mod_aoc2026 },
            },
        }),
    });
    const check = b.step("check", "Check if aoc compiles");
    check.dependOn(&exe_check.step);

    //////////////
    // Run Step //
    //////////////
    const run_step = b.step("run", "Run the app");
    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);
    run_cmd.step.dependOn(b.getInstallStep());
    run_cmd.addPassthruArgs();

    //////////////////
    // Testing Step //
    //////////////////
    //const mod_mytool_tests = b.addTest(.{
    //    .root_module = mod_mytool,
    //});
    //const run_mod_mytool_tests = b.addRunArtifact(mod_mytool_tests);

    const mod_aoc2015_tests = b.addTest(.{
        .root_module = mod_aoc2015,
    });
    const run_mod_aoc2015_tests = b.addRunArtifact(mod_aoc2015_tests);

    const mod_aoc2016_tests = b.addTest(.{
        .root_module = mod_aoc2016,
    });
    const run_mod_aoc2016_tests = b.addRunArtifact(mod_aoc2016_tests);

    const mod_aoc2017_tests = b.addTest(.{
        .root_module = mod_aoc2017,
    });
    const run_mod_aoc2017_tests = b.addRunArtifact(mod_aoc2017_tests);

    const mod_aoc2018_tests = b.addTest(.{
        .root_module = mod_aoc2018,
    });
    const run_mod_aoc2018_tests = b.addRunArtifact(mod_aoc2018_tests);

    const mod_aoc2019_tests = b.addTest(.{
        .root_module = mod_aoc2019,
    });
    const run_mod_aoc2019_tests = b.addRunArtifact(mod_aoc2019_tests);

    const mod_aoc2020_tests = b.addTest(.{
        .root_module = mod_aoc2020,
    });
    const run_mod_aoc2020_tests = b.addRunArtifact(mod_aoc2020_tests);

    const mod_aoc2021_tests = b.addTest(.{
        .root_module = mod_aoc2021,
    });
    const run_mod_aoc2021_tests = b.addRunArtifact(mod_aoc2021_tests);

    const mod_aoc2022_tests = b.addTest(.{
        .root_module = mod_aoc2022,
    });
    const run_mod_aoc2022_tests = b.addRunArtifact(mod_aoc2022_tests);

    const mod_aoc2023_tests = b.addTest(.{
        .root_module = mod_aoc2023,
    });
    const run_mod_aoc2023_tests = b.addRunArtifact(mod_aoc2023_tests);

    const mod_aoc2024_tests = b.addTest(.{
        .root_module = mod_aoc2024,
    });
    const run_mod_aoc2024_tests = b.addRunArtifact(mod_aoc2024_tests);

    const mod_aoc2025_tests = b.addTest(.{
        .root_module = mod_aoc2025,
    });
    const run_mod_aoc2025_tests = b.addRunArtifact(mod_aoc2025_tests);

    const mod_aoc2026_tests = b.addTest(.{
        .root_module = mod_aoc2026,
    });
    const run_mod_aoc2026_tests = b.addRunArtifact(mod_aoc2026_tests);

    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });
    const run_exe_tests = b.addRunArtifact(exe_tests);

    const test_step = b.step("test", "Run tests");
    //test_step.dependOn(&run_mod_mytool_tests.step);
    test_step.dependOn(&run_mod_aoc2015_tests.step);
    test_step.dependOn(&run_mod_aoc2016_tests.step);
    test_step.dependOn(&run_mod_aoc2017_tests.step);
    test_step.dependOn(&run_mod_aoc2018_tests.step);
    test_step.dependOn(&run_mod_aoc2019_tests.step);
    test_step.dependOn(&run_mod_aoc2020_tests.step);
    test_step.dependOn(&run_mod_aoc2021_tests.step);
    test_step.dependOn(&run_mod_aoc2022_tests.step);
    test_step.dependOn(&run_mod_aoc2023_tests.step);
    test_step.dependOn(&run_mod_aoc2024_tests.step);
    test_step.dependOn(&run_mod_aoc2025_tests.step);
    test_step.dependOn(&run_mod_aoc2026_tests.step);
    test_step.dependOn(&run_exe_tests.step);
}
