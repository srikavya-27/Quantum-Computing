//prepare |1> and then apply z. what happens to the probabilites..?

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
x q[0];
z q[0];
c = measure q;
