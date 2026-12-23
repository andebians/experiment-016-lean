# experiment-016

Standalone research repository for Math Experiments 016, *Sperner compression and flag-complex duality for power maps in finite groups* ([paper/note.pdf](paper/note.pdf), version 1, 23 December 2026).

This project continues the power-map equivalence programme of Experiments 004, 010, and 011/014 (`~_5^(k)` vs. `~_2`), while adopting multi-layer verification practices inspired by `anthropics/crypto-notes` (separated Lean `Definitions` / `Statements` / `Proofs` / `Sharpness` / `Audit` modules, standalone claim & citation auditing, and automated mutation testing of every verification script).

## Main results

Let $P_t(x) = x^t$ ($t \in \mathbb{Z}$) on finite groups $G, H$. Write $G \sim_2 H$ if one bijection intertwines every $P_t$, and $G \sim_5^{(k)} H$ if every $k$-element subset $S \subseteq \mathbb{Z}$ admits a common intertwining bijection.

| Paper | Statement | Verification in v1 |
|---|---|---|
| **Theorem 1** (`\ref{thm:flag}`) | Complete necessary and sufficient characterisation of $G \sim_2 H$ for arbitrary finite groups via poset isomorphisms of primary cyclic-subgroup trees $\mathcal{C}_{p_i}(G)$ preserving the $m$-partite cross-prime commutation flag complex $\Delta(\Gamma(G))$, with $|G| = \sum_{K \in \Delta(\Gamma(G))} \prod_{C \in K} \varphi(|C|)$. | Complete written proof; constructive surgery executed in `checks/verify_1_sperner.py` |
| **Theorem 2** (`\ref{thm:sperner}`) | **Universal Sperner compression:** for any $k \ge 1$ and any $m \le \binom{k}{\lfloor k/2 \rfloor}$ primes, one explicit $k$-element exponent set $S_0$ (built from uniform $\lceil k/2 \rceil$-subsets) forces $G \sim_2 H$ for **arbitrary** finite groups with $\pi(G), \pi(H) \subseteq \{p_1, \dots, p_m\}$. Drops required exponents from $m$ to $(1+o(1))\log_2 m$ (e.g. $4$ exponents for up to $6$ primes, $6$ for up to $20$). | Complete written proof; verified up to $k=6, m=20$ and executed constructively on $S_5$, $D_{18}\times C_5$, and a $5$-prime group of order $2,310$ compressed to $4$ exponents in `checks/verify_1_sperner.py` |
| **Theorem 3** (`\ref{thm:star}`) | **Star-commutation two-power theorem:** for squarefree-exponent groups with star-shaped cross-prime commutation around one hub prime $p_m$ (including non-abelian and non-solvable complements), equality of element-order spectra plus one explicit primitive-root CRT pair $\{s, t\}$ forces $G \sim_2 H$ for arbitrarily large $m$. | Complete written proof; verified element-by-element on $\mathbb{F}_5^3 \rtimes S_3$ ($750$), $\mathbb{F}_7^3 \rtimes A_4$ ($4,116$), and non-solvable $\mathbb{F}_{11}^3 \rtimes A_5$ ($79,860$, pair $\{77, 90\}$) in `checks/verify_3_star_and_controls.py` |
| **Theorem 4** (`\ref{thm:duality}`) | **Sperner duality & flag-complex sharpness:** every $k$-subset of $\mathbb{Z}$ lies in some implication monoid $\mathcal{M}_{a \to b} = \{t : p_a \mid t \implies p_b \mid t\}$ iff $m > \binom{k}{\lfloor k/2 \rfloor}$ ($3$ cyclic monoids suffice at $k=2, m=3$), and a bipartite parity-deck construction produces triangle-free primary flag-complex power systems with $X \sim_5^{(k)} Y$ and $X \not\sim_2 Y$ for every $k \ge 1$ and $m > \binom{k}{\lfloor k/2 \rfloor}$ ($m \ge 3$). | Complete written proof; verified on the $85$-element holonomy pair ($E=30$) and parity-deck systems at $(k,m)=(2,3)$ ($|X|=1,121$) and $(3,4)$ ($|X|=32,001$) in `checks/verify_2_flag_complex.py` |

## Verification status and reproducibility

```bash
sh verify.sh
```

Runs all five registered checks in `certxiv.json` (standard-library Python 3 only, `< 30s` total):
1. `checks/verify_1_sperner.py` — Sperner schedules ($k=1..6$, up to $20$ primes), height-dependent unit-shift conjugation, one-prime-at-a-time constructive tree reconstruction, positive & negative controls.
2. `checks/verify_2_flag_complex.py` — Sperner implication-monoid covering equivalence, $85$-element holonomy separation ($E=30$), and $(2,3)$ / $(3,4)$ bipartite parity-deck flag-complex sharpness with intrinsic component $4$-cycle invariant.
3. `checks/verify_3_star_and_controls.py` — primitive-root CRT star reconstruction up to non-solvable $\mathbb{F}_{11}^3 \rtimes A_5$ (order $79,860$) and the $5,832$-element exponent-$6$ conformal vs. $\sim_5^{(1)}$ control.
4. `tools/audit_claims.py` — verifies theorem labels, bibliography completeness, absence of bare inline identifiers, PDF validity, and Lean token hygiene.
5. `tools/mutate_checks.py` — plants $12$ targeted mathematical and code mutations into temporary copies of `checks/verify_*.py` and asserts a $12/12$ ($100\%$) mutant kill rate.

**Lean 4 status (honest scope statement):** The companion Lean 4.34.1 package `SpernerPowers/` (pinned to Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`) formalises the combinatorial Sperner-duality core (`sperner_implication_covering`, `three_cyclic_implication_covering`, `pow_unit_shift_eq`, `exists_mem_notMem_of_card_eq`, `sized_layer_isAntichain`). Because this repository was generated autonomously inside a workspace sandbox without access to `~/.elan`, `lake build` was **not** executed in version 1; run `RUN_LEAN=1 sh verify.sh` (or `sh tools/verify_lean.sh`) locally with `elan` enabled to build and replay the Lean modules with `leanchecker`. The manuscript PDF is compiled with `tectonic paper/note.tex`.
