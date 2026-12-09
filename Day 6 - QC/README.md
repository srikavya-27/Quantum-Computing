# ⚛️ Quantum Computing Internship — Day 6: Practical on Quantum Gates

## 📌 Overview
Today's practical session focused on hands-on circuit building using **OpenQASM 3.0** on the **IBM Quantum Platform**. Through 25 structured exercises, I explored how single-qubit gates, rotational gates, and multi-qubit entangling gates control probabilities, phases, and quantum states.

## 🔹 Part 1: Single-Qubit Gates (Bit Flips, Phase & Superposition)

### 1 & 2. Bit-Flip Gate (`X` Gate)
* **Concept:** Turning an initial `0` state into a guaranteed `1` state.
* **Observation:** Applying the `X` gate flips the qubit completely, resulting in a **100% probability of measuring `1`**.

### 3 & 4. Phase-Flip Gate (`Z` Gate)
* **Concept:** Testing how the `Z` gate affects `0` and `1` states during measurement.
* **Observation:** Applying `Z` to `0` or `1` leaves the measurement probabilities unchanged (**100% `0`** or **100% `1`**) because phase shifts are hidden during standard measurement.

### 5. Creating a Fair Quantum Coin (`H` Gate)
* **Concept:** Putting a single qubit into an equal superposition.
* **Observation:** The Hadamard (`H`) gate splits the qubit evenly, producing a **50% chance of `0` and 50% chance of `1`**.

### 6. Combined Bit & Phase Flip (`Y` Gate)
* **Concept:** Comparing the `Y` gate against the standard `X` gate on an initial `0` state.
* **Observation:** Like the `X` gate, `Y` flips the measurement probability to **100% `1`**, but it also adds an imaginary phase rotation on the Bloch sphere.

### 7. Reversibility of Superposition (`H` → `H`)
* **Concept:** Applying two Hadamard gates back-to-back.
* **Observation:** The second `H` gate reverses the superposition created by the first, returning the qubit back to **100% `0`**.

### 8, 9 & 10. Phase Interference (`H` → Phase Gate → `H`)
* **Concept:** Placing `Z`, `S`, and `T` phase gates between two Hadamard gates to make hidden phases visible.
* **Observation:**
  * **`H` → `Z` → `H`:** Flips the final result completely to **100% `1`**.
  * **`H` → `S` → `H`:** Produces a **50% `0` / 50% `1`** split.
  * **`H` → `T` → `H`:** Creates an uneven probability split (roughly **85% `0` and 15% `1`**) due to a smaller quarter-turn phase shift.

### 11. Custom Probability Split (75% `0` and 25% `1`)
* **Concept:** Controlling exact measurement odds using gate sequences or rotational angles (`RY`).
* **Observation:** Tilting the qubit state by a specific angle adjusts the probabilities precisely to **75% `0` and 25% `1`**.

## 🔹 Part 2: Rotational Gates (`RX`, `RY`, `RZ`)

### 12 & 13. Tilting States with `RY`
* **Concept:** Using Y-axis rotations to create superposition or full bit flips.
* **Observation:** A half-turn (`pi/2`) creates an equal **50/50 blend**, while a full turn (`pi`) flips the qubit completely to **100% `1`**.

### 14 & 15. X-Axis and Z-Axis Rotations (`RX` and `RZ`)
* **Concept:** Rotating around the horizontal (`RX`) and vertical (`RZ`) axes from state `0`.
* **Observation:** `RX(pi/2)` creates a **50/50 measurement split** with an altered phase, whereas `RZ(pi/2)` spins around the vertical axis without changing the **100% `0`** measurement probability.

## 🔹 Part 3: Multi-Qubit Gates & Entanglement

### 16. Two Independent Quantum Coins
* **Concept:** Applying Hadamard gates to two separate qubits simultaneously.
* **Observation:** All four outcomes (`00`, `01`, `10`, `11`) appear with an equal **25% probability** each.

### 17 & 18. Controlled-NOT (`CNOT` / `CX`) Gate
* **Concept:** Testing conditional logic where one control qubit determines whether a target qubit flips.
* **Observation:** When the control qubit is `0`, the target stays unchanged; when the control qubit is `1`, the target flips.

### 19. Swapping Qubit States (`SWAP` Gate)
* **Concept:** Moving a `1` state from the first qubit to the second qubit.
* **Observation:** The states of the two qubits exchange places cleanly.

### 20. Controlled-Z (`CZ`) Gate
* **Concept:** Applying a conditional phase flip when both qubits are `1`.
* **Observation:** The measurement probability remains **100% `11`**, showing that phase changes stay hidden in standard probability charts.

### 21, 22 & 23. Creating & Un-Entangling Bell States
* **Concept:** Linking two qubits into entangled Bell pairs (`|00⟩ + |11⟩` and `|00⟩ - |11⟩`) and reversing the process.
* **Observation:**
  * Entangled qubits always match (**50% `00` and 50% `11`**).
  * Applying the gates in reverse order un-entangles the pair and restores the original **100% `00`** state.

### 24. Three-Qubit Entanglement (GHZ State)
* **Concept:** Entangling three qubits together using one Hadamard and two CNOT gates.
* **Observation:** All three qubits lock together, yielding only **50% `000` and 50% `111`**.

### 25. Uniform Superposition of 3 Qubits
* **Concept:** Applying Hadamard gates across all three qubits.
* **Observation:** Every possible 3-bit combination (`000` through `111`) appears equally at **12.5% probability** each.

## 🛠️ Tools & Environment
* **Language:** OpenQASM 3.0
* **Platform:** IBM Quantum Composer / IBM Quantum Platform
