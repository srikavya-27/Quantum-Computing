//apply Y to |0>. How it is different from x..?

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
y q[0];
measure q[0] -> c[0];
