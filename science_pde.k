namespace science_pde;

import std;
import math;
import .internal.science_pde_core;

struct GridSolution {
    ok:       bool    = false,
    rc:       i64     = 0,
    nodes:    i64     = 0,
    u:        f64[16] = [0.0; 16],
    residual: f64     = 0.0,
}

inline fn pde_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid grid node count or domain length";
}

// Solves -u''(x) = src on [0, length] with u(0)=left, u(L)=right
inline fn solve_grid(n: i64, length: f64, left: f64, right: f64, src: f64) -> GridSolution {
    if n < 3 || n > 16 || length <= 0.0 {
        return GridSolution { ok: false, rc: 1, .. };
    }
    let h = length / ((n - 1) * 1.0);
    let m = n - 2;
    var cp: f64[16] = [0.0; 16];
    var dp: f64[16] = [0.0; 16];
    let rhs_base = src * h * h;
    for i in 0..m {
        var rhs = rhs_base;
        if i == 0 { rhs += left; }
        if i == m - 1 { rhs += right; }
        if i == 0 {
            cp[0] = -1.0 / 2.0;
            dp[0] = rhs / 2.0;
        } else {
            let denom = 2.0 + cp[i - 1];
            cp[i] = -1.0 / denom;
            dp[i] = (rhs + dp[i - 1]) / denom;
        }
    }
    var out = GridSolution { ok: true, rc: 0, nodes: n, .. };
    out.u[0] = left;
    out.u[n - 1] = right;
    out.u[m] = dp[m - 1];
    var i = m - 2;
    while i >= 0 {
        out.u[i + 1] = dp[i] - cp[i] * out.u[i + 2];
        i -= 1;
    }
    out.residual = science_pde_core::discrete_residual(out.u[..], n, h, src);
    return out;
}
