import std;
import math;
import science_pde from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [2, 3, 5, 16];
    let ls = [0.0, 1.0, 2.0];
    for ni in 0..4 {
        let n = ns[ni];
        for li in 0..3 {
            let l = ls[li];
            let res = science_pde::solve_grid(n, l, 0.0, 0.0, 2.0);
            let exp = n >= 3 && n <= 16 && l > 0.0;
            let post = if exp {
                res.rc == 0 && res.nodes == n && res.residual < 1.0e-10 && abs(res.u[0]) < 1.0e-12 && abs(res.u[n - 1]) < 1.0e-12
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
