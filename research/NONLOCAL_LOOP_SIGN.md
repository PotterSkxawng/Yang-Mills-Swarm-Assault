# report REPORT: Opening 25 - Nonlocal spin-network/loop gas and global sign

**Slot:** report (B3 Breach-Constructive/Adversarial) · **Date:** 2026-12-23
**Inputs:** `report/README.md`, `report.md`, `NEXTGEN_SWARM_W37.md`, `the working archive`, `the working archive` (corrected orientation-aware evaluator `sn_v3.py`, data `supports_2_4_k10.json`), `the working archive`. `code/sn_v3.py`, `seamlib.py`, `direct_contract.py`, `cone.py`, `link_check.py` are copied verbatim from report for reproducibility (pure stdlib; attribution).
**Reproduce:** `cd [redacted]/yang-mills && python3 the working archive` → `ALL report CHECKS PASSED (16.2 s)`, captured in `logs/checks.log`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Finite-torus/abstract statements are separated from actual 4D SU(2) Wilson claims throughout. No breakthrough claim is made.

---

## 0. Verdict at a glance

1. **`PROVED` (orientation conventions resolved).** In the corrected contraction convention, every link slot is a row/column index of a link matrix; same-sign pairs carry the antisymmetric $J=\varepsilon$ on row and column indices, opposite-sign pairs carry crossed Kronecker deltas. A closed loop with signed $J$-exponent $q$ evaluates to $\operatorname{tr}(J^q)=2(-1)^{q/2}$ for $q$ even and $0$ for $q$ odd. Traversing a $J$ edge backwards contributes $-1$ to $q$; the loop weight is invariant under reversing loop orientation because $q\mapsto -q$ leaves $q\bmod 4$ unchanged for even $q$ (`tr(J^q)` $=2,0,-2,0,2,0,-2,0$ for $q=0..7$). `sn_v3` agrees exactly with an independent $2\times2$-matrix cycle contraction (`direct_contract.py`) on all tested weight-8/10 supports with degree-4 links, and reproduces every report audit number. The legacy pairing-loop defect (counting undirected $J$-edges) is an orientation bookkeeping error only; the exact loop weight is unambiguous and orientation-independent per loop.
2. **`PROVED` (spin-channel selection rule; new).** Write $F(\{n_p\})=\int\prod_p\chi_{n_p}(U_p)$ (labels $n_p=2j_p\in\mathbb Z_{\ge0}$ on plaquettes). At any link $\ell$ of degree $d_\ell$ (number of incident plaquette copies) with incident labels $n_1,\dots,n_{d_\ell}$, Peter-Weyl orthogonality gives
   $$F(\{n_p\})=0\quad\text{unless}\quad \bigotimes_{i=1}^{d_\ell} V_{n_i/2}\ \text{contains the trivial representation for every }\ell.$$
   Consequences: (a) parity rule $\sum_{p\ni\ell} n_p\equiv0\pmod 2$ at every link; (b) at a degree-2 link $n_p=n_q$; (c) **on any connected support whose every link has degree 2, only uniform labels $n_p\equiv n$ can contribute** (so changing one plaquette's spin from fundamental $n=1$ to $n=2$ or $n=3$ gives exactly $0$). Verified with `sn_v3` on all 952 supports of weights 4,6,8: **14,784 single-plaquette mixed evaluations, all exactly zero** (`tables/mixed_spin_light8_summary.csv`, `logs/mixed_light8.log`). This resolves the naive "mixed-spin channel" expectation on degree-2 supports: channels do not mix there at all.
3. **`PROVED` (deterministic loop formula on degree-2 supports; new).** For any closed support with every link of degree 2, each link has a unique perfect matching (weight $1/2$), the node graph is a disjoint union of cycles, and with $E=|\text{links}|$,
   $$F(\{1\})=2^{-E}\prod_{C}\operatorname{tr}(J^{q_C})\in\{\pm\}2^{\#\text{cycles}-E}\qquad(\text{0 if any }q_C\text{ odd}).$$
   Verified with **0 mismatches on all 1432 degree-2 supports of weight $\le10$ on $2^4$** against `sn_v3` (`logs/loop_analyze.log`, `logs/checks.log` §F). On these 1432 supports: **no zero loop occurs**, 986 supports contain at least one negative loop ($\operatorname{tr}=-2$), but **the number of negative loops is always even** (patterns in `tables/loop_patterns_2_4.csv`; total 3344 negative loops). Hence every degree-2 fundamental amplitude is strictly positive; the global sign is a product of loop signs and cancels in pairs. General proof of the even-parity lemma beyond the checked $2^4$ list is `OPEN`.
4. **`PROVED` (exact weight-4/6/8/10 amplitude census; extends report).** All 4888 connected closed supports of weight $\le10$ on $2^4$ were re-evaluated with `sn_v3`; **0 negative**. The exact amplitude spectrum is a pure power-of-two law (`tables/amplitude_histogram_2_4.csv`):
   - weight 4: $1/16$ (24 supports); weight 6: $1/16$ (64);
   - weight 8: $1/256$ (768), $1/128$ (96);
   - weight 9: $0$ (576 odd-degree);
   - weight 10: $0$ (1248), $1/256$ (1152), $1/1024$ (768), $1/4096$ (192).
   Exact seam/mixed calibrations: weight-8 plane-union seam fundamental $=1/128$ (96 supports; degree profile $(2^{12},4^2)$); one spin-1 on that seam $=0$; $2\times2$ plane fundamental $=1/16$, all-spin-1 $=1/81$; unit 3-cube boundary (6 plaquettes, support `[0,1,3,12,25,51]`) fundamental $=1/16$, all-spin-1 $=1/81$; explicit parity-allowed weight-4 spin-1 flip on the weight-8 seam gives $1/648$ (matches report $F(1,2)$).
5. **`COUNTEREXAMPLE` (abstract class only) and orientation audit confirmed.** Re-evaluating the 238 abstract $F=2$ seam supports (report check D) with the corrected contraction gives 12 negatives: $8\times(-1/2)$ and $4\times(-1/3)$, 16 zeros, 153 differences from the legacy evaluator, with legacy 0 negatives. Example `((0,4),(1,6),(2,3,5,7))`: corrected $-1/2$, legacy $+1/2$. The exact negative values are genuine SU(2) recoupling/6j rationals: $6j(0,\tfrac12,\tfrac12;0,\tfrac12,\tfrac12)=-\tfrac12$ and $6j(0,1,1;1,1,1)=-\tfrac13$ (exact Racah check, `logs/sixj_scan.log`). These abstract supports are **not lattice-realizable**; they do not give an actual lattice negative activity.
6. **`NUMERICAL` global sign test: no lattice counterexample found; `OPEN`.** Beyond report's exhaustive $\le10$ census and 3590 random $2^4$ cycles, this slot evaluated **>11,000** additional closed connected supports on larger tori and higher weights with `sn_v3`: 10,066 supports on $3^4$ (weights 9-32, seed 7), 996 on $4^4$ (weights 10-36, seed 3), all strictly positive, 0 negative (`logs/search_3_3.log`, `logs/search_4_4.log`, `tables/search_summary.csv`). No actual lattice support with $I_\beta(A)<0$ (or negative fundamental amplitude) was found. Whether $I_\beta(A)\ge0$ holds for every lattice-realizable support remains **`OPEN`**; positivity of the link tensor alone still does not imply a positive loop gas without the signed loop-closure bookkeeping (report §2, reproduced).
7. **No actual 4D SU(2) Wilson mass-gap/gauge theorem is claimed.** Everything above is exact finite-torus algebra, abstract spin-network combinatorics, or finite searches. Actual 4D SU(2) Wilson global positivity and mass gap remain `OPEN`.

---

## 1. Orientation conventions and loop closure (`logs/checks.log` §A-B)

- Link/seam tensor: reproduced report's exact identity over all 256 index tuples
  $$T=\tfrac16(P_{12}+P_{13}+P_{14}),$$
  with all pairing weights $1/6>0$; and $P_{12}\notin\operatorname{span}(P_{13},P_{14})$, so a loop gas restricted to pure $\delta$ pairings (positive loop weight $+2$ independent of parity) cannot represent $T$. The sign obstruction is the signed closure $2(-1)^{q/2}$, not a negative local pairing coefficient.
- $J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}$, $J^2=-I$, $\operatorname{tr}(J^{2k})=2(-1)^k$. Backwards traversal of a stored $J$-edge contributes $-1$; reversing a loop maps $q\mapsto -q$ and preserves $\operatorname{tr}(J^q)$ for even $q$.
- `sn_v3` vs independent direct matrix contraction: exact equality on 8 weight-8/10 supports with degree-4 links, on the weight-14 test support (both $1/2048$; legacy $43/55296$), and on the abstract $F=2$ negatives.
- `seamlib.amp_fundamental` (legacy) reproduces the report defect: single plaquette $m=4$ gives $86/27$ vs true $2$; $m=6$ gives $145/9$ vs true $5$; 238 $F=2$ supports have 0 vs 12 negatives.

## 2. Exact spin-channel / selection-rule details

The character expansion used by `amp_spin_labels` is $\chi_{n} = U_n(\chi_{1/2}/2)$ in the variable $m$ (number of fundamental copies): e.g. $\chi_2=\chi_1^2-1$, $\chi_3=\chi_1^3-2\chi_1$. At a link with $d$ incident slots, the Haar integral over that link selects SU(2)-invariant tensors in $\bigotimes_{i=1}^d V_{n_i/2}$. In particular:
- parity: $\sum n_i$ even at each link;
- $d=2$: $n_1=n_2$ (orthogonality of characters $D^{n_1}\otimes D^{n_2}$), hence uniform spin on connected all-degree-2 supports;
- for parity-allowed spin flips on supports with degree-4 links, the flip set must satisfy $\#(S\cap\operatorname{star}(\ell))\equiv0\pmod2$ for every link $\ell$. Linear algebra over $\mathbb F_2$ on weight-8/10 degree-4 supports gives kernel dimensions 1-2: weight-8 supports `(2^12,4^2)` have a 4-plaquette flip giving $1/648$ (verified example); weight-10 `(2^18,4^1)` have only weight-4/6 flips or the full support. Single-plaquette flips vanish as checked.

## 3. Global sign and loop tables

- `tables/amplitude_histogram_2_4.csv`: exact weight 4/6/8/9/10 fundamental amplitude spectrum.
- `tables/loop_patterns_2_4.csv`: distribution of `(#positive loops,#negative loops)` over the 1432 degree-2 supports; negative-loop count is always even, no trace-0 loops.
- `tables/search_summary.csv`: exhaustive and random search totals; 0 negatives in all runs.
- `tables/mixed_spin_light8_summary.csv`: 14,784 single-plaquette mixed-spin zeros.

## 4. Files

- `REPORT.md` - this report.
- `code/checks.py` - master exact checks (§A-G), `logs/checks.log` (**16.2 s**, all PASS).
- `code/sn_v3.py`, `seamlib.py`, `direct_contract.py`, `cone.py`, `link_check.py` - report evaluator copies (attribution).
- `code/loop_analyze.py` - deterministic degree-2 loop formula + trace patterns (`logs/loop_analyze.log`).
- `code/mixed_light.py`, `mixed_light8.py`, `probe_speed.py`, `probe2.py`, `probe_cube.py`, `probe_kernel.py`, `probe_w10.py`, `kernel_scan.py`, `kernel_dim.py`, `kernel_dump.py` - mixed-spin/parity probes.
- `code/search_large.py` - random closed-support search on $3^4$/$4^4$ (`logs/search_3_3.log`, `logs/search_4_4.log`).
- `code/sixj_scan.py` - exact Racah 6j scan (`logs/sixj_scan.log`).
- `code/bench.py` - report census reproduction (`logs/bench.log`, 3.05 s).
- `tables/*.csv`, `data/` (copied support list not needed; reads report data read-only).

## 5. Open / Blockers

- General proof that the number of negative loops in a degree-2 closed cubical surface is even (verified on all 1432 $2^4$ supports $\le10$; `OPEN` beyond).
- Existence of an actual lattice-realizable support with negative fundamental amplitude or $I_\beta(A)<0$; not found in exhaustive $\le10$ or >11k larger-torus searches; `OPEN`.
- Actual 4D SU(2) Wilson mass gap/construction: `OPEN`; no claim here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
