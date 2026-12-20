import std;
import math;
import opt_lbfgs from "..";

fn main() {
    let s = [1.0, 0.0];
    let y = [2.0, 0.0];
    let g = [4.0, 2.0];
    let r = opt_lbfgs::update_inverse(s[..], y[..], g[..]);
    assert(r.ok && r.directional_deriv < 0.0 && abs(r.dir[0] + 2.0) < 1.0e-12);

    let y_bad = [0.0, 0.0];
    let bad = opt_lbfgs::update_inverse(s[..], y_bad[..], g[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(opt_lbfgs::lbfgs_diagnostic(bad.rc) == "curvature condition s^T y > 0 violated");

    let s1 = [1.0];
    let b1 = opt_lbfgs::update_inverse(s1[..], y[..], g[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(opt_lbfgs::lbfgs_diagnostic(0) == "ok");
    assert(opt_lbfgs::lbfgs_diagnostic(1) == "invalid vector dimensions");
    print("E2E OK");
}
