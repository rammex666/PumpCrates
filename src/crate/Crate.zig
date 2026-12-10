// Crate.zig -> Object Crate
const std = @import("std");
const Item = @import("../item/Item.zig");
const CrateType = @import("crate_type.zig").CrateType;
const random = @import("../utils/random.zig");
const Crate = @This();

id: []const u8,
name: []const u8,
c_type: CrateType = .csgo,
items: []const Item,
x: i32,
y: i32,
z: i32,

pub fn init(id: []const u8, name: []const u8, items: []const Item, x: i32, y: i32, z: i32) Crate {
    return .{ .id = id, .name = name, .items = items, .x = x, .y = y, .z = z };
}

pub fn get_random_item(items: []const Item) Item {
    const item = random.randomElement(Item, items) orelse {
        std.debug.print("[PumpCrate] try to open an empty crate\n", .{});
        return;
    };

    return (item);
}
