//15. apply RZ to |0> so that the probabilities do not change
OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

//probability are same for both states even added two H gates ....coz of adding S in between H gates
rz(pi/2) q[0];
