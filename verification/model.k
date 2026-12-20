import std;
import opt_lbfgs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ys_val = [-1.0, 0.0, 1.0, 3.0];
    for yi in 0..4 {
        let yv = ys_val[yi];
        for n in 1..4 {
            var s: f64[>..] = [];
            var y: f64[>..] = [];
            var g: f64[>..] = [];
            for i in 0..n {
                s.push(1.0);
                y.push(yv);
                g.push(2.0);
            }
            let res = opt_lbfgs::update_inverse(s[..], y[..], g[..]);
            let expected = yv > 0.0;
            let post = if expected {
                res.rc == 0 && res.gamma > 0.0 && res.directional_deriv < 0.0
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
