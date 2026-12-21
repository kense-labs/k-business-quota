namespace business_quota_core;

import std;

inline fn is_soft_warn(after: i64, limit: i64) -> bool {
    return after * 10 >= limit * 8;
}
