namespace opt_lbfgs_core;

import std;

inline fn dot(a: const f64[:], b: const f64[:], n: i64) -> f64 {
    var s = 0.0;
    for i in 0..n { s += a[i] * b[i]; }
    return s;
}
