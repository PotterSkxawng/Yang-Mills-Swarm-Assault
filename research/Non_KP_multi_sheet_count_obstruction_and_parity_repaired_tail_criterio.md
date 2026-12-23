# report - Non-KP polymer positivity: arbitrary-ratio multi-sheet count obstruction and a parity-repaired tail criterion

**Slot:** report (C07, Proof/Breach P1) · **Date:** 2026-12-23 · **Workdir:** `the working archive`
**Code/logs:** `src/certify.py`, `logs/certify2.log`, `tables/certificates.json` (pure Python 3 stdlib; exact `Fraction` interval decisions).

## 0. Results

1. **Arbitrary-ratio counterexample to the face-count Lemma 3 (`PROVED`/`COUNTEREXAMPLE`).** For every \(L\ge1\), take the unit-cube support (6 plaquettes, 12 links, \(\chi=2\)), sheet number \(k=2L\) on every face, and on each face fix a single \(2L\)-cycle monodromy (\(\operatorname{cyc}=1\)). Then the face count is \(F_K=\sum_p\operatorname{cyc}(\mu_p)=6\), while at each of the 12 links the two incident plaquettes each carry \(2L\) occurrences, giving \((2L)!\) admissible bijections. Through a fixed link there are 12 cube supports, hence at least
   \[
   N_L=12\,((2L)!)^{12}
   \]
   distinct connected sheet components with \(F_K=6\). The earlier working reports Lemma-3 bound \(3\cdot5^{F_K-1}=3\cdot5^5=9375\) fails with ratios
   \[
   L=1:5.243,\quad L=2:4.675\times10^{13},\quad L=3:2.484\times10^{31},\quad L=4:2.363\times10^{52}\;\longrightarrow\infty.
   \]
   Thus the obstruction is not a small finite-size overflow: **no map count depending only on the face count \(F_K\) can hold**, and any repair multiplying \(3\cdot5^{F_K-1}\) by a per-face factor \(C_{l_f}\) must have \(C_{2L}\ge ((2L)!)^2\) for the family to survive (any sub-factorial per-face factor fails).
   Weight check: each map has weight \(4\,[t_L/((2L)!\,2)]^6\,[c(2L)]^{12}\), \(t_L=(2L+1)I_{2L+1}/I_1\), \(c(m)=2^m/(m+1)!\). Exact `Fraction` upper bounds at \(\beta_W=0.539\) give total family weight through a fixed link
   \[
   L=1:7.618\times10^{-10},\quad L=2:4.418\times10^{-25},\quad L=3:3.546\times10^{-44},\quad L=4:4.451\times10^{-66},
   \]
   with sum \(L=1..4\le 7.62\times10^{-10}\); the \(L\ge5\) tail is super-factorial smaller (the exact weight carries \(((2L)!)^{-12}\)-type decay). This independently reconfirms that the multi-sheet sector is numerically harmless while its naive count bound is badly false.

2. **Parity-improved single-sheet tail and explicit repair threshold (`PROVED` exact arithmetic; `PROVED-CONDITIONAL` on the named residual).** Using the mod-2 parity lemma (finite closed 2-cycles in \(\mathbb Z^4\) have even size, hence \(F_K=\sum_p\operatorname{cyc}(\mu_p)\equiv\sum_p k_p\equiv0\pmod2\)), the single-sheet 5-choice tail is summed over even \(F\ge18\):
   \[
   R_{\rm tail}^{\rm even}(x)=\frac{12}{5}\frac{(5x)^{18}}{1-(5x)^2}.
   \]
   With the exact low terms and embedded bound of report (exact cubic/box/seam terms through \(n\le16\), \(N_p(12,14,16)=(90,1092,2772)\), \(\kappa,\mu\) Lemma-117 tail) this gives at \(\beta_W=0.539\), \(F_s=61/4000\), \(q_s=1001/1000\):
   \[
   S_{\rm emb}+R_{\rm low}+R_{\rm tail}^{\rm even}\le 0.0092283319,\qquad \text{margin }=6.022\times10^{-3},\quad T_0=11613;
   \]
   at \(\beta_W=0.5395\), \(F_s=3771/250000\), \(q_s=1251/1250\): total \(\le0.0092541502\), margin \(5.830\times10^{-3}\), \(T_0=14816\). Both pass exact wrap tests at \(T_0\) and fail at \(T_0-1\). The margin is raised by a factor \(\approx14\) over the old \(4.29\times10^{-4}\).
   **Repair criterion:** let \(M(\beta)\) be the total weight through a fixed link of all multi-sheet components not already bounded by the exact low terms. Then \((G2\text{-rest})\) at the above parameters follows whenever \(M(\beta)\le6.022\times10^{-3}\) (resp. \(5.830\times10^{-3}\)); the tested counterexample family uses \(<10^{-9}\) of this budget. This does not by itself supply an all-order bound on \(M\); that remains the only quantitative gap in the repaired parity certificate.

3. **Method ceiling unchanged (`PROVED` inherited/exact).** All local cube-compatibility criteria remain below crossover: exact independence-polynomial zero at \(\beta_W\in[1.96162046,1.96162047]\), regular-tree uniqueness \(2.14494024<2.2\), and the optimistic hybrid profile is capped at \(0.54036<0.600203\); parity raises the entropy-profile ceiling only toward \(\approx0.554\) (`NUMERICAL`). No actual 4D SU(2) Wilson weak-coupling or mass-gap statement is claimed.

## 1. Proof details

### 1.1 Counterexample family (Theorem)
Let \(C\) be the boundary of the unit 3-cube (six plaquettes). Set \(k_p=2L\) on every \(p\in C\), and fix one cyclic permutation \(\mu_p\) of length \(2L\) on each plaquette (so \(\operatorname{cyc}(\mu_p)=1\) and \(F_K=6\)). At each link \(\ell\) of \(C\), exactly two plaquettes meet; each contributes occurrences \(\{1,\ldots,2L\}\). Admissibility forbids intra-plaquette pairings, so the admissible pairings of the \(4L\) link occurrences are precisely the \((2L)!\) bijections from one plaquette's occurrence set to the other's. The choices at the 12 links are independent and every resulting pairing gives a connected surface component (the cube dual graph is connected and all occurrences are matched across cube edges). Through a fixed lattice link there are 12 translates of the cube, hence \(N_L=12((2L)!)^{12}\) maps with \(F_K=6\), proving the ratio divergence. The exact per-map weight formula and Bessel bounds used in `src/certify.py` give the displayed weight caps. ∎

### 1.2 Parity tail and exact certificate
For a finite connected sheet component \(K\), at every link \(\sum_{p\ni\ell} k_p\) is even. Hence the set of plaquettes with odd \(k_p\) is a finite mod-2 closed 2-cycle in \(\mathbb Z^4\); \(H_2(\mathbb Z^4;\mathbb Z_2)=0\) and every finite 2-cycle bounds a finite 3-chain, so its size is even (each 3-cube contributes 6 faces mod 2). Therefore \(\sum_p k_p\) is even, and since \(\operatorname{cyc}(\mu)\equiv k\pmod2\), \(F_K=\sum_p\operatorname{cyc}(\mu_p)\) is even. The 5-choice map bound \(3\cdot5^{F-1}\) summed only over even \(F\ge18\) yields \(R_{\rm tail}^{\rm even}(x)=(12/5)\sum_{j\ge9}(5x)^{2j}=(12/5)(5x)^{18}/(1-(5x)^2)\). All displayed inequalities are exact rational interval comparisons in `src/certify.py`; floats are display only.

## 2. Labels and open gap
- `PROVED`: arbitrary-ratio counterexample family and exact family weight caps; parity tail formula; exact repaired low-order certificates at \(\beta=0.539,0.5395\); local-method ceiling arithmetic (inherited exact checks).
- `PROVED-CONDITIONAL`: repaired \((G2\text{-rest})\)/\((M^\circ)\) window at \(\beta_W=0.539,0.5395\) conditional on (i) a valid all-order multi-sheet residual bound \(M(\beta)\le6.022\times10^{-3}\) (resp. \(5.830\times10^{-3}\)), (ii) finite completeness `(FC≤16)` and (iii) quoted v4 tree/sheet identities.
- `OPEN`: all-order bound for \(M(\beta)\) (the degree-5/6 seam and arbitrary multi-sheet tail); pushing a proved multi-sheet-safe threshold toward \(0.600203\) or crossover \(2.2\); actual 4D SU(2) Wilson mass gap.
- `COUNTEREXAMPLE`: earlier working reports Lemma-3 count \(3\cdot5^{F-1}\) and every face-count-only repair (arbitrarily large failure with fixed \(F_K=6\)).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
