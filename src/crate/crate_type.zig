// crate_type.zig -> enum
const std = @import("std");

pub const CrateType = enum {
    csgo,
    invalid,

    pub fn get_crate_type(name: []const u8) CrateType {
        if (std.mem.eql(u8, name, "csgo")) {
            return (.csgo);
        }
        return (.invalid);
    }

    pub fn get_name(c: CrateType) []const u8 {
        return switch (c) {
            .csgo => "csgo",
        };
    }
};
