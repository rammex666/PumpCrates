const std = @import("std");
const Crate = @import("Crate.zig");
const pumpkin = @import("pumpkin");
const crates_file = &@import("../main.zig").MyPlugin.crates_file;

pub fn addCrate(new: Crate) !void {
    const heap = pumpkin.abi.heap;
    const anciennes = crates_file.value.crates;

    const list = try heap.alloc(Crate, anciennes.len + 1);
    @memcpy(list[0..anciennes.len], anciennes);
    list[anciennes.len] = new;

    crates_file.value.crates = list;
    try crates_file.save();
}

pub fn listCrates() void {
    for (crates_file.value.crates) |crate| {
        std.log.info("{s} ({d} items)", .{ crate.name, crate.items.len });
    }
}

pub fn findCrateByCord(x: i32, y: i32, z: i32) ?Crate {
    for (crates_file.value.crates) |crate| {
        if (crate.x == x and crate.y == y and crate.z == z) return crate;
    }
    return null;
}
