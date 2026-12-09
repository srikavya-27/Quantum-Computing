//turn a qubit that starts at 0 into a certain 1.

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
x q[0];
c = measure q;
