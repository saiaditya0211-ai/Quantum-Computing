//1.create one qubit ,and apply a gate to it

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
h q[0];
 c[0]=measure q[0]; 
