# ⚛️ Day 4: Quantum Physics Practicals, Superposition & Bloch Sphere

Today's session focused on bridging theoretical quantum mechanics with hands-on circuit implementation using Python (`module3(Quantum physics fundamentals).ipynb`) and **OpenQASM 3.0** on the IBM Quantum Platform.

## 1. Quantum Physics Fundamentals (`module3`)
Explored core quantum behaviors through interactive Python practicals:
* **Superposition:** Unlike a classical bit (which is strictly 0 or 1), a qubit exists in a combination of both 0 and 1 states simultaneously until it is measured.
* **Measurement Collapse:** Observing a qubit forces it to collapse into a single classical outcome (either 0 or 1) based on its probability.
* **Entanglement:** Linked multiple qubits together so the state of one instantly determines the state of the other, regardless of physical distance—forming the backbone of quantum computing power.

## 2. Superposition in OpenQASM 
Built and tested a single-qubit OpenQASM 3.0 program in **IBM Quantum Composer** to observe how different quantum gates prepare distinct states:

![Superposition Circuit](./superposition.png)

* **Bit Flip (`X` gate):** Flips the initial 0 state directly to 1, producing a **100% probability of `1`**.
* **Equal Superposition (`H` gate):** Applies a Hadamard gate to split the qubit into an equal superposition, yielding a **50% `0` and 50% `1`** distribution upon measurement.
* **Negative Superposition (`X` then `H`):** Flips the state first and then applies a Hadamard gate, still measuring **50% `0` and 50% `1`** while introducing a negative quantum phase.

## 3. Bloch Sphere & Angle Rotations
Visualized single-qubit state transitions as geometric rotations on the **3D Bloch Sphere**:

![Bloch Sphere Visualization](./bloch_sphere.png)

* **Vertical Tilt (Polar Angle):** Moving from the top pole (state 0) to the bottom pole (state 1) changes the measurement probabilities. An `X` gate rotates the arrow 180 degrees straight to the bottom, while an `H` gate rotates it 90 degrees onto the equator for an equal 50/50 split.
* **Horizontal Spin (Azimuthal Angle):** Rotating around the equator changes the **quantum phase** without changing the 0 or 1 measurement probabilities. Gates like `S` (90-degree turn) and `Z` (180-degree turn) spin the state horizontally around the sphere.
