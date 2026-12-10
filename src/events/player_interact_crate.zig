//PlayerInteractEventData
const std = @import("std");
const pumpkin = @import("pumpkin");
const InteractAction = pumpkin.event.InteractAction;
const crates_manager = @import("../crate/crates_manager.zig");
const preview_menu = @import("../menu/preview_crate.zig");

pub fn onPlayerInteract(_: pumpkin.Server, ev: *pumpkin.EventData(.player_interact_event)) void {
    if (ev.action != .right_click_block) return;
    const pos = ev.clicked_pos orelse return;
    if (crates_manager.findCrateByCord(pos.x, pos.y, pos.z) != null) {
        ev.cancelled = true;
        std.log.info("crate trouvé", .{});
        preview_menu.open(ev.player);
    }
}
