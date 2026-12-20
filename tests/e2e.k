import std;
import ecosystem_dashboard from "..";

fn main() {
    let b = ecosystem_dashboard::render_progress(2000, 2000, 1800);
    assert(b.ok && b.verified_bps == 10000 && b.published_bps == 9000 && b.remaining == 0);

    let bad = ecosystem_dashboard::render_progress(2000, 1500, 1600);
    assert(!bad.ok && bad.rc == 2);
    assert(ecosystem_dashboard::dashboard_diagnostic(bad.rc) == "progress_hierarchy_invariant_violated");
    print("E2E OK");
}
