const std = @import("std");
const pumpkin = @import("pumpkin");
const join = @import("events/event_on_join.zig");
const broadcast = @import("commands/command_broadcast.zig");
const crates_data = @import("data/crate_data.zig");
const player_interact_crate = @import("events/player_interact_crate.zig");

pub const std_options: std.Options = .{ .logFn = pumpkin.logFn };

pub const MyPlugin = struct {
    pub const metadata: pumpkin.Metadata = .{ .name = "pumpcrate", .version = "0.1.0", .authors = &.{".rammex"}, .description = "Crate plugin for pumpkin mc servers", .permissions = &.{ "fs.read.data", "fs.write.data" } };

    pub const events = .{
        .player_join_event = join.onJoin,
        .player_interact_event = player_interact_crate.onPlayerInteract,
    };

    pub var crates_file: pumpkin.config.File(crates_data.CratesFile) = .{ .path = "crates.json" };

    pub const commands: []const pumpkin.cmd.Spec = &.{
        //broadcast.spec,
    };

    pub fn onLoad(_: pumpkin.Context) !void {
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
