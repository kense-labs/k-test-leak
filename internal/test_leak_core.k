namespace test_leak_core;

import std;

inline fn net_delta(opened: i64, closed: i64) -> i64 {
    return opened - closed;
}
