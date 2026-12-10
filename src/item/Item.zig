// Item.zig -> Object Item
const std = @import("std");
const pumpkin = @import("pumpkin");
const Item = @This();

material: []const u8,
display_name: []const u8,
lore: []const []const u8,
amount: i32,
unbreakable: bool,

pub fn init(material: []const u8, display_name: []const u8, lore: []const []const u8, amount: i32, unbreakable: bool) Item {
    return .{ .material = material, .display_name = display_name, .lore = lore, .amount = amount, .unbreakable = unbreakable };
}
