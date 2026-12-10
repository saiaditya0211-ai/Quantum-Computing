//23. create a BELL pair and then un-entangle it back to |00>


OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[1] c;


h q[0]; 
cx q[0], q[1];

cx q[0],q[1];
h q[0];
