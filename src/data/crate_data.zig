// crate_data.zig -> crates.json
const std = @import("std");
const Crate = @import("../crate/Crate.zig");
const Item = @import("../item/Item.zig");
const CrateType = @import("../crate/crate_type.zig").CrateType;

pub const CratesFile = struct {
    // default value
    crates: []const Crate = &.{
        .{
            .id = "exemple",
            .name = "exemple crate",
            .c_type = .csgo,
            .items = &.{},
            .x = 0,
            .y = 0,
            .z = 0,
        },
    },
};
