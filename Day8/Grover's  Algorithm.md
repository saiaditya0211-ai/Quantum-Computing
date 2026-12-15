**Quantum Algorithms**



1\. QUery model algorithms - Deutsch, Deutsch-jozsa, Bernstein-vazirani, simon

2\. search and boosting    - Grover, amplitude amplification

3\. numbers and transforms - shor, OFT, phase estimation

4\. Hybrid Algorithms      - VQE and QAOA for today's noisy machines





**Real life Applications**

search - Grover

factoring and cryptography - shor

chemistry - QPE , VQE

optimization - QAOA.

&#x20;

**Types of Speed-up**

Exponential : shor,Simon

Quadratic : Grover

Quantum computers are not faster for everything : they help only for problems with the right structure.





**12/12/2026  - Day8**



**Grover's Search Algorithm**



By the end of the grover's algorithm we should understand

what is Grover's Algorithm

why do we need it

what is the difference btw classic and quantum search

what is oracle, diffusion operator, amplitude amplification

what is the complete flow chart

what happens inside every step in flow chart

hoe does Grover's used in quantum gates

how can we implement in using openQASM



**What is Grover's search Algorithm**

\-> Imagine we have 100 boxes , one of these boxes contains gold coin : your task is to find the gold coin? upon one condition you dont know which box contain the gold coin

now we have 2 approaches



&#x20;**Approach 1** \* classical computer(Normal computer) - A normal computer check one by one

check box1 is the coin there , then goes to box2 again check if not moves to box3 if it there yes we find the coin

in the worst case we need to check all 100 boxes



&#x20;**Approach 2** \*A quantum computer uses a special technique called Grover's  search Algorithm instead of check all possibilities it

1)creates a superposition of all possible answers

2)Identifies the correct ans using an oracle

3)Increases the probability of correct answer using diffusion operator

4)Measures the qubits to obtain the answer



Grover's Algorithm doesn't magically know the ans it uses the quantum interference to increases the probability to measure the correct ans

before grover's you should understand 5 basic words

&#x09;1. Qubit

&#x09;2. Superposition

&#x09;3. Oracle - it is like a secret ans checker

&#x09;   \* imagine you have 4 boxs, the oracle knows the condition for the correct ans, it marks the correct ans by changing its quantum phase

&#x09;4. Diffusion Operator

&#x09;   \* imagine 4 students are standing in a class room , one student has been selected as a correct student

&#x09;   \* The oracle marks the student, the diffusion operator helps to increases the amplitude of the marked ans and decrease the amplitude of the other ans,

&#x09;     think of it as a probability booster

&#x09;5. Measurement - checking the final quantum state to obtain a classical ans



&#x20;    complete the flow chart of Grover's Algorithm :



&#x09;step 1 : initialize the qubit - prepare all qubits in 0 state

&#x09;step 2 : apply Hadamard gate - create a superposition of all possible ans

&#x09;step 3 : apply oracle -  marks the correct ans by flipping the ans

&#x09;step 4 : apply diffusion operator - increase the amplitude of marked ans

&#x09;step 5 : check iteration count - have we perform the optimal number of Grover's iteration ? yes / no, if yes proceed to measurement , if no repeat oracle and diffusion

&#x09;step 6 : measurement - measure all qubits and obtain classical bits

&#x09;step 7 : result

&#x09;\* oracle and diffusion are called 1 grover's iteration



&#x09;	**Box Num 	Binary value	    Result**



&#x09;	   1                 00             wrong

&#x09;	   2                 01             wrong

&#x09;	   3                 10             correct

&#x09;	   4                 11             wrong

&#x20;

&#x09;	Our target answer is 10.



&#x09;step 1 : Intializaton : we st with 2 qubits - |00> this means qubit 00

&#x20;                our quantum register is initially in state	 q0 -------|0>-------

&#x09;					   		 q1 -------|0>-------

&#x09;step 2 : apply Hadamard gate               q0 -------H--------

&#x09;				  	   q1 -------H--------

&#x09;	this resulting the state

&#x09;

&#x09;		psi = 1/2 (|00> + |10> + |01> + |11>)

&#x09;

&#x09;		Ans             prob



&#x09;		00		25%

&#x09;		01		25%

&#x09;		10		25%

&#x09;		11		25%



&#x09;	all 4 ans now have equal chances of being measured

&#x09;	we haven't ans yet , we have only prepare all 4 possibility in superposition

&#x09;step 3 : Apply oracle : our target is 10

&#x09;	the oracle is programmed to recognize 10

&#x09;	it changes sign of the target state amplitude



&#x09;Before oracle

&#x09;		1/2 (|00> + |10> + |01> + |11>)

&#x09;After oracle

&#x09;		1/2 (|00> - |10> + |01> + |11>)



&#x09;	the -ve sign is a phase change not a -ve prob

&#x09;	it means the quantum phase is flipped to 180 degree

&#x09;	oracle alone does not increase the prob of correct ans , it only marks the ans through the phase change

&#x09;step 4 : apply diffusion operator

&#x09;	now we have marked the correct ans but still its prob is 25%

&#x09;	we diffusion operator , its job is to increase the amplitude of marked state



&#x09;	imagine 4 students have marks



&#x09;		student			amplitude before diffusion

&#x09;

&#x09;		A (00)				+0.5

&#x09;		B (01)				+0.5

&#x09;		c (10)				-0.5

&#x09;		D (11)				+0.5



&#x09;	the avg amplitude is 0.25 -   (0.5 + 0.5 - 0.5 + 0.5)/4



&#x09;	the new amplitude is 2 \* avg - old Amplitude



&#x09;	A = 2 \* 0.25 - 0.5  => 0

&#x09;	B = 2 \* 0.25 - 0.5  => 0

&#x09;	C = 2 \* 0.25 -(-0.5) => 1

&#x09;	D = 2 \* 0.25 - 0.5  => 0



&#x09;	the target amplitude has incresed the amplitude from -5 to 1 , this is called amplitude amplification



&#x09;	the algorithm is now defined the correct answer



&#x09;	=> How many times should be repeat Grover's algorithm ?

&#x09;

&#x09;	R = pi/4 sq.root N/M

&#x09;

&#x09;	where R is no.of grover's iterations

&#x09;	      N is total no.of possible answers

&#x09;	      M is correct ans



&#x09;	Ex : N = 100 , M =1 so R = 8



&#x09;	classical computer requires approximately 100 checks in worst case

&#x20;		grover's search requires approximately 8 oracle query's this is called a quadratic speed up

