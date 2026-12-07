OPENQASM 3.0;//specifies that the program uses version open qasm 3.0 version
include "stdgates.inc";//import standard gates such as x,h,s
//create a quantum register containing 1 qubit
qubit[1] q;
bit[1] c;//create a classical register containing 1 bit
//keep one option,delete the others
//x q[0];   //|1>//apply x gate and changes 0 to 1
h q[0]; //|+>//applies hadmard gate and creates superposition
//x q[0]; h q[0]; |->// applies x gate and hadamard gate to create munus
//s q[0];
//z q[0];
c=measure q;
