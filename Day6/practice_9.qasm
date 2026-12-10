//9. put s b/w two H gates .what probabilities do you expect

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

h q[0]; //prob 50,50....angle 0
s q[0];
h q[0];

//probability are same for both states even added two H gates ....coz of adding S in between H gates
