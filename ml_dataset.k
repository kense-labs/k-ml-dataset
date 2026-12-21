namespace ml_dataset;
import std;
import math;
struct Split { order: i64[4096] = [0; 4096], count: i64 = 0, train: i64 = 0, valid: i64 = 0, }
inline fn dataset_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "invalid split"; } if rc == 2 { return "invalid seed"; } if rc == 3 { return "invalid training value"; } return "ok";
}
inline fn split_samples(n: i64, train: i64, valid: i64, seed: i64, out: Split&) -> i64 {
    if n < 1 || n > 4096 || train < 1 || train > n || valid < 0 || valid > n - train { return 1; }
    if seed < 0 || seed >= 2147483647 { return 2; }
    out.count = n; out.train = train; out.valid = valid;
    let ord = out.order[0..n];
    for i in n { ord[i] = i; }
    if seed != 0 {
        var state = seed;
        for step in n - 1 {
            let size = n - step; let cap = 2147483646 - 2147483646 % size;
            loop {
                let p = state * 48271; let t = (p & 2147483647) + (p >> 31);
                state = if t >= 2147483647 { t - 2147483647 } else { t };
                if state <= cap { break; }
            }
            let chosen = (state - 1) % size;
            let last = size - 1;
            let tmp = ord[last]; ord[last] = ord[chosen]; ord[chosen] = tmp;
        }
    }
    return 0;
}
inline fn fit_center(s: const Split&, values: const f64[:], out: f64&) -> i64 {
    let n = s.count;
    if n != values.len || n > 4096 || s.train <= 0 || s.train > n || s.valid < 0 || s.valid > n - s.train { return 1; }
    var seen: u64[64] = [0; 64]; var mean = 0.0;
    let ord = s.order[0..n];
    for i in n {
        let id = ord[i]; if id < 0 || id >= n { return 1; }
        let w = (id >> 6) & 63; let bit: u64 = 1 << ((id & 63) as! u64);
        if (seen[w] & bit) != 0 { return 1; } seen[w] |= bit;
        if i < s.train { let v = values[id]; if !is_finite(v) { return 3; } mean += v / s.train; }
    }
    if !is_finite(mean) { return 3; } out = mean; return 0;
}
inline fn transform(v: f64, center: f64) -> f64 { return v - center; }
