import std;
import kv_sentinel from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for q in 1..4 {
        for p0 in 1..3 {
            for p1 in 1..3 {
                for e2 in 1..3 {
                    let ids: i64[3] = [p0, p1, 2];
                    let eps: i64[3] = [2, 2, e2];
                    var c1: i64 = 0;
                    var c2: i64 = 0;
                    if p0 == 1 { c1 += 1; } else { c2 += 1; }
                    if p1 == 1 { c1 += 1; } else { c2 += 1; }
                    if e2 == 2 { c2 += 1; }
                    let best_v = if c1 >= c2 { c1 } else { c2 };
                    let exp = best_v >= q;
                    let r = kv_sentinel::discover_primary(ids[..], eps[..], 3, q);
                    let post = if exp {
                        r.rc == 0 && r.epoch == 2 && r.votes == best_v && (r.primary_id == 1 || r.primary_id == 2)
                    } else {
                        r.rc > 0 && r.primary_id == -1
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
