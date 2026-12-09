const std = @import("std");
const pumpkin = @import("pumpkin");

pub const Config = struct {
    messages: struct {
        prefix: []const u8 = "%dark_blue%[PumpCrates]",
    } = .{},
};
