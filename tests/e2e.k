import std;
import test_leak from "..";

fn main() {
    let ok = test_leak::check_handles(4, 4);
    assert(ok.ok && ok.leaked == 0);

    let lk = test_leak::check_handles(4, 3);
    assert(!lk.ok && lk.rc == 3 && lk.leaked == 1);
    assert(test_leak::leak_diagnostic(lk.rc) == "handle_leak_detected");

    let dc = test_leak::check_handles(2, 3);
    assert(!dc.ok && dc.rc == 2);
    assert(test_leak::leak_diagnostic(99) == "unknown_error");
    let e1 = test_leak::check_handles(-1, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
