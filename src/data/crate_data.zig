// crate_data.zig -> crates.json
pub const Couleur = enum { white, gold, green, red, aqua, light_purple };

pub const TextPart = struct {
    text: []const u8,
    color: Couleur = .white,
    bold: bool = false,
};

pub const ItemData = struct {
    id: []const u8,
    name: []const TextPart,
    poids: u32 = 1,
};

pub const CrateData = struct {
    id: []const u8,
    name: []const u8,
    c_type: CrateType = .csgo,
    items: []const ItemData = &.{},
};

pub const CrateType = enum { csgo, invalid };

pub const CratesFile = struct {
    // default value
    crates: []const CrateData = &.{
        .{
            .id = "exemple",
            .name = "Caisse exemple",
            .items = &.{
                .{ .id = "excalibur", .poids = 5, .name = &.{
                    .{ .text = "Excalibur", .color = .gold, .bold = true },
                } },
                .{ .id = "pomme", .poids = 95, .name = &.{
                    .{ .text = "Pomme", .color = .green },
                } },
            },
        },
    },
};
