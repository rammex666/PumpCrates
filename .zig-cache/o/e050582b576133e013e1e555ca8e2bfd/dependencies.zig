pub const packages = struct {
    pub const @"pumpkin_api_zig-0.2.0-hfX28wXaGQDWdNzr7UMVF6msF9rcBUgW10XckHh6EW74" = struct {
        pub const build_root = "/home/romain/Desktop/zig/plugin_pumpkinmc/Plugin-Minecraft-ZIG/zig-pkg/pumpkin_api_zig-0.2.0-hfX28wXaGQDWdNzr7UMVF6msF9rcBUgW10XckHh6EW74";
        pub const build_zig = @import("pumpkin_api_zig-0.2.0-hfX28wXaGQDWdNzr7UMVF6msF9rcBUgW10XckHh6EW74");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "pumpkin_api_zig", "pumpkin_api_zig-0.2.0-hfX28wXaGQDWdNzr7UMVF6msF9rcBUgW10XckHh6EW74" },
};
