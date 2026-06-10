const std = @import("std");
const Io = std.Io;

const Args = @import("args.zig");

const sizetool = @import("sizetool");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const min = init.minimal;
    const alloc = init.arena.allocator();

    const args = try min.args.toSlice(alloc);
    const opts = try Args.parseArgs(args);
    for (args, 0..) |arg, i| {
        print("arg[{d}]: {s}\n", .{i, arg});
    }

    print("opts: {any}", .{opts});
}

