namespace opt_lbfgs;

import std;
import .internal.opt_lbfgs_core;

struct LbfgsStep {
    ok:                bool   = false,
    rc:                i64    = 0,
    n:                 i64    = 0,
    gamma:             f64    = 0.0,
    dir:               f64[6] = [0.0; 6],
    directional_deriv: f64    = 0.0,
}

inline fn lbfgs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid vector dimensions"; }
    return "curvature condition s^T y > 0 violated";
}

// Single-pair L-BFGS two-loop recursion from H0 = gamma * I
inline fn update_inverse(s: const f64[:], y: const f64[:], g: const f64[:]) -> LbfgsStep {
    let n = s.len;
    if n < 1 || n > 6 || y.len != n || g.len != n {
        return LbfgsStep { ok: false, rc: 1, .. };
    }
    let sy = opt_lbfgs_core::dot(s, y, n);
    let yy = opt_lbfgs_core::dot(y, y, n);
    if sy <= 1.0e-12 {
        return LbfgsStep { ok: false, rc: 2, .. };
    }
    let rho = 1.0 / sy;
    let alpha = rho * opt_lbfgs_core::dot(s, g, n);
    var q: f64[6] = [0.0; 6];
    for i in 0..n { q[i] = g[i] - alpha * y[i]; }
    let gamma = if yy > 1.0e-12 { sy / yy } else { 1.0 };
    var r: f64[6] = [0.0; 6];
    for i in 0..n { r[i] = gamma * q[i]; }
    let beta = rho * opt_lbfgs_core::dot(y, r[..], n);
    var out = LbfgsStep { ok: true, rc: 0, n: n, gamma: gamma, .. };
    for i in 0..n {
        r[i] += s[i] * (alpha - beta);
        out.dir[i] = -r[i];
    }
    out.directional_deriv = opt_lbfgs_core::dot(g, out.dir[..], n);
    return out;
}
