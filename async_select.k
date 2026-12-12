namespace async_select;

import std;
import tasks;

struct Winner { index: i64 = -1, value: i64 = 0, consumed: bool = false }
fn select_diagnostic(w: Winner&, i: i64) -> const u8[:] { if i < 0 || i > 1 { return "invalid index"; } if w.index != -1 || w.consumed { return "closed"; } return ""; }
fn deliver(w: Winner&, i: i64, x: i64) -> bool {
    if select_diagnostic(w, i).len != 0 { return false; }
    w.index = i; w.value = x; return true;
}
async fn wait_any(a: task<i64>, b: task<i64>) -> Winner {
    let x, i = await tasks::race(a, b);
    var w = Winner { .. }; deliver(w, i, x); return w;
}
fn cancel(w: Winner&) -> bool { if w.index >= 0 || w.consumed { return false; } w.consumed = true; return true; }
fn take(w: Winner&) -> i64, bool { if w.consumed || w.index < 0 { return 0, false; } w.consumed = true; return w.value, true; }
