//22. create a BELL state b/w (|00> - |11>)/sqrt2


OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[1] c;

x q[0];
h q[0];
cx q[0],q[1];
