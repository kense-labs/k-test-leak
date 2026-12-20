import std;
import test_leak from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in -1..5 {
        for cl in 0..5 {
            let exp = op >= 0 && op == cl;
            let r = test_leak::check_handles(op, cl);
            let post = if exp {
                r.rc == 0 && r.leaked == 0
            } else {
                r.rc > 0 && (if op < 0 { r.rc == 1 } else if cl > op { r.rc == 2 } else { r.rc == 3 && r.leaked == op - cl })
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
