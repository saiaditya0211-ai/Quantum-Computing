//12. create an equal blend using a ry gate

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

//probability are same for both states even added two H gates ....coz of adding S in between H gates
ry(pi/2) q[0];
