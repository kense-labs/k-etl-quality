namespace etl_quality;

import std;
import .internal.etl_quality_core;

struct QualityReport {
    ok:         bool = false,
    rc:         i64  = 0,
    valid_rows: i64  = 0,
    bad_rows:   i64  = 0,
}

inline fn quality_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid range or error budget"; }
    return "data quality threshold exceeded";
}

inline fn validate_rows(vals: const i64[:], n: i64, lo: i64, hi: i64, max_errors: i64) -> QualityReport {
    if n <= 0 || n > vals.len || lo > hi || max_errors < 0 {
        return QualityReport { ok: false, rc: 1, valid_rows: 0, bad_rows: 0 };
    }
    var good:     i64 = 0;
    var bad_rows: i64 = 0;
    for i in 0..n {
        if etl_quality_core::in_range(vals[i], lo, hi) { good += 1; } else { bad_rows += 1; }
    }
    if bad_rows > max_errors {
        return QualityReport { ok: false, rc: 2, valid_rows: good, bad_rows: bad_rows };
    }
    return QualityReport { ok: true, rc: 0, valid_rows: good, bad_rows: bad_rows };
}
