// Item.zig -> Object Item
const std = @import("std");
const Item = @This();

material: []const u8,
display_name: []const u8,

pub fn init(material: []const u8, display_name: []const u8) Item {
    return .{ .material = material, .display_name = display_name };
}
