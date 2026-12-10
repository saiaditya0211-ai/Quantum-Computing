//2.turn qubit 0 to 1

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
x q[0];

c[0]=measure q[0]; 
