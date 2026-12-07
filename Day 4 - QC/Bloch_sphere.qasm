//practical2 visualize the Bloch sphere
OPENQASM 3.0;//specifies that the program uses version open qasm 3.0 version
include "stdgates.inc";//import standard gates such as x,h,s
//create a quantum register containing 1 qubit
qubit[1] q;
bit[1] c;//create a classical register containing 1 bit
ry(pi/3) q[0]; //titlt 60 degrees
rz(pi/2) q[0]; //spin around vertical
c=measure q;
