import std;
import vcs_submodule from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pi in 0..3 {
        for ui in 0..4 {
            for pl_i in 0..2 {
                let p = if pi == 0 { "libs/x" } else if pi == 1 { "../evil" } else { "/abs" };
                let u = if ui == 0 { "https://x.io/r" } else if ui == 1 { "git@x.io:r" } else if ui == 2 { "http://insecure" } else { "" };
                let pl = if pl_i == 0 { 40 } else { 7 };
                let exp = pi == 0 && (ui == 0 || ui == 1) && pl == 40;
                let r = vcs_submodule::list_submodules(p, u, pl);
                let post = if exp { r.rc == 0 && r.uses_https == (ui == 0) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
