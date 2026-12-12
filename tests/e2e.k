import std;
import async_select from "..";
import os;
async fn job(x: i64, ms: i64) -> i64 { let _ = await delay_ms(ms); return x; }

async fn main() {
    var w = await async_select::wait_any(job(8, 200), job(7, 0)); let x, ok = async_select::take(w); let y, b = async_select::take(w);
    assert(w.index == 1 && x == 7 && ok && !b && !async_select::cancel(w));
    var c = async_select::Winner { .. }; assert(async_select::cancel(c) && !async_select::deliver(c, 1, 99));
    print("E2E OK");
}
