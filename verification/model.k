import std;
import etl_quality from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for max_e in 0..3 {
        for mask in 0..8 {
            var vs:    i64[3] = [5, 5, 5];
            var bad_c: i64    = 0;
            for i in 0..3 {
                if (mask & (1 << i)) != 0 { vs[i] = 99; bad_c += 1; }
            }
            let exp = bad_c <= max_e;
            let r = etl_quality::validate_rows(vs[..], 3, 0, 10, max_e);
            let post = if exp {
                r.rc == 0 && r.bad_rows == bad_c && r.valid_rows == (3 - bad_c)
            } else {
                r.rc > 0 && r.bad_rows == bad_c
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
