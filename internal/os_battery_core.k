namespace os_battery_core;

import std;

inline fn valid_percent(p: i64) -> bool {
    return p >= 0 && p <= 100;
}
