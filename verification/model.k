import std;
import business_quota from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lims: const i64[2] = [0, 100];
    let reqs: const i64[8] = [-1, 0, 10, 20, 30, 31, 50, 100];
    for li in 0..2 {
        for ri in 0..8 {
            let exp = lims[li] > 0 && reqs[ri] >= 0;
            let r = business_quota::check_quota(lims[li], 70, reqs[ri]);
            let wall = 70 + reqs[ri] <= lims[li];
            let post = if exp { r.rc == 0 && r.allowed == wall } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
