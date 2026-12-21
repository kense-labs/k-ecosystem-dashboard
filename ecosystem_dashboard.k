namespace ecosystem_dashboard;

import std;
import .internal.ecosystem_dashboard_core;

struct ProgressBoard {
    ok:            bool = false,
    rc:            i64  = 0,
    verified_bps:  i64  = 0,
    published_bps: i64  = 0,
    remaining:     i64  = 0,
}

inline fn dashboard_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "non_positive_catalog_total"; }
    return "progress_hierarchy_invariant_violated";
}

inline fn render_progress(total: i64, verified: i64, published: i64) -> ProgressBoard {
    if total <= 0 {
        return ProgressBoard { ok: false, rc: 1, .. };
    }
    if verified < 0 || published < 0 || verified > total || published > verified {
        return ProgressBoard { ok: false, rc: 2, .. };
    }
    return ProgressBoard {
        ok:            true,
        rc:            0,
        verified_bps:  ecosystem_dashboard_core::bps(verified, total),
        published_bps: ecosystem_dashboard_core::bps(published, total),
        remaining:     total - verified,
    };
}
