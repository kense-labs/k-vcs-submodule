namespace vcs_submodule_core;

import std;

inline fn safe_sub_path(p: const u8[:]) -> bool {
    if p.len == 0 || p[0] == 47 { return false; }
    if p == ".." || starts_with(p, "../") || ends_with(p, "/..") { return false; }
    return true;
}

inline fn safe_url(u: const u8[:]) -> bool {
    return (starts_with(u, "https://") && u.len > 8) || (starts_with(u, "git@") && u.len > 4);
}
