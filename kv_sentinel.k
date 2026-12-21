namespace kv_sentinel;

import std;
import .internal.kv_sentinel_core;

struct DiscoveryResult {
    ok:         bool = false,
    rc:         i64  = 0,
    primary_id: i64  = -1,
    epoch:      i64  = 0,
    votes:      i64  = 0,
}

inline fn sentinel_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid quorum or sentinel count"; }
    return "no primary reached sentinel quorum";
}

inline fn discover_primary(reported_ids: const i64[:], epochs: const i64[:], count: i64, quorum: i64) -> DiscoveryResult {
    if count <= 0 || quorum <= 0 || quorum > count || count > reported_ids.len || count > epochs.len {
        return DiscoveryResult { ok: false, rc: 1, primary_id: -1, epoch: 0, votes: 0 };
    }
    let top_epoch = kv_sentinel_core::max_epoch(epochs, count);
    if top_epoch <= 0 {
        return DiscoveryResult { ok: false, rc: 2, primary_id: -1, epoch: 0, votes: 0 };
    }
    var best_id:    i64 = -1;
    var best_votes: i64 = 0;
    for i in 0..count {
        if epochs[i] == top_epoch && reported_ids[i] > 0 {
            var v: i64 = 0;
            for j in 0..count {
                if epochs[j] == top_epoch && reported_ids[j] == reported_ids[i] { v += 1; }
            }
            if v > best_votes {
                best_votes = v;
                best_id = reported_ids[i];
            }
        }
    }
    if best_votes >= quorum {
        return DiscoveryResult { ok: true, rc: 0, primary_id: best_id, epoch: top_epoch, votes: best_votes };
    }
    return DiscoveryResult { ok: false, rc: 2, primary_id: -1, epoch: top_epoch, votes: best_votes };
}
