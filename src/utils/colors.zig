//colors.zig -> enum
const std = @import("std");

pub const Color = enum {
    white,
    gold,
    green,
    red,
    aqua,
    light_purple,
    invalid,

    pub fn get_rgb(c: Color) []const u8 {
        return switch (c) {
            .white => "",
            .gold => "",
            .green => "",
            .red => "",
            .aqua => "",
            .light_purple => "",
        };
    }

    pub fn get_color(placeholder: []const u8) Color {
        if (std.mem.eql(u8, placeholder, "&w")) {
            return .white;
        } else if (std.mem.eql(u8, placeholder, "&g")) {
            return .gold;
        } else if (std.mem.eql(u8, placeholder, "&G")) {
            return .green;
        } else if (std.mem.eql(u8, placeholder, "&r")) {
            return .red;
        } else if (std.mem.eql(u8, placeholder, "&a")) {
            return .aqua;
        } else if (std.mem.eql(u8, placeholder, "&lp")) {
            return .light_purple;
        } else {
            return .invalid;
        }
    }
};
