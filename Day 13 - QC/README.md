# Day 13 – Variational Quantum Eigensolver (VQE) & Quantum Processor Architecture

## Quantum Computing Internship

This repository entry covers **Variational Quantum Eigensolver (VQE)** and the **quantum processor architecture** used to execute quantum programs on physical qubits.

## 1. Variational Quantum Eigensolver (VQE)

### What is VQE?

The Variational Quantum Eigensolver (VQE) is a hybrid quantum-classical algorithm used to estimate the ground-state energy (the lowest eigenvalue) of a Hamiltonian.

A Hamiltonian can be represented as:

\[
H = \sum_i \alpha_i P_i
\]

where:
- \(H\) is the Hamiltonian.
- \(\alpha_i\) are coefficients.
- \(P_i\) are Pauli operators or Pauli strings.

### How VQE Works – The Hybrid Loop

VQE combines a parameterized quantum circuit with a classical optimizer:

1. **Prepare a trial state:** An ansatz (parameterized quantum circuit) prepares a quantum state using parameters such as \(\theta\).
2. **Measure the Hamiltonian:** The quantum circuit is measured to estimate the expectation value \(\langle H \rangle\).
3. **Optimize classically:** A classical optimizer uses the measured energy to update the circuit parameters.
4. **Repeat:** The updated parameters are sent back to the quantum circuit. The loop continues until the energy is minimized or a stopping condition is reached.

### Key Takeaways

- The ansatz prepares a trial quantum state.
- Measurements estimate the expectation value of the Hamiltonian.
- A classical optimizer updates the parameters to minimize the estimated energy.
- VQE is a hybrid algorithm because it uses both quantum and classical processing.

### Applications

- **Molecular research:** Energy estimation.
- **Drug discovery:** Molecule simulation.
- **Battery development:** Material optimization.

## 2. Quantum Processor Architecture

### System Overview

A quantum processor system consists of the hardware and supporting systems required to execute quantum programs on physical qubits.

| Component | Role |
|---|---|
| Compiler & cloud queue | Translates and schedules the quantum circuit. |
| Control electronics | Generates precise control signals. |
| Cables & filters | Deliver clean, low-noise signals. |
| Readout & amplifiers | Measure qubits and amplify the resulting signals. |
| Digitizers | Convert analog signals into digital results. |
| Cooling systems | Maintain ultra-low temperatures (approximately millikelvin temperatures, as required by the processor). |
| QPU (Quantum Processing Unit) | Contains the physical qubits on which quantum operations are executed. |

### End-to-End Execution Flow

The basic execution flow is:

**Write Circuit → Compile & Run → Execute on QPU → Get Results**

1. Write the quantum circuit.
2. Compile and submit it for execution.
3. Execute the circuit on the Quantum Processing Unit (QPU).
4. Collect and analyze the returned results.

## 3. VQE Workflow at a Glance

```text
        Parameterized Quantum Circuit (Ansatz)
                         |
                         v
                Measure <H>
              (Expectation Value)
                         |
                         v
                Classical Optimizer
                         |
                         v
                Update Parameters θ
                         |
                         +----------> Repeat
```

## 4. Learning Outcomes

After this session, the key concepts to understand are:

- The purpose of VQE and the ground-state energy problem.
- The role of the Hamiltonian in VQE.
- How an ansatz prepares a trial state.
- How expectation values are estimated through measurement.
- How a classical optimizer updates variational parameters.
- The main components of a quantum processor system.
- The workflow from writing a circuit to obtaining QPU results.

## 5. Keywords

`Quantum Computing` · `VQE` · `Variational Quantum Eigensolver` · `Hybrid Quantum-Classical Algorithm` · `Hamiltonian` · `Ansatz` · `Expectation Value` · `Classical Optimizer` · `QPU` · `Quantum Processor Architecture`

---

**Day 13 | Quantum Computing Internship**
