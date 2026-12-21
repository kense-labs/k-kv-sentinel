namespace kv_sentinel_core;

import std;

inline fn max_epoch(epochs: const i64[:], n: i64) -> i64 {
    var mx: i64 = 0;
    for i in 0..n {
        if epochs[i] > mx { mx = epochs[i]; }
    }
    return mx;
}
