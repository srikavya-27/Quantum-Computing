Day 5: Quantum Gates, Superposition & Entanglement Circuits
Today, we moved from single-qubit concepts into building and testing multi-qubit quantum circuits using OpenQASM on the IBM Quantum Platform. We explored how basic gates transform qubit states and how multiple qubits work together through superposition and entanglement.

1. Fundamental Quantum Gates & Controls
Single-Qubit Gates (gates.png)
Quantum gates manipulate the state of a qubit just like logic gates operate on classical bits, except quantum operations are reversible and can place qubits into superposition or alter their phase.

Single-Qubit Quantum Gates

Pauli Gates (X, Y, Z): Flip a qubit's state or phase along different axes.
Hadamard Gate (H): Places a definite 0 or 1 state into an equal superposition of both states at once.
Phase Gates (S, T): Rotate the phase of a qubit without changing its measurement probabilities on their own.
Controlled Operations (control.png)
Controlled gates introduce conditional logic into quantum circuits, allowing one qubit to act as a switch that determines whether an operation happens on another qubit.

Controlled Quantum Gates

Control Qubit: Acts as the condition; the target operation only triggers when the control qubit is in state 1.
Target Qubit: Receives the gate transformation based on the state of the control qubit.
The CNOT Gate (cnot.png)
The Controlled-NOT (CNOT / CX) gate is the core building block for connecting two qubits together.

CNOT Gate Circuit

Behavior: It flips the target qubit (0 to 1 or 1 to 0) if and only if the control qubit is 1.
Role: Essential for creating entanglement between separate qubits.
2. Superposition & Entanglement Circuits
Multi-Qubit Superposition (supercircuits.png)
By applying Hadamard gates across multiple qubits, a quantum circuit can represent many possible bit combinations simultaneously before measurement.

Superposition Quantum Circuit

Parallel States: Two qubits in superposition represent 00, 01, 10, and 11 at the same time with equal probability.
Measurement: Collapses all qubits into one single classical outcome when observed.
2-Qubit Entanglement & Bell State (2qubitentanglement.png & bellstate.png)
Combining a Hadamard gate with a CNOT gate creates maximum entanglement between two qubits, known as a Bell State.

Two-Qubit Entanglement

Bell State Circuit

Correlated Outcomes: Once entangled, measuring the first qubit instantly determines the state of the second qubit—yielding only matching results (00 or 11) and never mismatched states (01 or 10).
3-Qubit GHZ State (ghzstate.png)
Extending entanglement beyond two qubits produces the Greenberger–Horne–Zeilinger (GHZ) State, linking three or more qubits into a single shared quantum state.

GHZ State Circuit

All-or-Nothing Correlation: Measuring all three entangled qubits collapses the entire system into either 000 or 111 with equal 50% probability each.
3. Quantum Communication Protocols
Superdense Coding (cd.png)
Superdense Coding uses a shared entangled pair of qubits to transmit two classical bits of information by sending just one physical qubit.

Superdense Coding Circuit

How It Works: The sender applies specific local gates to their entangled qubit to encode a 2-bit message, sends that single qubit to the receiver, and the receiver decodes both bits using a CNOT and Hadamard gate.
Quantum Teleportation (teleportation.png)
Quantum Teleportation transfers an unknown quantum state from one qubit to a distant qubit using entanglement and two classical bits—without physically moving the qubit itself.

Quantum Teleportation Circuit

No-Cloning Preserved: Measuring the original qubit destroys its local state while transferring the exact quantum information to the receiver's entangled qubit after applying correction gates.
