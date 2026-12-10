const pumpkin = @import("pumpkin");
const menu = pumpkin.menu;

pub fn open(player: pumpkin.Player) void {
    menu.open(player, .{
        .screen = .generic_9x3,
        .title = &.{.{ .text = "Crate preview", .color = .gold }},
        .buttons = &.{},
        .fill = .{ .id = "minecraft:gray_stained_glass_pane" }, // remplit les slots vides
    });
}

fn onReward(click: menu.Click) void {
    // click.player, click.slot, click.type (gauche/droit/shift…), click.data
    _ = click;
}
