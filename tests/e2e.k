import std;
import ml_dataset from "..";
import math;
fn main() {
    var fixed = ml_dataset::Split { .. }; var shuffled = ml_dataset::Split { .. };
    assert(ml_dataset::split_samples(8, 4, 2, 0, fixed) == 0 && ml_dataset::split_samples(8, 4, 2, 17, shuffled) == 0);
    var again = ml_dataset::Split { .. }; assert(ml_dataset::split_samples(8, 4, 2, 17, again) == 0);
    var different = false;
    for i in 8 { assert(fixed.order[i] == i && again.order[i] == shuffled.order[i]); if shuffled.order[i] != i { different = true; } }
    assert(different);
    var data = [1.0, 2.0, 3.0, 4.0, 99.0, 101.0, 210.0, 330.0]; var mean = 0.0;
    assert(ml_dataset::fit_center(fixed, data[..], mean) == 0 && mean == 2.5);
    assert(ml_dataset::fit_center(shuffled, data[..], mean) == 0);
    let result = ml_dataset::transform(7.0, mean);
    for i in 4 { data[shuffled.order[i + 4]] = sqrt(-1.0); }
    var next = 0.0; assert(ml_dataset::fit_center(shuffled, data[..], next) == 0 && ml_dataset::transform(7.0, next) == result);
    assert(ml_dataset::dataset_diagnostic(ml_dataset::split_samples(8, 7, 2, 17, again)) == "invalid split" && again.train == 4);
    again.order[7] = again.order[0]; assert(ml_dataset::fit_center(again, data[..], next) == 1 && next == mean);
    print("E2E OK");
}
