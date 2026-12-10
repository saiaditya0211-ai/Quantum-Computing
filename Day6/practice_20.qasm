//20. apply CZ to |11>. I the phase visible in probabilities

OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[1] c;

x q[0];
x q[1];
cz q[0],q[1];
