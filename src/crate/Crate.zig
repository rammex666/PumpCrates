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

pub fn init(id: []const u8, name: []const u8, items: []const Item) Crate {
    return .{ .id = id, .name = name, .items = items };
}

pub fn get_random_item(items: []const Item) Item {
    const item = random.randomElement(Item, items) orelse {
        std.debug.print("[PumpCrate] try to open an empty crate\n", .{});
        return;
    };

    return (item);
}
