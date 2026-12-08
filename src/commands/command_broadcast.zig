const std = @import("std");
const pumpkin = @import("pumpkin");
const cmd = pumpkin.cmd;

// La commande : /broadcast <message>  (alias /bc)
// `pub` pour que main.zig puisse l'utiliser
pub const spec: cmd.Spec = .{
    .names = &.{ "broadcast", "bc" },
    .description = "Envoie un message à tout le serveur.",
    // doit commencer par "<nom du plugin>:"
    .permission = "test-plugin:command.broadcast",
    .then = &.{
        // .greedy = prend tout le reste de la ligne, espaces compris
        .argument("message", .{ .string = .greedy }, .{ .run = cmd.typed(run) }),
    },
};

// cmd.typed remplit le struct avec les arguments du même nom
fn run(_: cmd.Sender, server: pumpkin.Server, args: struct { message: []const u8 }) cmd.Result {
    server.broadcast(args.message);
    return cmd.ok(1);
}
