//8. show that z can change result when it sits b/w two H gates

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

h q[0];   //prob 50,50....angle 0
z q[0];
h q[0];   // prob...100 for 0...angle 2p(360)

//getting 1 instead of 0...bit flipped...
//we can use it when phase must be same and bit need to be changed
