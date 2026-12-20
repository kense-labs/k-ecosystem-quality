import std;
import ecosystem_quality from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts:   const bool[2] = [false, true];
    let tlcs: const bool[2] = [false, true];
    let escs: const i64[4]  = [-1, 0, 1, 2];
    for ti in 0..2 {
        for vi in 0..2 {
            for ei in 0..4 {
                let exp = ts[ti] && tlcs[vi] && escs[ei] == 0;
                let r = ecosystem_quality::evaluate_gate(true, ts[ti], tlcs[vi], true, escs[ei]);
                let post = if exp { r.rc == 0 && r.passed_checks == 4 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
