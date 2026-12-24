# Full-time twisted-ratio identifiability and neutral-spectator blindness in flux-sector thermodynamics

## Integrator card

- **Exact claims / labels.**
  1. **Full-time flux-gap identifiability theorem (`PROVED`, finite-volume reflection-positive trace-class transfer algebra).** For a finite-volume centre-graded transfer operator `R = ⊕_{e in Z_2^3} R_e` with simple Perron eigenvalue `1` in the trivial-centre sector, the complete infinite twisted-ratio table `{r_k(T) : k != 0, T >= 1}` determines every flux-sector ground gap and its bottom multiplicity by exact limits:
     `E_{e,0} = lim_{T->inf} -(1/T) log(p_e(T)/p_0(T))`, `m_e = lim_{T->inf} (p_e(T)/p_0(T)) exp(T E_{e,0})` (with `E_{e,0}=+inf` detected by `p_e(T)=0` for all `T`). Hence all flux-sector gaps and their complete ordering are functions of the infinite twisted-ratio table alone.
  2. **Neutral-spectator tensor invariance theorem (`PROVED`, same finite-volume class).** Tensoring `R` with any positive trace-class spectator block `S` carrying the trivial centre character and simple top eigenvalue `1`, `R -> R ⊗ S`, leaves every twisted ratio `r_k(T)` unchanged for all `k` and all `T`, while multiplying every sector trace and the total trace by `B(T) = Tr(S^T) = 1 + sum_{l>=2} a_l^T` with `a_l in [0,1)`. Every Hausdorff moment sequence of this form (atom `1` of weight `1`) is realized by a diagonal spectator. Flux gaps and multiplicities are unchanged; `X_T = log Z(T)` shifts by `log B(T)`; neutral excited eigenvalues and the neutral gap are not identifiable at all.
  3. **Sharp lower bound and unbounded upper ambiguity (`PROVED`; `COUNTEREXAMPLE` in the reflection-positive centre-graded block class).** From twisted ratios alone, `X_T >= -log p_0(T)` where `p_0(T) = (1/8)(1 + sum_{k!=0} r_k(T))`; the bound is sharp and is attained at every `T` by rank-one neutral sector (`Z_0(T)=1`). There is no upper bound on `X_T` at any fixed `T` without a neutral-rank cap: rank-`d` spectators with `B(T) = 1 + (d-1) 2^{-T}` keep the entire infinite twist table fixed and drive `X_T -> +infinity`; a rank-`d` cap confines the increase to `log d`. Every value above the sharp lower bound at a fixed `T` is realized by a finite-rank spectator.
  4. **Exact rational neutral-blind family (`PROVED` rational arithmetic; `COUNTEREXAMPLE` class).** The block family `R_0 = diag(1,a)`, `R_{e_*} = diag(r, r a)`, `R_e = 0` for `e not in {0,e_*}`, with `r=1/2` and rational `a in [0,1)`, has all seven twisted ratios strictly positive at all `T >= 1`, strict zero-flux dominance `p_0(T) > p_e(T)`, identical all-time twist table `r_k(T) = (1-r^T)/(1+r^T)` for `k.e_*=1` and `r_k(T)=1` for `k.e_*=0` (hence independent of `a`), fixed flux gap `-log r = log 2`, neutral gap `-log a` ranging over `(0,infinity)`, and total spectral gap `min(log 2, -log a)` ranging over `(0, log 2]` and tending to `0` as `a -> 1` with no change in any twist at any `T`.
  5. **Sharpened missing input for total gap/`X_T` (`OPEN` actual Wilson).** All-time twisted ratios determine flux-sector gaps but cannot determine `X_T` from above or any positive lower bound on the total spectral gap; any continuum/mass-gap route using twisted data must supply an independent neutral-sector input (a bound `z_T` at finite `T`, a finite neutral-rank/spectral cap, or a direct dynamical neutral-gap bound) beyond all-time all-twist ratios.
- **Scope.** All exact theorems are finite-volume reflection-positive centre-graded transfer algebra (trace-class/compact blocks, simple Perron eigenvalue `1` in the trivial-centre sector, commuting centre twists). Witnesses are exact rational reflection-positive block operators, not actual 4D SU(2) Wilson transfer matrices. **No actual 4D SU(2) Wilson principal-box values `z_N`, `r_{k,N}`, `E_{e,0}`, sector-resolved convergence, total mass gap, or continuum statement is claimed; all remain `OPEN`.**
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `L = log(1/delta) = 9.010852311502157...`; `L+log2 = 9.7039994921...`; `L+log3 = 10.1094646002...`; `r_min = (1-delta)/(1+delta) = 0.999755874275555...`; `r_1c = 0.999918624758518...`; `r_23 = 0.999902349710222...`; `r_13 = 0.999877937137777...`; `r_all = 0.999860499586031...`; `30c = 15/4096 < 2/137`; witness `r = 1/2`, flux gap `log 2 = 0.6931471805599453...`, neutral parameter `a in [0,1)` with gap `-log a`.
- **Files.** `REPORT.md`, `spectral_identifiability_checks.py`, `spectral_identifiability_checks.log`.
- **One-line public summary.** The full infinite twisted-ratio table determines every flux-sector gap exactly yet is completely blind to a trivial-centre spectator factor: twisted ratios alone give the sharp lower bound `X_T >= -log p_0(T)`, no upper bound on `X_T`, and no positive lower bound on the total spectral gap.
- **Opening exploited -> result -> ledger change.** Prior-wave sector Hausdorff-moment theorem and finite-time gap sandwich (sector traces are moment sequences of positive spectra), prior-wave neutral-spectral collapse (neutral sector enters twisted ratios only via `z` at fixed flux ratios), and the Walsh dictionary; exploited with a new full-time spectral-identifiability and spectator-tensor attack -> Theorems 1-2, sharp lower bound/no-upper-bound theorem, exact rational family, and sharpened missing-input statement -> moves ledger item **C04-L4** (twisted-ratio constraints with neutral spectral input; sharp witnesses) and contributes to **C04-L1** (what twisted data determine), **C04-L2** (sector gaps and total gap), and **C04-L8** (exact missing dynamical input named); actual-Wilson leaves stay `OPEN`.

---

## 0. Verdict at a glance

1. **What all-time twisted ratios do determine (`PROVED`).** The entire table `{r_k(T): k in Z_2^3 \ {0}, T >= 1}` is equivalent, via exact Walsh inversion, to all sector probabilities `p_e(T)` at all times. Since the trivial-centre trace satisfies `Z_0(T) -> 1` and each nonzero flux-sector trace is a finite sum of positive exponentials with top eigenvalue `< 1`, the ratios `p_e(T)/p_0(T) = Z_e(T)/Z_0(T)` recover every flux-sector ground gap `E_{e,0}` and bottom multiplicity `m_e` as exact `T -> infinity` limits (Theorem 1). No neutral spectral input is needed for flux-sector gaps and their ordering.
2. **What all-time twisted ratios do not determine (`PROVED` + `COUNTEREXAMPLE`).** Tensoring with any trivial-centre spectator transfer block `S` with simple Perron eigenvalue `1` leaves every `r_k(T)` for all `k,T` exactly invariant while multiplying all traces by `B(T)=Tr(S^T)`. This makes the neutral excited spectrum, the neutral gap, the total spectral gap below the flux gap, and any finite-time upper bound on `X_T` or `z_T` completely invisible to all twisted data (Theorem 2). In particular, all-time all-twist data cannot support any route that needs an upper bound `X_T <= c` or a positive total spectral gap from twists alone.
3. **Sharp remaining information from twists alone.** The only finite-time bound on `X_T` from twisted ratios alone is the lower bound `X_T >= -log p_0(T)` (from `Z_0(T) >= 1`), sharp and attained by rank-one neutral blocks. At any fixed `T`, every value above the lower bound is realized by a finite-rank spectator with identical infinite twist table, and with unbounded rank the value is unbounded above. A finite neutral-rank cap `d` limits the upward shift to at most `log d`.
4. **Exact rational witness (`PROVED`, reflection-positive block class).** The family `R_0 = diag(1,a)`, `R_{e_*} = diag(1/2, a/2)`, other blocks zero, has strictly positive twists, strict zero-flux dominance at every `T >= 1`, all seven twists identical for every `a in [0,1)` and every `T >= 1`, fixed flux gap `log 2`, but neutral gap `-log a` ranging over `(0,infinity)` and total spectral gap ranging over `(0, log 2]` and reaching arbitrarily small positive values. Thus identical complete twisted-ratio tables can hide an arbitrarily small total gap.
5. **Actual 4D SU(2) Wilson status (`OPEN`).** The theorems are finite-volume algebra in the abstract reflection-positive centre-graded class. Actual Wilson values `z_N(s), r_{k,N}(s), E_{e,0}(s)`, the total principal-box gap, and `(P_sec)` remain `OPEN`; the exact missing dynamical input is restated in §5.

---

## 1. Setting and inherited identities

Let `K = Z_2^3 = {0,1,...,7}` with bitwise inner product `e.k = sum_j e_j k_j mod 2` and characters `chi_e(k) = (-1)^(e.k)`. Let `R` be the normalized finite-volume reflection-positive transfer operator on a centre-graded Hilbert space `H = ⊕_{e in K} H_e`, with:

- `R` self-adjoint, positive, trace-class, spectrum in `[0,1]`;
- `R` commuting with the commuting centre-twist unitaries `C_k = sum_e chi_e(k) Pi_e`, where `Pi_e` are the joint orthogonal projections onto `H_e`; hence `R = ⊕_e R_e` with `R_e = R Pi_e = Pi_e R Pi_e >= 0`;
- `R` has simple Perron eigenvalue `1`, lying in `H_0` (vacuum); no eigenvalue `1` occurs in `H_e` for `e != 0` (finite-volume lattice gauge setting inherited from prior-wave sector-moment results).

For integer Euclidean time `T >= 1`, define finite-volume sector traces, total trace, sector probabilities, twisted ratios, and neutral excess trace:
\[
Z_e(T) = \operatorname{Tr}_{H_e}(R_e^T) = \sum_j \mu_{e,j}^T \ge 0,\qquad
Z(T) = \sum_{e\in K} Z_e(T),\qquad
X_T = \log Z(T),
\tag{1.1}
\]
\[
p_e(T) = \frac{Z_e(T)}{Z(T)},\qquad
r_k(T) = \frac{\operatorname{Tr}(C_k R^T)}{Z(T)} = \sum_{e\in K}\chi_e(k) p_e(T)\quad (k\in K),\qquad
z_T = Z_0(T) - 1 \ge 0.
\tag{1.2}
\]
Here `mu_{e,j} in [0,1]` are the eigenvalues of `R_e` with multiplicities (summable by trace class), and `r_0(T)=1`. Since `Pi_e` and `R` commute, `Tr(C_k R^T)=sum_e chi_e(k) Z_e(T)`.

The inherited Walsh dictionary is exact:
\[
p_e(T) = \frac18\sum_{k\in K}\chi_e(k) r_k(T),\qquad
p_0(T) = \frac18\sum_{k\in K} r_k(T) = \frac18\Bigl(1+\sum_{k\ne0} r_k(T)\Bigr).
\tag{1.3}
\]
Also, by the prior-wave sector Hausdorff-moment theorem, each sequence `T -> Z_e(T)` is a Hausdorff moment sequence (`Z_e(T)=sum_j mu_{e,j}^T`), and `Z_0(T)=1+z_T` with `z_T = sum_{j>=2} mu_{0,j}^T -> 0` as `T -> infinity`; `1` is the simple Perron eigenvalue and all other neutral eigenvalues lie in `[0, mu_{0,2}]` for some `mu_{0,2} in [0,1)`. We use only these inherited spectral facts and the Walsh dictionary; no actual-Wilson values are assumed.

**Finite-rank specialization.** If `H_e` are finite-dimensional (e.g. truncations with `d_e = dim H_e`), the sums are finite and the same statements hold verbatim. The trace-class statements are the unconditional finite-volume ones; the finite-rank statements are specializations.

---

## 2. Theorem 1: full-time flux-gap identifiability

**Theorem 1 (`PROVED`).** In the setting of §1, let `{r_k(T) : k in K \ {0}, T >= 1}` be the full infinite twisted-ratio table.

1. *(Reconstruction of all sector probabilities.)* For every `e in K` and `T >= 1`, `p_e(T)` is given exactly by (1.3), hence is determined by the twist table at all times.
2. *(Flux-sector gaps and multiplicities.)* Fix `e != 0`. If `R_e = 0`, then `p_e(T)=0` for all `T >= 1` and we set `E_{e,0}=+infinity` (detected by the twist table). If `R_e != 0`, let `mu_e in (0,1)` be its largest eigenvalue, with finite multiplicity `m_e >= 1`. Then
   \[
   \rho_e(T) := \frac{p_e(T)}{p_0(T)} = \frac{Z_e(T)}{Z_0(T)}
   = m_e \bigl(1+o(1)\bigr)\,\mu_e^T \quad (T\to\infty),
   \tag{2.1}
   \]
   and therefore
   \[
   \boxed{\ E_{e,0} := -\log\mu_e = \lim_{T\to\infty} -\frac1T\log\rho_e(T)\ }
   = \lim_{T\to\infty} -\frac1T\log\frac{p_e(T)}{p_0(T)},
   \tag{2.2}
   \]
   \[
   \boxed{\ m_e = \lim_{T\to\infty} \rho_e(T)\,e^{T E_{e,0}}\ }
   = \lim_{T\to\infty} \frac{p_e(T)}{p_0(T)}\,\exp\bigl(T E_{e,0}\bigr).
   \tag{2.3}
   \]
   Every limit is taken along integers `T -> infinity` and depends only on the infinite twist table via (1.3).
3. *(Ordering and spectral edge.)* Consequently, for `e,e' != 0`, `E_{e,0} < E_{e',0}` iff `lim -(1/T)log(p_e/p_0) < lim -(1/T)log(p_{e'}/p_0)`; equal gaps are detected, and `m_e` gives the bottom multiplicity. All flux-sector ground gaps, bottom multiplicities, and their ordering are functions of the full infinite twist table alone, with no neutral input.
4. *(No finite-time gap bound claimed here.)* The formulas are asymptotic in `T`; at finite `T` the table alone does not supply an upper bound on `X_T`, and §3 shows the neutral spectral/gap data are not identifiable at all. (The finite-time trace-class sandwich of the prior-wave moment report uses `Z_e(T)` or `X_T`; it does not bound `E_{e,0}` from `r_k(T)` alone.)

**Proof.**

(1) Immediate from (1.3).

(2) If `R_e=0` then `Z_e(T)=0` for all `T`, so `p_e(T)=0`. Otherwise `R_e` is a nonzero positive trace-class operator. Its spectrum consists of eigenvalues `mu_{e,1} >= mu_{e,2} >= ... > 0` (each with finite multiplicity, summable, accumulating only at `0`). Since `1` is a simple eigenvalue of `R` lying in `H_0`, `R_e` cannot have eigenvalue `1` for `e != 0`; by compactness and positivity, the top eigenvalue `mu_e := mu_{e,1}` satisfies `0 < mu_e < 1` and has finite multiplicity `m_e >= 1`. Write the eigenvalues with multiplicity as `mu_e` repeated `m_e` times, and the remaining eigenvalues as `nu_j <= mu_{e,2} < mu_e`. Trace class gives `sum_j nu_j < infinity`, hence for `T >= 1`,
\[
0 \le Z_e(T) - m_e\mu_e^T = \sum_j \nu_j^T
\le \mu_{e,2}^{T-1}\sum_j \nu_j = O\bigl(\mu_{e,2}^{T-1}\bigr).
\]
Dividing by `m_e mu_e^T` yields `Z_e(T) = m_e mu_e^T (1 + O((mu_{e,2}/mu_e)^{T-1})) = m_e mu_e^T(1+o(1))`.

For the neutral sector, the spectrum is `{1}` (simple) plus excited eigenvalues `mu_{0,j} <= mu_{0,2} < 1` with `sum mu_{0,j} < infinity`. The same estimate gives
\[
z_T = \sum_{j\ge2}\mu_{0,j}^T \le \mu_{0,2}^{T-1}\sum_{j\ge2}\mu_{0,j} \longrightarrow 0,
\]
so `Z_0(T)=1+z_T = 1+o(1)`. Since `Z_e(T)=O(mu_e^T)` and `mu_e<1`, `Z_e(T)->0`, whereas `Z_0(T)->1`. Therefore
\[
\rho_e(T)=\frac{Z_e(T)}{Z_0(T)} = Z_e(T)(1+o(1))
= m_e\mu_e^T(1+o(1)),
\]
which is (2.1). Taking `-(1/T)log` gives `-log mu_e + O((log m_e)/T) + o(1/T) -> -log mu_e = E_{e,0}`, proving (2.2). Multiplying by `e^{T E_{e,0}} = mu_e^{-T}` gives `rho_e(T) mu_e^{-T} = m_e(1+o(1)) -> m_e`, proving (2.3). All quantities `rho_e(T)` are determined by `{r_k(T)}` at time `T` through (1.3), so the limit depends only on the infinite table. Part (3) is immediate from (2.2)-(2.3). `square`

**Remarks.**
- The exact limit formula (2.2) is a positive identifiability result for the flux sector: it shows that the entire infinite twist table (not merely finite-time snapshots) pins down every flux-sector gap and bottom multiplicity, including the flux-gap ordering.
- For a sector with `R_e != 0` but all eigenvalues zero (impossible for a nonzero positive trace-class operator, since then spectrum `{0}` and `R_e=0`), the case is already covered.
- The rate of the limit is governed by the spectral gap inside the flux sector (`mu_{e,2}/mu_e`), not by the neutral spectrum; however no uniform-in-block rate is asserted and finite-time data alone cannot use the limit operationally.

---

## 3. Theorem 2: neutral-spectator tensor invariance and blindness

**Theorem 2 (`PROVED`).** Let `S` be a positive trace-class self-adjoint operator on a finite-volume spectator Hilbert space `H_s` with spectrum in `[0,1]`, simple top eigenvalue `1`, and trivial centre action (`C_k` acts as identity on `H_s`). Put `R' = R ⊗ S` on `H ⊗ H_s` and `C_k' = C_k ⊗ I`. Then:

1. *(Sectorwise trace factorization.)* For every `e in K` and `T >= 1`,
   \[
   Z'_e(T) = Z_e(T)\,B(T),\qquad
   Z'(T) = Z(T)\,B(T),\qquad
   B(T) := \operatorname{Tr}(S^T) = 1 + \sum_{l\ge2} a_l^T,
   \tag{3.1}
   \]
   where `1 = a_1 > a_2 >= a_3 >= ... >= 0` are the eigenvalues of `S` (with multiplicity), `sum_l a_l < infinity`. In particular `B(T) >= 1`, `B(T) -> 1` as `T -> infinity`, and `B` is a Hausdorff moment sequence with atom `1` of weight `1`.
2. *(Invariance of all twisted ratios.)* For every `k in K` and every `T >= 1`,
   \[
   p'_e(T) = p_e(T)\quad\forall e,\qquad
   r'_k(T) = r_k(T)\quad\forall k,T.
   \tag{3.2}
   \]
   Thus `R` and `R'` have identical complete infinite twisted-ratio tables.
3. *(What changes and what does not.)* The eigenvalues of `R'_e = R_e ⊗ S` are all products `mu_{e,i} a_l`; the top eigenvalue of `R'_e` is `mu_e * 1 = mu_e` with the same multiplicity `m_e`. Hence every flux-sector ground gap `E'_{e,0}=E_{e,0}` and bottom multiplicity is unchanged for `e != 0` (including the case `R_e=0`). The neutral excited spectrum of `R'_0` is the multiset `{a_l : l >= 2} ∪ {mu_{0,i} a_l : i >= 2, l >= 1}` (together with `1` simple); all eigenvalues remain in `[0,1)`, top eigenvalue `1` remains simple, and `R'` is again a finite-volume reflection-positive centre-graded transfer operator. The total log-trace shifts exactly:
   \[
   X'_T = X_T + \log B(T),\qquad z'_T = Z'_0(T)-1 = B(T)Z_0(T)-1.
   \tag{3.3}
   \]
4. *(Realization of every neutral Hausdorff factor.)* Conversely, for any sequence `B(T)=1+sum_{l>=2} a_l^T` with `a_l in [0,1)` and `sum_{l>=2} a_l < infinity`, the diagonal operator `S = diag(1, a_2, a_3, ...)` on a trivial-centre spectator space satisfies the hypotheses and realizes `B(T)=Tr(S^T)`. If `S` has an excited top eigenvalue `a_2 in (0,1)` (i.e. `a_2 > 0`), the neutral first-excited gap of `R'` is
   \[
   E'_{0,1} = \min\bigl(E_{0,1},\; -\log a_2\bigr)
   \tag{3.4}
   \]
   (with `E_{0,1}=+infinity` if the neutral sector has no excited states), and the total spectral gap above the vacuum of `R'` is
   \[
   \Delta(R') := \min_{e\ne 0} E'_{e,0} \wedge E'_{0,1}
   = \min\Bigl(\min_{e\ne 0} E_{e,0},\; E_{0,1},\; -\log a_2\Bigr).
   \tag{3.5}
   \]

**Proof.** (1) Since `R' = R ⊗ S = sum_e (R_e ⊗ S)` and `Pi'_e = Pi_e ⊗ I`, `Z'_e(T)=Tr((R_e⊗S)^T)=Tr(R_e^T)Tr(S^T)=Z_e(T)B(T)`. The eigenvalue expansion of trace-class `S` gives `B(T)=sum_l a_l^T`; top eigenvalue `1` simple gives weight `1`. Since all `a_l <= 1`, `B(T) >= 1`, and `B(T)-1 = sum_{l>=2} a_l^T -> 0` as in the proof of Theorem 1. (For `T=0`, `B(0)=dim H_s`; all formulas use `T>=1`.)

(2) Divide (3.1) by total trace: `p'_e(T)=Z_e(T)B(T)/(Z(T)B(T))=p_e(T)`; then `r'_k(T)=sum_e chi_e(k)p'_e(T)=r_k(T)`.

(3) Spectrum of a tensor product of positive compact operators is the set of pairwise products with product multiplicities; labels described. The top eigenvalue `1` of `R'` is `1*1` with multiplicity `1*1=1` and lies in `H_0⊗H_s`, which carries trivial centre character. All other products are `<1`. `X'_T=log(Z(T)B(T))=X_T+log B(T)`. `z'_T=Z'_0(T)-1=(1+z_T)B(T)-1`.

(4) Diagonal `S` has trace-class spectrum `{1,a_2,...}` with summable `a_l` and simple top `1`; eigenvalues of `R'_0` are products as in (3); the largest eigenvalue `<1` among neutral excited states is the maximum of `a_2` and `mu_{0,i}a_l` (all `mu_{0,i}<1`, `a_l<1`); since `mu_{0,i} a_l <= a_l <= a_2` and `mu_{0,i}<1` gives `mu_{0,i}a_l < a_2` when `a_l=a_2`? Careful: `mu_{0,i} a_2 < a_2` because `mu_{0,i}<1`; and `a_l<=a_2`; so the maximum neutral excited eigenvalue in `R'_0` is `max(a_2, mu_{0,2} a_1? a_1=1 -> mu_{0,2})`; wait neutral excited eigenvalues include `mu_{0,i} * a_1 = mu_{0,i}` too (from vacuum? Actually `R_0` has eigenvalues `1, mu_{0,2},...`; `S` has `1,a_2,...`; products include `1*a_2=a_2`, `mu_{0,i}*1=mu_{0,i}`, `mu_{0,i} a_l`). So the top neutral excited eigenvalue is `max(a_2, mu_{0,2})`. Then `E'_{0,1} = -log max(a_2, mu_{0,2}) = min(-log a_2, -log mu_{0,2}) = min(-log a_2, E_{0,1})`. Correct formula (3.4) should use `a_2 = top excited eigenvalue of S` and `E_{0,1}=-log mu_{0,2}`; yes our written `min(E_{0,1}, -log a_2)` is correct. In (3.5), total gap is min(min flux gaps, neutral gap), fine. Also note if `S` has no excited state (`H_s` one-dimensional, `B=1`), `E'_{0,1}=E_{0,1}` and no change. `square`

### 3.1 Sharp lower bound on `X_T` from twists alone

**Corollary 3.1 (`PROVED`).** For every finite-volume block in the setting of §1 and every `T >= 1`,
\[
\boxed{\ X_T = \log Z(T) \ \ge\ -\log p_0(T)\ }
\qquad\text{with}\qquad
p_0(T)=\frac18\Bigl(1+\sum_{k\ne0} r_k(T)\Bigr).
\tag{3.6}
\]
The bound is sharp: equality holds at time `T` iff `Z_0(T)=1` (neutral sector has no excited trace at time `T`; in the positive trace-class setting, iff `R_0` has rank one with eigenvalue `1`), and equality at every `T` is attained by the rank-one-neutral family in §4 (`a=0`). Consequently, from twisted ratios alone at time `T`, the total trace is bounded below by `1/p_0(T)` and `X_T >= -log p_0(T)`.

**Proof.** `p_0(T)=Z_0(T)/Z(T)` and `Z_0(T)=1+z_T >= 1`, so `Z(T)=Z_0(T)/p_0(T) >= 1/p_0(T)`. Taking logs gives (3.6). Equality `Z_0(T)=1` means `z_T=sum_{j>=2} mu_{0,j}^T=0`; all terms nonnegative, so all neutral excited eigenvalues are `0`; in a positive block of rank one (or with zero excited eigenvalues), `R_0` contributes only the Perron atom `1`. The explicit family has `Z_0(T)=1` at `a=0`. `square`

**Remark 3.2.** The lower bound (3.6) is the *only* finite-time scale information about `X_T` available from twisted ratios alone. The next theorem shows that no upper bound exists without a neutral-rank cap and that every larger value at a fixed time is realized while keeping the whole infinite twist table fixed.

### 3.2 No upper bound on `X_T`; complete neutral-gap blindness

**Theorem 3 (`PROVED`; `COUNTEREXAMPLE` in the reflection-positive centre-graded block class).**

1. *(Unbounded `X_T` at fixed infinite table.)* Fix any admissible block `R` and its infinite twist table. For every integer `d >= 1`, let `S_d` have eigenvalues `1` and `d-1` copies of `1/2` (or any fixed `a in (0,1)`), so `B_d(T)=1+(d-1)2^{-T}`. Then `R ⊗ S_d` has the **same** `r_k(T)` for all `k in K` and all `T >= 1`, while
   \[
   X_T^{(d)} = X_T + \log\bigl(1+(d-1)2^{-T}\bigr) \longrightarrow +\infty
   \quad (d\to\infty)
   \tag{3.7}
   \]
   for every fixed integer `T >= 1`. Hence no upper bound on `X_T` (at any fixed `T`) follows from the complete infinite twisted-ratio table without a neutral-rank cap.
2. *(Rank cap gives exact width `log d`.)* If the neutral sector (or the spectator factor) is restricted to at most `d` eigenvalues counted with multiplicity and top eigenvalue `1`, then `B(T)=Tr(S^T) <= d` for `T >= 1`, so the total trace satisfies `Z(T) <= d Z_base(T)` and `X_T <= X_T^{base} + log d`; the bound is attained by `S_d` above at `T` where all eigenvalues equal? At `T=1` `B_d(1)=(d+1)/2 <= d`; to attain `log d` exactly take spectator `S` with eigenvalues `1,1,...`? Top eigen 1 must be simple, so eigenvalues `1` simple plus `d-1` values `<1`; supremum `B(1) -> d` as `a ->1`, so `log d` is the exact supremum of the shift under a rank cap `d` (attained only in the limit). State as bound with sharp supremum.
3. *(All values above the lower bound at a fixed `T_0` are realized by finite-rank spectators.)* Fix `R` with its infinite table and a fixed integer `T_0 >= 1`. For every real `M > 0`, there exists a finite-rank spectator `S` with simple top eigenvalue `1` such that `R ⊗ S` has the same infinite twist table and `X_{T_0}' = X_{T_0} + M`. For the explicit rank-one-neutral table of §4 (`a=0`, so `Z_0(T)=1` and `X_{T_0}^{base}=-log p_0(T_0)` attains (3.6)), taking `S=1` for `M=0` and finite-rank spectators for `M>0` realizes exactly the interval `[-log p_0(T_0), infinity)` of compatible `X_{T_0}`. For a general table, `X_{T_0} >= -log p_0(T_0)` always holds and all values above the base value `X_{T_0}^{base}` are realized by spectators; whether the lower endpoint `-log p_0(T_0)` is attained depends on whether a rank-one-neutral lift of the same table exists.
4. *(Neutral spectrum and total gap unidentifiable.)* Let `R` be any admissible block with nonzero flux sectors and `min_{e!=0}E_{e,0} < infinity`. Tensoring with `S` as in Theorem 2 changes the neutral excited spectrum to `{a_l: l>=2} ∪ {mu_{0,i} a_l}` and changes `E_{0,1}` to `min(E_{0,1}, -log a_2)` while keeping all twists identical at all times. Hence:
   - the neutral gap `E_{0,1}` can be changed arbitrarily in `(0, infinity)` without changing any twisted ratio at any time;
   - the total spectral gap `Delta(R') = min(min_{e!=0}E_{e,0}, E'_{0,1})` ranges over `(0, min_{e!=0}E_{e,0}]` while all twists stay identical (if the flux spectrum is nontrivial; if all `R_e=0` for `e!=0`, total gap can be any positive value), and in particular no positive lower bound on `Delta(R)` follows from the complete infinite twisted-ratio table.
5. *(Flux gaps remain identifiable.)* The flux-sector gaps `E_{e,0}` and their multiplicities are unchanged by every spectator tensor and are determined by the same infinite table via Theorem 1. Thus the identifiability dichotomy is exact: **all flux-sector gap data are identifiable; the trivial-centre spectator/neutral-gap/total-gap/scale data are not.** `square`

**Proof.** (1) Combine Theorem 2(1)-(3) with `S_d`; `B_d(T)=1+(d-1)2^{-T}` is diagonal with `d-1` copies of `1/2`, trace-class and spectrum in `[0,1]`, top eigenvalue `1` simple. `B_d(T)->infinity` as `d->infinity` for fixed `T`; hence (3.7).

(2) For `T>=1` and eigenvalues `a_l in [0,1]` with `a_1=1`, `B(T)=sum_{l=1}^d a_l^T <= d`; `X_T'=X_T + log B(T) <= X_T+log d`. For sharpness of the supremum, `S_d` has eigenvalues `1` and `d-1` copies of `a<1`, `B(1)=1+(d-1)a -> d` as `a->1^-`; thus any bound smaller than `log d` fails for `a` close enough to `1`.

(3) Let a desired shift be `M=log q`, `q>1`. Choose an integer `d >= 2` with `q < d` (e.g. `d=floor(q)+2`). Set
\[
a := \left(\frac{q-1}{d-1}\right)^{1/T_0} \in (0,1),
\]
and let `S` be diagonal with eigenvalues `1` and `d-1` copies of `a`. Then `B(T_0)=1+(d-1)a^{T_0}=q`, so `X_{T_0}'=X_{T_0}+log q = X_{T_0}+M`; the infinite twist table is unchanged by Theorem 2(2). For `M=0` take the rank-one trivial spectator `S=1`. For the rank-one-neutral table of §4 (`a=0`), `X_{T_0}= -log p_0(T_0)` is the sharp lower bound (3.6), so every value in `[-log p_0(T_0), infinity)` is realized. For a general table with base neutral trace positive, the same construction realizes every value strictly above the base value `X_{T_0}`; the lower endpoint `-log p_0(T_0)` is attained iff a rank-one-neutral lift with the same twist table exists, and in all cases (3.6) holds and the compatible set is unbounded above. `square`
(4) From (3.4)/(3.5) with diagonal `S` having `a_2` arbitrary in `(0,1)`; `min_flux` fixed by Theorem 1; as `a_2 -> 1^-`, total gap `->0^+`; as `a_2 -> 0^+`, neutral gap `->infinity`, total gap `-> min_flux`; by continuity every value in `(0,min_flux]` occurs. If no flux blocks, `min_flux=+infinity` and same formula gives all positive total gaps. `square`

**Remark 3.3 (physical reading).** The spectator factor is a trivial-centre positive transfer block (for example a decoupled neutral "flavour" sector or any positive scalar-sector excitation factor). In the untruncated finite-volume gauge Hilbert space, the neutral sector has infinite rank, so `d` is not bounded and the `X_T` ambiguity is genuinely unbounded above at every fixed `T`. A finite-rank truncation with neutral rank at most `d` gives the exact uncertainty `log d` in `X_T`; this is the natural place where a rank/spectral-profile cap enters.

---

## 4. Exact rational witness family and tables

### 4.1 The two-parameter block family

Fix `e_* = 1 in Z_2^3` and rational `r in (0,1)` (display `r=1/2`) and rational `a in [0,1)`. Define the centre-graded block operator `R^{(a)}` on `H = ⊕_e H_e` with `dim H_0 = dim H_{e_*} = 2` (for `a=0` the second eigenvalue is zero), `H_e = 0` for `e not in {0,e_*}`, and diagonal blocks
\[
R_0 = \begin{pmatrix}1&0\\0&a\end{pmatrix},\qquad
R_{e_*} = \begin{pmatrix}r&0\\0&r a\end{pmatrix},\qquad
R_e = 0\quad(e\notin\{0,e_*\}).
\tag{4.1}
\]
The centre twists `C_k` act as `chi_e(k)` on each `H_e`; `R^{(a)}` is self-adjoint, positive semidefinite, spectrum in `[0,1]`, with simple Perron eigenvalue `1` in `H_0`. The eigenvalues are `{1,a}` in the neutral sector and `{r,ra}` in sector `e_*` (at `a=0`, eigenvalues `{1}` and `{r}` effectively). For `T >= 1`:
\[
Z_0(T) = 1+a^T,\qquad
Z_{e_*}(T) = r^T(1+a^T),\qquad
Z_e(T)=0\ (e\notin\{0,e_*\}),\qquad
Z(T)=(1+r^T)(1+a^T).
\tag{4.2}
\]
Therefore
\[
p_0(T) = \frac{1}{1+r^T},\qquad
p_{e_*}(T) = \frac{r^T}{1+r^T},\qquad
p_e(T)=0\quad(e\notin\{0,e_*\}),
\tag{4.3}
\]
which is **independent of `a`** for every `T`. The twists are:
\[
r_k(T) = p_0(T)+\chi_{e_*}(k)p_{e_*}(T)
= \begin{cases}
1, & k\cdot e_* = 0,\\[2mm]
\dfrac{1-r^T}{1+r^T}, & k\cdot e_* = 1.
\end{cases}
\tag{4.4}
\]
Since `0<r<1` and `T>=1`, all seven twists satisfy `r_k(T) > 0` strictly (for `r=1/2,T=1`: `r_k=1/3` on the four-element hyperplane `k.e_*=1`; `r_k=1` on the other three nonzero twists). Also `Z_0(T)=1+a^T > r^T(1+a^T)=Z_{e_*}(T)` because `r^T<1`, so strict zero-flux dominance `p_0(T)>p_{e_*}(T)` and `p_0(T)>p_e(T)` for all `e != 0` and all `T >= 1`.

The flux-sector ground gap is
\[
E_{e_*,0} = -\log r = \log 2 \quad (r=1/2),
\tag{4.5}
\]
with bottom multiplicity `m_{e_*}=1`, independent of `a`; indeed `p_{e_*}(T)/p_0(T)=r^T` exactly, so (2.2)-(2.3) reproduce `E_{e_*,0}=-\log r` and `m_{e_*}=1` at every `T`. The neutral first-excited gap and total spectral gap (with `E_{0,1}=-log a` for `a in (0,1)`, `+infinity` for `a=0`) are
\[
E_{0,1}^{(a)} = -\log a,\qquad
\Delta(R^{(a)}) = \min\bigl(\log 2,\; -\log a\bigr).
\tag{4.6}
\]

| `a` | neutral gap `-log a` | total gap `min(log2,-log a)` | twists for all `T>=1` |
|---:|---:|---:|---|
| `0` | `+infinity` | `0.693147...` (`log 2`) | identical `(1-r^T)/(1+r^T)` or `1` |
| `1/10` | `2.302585...` | `0.693147...` | identical |
| `1/4` | `1.386294...` | `0.693147...` | identical |
| `1/2` | `0.693147...` | `0.693147...` | identical |
| `2/3` | `0.405465...` | `0.405465...` | identical |
| `9/10` | `0.105360...` | `0.105360...` | identical |
| `999/1000` | `0.0010005...` | `0.0010005...` | identical |

Thus the entire infinite twisted-ratio table is identical across all rows, while the neutral gap ranges over `(0,infinity)` and the total spectral gap approaches `0` at `a -> 1^-`. The total trace at `T=1` ranges over `Z(1) = (3/2)(1+a) in [3/2, 3)` (for this rank-`<=2` neutral block), and `X_1 = log((3/2)(1+a))`; higher-rank spectators in §4.2 make `X_T` unbounded.

### 4.2 Unbounded `X_T` at fixed infinite table

Take the base `R^{(0)}` with `r=1/2` (table (4.4), neutral rank one). For `d >= 1`, let `S_d = diag(1, 1/2, ..., 1/2)` with `d-1` copies of `1/2`. Then `B_d(T)=1+(d-1)2^{-T}` and `R^{(0)} ⊗ S_d` has the same twists (4.4) for every `T` and every `k`, while
\[
Z^{(d)}(T)=\bigl(1+2^{-T}\bigr)\bigl(1+(d-1)2^{-T}\bigr),\qquad
X_T^{(d)} = \log(1+2^{-T})+\log\bigl(1+(d-1)2^{-T}\bigr).
\tag{4.7}
\]
At `T=1`: `X_1^{(d)} = log((3/2)(1+(d-1)/2)) = log(3(d+1)/4)`, which equals `log(3/2)` at `d=1`, `log(3)` at `d=3`, `log(33/4)=2.111...` at `d=10`, and grows without bound as `log d`; all rows keep `r_k(1)=1/3` or `1` exactly. At any fixed `T`, `X_T^{(d)} = X_T^{(1)} + log(1+(d-1)2^{-T}) -> infinity`.

Every rational shift `q = B_1 > 1` at `T=1` is realized with a finite-rank spectator: for example `(q,d,a_spec) = (3/2,2,1/2)`, `(2,3,1/2)`, `(3,4,2/3)`, `(5,6,4/5)` satisfy `1+(d-1)a_spec=q`; the corresponding tensor keeps the entire twist table fixed and changes `X_1` from `log(3/2)` to `log((3/2)q)`.

---

## 5. Relation to prior results, consumer consequences, and exact missing input

- **Against prior-wave sector-moment/finite-time results.** The prior moment theorem gives `Z_e(T)` as Hausdorff moments and finite-time lower/upper gap sandwiches using `Z_e(T)` and `X_T`; it does not address the infinite-time identifiability of `E_{e,0}` from `r_k(T)` alone or the neutral-spectator blind factor. Theorem 1 adds the exact asymptotic reconstruction `E_{e,0}=lim -(1/T)log(p_e/p_0)` and `m_e=lim (p_e/p_0)e^{T E_{e,0}}`; Theorem 2 adds the exact invariance `r_k(T) -> r_k(T)` under neutral tensoring and the sharp lower-bound/no-upper-bound structure for `X_T`.
- **Against prior-wave neutral-spectral collapse and partial-twist identifiability.** The single-time neutral collapse says that at fixed `z` (or fixed neutral trace) the twisted ratios depend on the neutral sector only through `z`; partial-twist identifiability classifies linear functionals of a single-time probability vector. Here the data are the *full infinite-time table*: it identifies all flux gaps (a nonlinear spectral-edge limit), yet still cannot see the neutral spectator factor; the two obstructions are complementary (single-time partial twist blindness vs all-time neutral/scale blindness).
- **Consumer consequences.**
  1. Any proposed route from twisted ratios alone to `X_N <= c`, FVC/trace bounds, or a mass gap is obstructed: Theorem 3 shows identical infinite all-time all-twist data can have arbitrarily large `X_T` at any fixed `T` and total spectral gap arbitrarily close to `0`, while all twists remain strictly positive and zero-flux dominance holds. Only the sharp lower bound `X_T >= -log p_0(T)` and the flux-sector gaps are determined by twists alone.
  2. To use all-time twists in a route needing an upper trace bound, one must add an independent neutral-sector input: a finite-time neutral trace bound `z_T <= A` (or `Z_0(T) <= 1+A`), a finite neutral-rank/spectral cap `d` (giving exact width `log d`), a direct neutral-gap bound, or an equivalent second-time/sector-resolved datum. For actual finite-volume Wilson the neutral sector is untruncated (infinite-dimensional), so no uniform rank cap is available without a dynamical/truncation input.
  3. To certify total gap positivity, one needs `min_{e!=0} E_{e,0} > 0` (identifiable from all-time twists via Theorem 1) **and** a separate positive neutral-gap lower bound `E_{0,1}>0`; all-time twists alone cannot bound `E_{0,1}` below (it can be driven to `0` in the class). Flux-gap ordering alone is identifiable, total gap ordering/positivity is not.
- **Exact missing dynamical input for actual 4D SU(2) Wilson.** Actual principal-box values `z_N(s)`, `r_{k,N}(s)`, flux gaps `E_{e,0}(s)`, neutral excited spectrum/eigenvalue/gap, total principal-box mass gap, and sector-resolved convergence `(P_sec)` remain `OPEN`. The neutral spectator theorem shows an additional exact missing input beyond all-time twists: one must supply either (i) a quantitative neutral trace bound `z_T <= A` (or `Z_0(T) <= 1+A`) at the fixed box/time, or (ii) a finite-rank/neutral spectral-profile cap with a uniform-in-cutoff gap bound, plus (iii) `(P_sec)` for continuum transfer; otherwise no upper bound on `X_T` and no positive lower bound on the total gap can follow from twisted-ratio data, however many times or twists are measured.

---

## 6. Reproducibility

`spectral_identifiability_checks.py` is pure Python 3 stdlib (`fractions.Fraction`, `decimal.Decimal`, `math`, `random`), deterministic (seed `20261224`), reads no files, and uses exact rational arithmetic for all algebraic/witness identities and 60-digit `Decimal`/float only for inherited constants and limit-convergence diagnostics. Sections:

- **S0.** Inherited constants `c`, `delta` via 90-term series, `L`, `L+log2`, `L+log3`, `r_min`, `r_1c`, `r_23`, `r_13`, `r_all`, ordering, `30c = 15/4096 < 2/137`, exact ratio `4110/16384`, witness `r=1/2`.
- **S1.** Exact rational family `R^(a)`: sector traces, `p_0`/`p_e` independence of `a`, Walsh inversion for every `k,e,T`, strict positivity of all twists, zero-flux dominance, `p_e/p_0=r^T`, flux-gap and multiplicity reconstruction, log-convexity/absolute-monotonicity checks, identical twists across `a` in `{0,1/10,1/4,1/2,2/3,9/10,999/1000}` for `T=1..8`, neutral-gap change and total-gap collapse to `~0.001` at `a=999/1000`, `X_T` shift `log(1+a^T)`.
- **S2.** Spectator tensor invariance for rank `d in {1,2,3,5,10,100,1000}`: sector traces and total trace multiply by `B_d(T)`, `p_e` and all twists invariant, flux ratio/gap invariant, `X_T` shift, `B_d` log-convexity, `X_1` strictly increasing/unbounded with rank, sharp lower bound `Z_T p0=B_d>=1` and equality at `d=1`, rational lifts realizing `B_1=3/2,2,3,5`, plus random rational sector spectra verifying `Z_T p_0=Z_0>=1` and Walsh inversion.
- **S3.** General rational block spectrum with sectors `0..3`: exact Walsh inversion/probabilities at `T=1..8`, recovery of flux gaps `E_{1,0}<E_{2,0}<E_{3,0}` and multiplicities `m_1=1,m_2=2,m_3=3` from the ratios at `T=36`, ratio identity `p_e/p_0=Z_e/Z_0`.
- **S4.** Tensor product of a general rational block system with a trivial-centre spectator `S=diag(1,3/4,1/3)`: total/sector trace factorization, identical probabilities and twists for all `T=1..8`, preservation of flux gaps, neutral gap decrease from `log 2` to `log(4/3)`.
- **S5.** Corruption/negative tests: perturbed twists producing negative probabilities or wrong sum or `r_0 != 1` are rejected; corrupted `Z_T p_0 < 1` is rejected; valid tables accepted.

Result: `SUMMARY PASS=2502 FAIL=0` and `ALL CHECKS PASSED` (full log in `spectral_identifiability_checks.log`).

---

## 7. Labels and scope summary

- **`PROVED` (finite-volume reflection-positive trace-class centre-graded transfer algebra):** Walsh dictionary (1.2)-(1.3); Theorem 1 full-time flux-gap/multiplicity identifiability (2.1)-(2.3); Theorem 2 spectator tensor factorization and twist invariance (3.1)-(3.4); Corollary 3.1 sharp lower bound `X_T >= -log p_0(T)`; Theorem 3 no upper bound (fixed infinite table, unbounded rank) and rank-`d` width, realization of arbitrary lifts above the lower bound at fixed `T`, and complete neutral-gap/total-gap blindness; exact rational family computations (4.1)-(4.7); inherited constants and all exact check-script identities.
- **`COUNTEREXAMPLE` (reflection-positive centre-graded block class, not actual dynamics):** the exact rational family `R^{(a)}` with identical all-time twists, strictly positive twists, strict zero-flux dominance, fixed flux gap `log 2`, neutral gap `-log a` spanning `(0,infinity)`, total gap approaching `0`; rank-`d` spectator `R^{(0)} ⊗ S_d` with identical infinite twists and `X_T -> infinity` as `d -> infinity` at every fixed `T`. These are finite-dimensional positive transfer block counterexamples, not actual 4D SU(2) Wilson transfer operators.
- **`OPEN` (actual 4D SU(2) Wilson):** principal-box values `z_N(s)`, `r_{k,N}(s)`, `E_{e,0}(s)`, neutral excited spectrum/gap, total principal-box spectral gap/mass gap, sector-resolved convergence `(P_sec)`, and all continuum/constructive readings. No actual-Wilson value or continuum claim is made. The exact missing dynamical inputs are named in §5.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
