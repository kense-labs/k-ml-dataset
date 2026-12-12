import std;
import ml_dataset from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for n in 6 { for train in 6 { for valid in 6 { for seed in 3 {
        var s = ml_dataset::Split { count: 77, .. };
        let rc = ml_dataset::split_samples(n, train, valid, seed, s);
        let want = train > 0 && train + valid <= n; var ok = s.count == 77;
        if want && rc == 0 {
            var mask = 0; var data: f64[5] = [1000.0; 5];
            for i in n { let id = s.order[i]; mask |= 1 << id; if i < train { data[id] = 2.0; } if seed == 0 && id != i { mask = 1024; } }
            var mean = 77.0; ok = s.train == train && s.valid == valid && s.count == n && mask == (1 << n) - 1 && ml_dataset::fit_center(s, data[0..n], mean) == 0 && abs(mean - 2.0) < 1.0e-12;
        }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
}
