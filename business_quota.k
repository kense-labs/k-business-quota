namespace business_quota;

import std;
import .internal.business_quota_core;

struct QuotaDecision {
    ok:        bool = false,
    rc:        i64  = 0,
    allowed:   bool = false,
    remaining: i64  = 0,
    soft_warn: bool = false,
}

inline fn quota_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_quota_parameters";
}

inline fn check_quota(limit: i64, used: i64, req: i64) -> QuotaDecision {
    if limit <= 0 || used < 0 || req < 0 {
        return QuotaDecision { ok: false, rc: 1, .. };
    }
    let allowed = used + req <= limit;
    let after = if allowed { used + req } else { used };
    let rem = if limit > after { limit - after } else { 0 };
    return QuotaDecision { ok: true, rc: 0, allowed: allowed, remaining: rem, soft_warn: business_quota_core::is_soft_warn(after, limit) };
}
