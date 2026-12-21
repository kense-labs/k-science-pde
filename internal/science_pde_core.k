namespace science_pde_core;

import std;
import math;

inline fn discrete_residual(u: const f64[:], n: i64, h: f64, src: f64) -> f64 {
    var mx = 0.0;
    for i in 1..(n - 1) {
        let lap = -(u[i - 1] - 2.0 * u[i] + u[i + 1]) / (h * h);
        let d = abs(lap - src);
        if d > mx { mx = d; }
    }
    return mx;
}
