# ⚛️ Quantum Computing Internship — Day 9: Shor's Algorithm

Welcome to the Day 9 learning log of my Quantum Computing Internship! Today's session focused on **Shor's Algorithm**, one of the most celebrated quantum algorithms due to its ability to factorize large composite integers exponentially faster than the best-known classical algorithms.

## 📋 Table of Contents

1. [Introduction to Shor's Algorithm & Its Significance](#-1-introduction-to-shors-algorithm--its-significance)

2. [Mathematical Foundation of Integer Factorization](#-2-mathematical-foundation-of-integer-factorization)

3. [Period Finding and Its Role](#-3-period-finding-and-its-role)

4. [Quantum Fourier Transform (QFT) & Quantum Phase Estimation (QPE)](#-4-quantum-fourier-transform-qft--quantum-phase-estimation-qpe)

5. [Step-by-Step Working Process of Shor's Algorithm](#-5-step-by-step-working-process-of-shors-algorithm)

6. [Classical Factorization vs. Quantum Factorization](#-6-classical-factorization-vs-quantum-factorization)

7. [Worked Example: Factoring \$N = 15$](#-7-worked-example-factoring-n--15)

8. [Applications & Impact on Modern Cryptography](#-8-applications--impact-on-modern-cryptography)

## 🚀 1. Introduction to Shor's Algorithm & Its Significance

* **Overview:** Developed by mathematician **Peter Shor in 1994**, Shor's Algorithm is a hybrid quantum-classical algorithm designed to find the prime factors of a large composite integer $N$.

* **Significance:**

  * It provided the first concrete, practical demonstration of **exponential quantum speedup** over classical computation for a real-world problem.

  * It proved that a sufficiently large, fault-tolerant quantum computer could break widely used public-key encryption schemes (like RSA), sparking the global race toward **Post-Quantum Cryptography (PQC)**.

## 🧮 2. Mathematical Foundation of Integer Factorization

Shor's algorithm reduces the hard problem of **integer factorization** ($N = p \times q$) into the problem of **order-finding (period finding)** using modular arithmetic.

* **Core Periodic Function:**
  

  $$
  f(x) = a^x \bmod N
  $$

  
  where $a$ is a randomly chosen integer such that $1 < a < N$ and $\gcd(a, N) = 1$ (i.e., $a$ and $N$ are coprime).

* **Periodicity Property:** Because modular exponentiation cycles through a finite set of remainders, $f(x)$ is strictly periodic:
  

  $$
  f(x + r) = f(x)
  $$

* **Objective:** Find the smallest positive integer $r$ (the **period** or **order**) such that:
  

  $$
  a^r \equiv 1 \pmod N
  $$

## 🔄 3. Period Finding and Its Role

* **Why Period Finding Matters:** Once an even period $r$ is found, we can rewrite $a^r \equiv 1 \pmod N$ as:
  

  $$
  a^r - 1 \equiv 0 \pmod N \implies (a^{r/2} - 1)(a^{r/2} + 1) \equiv 0 \pmod N
  $$

  
  Provided $a^{r/2} \not\equiv -1 \pmod N$, the greatest common divisors $\gcd(a^{r/2} \pm 1, N)$ are guaranteed to yield non-trivial factors of $N$.

* **The Quantum Advantage:** Classically, finding $r$ requires evaluating $f(x)$ sequentially across exponentially many values. A quantum computer uses **superposition** to evaluate $f(x)$ for all inputs $x$ simultaneously, and **quantum interference** to isolate the period $r$.

## 🌊 4. Quantum Fourier Transform (QFT) & Quantum Phase Estimation (QPE)

* **Quantum Fourier Transform (QFT):**

  * The quantum analog of the classical Discrete Fourier Transform (DFT).

  * It transforms quantum states from the computational basis into the frequency (Fourier) basis, extracting underlying periodicity and phase information from entangled quantum registers.

* **Quantum Phase Estimation (QPE):**

  * Used as a core subroutine within Shor's algorithm to estimate the eigenvalues of the modular multiplication unitary operator $U\vert{}y\rangle = \vert{}ay \bmod N\rangle$.

  * The eigenvalues take the form $e^{2\pi i (s/r)}$, allowing QPE (via inverse QFT) to measure the phase $\varphi = \frac{s}{r}$ and deduce the period $r$ using the **Continued Fractions Algorithm**.

## ⚙️ 5. Step-by-Step Working Process of Shor's Algorithm

1. **Classical Pre-processing:**

   * Choose a random integer $a < N$.

   * Compute $\gcd(a, N)$ using Euclid's algorithm. If $\gcd(a, N) > 1$, we already found a factor! Otherwise, proceed.

2. **Quantum Superposition:**

   * Initialize two quantum registers: a counting register in $\vert{}0\rangle^{\otimes t}$ and a target register in $\vert{}1\rangle$.

   * Apply Hadamard gates ($H^{\otimes t}$) to create an equal superposition of all $x$ states: $\frac{1}{\sqrt{2^t}} \sum_{x=0}^{2^t-1} \vert{}x\rangle \vert{}1\rangle$.

3. **Modular Exponentiation:**

   * Apply controlled-$U$ gates to compute $f(x) = a^x \bmod N$ into the second register:
     

     $$
     \frac{1}{\sqrt{2^t}} \sum_{x=0}^{2^t-1} \vert{}x\rangle \vert{}a^x \bmod N\rangle
     $$

4. **Inverse Quantum Fourier Transform (**$\text{QFT}^\dagger$**):**

   * Measure (or discard) the second register, collapsing the first register into a periodic superposition separated by period $r$.

   * Apply $\text{QFT}^\dagger$ to the first register to convert the period $r$ into peaks at multiples of $\frac{2^t}{r}$.

5. **Measurement & Period Extraction:**

   * Measure the first register and apply the **Continued Fractions Algorithm** to extract the denominator $r$.

6. **Classical Post-processing:**

   * Check if $r$ is **even** and $a^{r/2} \not\equiv -1 \pmod N$. (If not, repeat from Step 1 with a new $a$).

   * Compute the prime factors:
     

     $$
     p = \gcd(a^{r/2} - 1, N), \quad q = \gcd(a^{r/2} + 1, N)
     $$

## ⚖️ 6. Classical Factorization vs. Quantum Factorization

| Feature | Classical Factorization (GNFS) | Quantum Factorization (Shor's Algorithm) | 
| ----- | ----- | ----- | 
| **Best Known Algorithm** | General Number Field Sieve (GNFS) | Shor's Algorithm (QPE + $\text{QFT}^\dagger$) | 
| **Time Complexity** | Sub-exponential: $O\left(\exp\left(c (\ln N)^{1/3} (\ln \ln N)^{2/3}\right)\right)$ | Polynomial: $O\left((\log N)^3\right)$ | 
| **2048-bit RSA Key** | Billions of years on classical supercomputers | Hours or minutes on a fault-tolerant quantum computer | 
| **Core Mechanism** | Sieving smooth numbers & linear algebra | Quantum superposition, interference, & phase estimation | 

## 🔢 7. Worked Example: Factoring $N = 15$

Let's walk through factoring $N = 15$ ($15 = 3 \times 5$):

1. **Choose** $a$**:** Pick $a = 7$ (since $\gcd(7, 15) = 1$).

2. **Evaluate** $f(x) = 7^x \bmod 15$**:**

   * $x = 0 \implies 7^0 \bmod 15 = 1$

   * $x = 1 \implies 7^1 \bmod 15 = 7$

   * $x = 2 \implies 7^2 \bmod 15 = 49 \bmod 15 = 4$

   * $x = 3 \implies 7^3 \bmod 15 = 343 \bmod 15 = 13$

   * $x = 4 \implies 7^4 \bmod 15 = 2401 \bmod 15 = 1$

3. **Identify Period (**$r$**):** The sequence $[1, 7, 4, 13, 1, \dots]$ repeats every **4 steps**, so $r = 4$.

4. **Verify Conditions:**

   * Is $r$ even? Yes ($r = 4 \implies r/2 = 2$).

   * Is $a^{r/2} \not\equiv -1 \pmod{15}$? $7^2 = 49 \equiv 4 \not\equiv 14 \pmod{15}$ (Valid!).

5. **Compute Factors:**
   

   $$
   \gcd(7^2 - 1, 15) = \gcd(48, 15) = \mathbf{3}
   $$

   $$
   \gcd(7^2 + 1, 15) = \gcd(50, 15) = \mathbf{5}
   $$

6. **Result:** $15 = 3 \times 5$ 🎉

## 🌐 8. Applications & Impact on Modern Cryptography

* **Vulnerability of Public-Key Cryptography:**

  * **RSA:** Relies directly on the hardness of factoring large semi-primes $N = p \times q$. Shor's algorithm renders RSA insecure once scalable quantum hardware arrives.

  * **Diffie-Hellman & Elliptic Curve Cryptography (ECC):** Rely on the Discrete Logarithm Problem (DLP), which Shor's algorithm also solves in polynomial time via generalized period finding.

* **Transition to Post-Quantum Cryptography (PQC):**

  * Organizations like NIST are actively standardizing quantum-resistant algorithms based on hard mathematical problems (such as **Lattice-based**, **Hash-based**, and **Code-based** cryptography) that remain secure against Shor's algorithm.

* **Broader Algorithmic Applications:**

  * Beyond integer factoring, the underlying **Hidden Subgroup Problem (HSP)** and **Period/Order-Finding** techniques power quantum solutions for finding exponential orders, solving discrete logarithms, and simulating periodic physical systems.

*📌 **Internship Log:** Day 9 — Quantum Computing | Shor's Algorithm & Quantum Factorization*