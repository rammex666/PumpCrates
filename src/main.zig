const std = @import("std");
const pumpkin = @import("pumpkin");
const join = @import("events/event_on_join.zig");
const broadcast = @import("commands/command_broadcast.zig");
const crates_data = @import("crate_data.zig");

pub const std_options: std.Options = .{ .logFn = pumpkin.logFn };

const MyPlugin = struct {
    pub const metadata: pumpkin.Metadata = .{ .name = "test-plugin", .version = "0.1.0", .authors = &.{".rammex"}, .description = "Le premier pl", .permission = &.{ "fs.read.data", "fs.write.data" } };

    pub const events = .{
        .player_join_event = join.onJoin,
    };

    var crates_file: pumpkin.config.File(crates_data.CratesFile) = .{ .path = "crates.json" };

    pub const commands: []const pumpkin.cmd.Spec = &.{
        broadcast.spec,
    };

    pub fn onLoad(_: pumpkin.Context) !void {
        // authors est une liste : on la joint en "a, b, c" à la compilation
        const authors = comptime blk: {
            var s: []const u8 = "";
            for (metadata.authors, 0..) |a, i| s = s ++ (if (i > 0) ", " else "") ++ a;
            break :blk s;
        };
        std.log.info("Plugin {s}\nBy {s}\nVersion {s}", .{ metadata.name, authors, metadata.version });
        try crates_file.load();
    }
};

comptime {
    pumpkin.register(MyPlugin);
}
