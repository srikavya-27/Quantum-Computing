//put s between 2 h gates. what probabilities..?

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
h q[0];
s q[0];
h q[0];
measure q[0] -> c[0];
