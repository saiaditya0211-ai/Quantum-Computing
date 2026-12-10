//4. Prepare |1> and then apply z.what happens to probability?....z doesnt have any affect on 0...so need to make it as 1 using NOT gate

OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;
x q[0];
z q[0];

c[0]=measure q[0]; 
