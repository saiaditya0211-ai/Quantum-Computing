//13. flip a qubit using a rotation gate...instead of NOT gate

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

//probability are same for both states even added two H gates ....coz of adding S in between H gates
ry(pi) q[0];

// c[0]=measure q[0]; 
