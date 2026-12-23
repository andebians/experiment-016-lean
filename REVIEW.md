# Claim and Review Record — Experiment 016 (Version 1)

Prepared in accordance with the claim-review protocol in `science-verification/RESEARCH.md`.

## 1. Claim inventory

### Claim 1 — Flag-complex characterisation (`Theorem 1`, `\label{thm:flag}`)
- **Literal hypotheses:** $G, H$ finite groups; $\pi(G) = \{p_1, \dots, p_m\}$; $\mathcal{C}_{p_i}(G)$ poset of cyclic $p_i$-subgroups ordered by inclusion; $\Gamma(G)$ $m$-partite elementwise commutation graph on $\bigsqcup_i (\mathcal{C}_{p_i}(G) \setminus \{\{1\}\})$.
- **Literal conclusion:** (a) Unique commuting primary decomposition $x = x_1 \cdots x_m$ gives a surjection onto the flag complex $\Delta(\Gamma(G))$ with fibre sizes $\prod_{C \in K} \varphi(|C|)$. (b) $G \sim_2 H$ iff $\pi(G) = \pi(H)$ and there exist poset isomorphisms $\alpha_i : \mathcal{C}_{p_i}(G) \xrightarrow{\sim} \mathcal{C}_{p_i}(H)$ preserving $E(\Gamma)$.
- **Proof location:** Written proof in Section 2 (`Lemma 2.1`, `Lemma 2.2`, `Proof of Theorem 1`).
- **Executed checks:** Constructive tree decoding and one-prime-at-a-time surgery executed in `checks/verify_1_sperner.py`; flag-complex element count identity checked across $\mathbb{F}_5^3 \rtimes S_3$, $\mathbb{F}_7^3 \rtimes A_4$, and $\mathbb{F}_{11}^3 \rtimes A_5$ in `checks/verify_3_star_and_controls.py`.
- **Positive example:** $S_5$ (order $120$, exponent $60$, non-abelian Sylow-$2$ subgroup $D_8$ of height $2$).
- **Failing (negative) example:** $D_{30}$ vs. $C_5 \times S_3$ (order $30$, non-isomorphic primary commutation graphs).

### Claim 2 — Universal Sperner compression (`Theorem 2`, `\label{thm:sperner}`)
- **Literal hypotheses:** $k \ge 1$; distinct primes $p_1 < \dots < p_m$ with $m \le \binom{k}{\lfloor k/2 \rfloor}$; $S_0 = \{t_1, \dots, t_k\}$ built from $m$ distinct subsets $A_i \subseteq \{1, \dots, k\}$ of cardinality $r = \lceil k/2 \rceil$ ($S_0 = \{p_1\}$ for $k=1, m=1$); arbitrary finite groups $G, H$ with $\pi(G), \pi(H) \subseteq \{p_1, \dots, p_m\}$; witness bijection $f : G \to H$ for $S_0$.
- **Literal conclusion:** $G \sim_2 H$ (and hence $G \sim_5^{(k)} H \implies G \sim_2 H$ on all finite groups with at most $\binom{k}{\lfloor k/2 \rfloor}$ prime divisors).
- **Proof location:** Written proof in Section 3 (`Lemma 3.1` + 4-step proof). Combinatorial isolation and unit-shift exponent identity specified in `SpernerPowers/Sharpness.lean` (`exists_mem_notMem_of_card_eq`) and `SpernerPowers/Proofs.lean` (`pow_unit_shift_eq`, uncompiled in sandbox).
- **Executed checks:** `checks/verify_1_sperner.py` + mutants `M01`, `M02`, `M03`, `M04` in `tools/mutate_checks.py`.
- **Positive example:** $5$-prime non-abelian group $D_{10} \times (\mathbb{F}_7 \rtimes C_3) \times C_{11}$ (order $2,310$) reconstructed from $k = 4 < 5$ exponents $S_0 = \{30, 154, 21, 55\}$; $D_{18} \times C_5$ (order $90$, odd prime-square height $h = 2$); $S_5$ from scrambled $\{6, 10, 15\}$-witness that fails $P_2$.
- **Failing example:** Mutant `M03` (dropping exponent $h$ in $\tau(x) = x^{w^h}$ fails on $D_{18} \times C_5$ at elements of order $9$); mutant `M01` ($r = k$ fails isolation).

### Claim 3 — Star-commutation two-power reconstruction (`Theorem 3`, `\label{thm:star}`)
- **Literal hypotheses:** $m \ge 2$ distinct primes $p_1 < \dots < p_{m-1}$ and $p_m$; $E = p_1 \cdots p_m$; primitive roots $g_i \bmod p_i$ ($g_i = 1$ if $p_i = 2$); $s, t > 0$ with $v_{p_m}(s) = 1$, $s \equiv g_i \pmod{p_i}$ ($i < m$), $p_1 \cdots p_{m-1} \mid t$, $t \equiv g_m \pmod{p_m}$; finite groups $G, H$ of exponent dividing $E$ with equal element-order counts and no element of order $p_i p_j$ ($1 \le i < j \le m-1$); witness $f : G \to H$ for $\{s, t\}$.
- **Literal conclusion:** $G \sim_2 H$.
- **Proof location:** Written proof in Section 4.
- **Executed checks:** `checks/verify_3_star_and_controls.py` + mutants `M09`, `M10`, `M11`, `M12` in `tools/mutate_checks.py`.
- **Positive example:** Non-solvable $4$-prime icosahedral semidirect product $\mathbb{F}_{11}^3 \rtimes A_5$ (order $79,860$, exponent $660$, CRT pair $\{77, 90\}$).
- **Failing example:** Mutant `M09` (replacing primitive root $g_i$ by $1$ collapses spoke separation and cyclic subgroup orbits); conformal pair of order $5,832$ (Section 6) showing conformal equivalence alone does not imply $\sim_5^{(1)}$.

### Claim 4 — Sperner duality and flag-complex sharpness (`Theorem 4`, `\label{thm:duality}`)
- **Literal hypotheses:** $k \ge 1$, $m \ge 2$ distinct primes $p_1 < \dots < p_m$; directed implication monoids $\mathcal{M}_{a \to b} = \{t \in \mathbb{Z} : p_a \mid t \implies p_b \mid t\}$.
- **Literal conclusion:** (a) Every $k$-subset $S \subseteq \mathbb{Z}$ lies in some $\mathcal{M}_{a \to b}$ ($a \neq b$) iff $m > \binom{k}{\lfloor k/2 \rfloor}$ ($3$ cyclic monoids suffice at $k=2, m=3$). (b) For every $k \ge 1$ and $m > \binom{k}{\lfloor k/2 \rfloor}$ ($m \ge 3$), explicit finite triangle-free $m$-partite flag complexes $\Gamma_X, \Gamma_Y$ satisfy $X(\Gamma_X) \sim_{\mathcal{M}_{a \to b}} X(\Gamma_Y)$ for all $a \neq b$ (hence $X(\Gamma_X) \sim_5^{(k)} X(\Gamma_Y)$) while $X(\Gamma_X) \not\sim_2 X(\Gamma_Y)$.
- **Proof location:** Written proof in Section 5 (`Lemma 5.1` + bipartite parity-deck proof). Part (a) sufficiency and 3-cyclic lemma specified in `SpernerPowers/Proofs.lean` (`sperner_implication_covering`, `three_cyclic_implication_covering`).
- **Executed checks:** `checks/verify_2_flag_complex.py` + mutants `M05`, `M06`, `M07`, `M08` in `tools/mutate_checks.py`.
- **Positive example:** $85$-element holonomy pair at $E = 30$; parity-deck pairs at $(k,m,E) = (2,3,30)$ ($|X| = 1,121$) and $(3,4,210)$ ($|X| = 32,001$).
- **Failing example:** At $m = \binom{k}{\lfloor k/2 \rfloor}$, middle-layer schedule $S_0$ escapes all $\mathcal{M}_{a \to b}$ (`M05`); dropping $\mathcal{M}_{3 \to 1}$ leaves $81$ pairs uncovered mod $30$ (`M06`).

## 2. Outstanding open question

- **Finite-group realisation above Sperner's threshold for $k \ge 2$:** Does there exist a pair of genuine finite groups $G, H$ (necessarily with $\omega(G) \ge 3$ by Theorem 2, and avoiding single-block abelian-kernel Maschke coupling as shown in Section 6) satisfying $G \sim_5^{(2)} H$ and $G \not\sim_2 H$?
