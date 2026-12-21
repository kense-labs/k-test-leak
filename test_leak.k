namespace test_leak;

import std;
import .internal.test_leak_core;

struct LeakReport {
    ok:     bool = false,
    rc:     i64  = 0,
    leaked: i64  = 0,
}

inline fn leak_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_handle_counts"; }
    if rc == 2 { return "double_close_detected"; }
    if rc == 3 { return "handle_leak_detected"; }
    return "unknown_error";
}

inline fn check_handles(opened: i64, closed: i64) -> LeakReport {
    if opened < 0 || closed < 0 {
        return LeakReport { ok: false, rc: 1, leaked: 0 };
    }
    let leaked = test_leak_core::net_delta(opened, closed);
    if leaked < 0 {
        return LeakReport { ok: false, rc: 2, leaked: leaked };
    }
    if leaked > 0 {
        return LeakReport { ok: false, rc: 3, leaked: leaked };
    }
    return LeakReport { ok: true, rc: 0, leaked: 0 };
}
