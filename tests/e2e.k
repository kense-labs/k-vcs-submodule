import std;
import vcs_submodule from "..";

fn main() {
    let ok = vcs_submodule::list_submodules("deps/foo", "https://github.com/a/b", 40);
    assert(ok.ok && ok.uses_https);

    let bad_u = vcs_submodule::list_submodules("deps/foo", "file:///etc/passwd", 40);
    assert(!bad_u.ok && bad_u.rc == 2);
    assert(vcs_submodule::submodule_diagnostic(bad_u.rc) == "disallowed_submodule_url_scheme");
    assert(vcs_submodule::submodule_diagnostic(3) == "unpinned_submodule_commit");
    assert(vcs_submodule::submodule_diagnostic(99) == "unknown_error");
    let e1 = vcs_submodule::list_submodules("../evil", "https://github.com/a/b", 40);
    assert(!e1.ok && e1.rc == 1);
    let e3 = vcs_submodule::list_submodules("deps/foo", "https://github.com/a/b", 12);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
