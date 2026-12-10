//14. apply RX(pi/2) to |0> .what do you measure and what changes in the state

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

//probability are same for both states even added two H gates ....coz of adding S in between H gates
rx(pi/2) q[0];
//probabilities are same ,phase angle changed to 180 deg
