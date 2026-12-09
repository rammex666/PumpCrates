const std = @import("std");
const pumpkin = @import("pumpkin");

pub fn onJoin(_: pumpkin.Server, ev: *pumpkin.EventData(.player_join_event)) void {
    std.log.info("{s} joined", .{ev.player.getName()});
}
