//16. make two independent fair coins
OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[1] c;

h q[0];
h q[1];

//RZ turns around the vertical axis
