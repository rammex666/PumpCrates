const std = @import("std");

/// Renvoie un élément au hasard, ou null si la liste est vide.
pub fn randomElement(comptime T: type, liste: []const T) ?T {
    if (liste.len == 0) return null;
    const index = std.crypto.random.uintLessThan(usize, liste.len);
    return liste[index];
}
