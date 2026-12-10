//PlayerInteractEventData
const std = @import("std");
const pumpkin = @import("pumpkin");
const InteractAction = pumpkin.event.InteractAction;
const crates_manager = @import("../crate/crates_manager.zig");
const BlockPos = pumpkin.blcok.BlockPos;

pub fn onPlayerInteract(_: pumpkin.Server, ev: *pumpkin.EventData(.player_interact_event)) void {
    if (ev.action == .right_click_block) {
        if (crates_manager.findCrateByCord(ev.clicked_pos.x, ev.clicked_pos.y, ev.clicked_pos.z) != null) {
            std.log.info("crate trouvé", .{});
        }
    }
}
