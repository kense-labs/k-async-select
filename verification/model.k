import std;
import async_select from "..";
import os;
async fn job(x: i64, ms: i64) -> i64 { let _ = await delay_ms(ms); return x; }

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 16 { var w = async_select::Winner { .. }; let a = i / 4 - 1; let b = i % 4 - 1; let first = async_select::deliver(w, a, 9); let second = async_select::deliver(w, b, 8);
        let valid = a == 0 || a == 1;
        law(i, !valid && (b == 0 || b == 1), second, first == valid && (if valid { w.index == a && w.value == 9 } else if second { w.index == b && w.value == 8 } else { w.index == -1 })); }
}
