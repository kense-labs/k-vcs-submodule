import std;
import vcs_submodule from "..";

fn main() {
    let ok = vcs_submodule::list_submodules("deps/foo", "https://github.com/a/b", 40);
    assert(ok.ok && ok.uses_https);

    let bad_u = vcs_submodule::list_submodules("deps/foo", "file:///etc/passwd", 40);
    assert(!bad_u.ok && bad_u.rc == 2);
    assert(vcs_submodule::submodule_diagnostic(bad_u.rc) == "disallowed_submodule_url_scheme");
    print("E2E OK");
}
