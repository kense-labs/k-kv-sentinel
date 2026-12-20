import std;
import kv_sentinel from "..";

fn main() {
    let ids: i64[3] = [2, 2, 1];
    let eps: i64[3] = [5, 5, 4];
    let r = kv_sentinel::discover_primary(ids[..], eps[..], 3, 2);
    assert(r.ok && r.primary_id == 2 && r.epoch == 5 && r.votes == 2);

    let split_ids: i64[3] = [1, 2, 3];
    let split_eps: i64[3] = [5, 5, 5];
    let bad = kv_sentinel::discover_primary(split_ids[..], split_eps[..], 3, 2);
    assert(!bad.ok && bad.rc == 2 && bad.primary_id == -1);
    assert(kv_sentinel::sentinel_diagnostic(bad.rc) == "no primary reached sentinel quorum");

    let q1 = kv_sentinel::discover_primary(split_ids[..], split_eps[..], 3, 1);
    assert(q1.ok && q1.votes == 1);
    // edge coverage
    let e_cnt = kv_sentinel::discover_primary(ids[..], eps[..], 0, 1);
    assert(!e_cnt.ok && e_cnt.rc == 1 && kv_sentinel::sentinel_diagnostic(e_cnt.rc) == "invalid quorum or sentinel count");
    let z_eps: i64[3] = [0, 0, 0];
    let e_ep = kv_sentinel::discover_primary(ids[..], z_eps[..], 3, 2);
    assert(!e_ep.ok && e_ep.rc == 2);
    print("E2E OK");
}
