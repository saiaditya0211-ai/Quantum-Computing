//24. entangle 3 qubits so they are all 0 or 1
OPENQASM 3.0;
include "stdgates.inc";

qubit[3] q;
bit[1] c;


h q[0]; 
cx q[0], q[1];
cx q[0],q[2];
