//7. Apply H twice.predict result and explain me y.

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

h q[0];   // prob 50,50....angle 0
h q[0];   // prob...100 for 0...angle 2p(360)
