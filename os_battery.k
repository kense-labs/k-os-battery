namespace os_battery;

import std;
import .internal.os_battery_core;

struct BatterySnapshot {
    ok:          bool = false,
    rc:          i64  = 0,
    percent:     i64  = 0,
    charging:    bool = false,
    low_battery: bool = false,
}

inline fn battery_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "no battery present on host"; }
    return "battery percentage out of 0..100 bounds";
}

inline fn battery_state(present: bool, percent: i64, charging: bool) -> BatterySnapshot {
    if !present {
        return BatterySnapshot { ok: false, rc: 1, .. };
    }
    if !os_battery_core::valid_percent(percent) {
        return BatterySnapshot { ok: false, rc: 2, .. };
    }
    let low_battery = !charging && percent <= 15;
    return BatterySnapshot { ok: true, rc: 0, percent: percent, charging: charging, low_battery: low_battery };
}
