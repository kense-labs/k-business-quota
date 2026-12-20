import std;
import business_quota from "..";

fn main() {
    let q1 = business_quota::check_quota(100, 70, 30);
    assert(q1.ok && q1.allowed && q1.remaining == 0 && q1.soft_warn);
    let q2 = business_quota::check_quota(100, 70, 31);
    assert(q2.ok && !q2.allowed && q2.remaining == 30);

    let bad = business_quota::check_quota(0, 0, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(business_quota::quota_diagnostic(bad.rc) == "invalid_quota_parameters");
    print("E2E OK");
}
