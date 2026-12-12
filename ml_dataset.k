namespace ml_dataset;
import std;
import math;
struct Split { order: i64[4096] = [0; 4096], count: i64 = 0, train: i64 = 0, valid: i64 = 0, }
fn dataset_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "invalid split"; } if rc == 2 { return "invalid seed"; } if rc == 3 { return "invalid training value"; } return "ok";
}
fn split_samples(n: i64, train: i64, valid: i64, seed: i64, out: Split&) -> i64 {
    if n < 1 || n > 4096 || train < 1 || train > n || valid < 0 || valid > n - train { return 1; }
    if seed < 0 || seed >= 2147483647 { return 2; }
    var s = Split { count: n, train: train, valid: valid, .. };
    for i in n { s.order[i] = i; }
    if seed != 0 {
        var state = seed;
        for step in n - 1 {
            let size = n - step; let cap = 2147483646 - 2147483646 % size;
            loop { state = state * 48271 % 2147483647; if state <= cap { break; } }
            let chosen = (state - 1) % size;
            let tmp = s.order[size - 1]; s.order[size - 1] = s.order[chosen]; s.order[chosen] = tmp;
        }
    }
    out = s; return 0;
}
fn fit_center(s: const Split&, values: const f64[:], out: f64&) -> i64 {
    if s.count != values.len || s.count > 4096 || s.train <= 0 || s.train > s.count || s.valid < 0 || s.valid > s.count - s.train { return 1; }
    var seen: bool[4096] = [false; 4096]; var mean = 0.0;
    for i in s.count {
        let id = s.order[i]; if id < 0 || id >= s.count || seen[id] { return 1; } seen[id] = true;
        if i < s.train { let v = values[id]; if !is_finite(v) { return 3; } mean += v / s.train; }
    }
    if !is_finite(mean) { return 3; } out = mean; return 0;
}
fn transform(v: f64, center: f64) -> f64 { return v - center; }
