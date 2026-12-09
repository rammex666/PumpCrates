fn ajouterCrate(nouvelle: data.CrateData) !void {
    const heap = pumpkin.abi.heap;
    const anciennes = crates_file.value.crates;

    const liste = try heap.alloc(data.CrateData, anciennes.len + 1);
    @memcpy(liste[0..anciennes.len], anciennes);
    liste[anciennes.len] = nouvelle;

    crates_file.value.crates = liste;
    try crates_file.save();
}

fn listerCrates() void {
    for (crates_file.value.crates) |crate| {
        std.log.info("{s} ({d} items)", .{ crate.name, crate.items.len });
    }
}

fn trouverCrate(id: []const u8) ?data.CrateData {
    for (crates_file.value.crates) |crate| {
        if (std.mem.eql(u8, crate.id, id)) return crate;
    }
    return null;
}
