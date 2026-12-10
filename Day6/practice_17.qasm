//17. set control to 1 and apply CNOT.what is target

OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[1] c;

cx q[0], q[1];//CNOT flips the target when the control is 1
//here control is q[0],target is q[1]
