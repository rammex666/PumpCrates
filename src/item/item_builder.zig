const std = @import("std");
const pumpkin = @import("pumpkin");
const pump_item = pumpkin.item;
const Item = @import("Item.zig");
const Player = pumpkin.Player;

pub fn get_item(player: Player, item: Item) void {
    const new_item = pump_item.build(.{ .id = item.material, .name = item.display_name, .lore = item.lore, .count = item.amount, .unbreakable = item.unbreakable });

    pump_item.give(player, new_item);
}
