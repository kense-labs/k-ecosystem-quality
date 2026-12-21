namespace ecosystem_quality;

import std;
import .internal.ecosystem_quality_core;

struct QualityVerdict {
    ok:            bool = false,
    rc:            i64  = 0,
    passed_checks: i64  = 0,
}

inline fn quality_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "escape_hatches_nonzero"; }
    return "mandatory_quality_gate_failed";
}

inline fn evaluate_gate(audit_ok: bool, test_ok: bool, tlc_ok: bool, consumer_ok: bool, escape_hatches: i64) -> QualityVerdict {
    let passed = ecosystem_quality_core::count_passed_bits(audit_ok, test_ok, tlc_ok, consumer_ok);
    if escape_hatches != 0 {
        return QualityVerdict { ok: false, rc: 1, passed_checks: passed };
    }
    if passed < 4 {
        return QualityVerdict { ok: false, rc: 2, passed_checks: passed };
    }
    return QualityVerdict { ok: true, rc: 0, passed_checks: 4 };
}
