//10. put T b/w two H gates .why are the prob NOT 50/50

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

//probability are same for both states even added two H gates ....coz of adding S in between H gates
//c[0]=measure q[0]; 
h q[0];

//prob 50,50....angle 0
t q[0];
h q[0];
