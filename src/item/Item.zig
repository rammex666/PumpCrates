// Item.zig -> Object Item
const std = @import("std");
const pumpkin = @import("pumpkin");
const TextComponent = pumpkin.display.TextComponent;
const Item = @This();

material: []const u8,
display_name: TextComponent,
lore: []const TextComponent,
amount: i32,
unbreakable: bool,

pub fn init(material: []const u8, display_name: TextComponent, lore: []const TextComponent, amount: i32, unbreakable: bool) Item {
    return .{ .material = material, .display_name = display_name, .lore = lore, .amount = amount, .unbreakable = unbreakable };
}
