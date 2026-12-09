// Individual gate circuits

OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
// Use ONE gate at a time:
// x, y, z, h, s or t
h q[0];
c = measure q;
