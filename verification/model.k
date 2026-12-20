import std;
import os_battery from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pcts = [-1, 0, 15, 16, 100, 101];
    for pres in 0..2 {
        for chg in 0..2 {
            for pi in 0..6 {
                let p = pcts[pi];
                let exp = pres == 1 && p >= 0 && p <= 100;
                let r = os_battery::battery_state(pres == 1, p, chg == 1);
                let post = if exp { r.rc == 0 && r.percent == p && r.low_battery == (chg == 0 && p <= 15) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
