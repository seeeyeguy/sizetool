const std = @import("std");

pub const Options = struct {
    recursive: bool = false,
    level: ?i8 = null,
};

pub fn parseArgs(args: []const [:0]const u8) !Options {
    var opts = Options {};
    var i: usize = 1; //skip arg[0];

    while (i < args.len) : (i += 1) {
        const arg = args[i];
        if (std.mem.eql(u8, arg, "-R") or std.mem.eql(u8, arg, "--recrusive")) {
            opts.recursive = true;
        } else if (std.mem.eql(u8, arg, "--level")) {
            i += 1;
            if (i >= args.len) return error.MissingValue;
            opts.level = std.fmt.parseInt(i8, args[i], 10) catch {
                std.log.err("error: --level requires a number, got an {s}", .{args[i]});
                std.process.exit(1);
        };
        } 
    }

    return opts;
}
