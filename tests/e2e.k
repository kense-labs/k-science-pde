import std;
import math;
import science_pde from "..";

fn main() {
    // -u'' = 2 on [0,1], u(0)=0, u(1)=0 -> exact u(x) = x(1-x), u(0.5)=0.25
    let r = science_pde::solve_grid(5, 1.0, 0.0, 0.0, 2.0);
    assert(r.ok && r.residual < 1.0e-11 && abs(r.u[2] - 0.25) < 1.0e-12);

    let bad = science_pde::solve_grid(2, 1.0, 0.0, 0.0, 2.0);
    assert(!bad.ok && bad.rc == 1);
    assert(science_pde::pde_diagnostic(bad.rc) == "invalid grid node count or domain length");

    // -u'' = 0, u(0)=1, u(1)=5 -> linear u(0.5)=3
    let r2 = science_pde::solve_grid(5, 1.0, 1.0, 5.0, 0.0);
    assert(r2.ok && abs(r2.u[2] - 3.0) < 1.0e-12);
    print("E2E OK");
}
