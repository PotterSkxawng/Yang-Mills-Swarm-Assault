# earlier report - Summability replaces level-uniformity: exact criterion, counterexample towers, and the budgeted leakage optimizer for intermediate-law SDPI

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (abstract block algebra): **exact summability criterion**. For a dyadic tower of scalar SDPI blocks with fixed margin `alpha_j <= u-m`, `u=u0+m`, `r=u/m`, `beta0_j >= 1`, `kappa_j in [0,1)`, the sharp per-level product satisfies `prod_j G_j < infinity` (`G_j = beta0_j (1 + r*kappa_j/(1-kappa_j))`) **iff** `sum_j [(beta0_j - 1) + kappa_j/(1-kappa_j)] < infinity`. For general Hilbert blocks, the same sum condition plus finiteness of the finite prefix is sufficient.
  2. `COUNTEREXAMPLE` / `PROVED` (strict hierarchy of uniformity hypotheses): (a) **power-law uniformity is strictly stronger than needed**: an explicit rational scalar-block tower with `alpha_j=1`, `beta0_j=1+B/(j+1)^2`, `kappa_j=1/((j+1)^2+1)` violates (M1) and (M2) in every power-law form (`n_j*(beta0_j-1) -> infinity`, `n_j^p*kappa_j -> infinity` for every `p>0`) yet `Gamma <= exp((B+r)(pi^2/6-1))`; at `B=1/2,r=2` this is `Gamma < 5.01534`, giving Cor. 102 rate `> 0.09969` when the coarse rate is `1/2`. (b) **termwise SDPI decay is strictly weaker than needed**: an explicit rational scalar-block tower with `alpha_j=1`, `beta0_j=1`, `kappa_j -> 0` grouped as `1/(ell^2+1)` over `2*ell+1` levels satisfies every single-level SDPI exactly with finite constants, but `sum_j kappa_j = infinity` and every fixed-margin frontier product diverges at least as `exp(2 H_L)` (polynomially in the number of levels); no uniform positive Cor. 102 rate survives.
  3. `PROVED` (exact budgeted optimizer): under **total leakage budget** `sum_j kappa_j <= K` and defect budget `sum_j (beta0_j-1) <= B` (`beta0_j>=1`, `0 <= K < 1`), the exact supremum of the sharp product is `exp(B)*Gamma*(K;r)` with `Gamma*(K;r)=1+rK/(1-K)` for `r<=2`, and `Gamma*(K;r)=max(1+rK/(1-K), exp(rK))` for `r>2`; for `K>=1` the supremum is `infinity`. For `r>2` there is a unique crossing `K_c(r) in (0,1)` with `1+rK/(1-K) = exp(rK)`: below it, spreading leakage over infinitely many levels dominates; above it, concentrating all leakage on one level dominates. Numerical values: `K_c(2.5)=0.491973...`, `K_c(3)=0.716375...`, `K_c(4)=0.898378...`.
  4. `PROVED-CONDITIONAL` (Cor. 102 consumer): replace the level-uniform `(M1)+(M2)+(M4)` package by the strictly weaker summability hypothesis `(S)`: fixed margin `alpha_j <= u-m`, `sum_j [(beta0_j-1) + kappa_j/(1-kappa_j)] < infinity`, plus `(H1)` and the separate diagonal-limit/regularity package. Then `BP(n_k, varpi)` holds uniformly with `varpi = min(varpi0,1/u)/Gamma`, `Gamma = prod_j G_j < infinity`, and the DAG remains acyclic.
  5. `OPEN` (actual 4D SU(2) Wilson): `(M1)-(M4)` for Wilson and its intermediate tower laws, `(H1)` on all tori, diagonal-limit/regularity, existence and mass gap remain open. The towers above are exact abstract scalar-block SDPI models, **not** actual Wilson or Gibbs measures; no toy-to-Wilson leak.
- **Scope:** abstract positive Hilbert/scalar SDPI block towers and conditional Cor. 102 propagation; no actual 4D SU(2) Wilson estimate, mass-gap theorem, or Clay claim.
- **Constants:** exact criterion `G_j = beta0_j*(1 + r*kappa_j/(1-kappa_j))`; convergent tower `B=1/2, r=2`: `Gamma < exp(5/2 * 129/200) = exp(129/80) = 5.0153339...`, rate `>= 0.099694...`; budget comparison at `r=2,K=1/2`: budget value `3` vs per-level exact product `2.7519959...` (ratio `1.0901...`); `K_c(2.5)=0.49197328...`, `K_c(3)=0.71637527...`, `K_c(4)=0.89837799...`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=1231 FAIL=0 TOTAL=1231`).
- **One-line public summary:** The exact uniformity needed for intermediate-law SDPI towers is summable leakage `sum_j[(beta0_j-1)+kappa_j/(1-kappa_j)]<infty`, strictly weaker than level-uniform power laws and strictly stronger than termwise decay; explicit rational counterexample towers prove both separations, and the exact worst-case product under total leakage budget undergoes a concentration-vs-spreading phase transition.
- **Opening exploited -> result -> ledger status change:** earlier report/191/195 sharp fixed-margin closure `C_B* = beta0*(1+r*kappa/(1-kappa))`, exact-product optimizer, and Cor. 102 propagation -> new exact summability characterization + two-sided rational counterexample towers + exact budgeted optimizer -> campaign item on intermediate non-Wilson block laws and uniformity (M4) moves from uncharacterized `OPEN` to `PROVED` abstract characterization with matching `COUNTEREXAMPLE` separators and a strictly weaker `PROVED-CONDITIONAL` Cor. 102 hypothesis; actual-Wilson (M4) remains `OPEN`.

---

## 0. Setup and inherited sharp per-level bound

Use the block notation and sharp closure of the seeds (earlier report Theorems 1-2; earlier report; earlier report; earlier report/388):

- Positive block `T=[[A,C],[C*,D]]` on `H_c + H_v`, `S=A-CD^{-1}C* > 0`, `T_A=diag(0,I)`, `T_B=diag(B_c,0)`.
- `alpha=||T^{-1/2}T_A T^{-1/2}||`, `beta=||B_c^{1/2}S^{-1}B_c^{1/2}||`, `beta0=||A^{-1/2}B_c A^{-1/2}||`, `kappa=||A^{-1/2}C D^{-1}C* A^{-1/2}|| in [0,1)`, `delta^2=||T_A T^{-1}T_B^{1/2}||^2`.
- General-block inequality (`PROVED`, earlier report Thm 1): `delta^2 <= alpha*beta*kappa`; also `beta <= beta0/(1-kappa)`.
- Exact Gram frontier (`PROVED`, earlier report Thm 1): for `u > alpha`, the Gram/Loewner inequality at `C_A=u` holds iff `C_B >= beta + delta^2/(u-alpha)`; the upper bound `beta + delta^2/(u-alpha) <= beta0/(1-kappa)*(1+alpha*kappa/(u-alpha))` is exact on scalar `2x2` blocks.

Fix a common fixed margin `m>0`, `u=u0+m`, `r:=u/m=1+u0/m > 1`, and require at every level `j`:
\[
\alpha_j \le u-m = u_0,\qquad \beta_{0,j}\ge 1,\qquad \kappa_j\in[0,1).
\]
Then `alpha_j/(u-alpha_j) <= u0/m = r-1`, and the sharp per-level closure factor is
\[
G_j \;:=\; \beta_{0,j}\,\frac{1+(r-1)\kappa_j}{1-\kappa_j}
      \;=\; \beta_{0,j}\Bigl(1+\frac{r\kappa_j}{1-\kappa_j}\Bigr).
\tag{0.1}
\]
Every scalar block with `alpha_j = u-m`, `beta0_j`, `kappa_j` attains `C_{B,j}=G_j` exactly (earlier report Thm 3; earlier report §S1). Hence, in the scalar-block class, the two-level data `(beta0_j,kappa_j)` are independent across levels and the product `prod_j G_j` is the exact worst-case tower product for fixed `u`.

The seeds' level-uniform package for intermediate laws (`research/SDPI_GRAM_CLOSE.md` §4) asks for constants `K0,K1` independent of level with `beta0_j <= 1+K0/n_j`, `kappa_j <= K1/n_j` or `K1/n_j^2` (the `(M1)`, `(M2)`, `(M4)` package). Section 1 shows this is sufficient but not the exact condition; Sections 2-3 show it is strictly stronger than needed and that mere termwise decay is strictly weaker.

---

## 1. Theorem 1 - exact summability criterion (`PROVED`)

**Theorem 1 (scalar-block towers).** Let `beta0_j >= 1`, `kappa_j in [0,1)`, `r>1`, and `G_j = beta0_j(1+r*kappa_j/(1-kappa_j))`. Then
\[
\prod_{j=1}^{\infty} G_j < \infty
\quad\Longleftrightarrow\quad
\sum_{j=1}^{\infty}\Bigl[(\beta_{0,j}-1)+\frac{\kappa_j}{1-\kappa_j}\Bigr] < \infty .
\tag{1.1}
\]
More generally, for `beta0_j >= 1`, the divergence of either summand series forces `prod_j G_j = infinity`.

**Proof.** Exact identity:
\[
G_j - 1 = (\beta_{0,j}-1) + \beta_{0,j}\,\frac{r\kappa_j}{1-\kappa_j}
\;\ge\; (\beta_{0,j}-1),\qquad
G_j - 1 \;\ge\; \frac{r\kappa_j}{1-\kappa_j}.
\tag{1.2}
\]
If `prod_j G_j < infinity`, then `log G_j -> 0`, so `G_j -> 1` and `G_j` is bounded; for large `j`, `G_j-1 <= 2 log G_j`, hence `sum_j (G_j-1) < infinity`. By (1.2) both series `sum_j (beta0_j-1)` and `sum_j kappa_j/(1-kappa_j)` converge. Conversely, if both converge, then `beta0_j` is bounded by some `Bbar` and `kappa_j/(1-kappa_j) -> 0`, so `kappa_j <= 1/2` eventually and
\[
G_j-1 \;\le\; (\beta_{0,j}-1) + 2r\bar B\,\frac{\kappa_j}{1-\kappa_j}.
\tag{1.3}
\]
The right side is summable; since `log G_j <= G_j-1`, `sum_j log G_j < infinity`, so `prod_j G_j` converges to a finite positive limit. ∎

**Corollary 1 (general Hilbert blocks).** For general blocks satisfying `alpha_j <= u-m` and `beta0_j >= 1`, if
\[
\sum_j\Bigl[(\beta_{0,j}-1)+\frac{\kappa_j}{1-\kappa_j}\Bigr]<\infty
\]
then `prod_j G_j < infinity` and `prod_{j=1}^k C_{B,j} <= prod_j G_j` uniformly in `k` for `C_{B,j}=G_j`. The proof is the same identity (0.1) plus (1.3); no operator constant beyond `delta^2 <= alpha*beta*kappa` is used.

**Hierarchy.** Write `n_j = 2^j n_0` (`j>=1`).
- Level-uniform `(M1)+(M2)` with `p=1` gives `sum_j(beta0_j-1) <= K0/n0` and `sum_j kappa_j/(1-kappa_j) <= sum_j K1/(n_j-K1) < infinity`.
- More generally any power law `beta0_j-1 <= K0/n_j`, `kappa_j <= K1/n_j^p` (`p>0`) gives geometric summability, hence (1.1).
- Theorem 1 is strictly weaker than every power-law form (Section 2) and strictly stronger than termwise decay `kappa_j -> 0` alone (Section 3).

---

## 2. Theorem 2 - convergent rational tower violating every power-law uniformity (`COUNTEREXAMPLE` / `PROVED`)

Fix rational `B>0`, `r>1` (concretely `B=1/2`, `m=1`, `u=2`, `r=2`), and let `n_j=2^j n_0`, `n_0=2`. For each `j>=1` define the rational scalar block
\[
A_j=1,\qquad C_j=\frac1{j+1},\qquad D_j=1+C_j^2,\qquad B_{c,j}=\beta_{0,j}:=1+\frac{B}{(j+1)^2}.
\tag{2.1}
\]
Direct exact algebra gives, for every `j`,
\[
\alpha_j=\frac1{D_j-C_j^2}=1,\qquad
\beta_{0,j}=1+\frac{B}{(j+1)^2},\qquad
\kappa_j=\frac{C_j^2}{A_jD_j}=\frac1{(j+1)^2+1},
\tag{2.2}
\]
\[
S_j=1-\frac{C_j^2}{D_j}=\frac1{(j+1)^2+1}>0,\qquad
\frac{\kappa_j}{1-\kappa_j}=\frac1{(j+1)^2},\qquad
G_j=\Bigl(1+\frac{B}{(j+1)^2}\Bigr)\Bigl(1+\frac{r}{(j+1)^2}\Bigr).
\tag{2.3}
\]
Every block is positive with rational entries and satisfies the scalar SDPI identities exactly (`checks.py` §S0-S1b; 1231/0 pass).

**Power-law failure.** Since `n_j=2^j n_0`,
\[
n_j(\beta_{0,j}-1)=n_0 2^j\frac{B}{(j+1)^2}\to\infty,\qquad
n_j^p\kappa_j=n_0^p 2^{pj}\frac1{(j+1)^2+1}\to\infty
\quad\text{for every }p>0.
\tag{2.4}
\]
Thus no constants `K0,K1` independent of `j` satisfy `(M1)` or `(M2)` in any power-law form (`p=1`, `p=2`, or any `p>0`).

**Uniform Cor. 102 rate survives.** By (2.3) and `log(1+x)<=x`,
\[
\log\prod_{j=1}^\infty G_j
\le (B+r)\sum_{j=1}^\infty\frac1{(j+1)^2}
=(B+r)\Bigl(\frac{\pi^2}{6}-1\Bigr).
\tag{2.5}
\]
With `B=1/2, r=2`, using the exact rational bound `pi^2 < 9.87` (`sum 1/(j+1)^2 <= 129/200`), this gives `log Gamma <= 129/80 = 1.6125` and `Gamma < exp(129/80) = 5.0153339...` (certified rational `exp_upper` in `checks.py` §S1b). Consequently, if `(H1)` supplies `varpi0=1/2`, Cor. 102 gives
\[
BP(n_k,\varpi)\quad\text{for all }k,\qquad
\varpi=\frac{\min(1/2,1/2)}{\Gamma}\ge \frac1{2\cdot 5.015334}=0.099694\ldots>0,
\tag{2.6}
\]
uniformly in `k`, even though `(M1)` and `(M2)` fail in every power-law form. This proves that the level-uniform power-law package is **strictly stronger** than needed for the Cor. 102 conclusion; Theorem 1's summability is the sharp replacement in the scalar-block class.

---

## 3. Theorem 3 - divergent rational tower with termwise decay (`COUNTEREXAMPLE` / `PROVED`)

Keep `alpha_j=1`, `beta0_j=1`, `m=1`, `u=2`, `r=2`; partition `j>=1` into blocks `ell^2 <= j < (ell+1)^2` (`ell>=1`, block length `2*ell+1`) and set
\[
C_j=\frac1\ell,\qquad \kappa_j=\frac{C_j^2}{1+C_j^2}=\frac1{\ell^2+1}\qquad(\ell^2\le j<(\ell+1)^2),
\tag{3.1}
\]
with `A_j=1`, `D_j=1+C_j^2`, `B_{c,j}=1`. All entries are rational; each block has `alpha_j=1`, `beta0_j=1`, `kappa_j<1`, so every rung satisfies the scalar SDPI identities exactly and has finite exact frontier `G_j=F_2(kappa_j)=1+2/ell^2`. Moreover `kappa_j -> 0` as `j -> infinity` (termwise decay, indeed `n_j^p kappa_j -> infinity` for every `p>0`, same as (2.4)).

**Divergence.** Using `log(1+x) >= x/(1+x)`:
\[
\log\prod_{\ell^2\le j<(\ell+1)^2} G_j
=(2\ell+1)\log\Bigl(1+\frac2{\ell^2}\Bigr)
\ge \frac{(2\ell+1)\,2}{\ell^2+2}
\ge \frac2\ell\qquad(\ell\ge1),
\tag{3.2}
\]
since `(2ell+1)*2*ell >= 2(ell^2+2)` iff `(ell+2)(ell-1)>=0`. Summing over `ell<=L`,
\[
\log\prod_{j< (L+1)^2} G_j \;\ge\; 2H_L=2\sum_{\ell=1}^L\frac1\ell \;\longrightarrow\;\infty,
\tag{3.3}
\]
so `prod_j G_j = infinity` (in fact `prod_{j<(L+1)^2} G_j >= exp(2H_L)`, e.g. at `L=12` exact rational product exceeds `exp_lower(2H_12) > 490`; `checks.py` §S1c).

**No uniform positive Cor. 102 rate for this tower.** Let `U>1` be any fixed uniform bound for `C_A`. At level `j` the exact scalar frontier at `u=U` is
\[
F_{r_U}(\kappa_j),\qquad r_U:=\frac{U}{U-1}>1,
\]
and `F_{r_U}(\kappa)>=1+r_U\kappa`. Since `kappa_j<=1/2` for all `j` and `kappa_j>=1/(2\ell^2)` on block `ell`, `log F_{r_U}(\kappa_j) >= r_U\kappa_j/(1+r_U\kappa_j) >= c_U\kappa_j` with `c_U=r_U/(1+r_U/2)>0`; hence `sum_j log F_{r_U}(\kappa_j) >= c_U sum_j kappa_j = infinity`. Thus for every fixed `u`, any `C_{B,j}` satisfying the split inequality at that `u` has divergent product; Cor. 102 cannot yield `BP(n_k,\varpi)` with a fixed positive `varpi` from this tower.

**Conclusion.** Termwise SDPI with `beta0_j-1=0`, `kappa_j -> 0` (so every individual level is arbitrarily close to the product-Haar boundary and each level passes trial-sector tests) is **not sufficient** for a uniform Cor. 102 rate. The exact obstruction is the divergence of `sum_j kappa_j`; the exact missing intermediate-law estimate is summability (1.1), not merely level-by-level smallness. Combined with Theorem 2, the inclusion
\[
\text{power-law uniform (M1)+(M2)} \;\subsetneq\; \text{summable (1.1)} \;\subsetneq\; \text{termwise decay } \kappa_j\to0
\]
is strict on both sides.

---

## 4. Theorem 4 - exact budgeted optimizer (`PROVED`)

Suppose only total budgets are known along the tower: `sum_j kappa_j <= K` and `sum_j (\beta0_j - 1) <= B` with `beta0_j>=1`, `kappa_j in [0,1)`, `r=u/m>1`.

**Theorem 4.** For `0 <= K < 1`, the exact supremum of `prod_j G_j` over all sequences is
\[
\Gamma^*(K;r)\cdot e^B,\qquad
\Gamma^*(K;r)=
\begin{cases}
\dfrac{1+(r-1)K}{1-K}=1+\dfrac{rK}{1-K}, & 1<r\le 2,\\[2mm]
\max\Bigl(1+\dfrac{rK}{1-K},\; e^{rK}\Bigr), & r>2.
\end{cases}
\tag{4.1}
\]
For `K>=1` the supremum is `infinity`. For `r>2` there is a unique crossing `K_c(r) in (0,1)` solving
\[
1+\frac{rK}{1-K}=e^{rK},
\tag{4.2}
\]
with spreading (infinitely many thin levels, product `-> e^{rK}`) optimal for `K<K_c(r)` and concentration (one level carrying all `K`, product `=1+rK/(1-K)`) optimal for `K>K_c(r)`.

**Proof.** Let `g_r(kappa)=log F_r(kappa)`, `F_r(kappa)=1+r*kappa/(1-kappa)`. Then
\[
g_r'(\kappa)=\frac{r}{(1+(r-1)\kappa)(1-\kappa)}=\frac{r}{D(\kappa)},\qquad
D(\kappa)=1+(r-2)\kappa-(r-1)\kappa^2,
\tag{4.3}
\]
`D>0` on `[0,1)`, `D'(kappa)=r-2-2(r-1)kappa`, and `g_r''(\kappa)=-r D'(\kappa)/D(\kappa)^2`.
- If `1<r<=2`, then `D'<=0` on `[0,1)`, so `g_r` is convex with `g_r(0)=0`. Convexity gives `g(a)+g(b) <= g(a+b)`, hence induction gives `sum_j g(kappa_j) <= g(sum_j kappa_j) <= g(K)`, with equality in the limit by concentrating mass on one level. This gives the first branch of (4.1).
- If `r>2`, `D'` vanishes at `kappa_*=(r-2)/(2(r-1)) in (0,1/2)`; `g_r` is concave on `[0,kappa_*]` and convex on `[kappa_*,1)`. For a maximizing finite vector, at most one coordinate lies in `(kappa_*,1)`: two coordinates in the convex region can be merged to one without decreasing the sum. All coordinates `<=kappa_*` are equal at the maximum by concavity (Jensen). Thus candidates are:
  (i) `N` equal coordinates `K/N` (`K/N<=kappa_*`), value `N g_r(K/N) <= rK` (since `g_r(x)/x<=g_r'(0)=r` on the concave region), increasing to `e^{rK}` as `N->infinity`;
  (ii) one coordinate `beta in [kappa_*,K]` and `N-1` equal small coordinates `(K-beta)/(N-1)<=kappa_*`, value `<= g_r(beta)+r(K-beta) = rK + phi(beta)` with `phi(kappa)=g_r(kappa)-r*kappa`. Here `phi(0)=phi'(0)=0`, `phi''<0` on `(0,kappa_*)`, `phi''>0` on `(kappa_*,1)` with `phi'(kappa)->+infinity` as `kappa->1`, so `phi` decreases then increases to `+infinity` and has a unique root `K_c in (kappa_*,1)`. Therefore `max_{[0,K]} phi = max(0,phi(K))`, giving the upper bound `max(rK, g_r(K))`; taking one coordinate `K` (resp. `N` equal coordinates) attains `e^{g_r(K)}` (resp. approaches `e^{rK}`). This gives (4.1) and the phase statement. For `K>=1`, taking `kappa_1 -> 1` with `1-kappa_1 < K` makes `F_r(kappa_1) -> infinity`.
- The `beta0` factors separate exactly: `prod_j G_j = prod_j beta0_j * prod_j F_r(kappa_j)`. With `log(1+b)<=b`, `prod_j beta0_j <= exp(B)`, and splitting `B` equally over an increasing number of levels (`(1+B/N)^N -> e^B`) approaches `exp(B)` independently of the `kappa` allocation. Hence `sup = exp(B) Gamma^*(K;r)`. ∎

**Numerical thresholds (`NUMERICAL`).** High-precision bisection of (4.2) (`checks.py` §S3) gives `K_c(2.5)=0.49197328015278...`, `K_c(3)=0.71637526663569...`, `K_c(4)=0.89837799236186...`; exact rational sign certificates around the `r=3` and `r=4` brackets are in `checks.log` (`F_3(0.7)=8<exp(2.1)`, `F_3(0.75)=10>exp(2.25)`, `F_4(0.8)=17<exp(3.2)`, `F_4(0.9)=37>exp(3.6)`).

**Interpretation vs the per-level product optimizer.** The old optimizer (earlier report/191) assumes a per-level cap `kappa_j <= K1/n_j^p` at *every* level. Replacing it by only a total budget `K` gives:
- `r=2, K=1/2`: budget bound `Gamma*=1+2K/(1-K)=3`, while the per-level exact product at `K1=1/2,n0=2,r=2` is `2.7519959...` (`checks.py` §S4 bracket `[2.751828, 2.752164]`); ratio `1.0901...`. The budget extremizer concentrates all leakage `kappa_1=1/2` on the first level, which violates the per-level cap `kappa_1<=K1/n_0=1/4`; hence per-level caps matter.
- Benchmark `K1=1, n0=2, a=0` (`r≈2.4`): total budget `K=sum_j K1/(2^j n0)=1`, where (4.1) gives `infinity` (a single `kappa_1 -> 1`), whereas the per-level denominator `n_j-K1` keeps the exact product finite at `6.587885...` (`Gamma` cited from earlier report/195). Thus total-leakage budgets alone are insufficient near `K>=1`; a cap `kappa_j <= kappa_max < 1` (or the per-level geometric caps) is essential there. For `K<K_c(r)` spreading over many scales is the worse case; for `K>K_c(r)` concentration into one bad rung is worse.

---

## 5. Corollary 2 - sharper non-circular Cor. 102 consumer hypothesis (`PROVED-CONDITIONAL`)

**Summability consumer.** Fix `n_0>=2`, `n_j=2^j n_0`, `u_0=1+a`, fixed margin `m>0`, `u=u_0+m`, `r=u/m`. Assume:
- `(H1)` `BP(n_0,varpi_0)` for the coarsest law;
- `(SM)` fixed margin `alpha_j <= u-m`, `sup_j beta0_j < infinity`, and summability `sum_{j>=1}[(beta0_j-1)_+ + kappa_j/(1-kappa_j)] < infinity` on every rung `j>=1` (where `x_+=max(x,0)`; if `beta0_j<1` the factor is `<1` and only decreases the product; `sup_j beta0_j<infinity` is automatic when `sum_j (beta0_j-1)_+<infinity`);
- the separate diagonal-limit/nontriviality/regularity package (Theorem A′ side conditions, unchanged, `OPEN` for Wilson).

Then at every level the sharp Gram closure gives `S(2n_{j-1},n_{j-1};u,C_{B,j})` with `C_{B,j} <= G_j`, and by Theorem 1/Corollary 1, `Gamma := prod_{j>=1} G_j < infinity` and `prod_{j=1}^k C_{B,j} <= Gamma` for all `k`. Cor. 102 yields
\[
BP(n_k,\varpi)\quad\forall k,\qquad
\varpi=\frac{\min(\varpi_0,1/u)}{\Gamma}\ge \frac{\min(\varpi_0,1/u)}{\exp(L)},\qquad
L:=\sum_{j\ge1}\Bigl[(\beta_{0,j}-1)_+ + r\frac{\kappa_j}{1-\kappa_j}\Bigr],
\tag{5.1}
\]
and with the repaired Theorem A′/B2 the gap constants `m_*^{imp}=varpi/(16e^2 ell)`, `m_*=16 varpi/(625 e^2 ell)` follow. The dependency DAG is unchanged and acyclic: `(H1) + (SM) + fixed margin -> sharp Gram closure -> summability product -> Cor. 102 -> BP(n_k,varpi) -> Theorem A′/B2 gap`.

**Ledger impact.**
- Intermediate-law uniformity item: the abstract block-law uniformity question is now characterized exactly by (SM): power-law `(M1)+(M2)+(M4)` is sufficient but strictly stronger than necessary (Theorem 2), while termwise SDPI/decay is strictly weaker (Theorem 3). The exact missing Wilson estimate is the summability bound (5.1) (or its power-law special case), not a generic single-rung bound.
- Cor. 102 DAG item: (SM) is a strictly weaker replacement for the level-uniform `(M1)-(M4)` hypothesis in the non-circular consumer statement; constants remain explicit.
- Actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` on all tori, `(H2)_diag`, diagonal-limit regularity, mass gap and existence remain `OPEN`. Nothing here proves a Wilson estimate; the towers of Sections 2-3 are abstract scalar-block SDPI models, not gauge-measure constructions. In particular the trial-sector tables of `research/INTERMEDIATE_LAWS.md` (which test single rungs without summability) cannot by themselves establish `(H2)_diag`, and the two counterexample towers show why both directions of the naive reading fail.

---

## 6. Reproduction and checks

All files are in the slot directory; no seed files or shared ledgers were modified.

- `checks.py` - pure Python 3 stdlib, deterministic, no file/network access, exact `Fraction` arithmetic with rigorous rational `exp` bounds and `Decimal` only for labelled numerical root brackets. `python3 checks.py > checks.log`.
- `checks.log` - **`SUMMARY PASS=1231 FAIL=0 TOTAL=1231`** covering:
  - §S0: exact scalar-block identities (`alpha=1`, `beta0`, `kappa=c^2/(1+c^2)`, `delta^2=alpha*beta*kappa`, frontier equality `=beta0*F_r(kappa)`) on rational samples;
  - §S1: identity `G-1=(beta0-1)+beta0*r*kappa/(1-kappa)` and its two lower bounds; convergent rational tower (2.1)-(2.3) block identities for `j=1..360`, exact partial products and certified `Gamma<5.02`, exact power-law divergence inequalities for `j` up to 80; divergent rational tower (3.1) for `ell<=12` (168 levels), exact block lower bound `(2ell+1)*2/(ell^2+2)>=2/ell` for `ell<50`, exact partial products `> exp_lower(2H_L)`, and `kappa<=1/100` in blocks `ell>=10`;
  - §S2: elementary inequalities used in Theorem 1 sufficiency/necessity;
  - §S3: exact derivative identity `g'(kappa)=r/D(kappa)`, `D>0`, convexity for `r<=2`, single sign change of `g''` at `kappa_*` for `r>2`, supermultiplicativity `F_r(a)F_r(b)<=F_r(a+b)` for `r<=2`, `F_2(K)>=exp(2K)`, rational sign certificates for `K_c(3)` and `K_c(4)`, `(1+B/N)^N` monotonicity and beta-budget bound;
  - §S4: geometric sums `sum_{j>=1}1/n_j=1/n0`, `sum_{j>=1}1/n_j^2=1/(3n0^2)`, per-level vs budget comparison at `r=2,K=1/2`, and the finite benchmark value check.

---

**Label ledger (stated once).** `PROVED`: Theorem 1 exact summability criterion and Corollary 1; Theorem 4 exact budgeted supremum and phase transition; all exact rational identity/bracket certificates in `checks.log`. `COUNTEREXAMPLE`: Theorem 2 rational tower refuting power-law necessity; Theorem 3 rational tower refuting sufficiency of termwise SDPI decay. `PROVED-CONDITIONAL`: Corollary 2 Cor. 102 consumer with summability hypothesis and explicit constants. `NUMERICAL`: `K_c(r)` decimal values and the per-level product comparison decimals. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)`, `(H2)_diag`, diagonal limit/regularity, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
