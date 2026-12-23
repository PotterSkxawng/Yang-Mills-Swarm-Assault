# report - B2 Breach-Independent: R9 optimized Gram margin and tower summability

**Slot:** report (Opening 20, B2 Breach-Independent) · **Date:** 2026-12-23 IST
**Labels:** `PROVED` (abstract algebra under displayed hypotheses), `PROVED-CONDITIONAL` (consumer Cor. 102 closure conditional on unproved Wilson inputs), `NUMERICAL` (floating evaluation of exact formulas), `COUNTEREXAMPLE` (explicit failure of stated inequality), `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`; no top-tier/a candidate result Wilson theorem is claimed.** Every Cor. 102 closure below is `PROVED-CONDITIONAL` on the all-`f` Gram hypotheses `(M1)-(M3)` (and tower/tuning uniformity `(M4)`) of `SDPI_GRAM_CLOSE` §4, which are unproved for actual Wilson and for the intermediate non-Wilson tower laws. Nothing here closes `E`, `(H2)`, `(B_*)`, `BP(n,\varpi)` for actual Wilson, or the continuum mass gap.

2. **Verified report algebra (`PROVED`) and found two corrections.** The old optimum `K_1^*=n_0(1-a)^2/[16(1+a)]`, `m^*=(c+\sqrt{c^2+4cu_0})/2` with `c=8K_1u_0/n_0`, `u_0=1+a`, `u^*=u_0+m^*`, and `\varpi_{\max}=\min(1/2,1/u^*)e^{-2K(m^*)/n_0}` is re-derived independently (including a non-calculus certificate) and reproduces every report table row. Two corrections:
   - **Boundary formula (`COUNTEREXAMPLE` to printed formula):** report §0(3)/eq. (3.8) print `K=K_0+2K_1+4K_1(1+a)/(1-a)` (at `a=0`, `K_0+6K_1`). Exact substitution `u=2,m=1-a` in `K=K_0+2K_1+4uK_1/m` gives
     \[
     K_{\rm bd}=K_0+2K_1+\frac{8K_1}{1-a}\qquad(a<1),\qquad K_{\rm bd}=K_0+10K_1\ \ (a=0).
     \]
     At `K_1=1/8,a=0,K_0=0` the printed formula gives `K=3/4`, `\varpi=0.23618`; the true value is `K=5/4`, `\varpi=0.1432524`. (`checks.py` §A; agrees with the report erratum.)
   - **Missing admissibility condition for old Prop. 3:** `SDPI_GRAM_CLOSE` Prop. 3 also assumes `β≤2`, which from `β≤(1+K_0/n)/(1-K_1/n)` requires `n≥K_0+2K_1`. report's validity threshold `n≥max(4,2K_1)` omits this. Example `n=8,K_0=20,K_1=1` satisfies `n≥max(4,2K_1)` but gives `β≤4>2`. Hence the old usable tower start is `j_start=min{j:2^j n_0≥max(4,2K_1,K_0+2K_1)}`, not just `max(4,2K_1)`.

3. **Independent sharpened Gram closure (`PROVED`, general blocks; strictly improves report under the same hypotheses).** Instead of the crude `β≤2, α≤u, κ≤1/2` chain, use report Lemma 2 exactly: with `β_0≤1+K_0/n`, `κ≤K_1/n<1`, `α≤u_0:=1+a`, and `u=C_A^0=u_0+m`:
   \[
   \beta\le\frac{\beta_0}{1-\kappa},\qquad
   \delta^2\le\frac{\alpha\beta\kappa}{1-\kappa}\le\frac{\alpha\beta_0\kappa}{(1-\kappa)^2},
   \]
   so the Gram criterion holds with
   \[
   B(u;n):=\frac{1+K_0/n}{1-K_1/n}\left(1+\frac{u_0K_1}{m(n-K_1)}\right),\qquad n>K_1,\quad m=u-u_0>0.
   \tag{0.1}
   \]
   This is valid for all `n>K_1` (no `β≤2`, no `n≥4`, no `K_0+2K_1≤n`), is increasing in `K_0,K_1`, decreasing in `m`, and at `a=0,u=2` simplifies exactly to `B=(1+K_0/n)/(1-K_1/n)^2`. For 2×2 blocks where the sharper identity `δ²=αβκ` holds, report (0.1) gives the slightly smaller `B_{\rm sh}(u;n)=\frac{1+K_0/n}{1-K_1/n}(1+\frac{u_0K_1}{mn})`; `checks.py` §C2 verifies `B_sh≤B` and reproduces report's exact `77/60` row. The robust bound (0.1) is what we optimize below; the sharp 2×2 benchmark is also tabulated.

4. **Exact new margin optimum (`PROVED` characterization; values `NUMERICAL`).** For the dyadic tower `n_j=2^j n_0`, the level product is
   \[
   \Gamma_\infty(u)=\prod_{j=0}^{\infty}B(u;2^j n_0),\qquad
   \log\Gamma_\infty(u)=\sum_{j\ge0}\log\frac{1+K_0/n_j}{1-K_1/n_j}
   +\sum_{j\ge0}\log\!\left(1+\frac{c_j}{m}\right),
   \quad c_j=\frac{u_0K_1}{n_j-K_1}.
   \]
   For fixed `m`, `d/dm[-log(u_0+m)-logΓ]=f(m)/m` with `f(m)=T(m)-m/(u_0+m)`, `T(m)=Σ_j c_j/(m+c_j)`. `T` is strictly decreasing, `m/(u_0+m)` strictly increasing, so the objective is strictly unimodal:
   - Boundary regime (`a<1`): `u=2` (`m=1-a`) is optimal iff `f(1-a)≤0`, i.e.
     \[
     \sum_{j\ge0}\frac{u_0K_1}{(1-a)(n_j-K_1)+u_0K_1}\le\frac{1-a}{2}.
     \tag{0.2}
     \]
     At `a=0` this collapses exactly to `K_1\sum_j 1/n_j=K_1(2/n_0)\le1/2`, i.e. **`K_1^{**}=n_0/4`** (old threshold was `n_0/16`; the continuous approximation is `n_0(1-a)^2/[4(1+a)]=4K_1^*`). Thresholds for `a>0` are slightly larger than the continuous value: `(n_0,a)=(2,1/4):0.23666244` vs `0.225`; `(2,1/2):0.08815210` vs `0.08333333`; `(4,1/4):0.47332488` vs `0.45`; `(4,1/2):0.17630421` vs `0.16666667` (`checks.py` §C).
   - Interior regime: unique positive root of
     \[
     \sum_{j\ge0}\frac{u_0K_1}{m(n_j-K_1)+u_0K_1}=\frac{m}{u_0+m},
     \qquad u^*=u_0+m^*,
     \tag{0.3}
     \]
     and `\varpi_{\max}^{\rm new}=\min(1/2,1/u^*)/\Gamma_\infty(u^*)`.
   For `a≥1`, `u_0≥2` so there is no boundary regime and (0.3) always applies (as `K_1→0`, `u^*→u_0^+`, `\varpi→e^{-2K_0/n_0}/u_0`). The exact boundary product at `a=0` is `\Gamma_\infty=\prod_j(1+K_0/n_j)(1-K_1/n_j)^{-2}`.

5. **Margins are substantially larger than report.** On the common-admissible benchmark `n_0=4,K_1=2,K_0=0,a=0` (old valid since `4≥max(4,4)`, new valid since `4>2`): old `\varpi=1.857378×10^{-4}` (`u=5.8284`), new robust `\varpi=4.825489×10^{-2}` (`u=2.8372`), **ratio 259.8×**; sharp 2×2 benchmark (scaled `n_0=2,K_1=1`) `6.324573×10^{-2}` (`u=2.4001`). At `K_1=1/2,n_0=2`: old `6.41569×10^{-3}` vs new `0.166797` (26.0×), sharp `0.181686`; at `K_1=1/4`: old `4.59382×10^{-2}` vs new `0.296528` (6.46×), sharp `0.302811`; at `K_1=1/8`: old `0.143252` vs new `0.387302` (2.70×). All values in `checks.log` §C.

6. **Polynomial tower summability `pq>1` (`PROVED`), with sharpness clarified.** For `C_{B,j}≤1+K n_{j-1}^{-p}`, dyadic `n_{j-1}=2^{j-1}n_0` gives `Γ_k≤\exp(Kn_0^{-p}/(1-2^{-p}))`; polynomial `n_j=n_0(j+1)^q` gives `Γ_k≤\exp((K/n_0^p)\sum_{j=1}^k j^{-pq})`, finite iff `pq>1`; at `pq=1` the bound grows like `k^{K/n_0^p}`, and at `pq<1` like `\exp(\Theta(k^{1-pq}))`. report's "sharp iff" needs the qualification that divergence of the *upper bound* at `pq≤1` does not by itself prove divergence of a given `Γ_k`; sharpness is at the level of the comparison series and is attained by the explicit extremal sequence `C_{B,j}=1+K n_{j-1}^{-p}` (`logΓ_k\sim (K/n_0^p)\log k` at `pq=1`; `checks.py` §D). The new robust Gram closure naturally supplies `p=1`, so its polynomial-tower condition is `q>1`; dyadic towers are summable for every `p>0`.

7. **Cor. 102 propagation and margin targets.** Substituting the new `\varpi_{\max}` into Cor. 102 gives, conditionally on `(M1)-(M3)` along the tower, `BP(n_k,\varpi)` and `m_*^{imp}=\varpi/(16e^2\ell)` (`\ell=n_0a_0`, repaired Theorem A′). The exact gap at the benchmark `K_1=2,n_0=4,K_0=0,a=0` improves from `3.928×10^{-7}` to `1.020×10^{-4}` (`2^s`-scaled; at `n_0=2,K_1=1`, old `7.855×10^{-7}` vs new `2.041×10^{-4}`). Compared with Smith's direct-chain constant `\log(3425/3416)=0.0026312` (different object, scale comparison only), the new gap is within `6.45×` at `K_1=1,n_0=2` and `1.87×` at `K_1=1/2`, versus old `1674.8×` and `48.5×`. Target-frontier table (§4): e.g. at `K_1=1,n_0=2,a=0`, target `\varpi=2/137` is impossible for old with any `K_0≥0` (`K_0^{\max}=-4.364`), while the new closure allows `K_0≤1.448`; at `K_1=1/2`, target `0.05` old impossible (`-2.053`), new allows `K_0≤1.461`. These are exact required `(K_0,K_1)` margins that actual Wilson would have to meet; they remain `OPEN` analytically.

---

## 1. Old optimum verification and errata (`PROVED` algebra; `COUNTEREXAMPLE` for printed formula)

### 1.1 Re-derivation by an alternative variable

Put `u_0=1+a`, `u=C_A^0=u_0+m`, and `x:=u/m=1+u_0/m>1`. Then `4uK_1/m=4K_1x`, and `K(m)=K_0+2K_1+4K_1x`. For `u≥2` (i.e. `x≤2/(1-a)` when `a<1`), `\log\varpi=-\log u-2K(m)/n_0`; since `u=u_0x/(x-1)`,
\[
\frac{d}{dx}\log u=-\frac{1}{x(x-1)},\qquad
\frac{d}{dx}\log\varpi=\frac{1}{x(x-1)}-\frac{8K_1}{n_0}.
\]
Thus `x^*(x^*-1)=n_0/(8K_1)`, i.e. `x^*=(1+\sqrt{1+n_0/(2K_1)})/2`, `m^*=u_0/(x^*-1)`, `u^*=u_0x^*/(x^*-1)`, and `K=K_0+2K_1+4K_1x^*`. This is algebraically identical to report's quadratic `m^2=c(m+u_0)`, `c=8u_0K_1/n_0`, and reproduces every table row (`checks.log` §A). At the boundary `u=2`, `x=2/(1-a)`, giving `K=K_0+2K_1+8K_1/(1-a)` and threshold `x^*(x^*-1)=2(1+a)/(1-a)^2 ↔ K_1=K_1^*`.

**Non-calculus global certificate (`PROVED`).** For interior `m` with `m^*` satisfying `m^*=s u^*`, `s=m^*/u^*∈(0,1)`, `r=m/m^*`:
\[
\big[\log\varpi(m)-\log\varpi(m^*)\big]\frac{n_0}{2}
= s\left(\frac1r-1\right)+\log\big(1+s(r-1)\big)\ge0.
\]
For `r≥1` use `\log(1+y)≥y/(1+y)≥sy/(1+y)`; for `r<1`, `y=-z`, `z∈(0,1)`, use the termwise inequality `\log(1-sz)=-\sum_{n≥1}(s^nz^n)/n≥-\sum_{n≥1}sz^n=-sz/(1-z)`. Hence `m^*` is the global maximizer in the interior regime without calculus. For `a<1`, if the unconstrained root `m^*<1-a`, the derivative `f(m)` is negative for `m≥1-a` (because the objective increases on `m≤1-a` in the `u<2` regime and `f(1-a)<0` implies it decreases for `m>1-a`), so boundary `m=1-a,u=2` is optimal; the threshold condition `c(m+u_0)=m^2` at `m=1-a` gives `K_1^*=n_0(1-a)^2/[16(1+a)]`.

### 1.2 Errata to report

| Item | Printed/omitted | Corrected | Check |
|---|---|---|---|
| Boundary `K` (§0(3), eq. (3.8)) | `K_0+2K_1+4K_1(1+a)/(1-a)`; `K_0+6K_1` at `a=0` | `K_0+2K_1+8K_1/(1-a)`; `K_0+10K_1` at `a=0` | `K_1=1/8,a=0`: true `5/4` vs printed `3/4`; `\varpi=0.1432524` vs `0.2361833`; exact Fraction in `checks.py` §A |
| Placeholder `K_1=0.125` row §3.2 | `1.836e-01?` | `0.1432524` (`½e^{-5/4}`) | matches report erratum |
| Old Prop. 3 admissibility | only `n≥max(4,2K_1)` | also `β≤2`, guaranteed by `n≥K_0+2K_1`; hence `j_start=min{j:2^j n_0≥max(4,2K_1,K_0+2K_1)}` | `n=8,K_0=20,K_1=1`: `β≤4>2`; `j_start=4` (`n=32`) vs naive `1` (`n=4`) |

The old table rows and all `K_1^*` formulas themselves are verified correct (`checks.log` §A, 28 PASS in §A). The K-formula typo is display-level and does not change report's computed table/log values (which used the correct `K`).

---

## 2. Independent sharpened Gram closure (`PROVED`)

### 2.1 Derivation

Let `A≻0`, `B_c≥0`, `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||<1`, `β_0=λ_{\max}(B_c,A)`, `α=||T^{-1/2}T_AT^{-1/2}||`, and `u=C_A^0=u_0+m` where `u_0=1+a≥α` and `m>0`. By `SDPI_GRAM_CLOSE` Lemma 2 (`PROVED`, exact block Schur):
\[
\beta\le\frac{\beta_0}{1-\kappa},\qquad
\delta^2\le\frac{\alpha\beta\kappa}{1-\kappa}\le\frac{\alpha\beta_0\kappa}{(1-\kappa)^2}.
\]
The Gram criterion (`SDPI_H2` Lemma B) is `C_B≥β+\delta^2/(u-\alpha)`. Since `u-\alpha≥m`, `α≤u_0`, `\alpha/(u-\alpha)≤u_0/m`:
\[
C_B\ge \frac{\beta_0}{1-\kappa}\Big(1+\frac{u_0\kappa}{m(1-\kappa)}\Big)
\quad\Longrightarrow\quad
C_B\le B(u;n):=\frac{1+K_0/n}{1-K_1/n}\Big(1+\frac{u_0K_1}{m(n-K_1)}\Big)
\]
under `β_0≤1+K_0/n`, `\kappa≤K_1/n`, `n>K_1`. This proves (0.1) and removes the `β≤2` admissibility condition. Direct rational verification of the exact identity and a grid of admissible rational `(α,β_0,κ)` is in `checks.py` §B (13 exact checks, no floating point in the algebra).

### 2.2 Relation to report and sharp 2×2 closure

report §2 proves for 2×2 blocks (where `δ²=αβκ` is exact) the sharp closure
\[
C_B^{\rm block}(u;n)=\frac{1+K_0/n}{1-K_1/n}\Big(1+\frac{u_0K_1}{mn}\Big)=\frac{(1+K_0/n)(1+(\frac{u}{m}-1)\frac{K_1}{n})}{1-\frac{K_1}{n}},
\]
with extremal `Block2` family attaining equality (an earlier working report eq. (2.2)). We have the exact inequality `C_B^{\rm block}≤B` (difference `(1+K_0/n)/(1-K_1/n)·u_0K_1·[1/(m(n-K_1))-1/(mn)]= (1+K_0/n)u_0K_1^2/[m n(n-K_1)^2]≥0`), checked exactly at samples in `checks.py` §C2. For arbitrary Hilbert blocks only the Lemma-2 bound `δ²≤αβκ/(1-κ)` is available in the quoted corpus, hence the robust `B` used for the main theorem; if the stronger `δ²=αβκ` identity is available (2×2/rank-one-fibre setting), replacing `B` by `C_B^{\rm block}` gives weakly larger `\varpi` (table below). We credit report for the 2×2 sharp closure and do not claim it as new.

### 2.3 Exact optimizer (`PROVED`)

Set `n_j=2^j n_0>K_1` for all `j≥0`; if `n_0≤K_1`, see the start-index discussion in §4. Define
\[
\Gamma_\infty(u)=\prod_{j=0}^\infty \frac{1+K_0/n_j}{1-K_1/n_j}\Big(1+\frac{u_0K_1}{m(n_j-K_1)}\Big),\quad m=u-u_0>0,
\]
\[
\log\Gamma_\infty(u)=\sum_j\log\frac{1+K_0/n_j}{1-K_1/n_j}+\sum_j\log\Big(1+\frac{c_j}{m}\Big),\quad c_j=\frac{u_0K_1}{n_j-K_1}.
\]
The series converges: `c_j=O(2^{-j})` and `\log(1+c_j/m)=c_j/m+O(c_j^2)`. For `u≥max(2,u_0)`, `\varpi(u)=\min(1/2,1/u)e^{-\log\Gamma_\infty(u)}`, so `\log\varpi=-\log u-\log\Gamma_\infty`. Differentiating in `m`:
\[
\frac{d}{dm}\log\varpi(m)
=-\frac1{u_0+m}+\sum_j\frac{c_j}{m(m+c_j)}
=\frac1m\Big[T(m)-\frac{m}{u_0+m}\Big],\quad T(m)=\sum_j\frac{c_j}{m+c_j}.
\]
For every `j`, `c_j/(m+c_j)` and `m/(u_0+m)` are strictly increasing in `m`, so `T(m)` is strictly decreasing whereas `m/(u_0+m)` is strictly increasing. Hence `f(m)=T(m)-m/(u_0+m)` is strictly decreasing on `(0,∞)`, with `\lim_{m→0^+}T(m)=∞` and `\lim_{m→∞}T(m)=0`: there is a unique root `m_*` of (0.3), and it is the unique global maximizer over `u≥\max(2,u_0)` unless the constraint `u≥2` is active. For `a<1`, the left-hand regime `u∈(u_0,2)` has `\varpi=½e^{-\logΓ}`, which is strictly increasing in `u` (since `B` decreases in `m`), so the optimum is either at the boundary `u=2` (`m=1-a`), when the right derivative `∝f(1-a)≤0`, or at the interior root `m_*>1-a`. The boundary inequality is (0.2). This proves the exact characterizations; numerical values are labelled `NUMERICAL` and obtained by bisection to `1e-12` in `checks.py` §C, with stationarity residual `≤1e-12` and local-maximum checks.

**Special `a=0` exact threshold.** At `a=0`, `u_0=1`, `n_j=2^j n_0`, `m=1` on the boundary:
\[
T(1)=\sum_j\frac{K_1}{(n_j-K_1)+K_1}=\sum_j\frac{K_1}{n_j}=\frac{2K_1}{n_0},
\]
so `f(1)≤0↔K_1≤n_0/4`. Thus the exact dyadic boundary threshold is `K_1^{**}=n_0/4` for every `n_0>0` (verified numerically to `1e-13` and sign changes in `checks.py` §C). In the continuous/log-linear approximation `B-1=(K_0+K_1+u_0K_1/m)/n+O(n^{-2})`, the boundary comparison `m^2=c'(u_0+m)`, `c'=2u_0K_1/n_0`, gives threshold `K_1=n_0(1-a)^2/[4(1+a)]`, which coincides with the exact dyadic value only at `a=0`; for `a>0` the exact `T(1-a)` includes the `+aK_1` shift in the denominator and gives the slightly larger values listed in §0(4).

### 2.4 Numerical margin table (`NUMERICAL` from exact formulas)

All rows `K_0=0` unless stated; `\varpi_{\rm old}` from report Theorem 2 (corrected boundary formula); `\varpi_{\rm new}` from robust `B`; `\varpi_{\rm sh}` from report sharp 2×2 `C_B^{\rm block}`.

| `n_0` | `K_0` | `K_1` | `a` | old `u` | old `\varpi` | new `u` | new `\varpi` | new/old | sharp 2×2 `\varpi` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0 | 0.1 | 0 | 2 | `1.8394e-1` | 2 | `4.0796e-1` | 2.218 | - |
| 2 | 0 | 0.125 | 0 | 2 | `1.4325e-1` | 2 | `3.8730e-1` | 2.704 | - |
| 2 | 0 | 0.25 | 0 | 2.6180 | `4.5938e-2` | 2 | `2.9653e-1` | 6.455 | `3.0281e-1` |
| 2 | 0 | 0.5 | 0 | 3.7321 | `6.4157e-3` | 2 | `1.6680e-1` | 25.998 | `1.8169e-1` |
| 2 | 0 | 1.0 | 0 | 5.8284 | `1.8574e-4` | 2.8372 | `4.8255e-2` | 259.801 | `6.3246e-2` |
| 2 | 1 | 1.0 | 0 | 5.8284 | `6.8329e-5` | 2.8372 | `2.0239e-2` | 296.201 | `2.6527e-2` |
| 4 | 0 | 1.0 | 0 | 3.7321 | `6.4157e-3` | 2 | `1.6680e-1` | 25.998 | `1.8169e-1` |
| 4 | 0 | 2.0 | 0 | 5.8284 | `1.8574e-4` | 2.8372 | `4.8255e-2` | 259.801 | `6.3246e-2` |
| 2 | 0 | 1.0 | 0.5 | 8.7426 | `1.2383e-4` | 4.2558 | `3.2170e-2` | 259.801 | - |
| 2 | 0 | 1.0 | 1.0 | 11.6569 | `9.2869e-5` | 5.6744 | `2.4127e-2` | 259.801 | - |

(At `K_1=1,n_0=4,a=0` both old `n_0=4` condition `4≥max(4,2)` and new `4>1` hold; at `K_1=2,n_0=4` both `4≥4` and `4>2` hold, so rows 7-8 are common-admissible. Rows with `n_0=2` are valid for the new bound from `j=0`; the old formula at `n_0=2,K_1≥1/2` is outside report's stated `n≥max(4,2K_1)` sufficient range and is listed only because report §3.2 tabulated that formula-it would require a start shift to `n_s=4` on a full Cor. 102 tower, while the new bound does not.)

For `a=0,K_1=1,n_0=2`, old `K=4+2\sqrt2≈6.8284`, `u=3+2\sqrt2≈5.8284`, `\varpi=(3-2\sqrt2)e^{-(4+2\sqrt2)}=1.857378…×10^{-4}`; naive `u=2` old gives `K=10`, `\varpi=2.27×10^{-5}`, harnessed as report's `8.18×` gain. Under the new robust bound at `u=2`, `\varpi≈0.04170`, and the new optimized `0.04825` is only `1.16×` above the naive boundary `u=2`: with the sharper closure the optimal `C_A^0` is close to `2` rather than `5.83`.

---

## 3. Tower summability (`PROVED`; `NUMERICAL` checks)

Let `C_{B,j}≥1`, `n_0>0`.

1. **Dyadic tower, geometric decay.** If `n_j=2^j n_0` and `C_{B,j}≤1+K n_{j-1}^{-p}` with `p>0`, then using `\log(1+x)≤x`:
   \[
   \Gamma_k=\prod_{j=1}^kC_{B,j}\le\prod_{j=1}^k\exp(Kn_{j-1}^{-p})
   =\exp\!\Big(Kn_0^{-p}\sum_{i=0}^{k-1}2^{-pi}\Big)
   \le\exp\!\Big(\frac{Kn_0^{-p}}{1-2^{-p}}\Big)=:\Gamma_\infty,
   \]
   independent of `k`. If `K_j≤K,p_j≥p`, the same bound holds; if `\sum_jK_jn_{j-1}^{-p}<∞`, then `\Gamma_k≤e^{\sum...}`. If `C_{B,j}≤1+K_j/n_{j-1}` with `K_j=O(n_j^{1-\epsilon})`, summable; `K_j=n_j/j` gives harmonic divergence; uniform `C_{B,j}≤1+c` gives `(1+c)^k→∞`.
2. **Polynomial tower, exact threshold.** If `n_j=n_0(j+1)^q` (`q>0`) and `C_{B,j}≤1+K n_{j-1}^{-p}` (`p>0`), then `n_{j-1}=n_0j^q` and
   \[
   \Gamma_k\le\exp\!\Big(\frac{K}{n_0^p}\sum_{j=1}^k j^{-pq}\Big).
   \]
   Hence `\sup_k\Gamma_k<∞` for `pq>1` (bound `\exp(\frac{K}{n_0^p}(1+\frac{1}{pq-1}))`), at `pq=1` the bound is `\exp(\frac{K}{n_0^p}H_k)\asymp k^{K/n_0^p}`, and for `pq<1` `\sum_{j=1}^k j^{-pq}\sim k^{1-pq}/(1-pq)`. Since `\log(1+x)≤x`, the product is at most this exponential; for the extremal sequence `C_{B,j}=1+K/(n_0j^q)^p`, `\log(1+x)=x-\frac12x^2+O(x^3)` gives `\log\Gamma_k=\frac{K}{n_0^p}H_k^{(pq)}-\frac{K^2}{2n_0^{2p}}Σj^{-2pq}+O(1)`, so at `pq=1`, `\Gamma_k\asymp c\,k^{K/n_0^p}` with positive finite `c`, and for `pq<1`, `\log\Gamma_k\sim Kk^{1-pq}/(n_0^p(1-pq))`. Thus `pq>1` is sharp at the comparison-series/extremal level; a general `C_B` satisfying only the upper bound need not literally diverge when the upper bound does (clarification of report wording, not a refutation of the theorem).
3. **Connection to new closure.** The robust Gram closure has `B(u;n)=1+O(1/n)`, so it supplies `p=1` (with a level-dependent `K` bounded on `n≥n_{\min}`; explicit bound below). Hence on a dyadic tower every `p=1` excess is summable, and on a polynomial tower the sharp condition is `q>1`; at `q=1` the harmonic divergence occurs (for extremal excess), so any polynomial tower with linear side growth is not covered by this closure. The explicit level bound: for `n≥2K_1` and `m>0`,
   \[
   B(u;n)-1=\frac{K_0+K_1}{n-K_1}+\Big(1+\frac{K_0}{n}\Big)\frac{u_0K_1n}{m(n-K_1)^2}
   \le\frac{2(K_0+K_1)+8u_0K_1/m}{n}
   \]
   (using `(1+K_0/n)≤2` if `n≥K_0`; more generally retain `(1+K_0/n)`), which is summable on `n_j=2^j n_0`.
4. **Checks (`checks.log` §D).** Dyadic exact product `\prod_{j≥0}(1+1/(2·2^j))=2.384231029031` vs `\exp(1)=2.71828`; `\Gamma_{12}=2.383649`; polynomial partial sums `S_{20000}` diverge at `pq=0.75` (`44.13`) and `pq=1.0` (`10.48`), and converge below the integral bound at `pq=1.2`; extremal `pq=1` `\log\Gamma_k/\log k=0.5270,0.5175,0.5131` at `k=10^2,10^3,10^4 →0.5=K/n_0^p`; dyadic sums match `n_0^{-p}/(1-2^{-p})` to `1e-12`.

---

## 4. Propagation to Cor. 102 and target margins (`PROVED-CONDITIONAL`; numerical tables `NUMERICAL`)

### 4.1 Conditional statement

Assume along a legal dyadic tower `n_j=2^j n_0` (`j=0,\dots,k`) the Gram inputs at every level `j≥1`:
\[
\alpha_j\le u_0=1+a,\qquad
\beta_{0,j}\le1+\frac{K_0}{n_{j-1}},\qquad
\kappa_j\le\frac{K_1}{n_{j-1}},\qquad n_{j-1}>K_1,\qquad a,K_0,K_1\ \text{independent of }j,k,
\]
together with the coarse `(H1)` `BP(n_0,1/2)` (supplied for legal diagonal SU(2) tori by quoted Cor. 166) and the consumer regularity inputs of repaired Theorem A′. Choose any `u=u_0+m>u_0`, put `C_{A,j}=u` for all `j`, and `C_{B,j}=B(u;n_{j-1})`. Then `S(n_j,n_{j-1};u,B(u;n_{j-1}))` holds by §2.1, and
\[
\Gamma_k\le\Gamma_\infty(u)=\prod_{j=0}^\infty B(u;2^j n_0)<\infty,
\]
so Cor. 102 gives
\[
BP(n_k,\varpi),\qquad
\varpi=\min\!\Big(\frac12,\frac1u\Big)\frac{1}{\Gamma_\infty(u)},\qquad
m_*^{imp}=\frac{\varpi}{16e^2\ell}\quad(\ell=n_0a_0)
\tag{4.1}
\]
(repaired Theorem A′; the older v7 factor `16/625` only weakens the constant). Taking `u=u^*` from §2.3 maximizes `\varpi`. This is `PROVED-CONDITIONAL` on `(M1)-(M3)`/`(M4)`, which remain `OPEN` for actual Wilson and its non-Wilson intermediate laws.

**Start index / validity.** The robust bound requires only `n_{j-1}>K_1`; if `n_0≤K_1`, restart the tower at `n_s=2^s n_0` with `s=min{j:2^j n_0>K_1}` (coarse side `n_0←n_s`, physical scale `\ell←2^s\ell`), or absorb finitely many initial split factors separately. The old Prop. 3 requires `n_{j-1}≥max(4,2K_1,K_0+2K_1)`; examples at `n_0=2` (`K_0,K_1`): `(0,0.1)` old start `j=1 (n=4)`, new `j=0 (n=2)`; `(0,1)` old `j=1`, new `j=0`; `(0,4)` both `j=2 (n=8)`; `(20,1)` old `j=4 (n=32)` due to `β≤2`, new `j=0 (n=2)` (`checks.py` §E). Restarting multiplies `\ell` by `2^s` and lowers `m_*^{imp}` by `2^s`.

### 4.2 Gap comparison and margin-to-target tables

Using `n_0=2,a=0,K_0=0` (row values from `checks.log` §E; `\ell=n_0`):

| `K_1` | old `\varpi` | old `m_*^{imp}` | new `\varpi` | new `m_*^{imp}` | old `\ell\cdot`Smith/m | new `\ell\cdot`Smith/m |
|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | `6.4157e-3` | `2.713e-5` | `1.6680e-1` | `7.054e-4` | 48.486 | 1.865 |
| 1.0 | `1.8574e-4` | `7.855e-7` | `4.8255e-2` | `2.041e-4` | 1674.795 | 6.446 |
| 1.0 (`K_0=1`) | `6.8329e-5` | `2.890e-7` | `2.0239e-2` | `8.560e-5` | 4552.565 | 15.370 |

Here `\ell\cdot`Smith/m is the dimensionless ratio `\log(3425/3416)/(m_*^{imp}\ell)` (Smith direct-chain gap constant `0.0026312/\ell` vs the Cor. 102 gap `\varpi/(16e^2\ell)`; *not* the same object-only a scale comparison, no implication claimed). On the common-admissible `n_0=4,K_1=2,K_0=0,a=0` tower (`\ell=4`), `m_*^{imp}` improves from `3.928×10^{-7}` to `1.020×10^{-4}` (`259.8×`), with the same ratio `6.446` to Smith's constant.

**Required `(K_0,K_1)` frontier for a target `\varpi_t` (`n_0=2,a=0`).** Old: `K_0^{\max,\rm old}=(n_0/2)(\min(0,-\log u_{\rm old})-\log\varpi_t)-K_{\rm rest}` (closed form; `u_{\rm old}` independent of `K_0`). New: `u_{\rm new}` is independent of `K_0`, and `\log\Gamma_\infty=\log G_1(u_{\rm new};K_1)+\sum_j\log(1+K_0/n_j)`; solve the strictly increasing equation `\sum_j\log(1+K_0/n_j)=\min(0,-\log u_{\rm new})-\log G_1-\log\varpi_t` by bisection. Negative `K_0^{\max}` means unreachable for `K_0≥0`; `None` means target exceeds the `K_0=0` maximum. Full table in `checks.log` §E (quoted exact frontier recomputation verifies `\varpi=\varpi_t` to `1e-8`):

| `K_1` | target `\varpi_t` | old `K_0^{\max}` | new robust `K_0^{\max}` |
|---:|---:|---:|---:|
| 0.125 | 0.25 | -0.5569 | 0.4704 |
| 0.125 | 0.10 | 0.3594 | 1.6799 |
| 0.25 | 0.25 | -1.6942 | 0.1756 |
| 0.25 | 0.10 | -0.7779 | 1.2943 |
| 0.25 | 0.05 | -0.0847 | 2.3549 |
| 0.50 | 0.10 | -2.7464 | 0.5563 |
| 0.50 | 0.05 | -2.0533 | 1.4609 |
| 0.50 | 0.02 | -1.1370 | 2.9505 |
| 0.50 | `2/137≈0.01460` | -0.8222 | 3.5464 |
| 1.00 | 0.02 | -4.6792 | 1.0156 |
| 1.00 | `2/137≈0.01460` | -4.3643 | 1.4477 |
| 1.00 | 0.01 | -3.9860 | 2.0188 |

**Interpretation.** The frontier quantifies exactly how large the unproved all-`f` inputs `(M1)` (`K_0`) and `(M2)` (`K_1`) may be while still reaching a target BP constant `\varpi_t`. The new closure roughly doubles the admissible `K_0` and extends reachability to parameter ranges (`K_1≥1/2`, target `\varpi_t≥0.02`) where the old bound was already negative for `K_0≥0`. For actual Wilson no all-`f` `K_0,K_1` with `1/n` decay is proved (`SDPI_GRAM_CLOSE` §4; only `O(\beta_W^2/n^2)` single-loop/dense-cover relative terms and scale-independent v7 bounds are known), so every entry in this table is an abstract margin requirement, not a Wilson estimate. `(M3)` (`α≤1+a`) is available at the top Wilson step only in the scale-independent form `α≤1+O(\beta_W)` (`QUOTE`); `(M4)` intermediate non-Wilson laws remain `OPEN`.

---

## 5. External comparison and credit

- **`bharathsrivats/fisher-lorentz-formalization` (Apache-2.0)** - as reported in the finite survey `the working archive` (`QUOTE`/`CLAIMED`, not independently replayed here): Lean 4 machine-checked Wilson area law and exponential clustering for `SU(N)`, every `d≥2`, at very strong coupling with the README theorem stated as `4n|\beta_W|<1` (664 theorems, zero `sorry`; its `YMStatement`/`YMReview` prototype is explicitly not the Clay problem). Comparison: this is a strong-coupling area-law/clustering bound at `\beta_W<1/(4n)` with no weak-coupling mass gap, no continuum limit, and no all-`f` Gram `(M1)-(M3)` constants; our result is conditional on `(M1)-(M3)` and propagates the optimized Gram margin to Cor. 102. Neither implies the other; no conflict; no files copied. (`checks.py` uses only our own exact-Fraction algebra.)
- **Certified rational-certificate practice:** Yi Yu, Zenodo `25530047` (exact rational certificates and two independent checkers for SU(3) plaquette bounds at `\beta=6`; no licence listed, **cite only, no files copied**; finite spacing, no continuum/gap). We adopt the exact-`Fraction` certificate style for all algebraic identities in `checks.py`; our additional inequalities are elementary rational algebra, not imported data.
- **Internal inputs:** report (Theorems 1-2 and old constants; corrected above), report (referee errata; agrees on boundary `K`), report (sharp 2×2 Gram closure `C_B^{\rm block}`, exact extremizer and `77/60` row; integrated in §2.2 and §C2), report (R9 card), report (external survey), report `SDPI_GRAM_CLOSE` (Lemma 2, Prop. 3, `(M1)-(M4)`), `WALLS_EQUIVALENCE` (Cor. 102, repaired Theorem A′).
- **External context credit (background/statement fidelity only; no mathematical input):** Shoal, `https://shoal.club/shoal/yang-mills-mass-gap` (issues #8 V-2 and #11 V-5; verification protocol, no gap proof); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson, no unique limit/no mass gap); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (cite only; no licence file; no files copied); rStation preprints (unrefereed AI preprints; cite URLs, no copying); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs/scalar QED3, adjacent dimension); ColinBundschu/mass-gap (Apache-2.0; in-progress Lean); scottnarmstrong/yang-mills-informalization (Apache-2.0) and hairer/humanise-yang-mills (CC-BY-4.0); Yi Yu Zenodo 25530047 (cite only); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788. None is used as a 4D SU(2) Wilson proof here.

---

## 6. Files, reproducibility, limitations and OPEN items

### Files
- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic, no external data; exact `Fraction` identities and `math` bisection for `NUMERICAL` optimizer tables; sections §A old optimizer/errata, §B new closure algebra/grid, §C new optimizer/threshold/table, §C2 report sharp closure integration, §D tower summability, §E Cor. 102/gap/frontier/start index.
- `checks.log` - captured `python3 checks.py` output, exit 0, **123 PASS / 0 FAIL**.

Reproduce:
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py > checks.log 2>&1
```

### Limitations and non-claims
1. **No actual 4D SU(2) Wilson theorem.** `(M1)` `\beta_0≤1+K_0/n`, `(M2)` `\kappa≤K_1/n`, `(M3)` `\alpha≤1+a` uniformly along the tower, and `(M4)` tower/tuning uniformity are unproved `OPEN` inputs (`SDPI_GRAM_CLOSE` §4; v7 only gives top-step scale-independent `O(\beta_W)` bounds). Nothing here proves diagonal `(H2)`, `BP` for actual Wilson, or a continuum mass gap.
2. **Robust vs sharp 2×2 closure.** The main optimizer uses the general Lemma-2 bound `δ²≤αβκ/(1-\kappa)`, valid for arbitrary Hilbert blocks. report's sharper `C_B^{\rm block}` assumes the exact `δ²=αβκ` relation of 2×2 blocks (or an equivalent rank-one-fibre hypothesis); its use for arbitrary blocks is `OPEN` and not claimed. The sharp 2×2 numbers are benchmarks only.
3. **Optimizer values are `NUMERICAL`.** The characterization (monotone equation, strict unimodality, exact `a=0` threshold `n_0/4`, exact boundary product) is `PROVED`; table entries and threshold values for `a>0` are floating bisection approximations to exact infinite products.
4. **Tower summability sharpness.** `pq>1` is the exact convergence threshold for the upper comparison series; divergence of `Γ_k` at `pq≤1` holds for the extremal sequence, not for every sequence satisfying only the upper inequality.
5. **Targets are conditional frontiers**, not Wilson bounds; the Smith gap comparison is a scale comparison of distinct objects, not an implication.

### OPEN / blockers
- **Actual Wilson `(M1)-(M4)` along the dyadic/polynomial tower:** `OPEN` (main blocker; no new Wilson estimate claimed).
- **Applicability of exact `δ²=αβκ` to general H2 blocks / Col. 102 towers:** `OPEN` (would replace robust `B` by report sharp `C_B^{\rm block}` and enlarge `\varpi` by `~1.02-1.31×` on tested rows).
- **`C_A^0=1` / zero-margin or `C_A^0→1` Gram closure:** `OPEN`/obstructed by `1/m` blow-up (report §3.2; report `R_{\max}(\theta)` looseness).
- **Polynomial towers with `q≤1` under an `O(1/n)` Gram excess:** not covered; `pq>1` requires `q>1` at `p=1` (or a stronger `p>1` excess bound, not available from Lemma 2).
- **Public submission:** pending below (`the release process/submit_public.py --wave report --slot report --theme block ...`); the public repository is never edited directly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
