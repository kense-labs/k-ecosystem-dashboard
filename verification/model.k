import std;
import ecosystem_dashboard from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers: const i64[4] = [-1, 0, 100, 250];
    let pubs: const i64[4] = [0, 50, 100, 150];
    for vi in 0..4 {
        for pi in 0..4 {
            let exp = vers[vi] >= 0 && vers[vi] <= 200 && pubs[pi] >= 0 && pubs[pi] <= vers[vi];
            let r = ecosystem_dashboard::render_progress(200, vers[vi], pubs[pi]);
            let post = if exp {
                r.rc == 0 && r.verified_bps == (vers[vi] * 10000) / 200 && r.remaining == 200 - vers[vi]
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
