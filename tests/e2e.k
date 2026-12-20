import std;
import os_battery from "..";

fn main() {
    let b1 = os_battery::battery_state(true, 15, false);
    assert(b1.ok && b1.low_battery);
    let b2 = os_battery::battery_state(true, 15, true);
    assert(b2.ok && !b2.low_battery);

    let none = os_battery::battery_state(false, 50, false);
    assert(!none.ok && none.rc == 1);
    assert(os_battery::battery_diagnostic(none.rc) == "no battery present on host");
    assert(os_battery::battery_diagnostic(99) == "battery percentage out of 0..100 bounds");
    let e2 = os_battery::battery_state(true, 150, false);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
