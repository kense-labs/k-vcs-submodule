namespace vcs_submodule;

import std;
import .internal.vcs_submodule_core;

struct SubmoduleCheck {
    ok:         bool = false,
    rc:         i64  = 0,
    uses_https: bool = false,
}

fn submodule_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_submodule_path"; }
    if rc == 2 { return "disallowed_submodule_url_scheme"; }
    if rc == 3 { return "unpinned_submodule_commit"; }
    return "unknown_error";
}

fn list_submodules(path: const u8[:], url: const u8[:], pinned_len: i64) -> SubmoduleCheck {
    if !vcs_submodule_core::safe_sub_path(path) {
        return SubmoduleCheck { ok: false, rc: 1, .. };
    }
    if !vcs_submodule_core::safe_url(url) {
        return SubmoduleCheck { ok: false, rc: 2, .. };
    }
    if pinned_len != 40 {
        return SubmoduleCheck { ok: false, rc: 3, .. };
    }
    return SubmoduleCheck { ok: true, rc: 0, uses_https: starts_with(url, "https://") };
}
