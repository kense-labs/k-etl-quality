import std;
import etl_quality from "..";

fn main() {
    let vs: i64[3] = [5, 10, 99];
    let r1 = etl_quality::validate_rows(vs[..], 3, 0, 20, 1);
    assert(r1.ok && r1.valid_rows == 2 && r1.bad_rows == 1);

    let bad = etl_quality::validate_rows(vs[..], 3, 0, 20, 0);
    assert(!bad.ok && bad.rc == 2 && bad.bad_rows == 1);
    assert(etl_quality::quality_diagnostic(bad.rc) == "data quality threshold exceeded");
    // edge coverage
    let inv = etl_quality::validate_rows(vs[..], 0, 0, 20, 1);
    assert(!inv.ok && inv.rc == 1 && etl_quality::quality_diagnostic(inv.rc) == "invalid range or error budget");
    print("E2E OK");
}
