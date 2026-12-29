# Finite-`n'` extremal weighted coherence in the product-Gaussian block-average testbed: the `n'=2` 4-star boundary `W=15887/32704` beats star8

## Integrator card

- **Claims / labels:**
  1. **PROVED (exact finite rational arithmetic, 4D straight-path `b=2` product-Gaussian no-wrap testbed).** At cube side `n'=2`, the outgoing 4-star support of four coarse straight paths has
     `R_coh = 15887/2063`, `L = 2063/8176`, `W = R_coh L/n'^2 = 15887/32704 (~0.48578)`.
     The special raw 8-star at `n'=2` has `N_I=47`, `C=65`, and
     `R_coh = 8372479/1048831`, `L = 1048831/5242624`, `W = 8372479/20970496 (~0.39925)`.
     Hence `W_4star(2) - W_star8_raw(2) = 927261199/10715923456 > 0`; the 4-star also exceeds the extrapolated star8 value `2/5`, and remains below the finite-`n'` upper bound `2n'/(n'+3)=4/5` with exact gap `51381/163520`.
     **Therefore star8 is not finite-`n'` extremal at `n'=2`.**
  2. **PROVED (exact closed form and crossing).** The full-Gram 4-star weighted value obeys
     `W_4(n') = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2n'^5 - n'^2/16)`,
     giving `15887/32704`, `1044495/1572608`, `3976709/5308224`, `67076111/83885056` at `n'=2,4,6,8`. The star8 law `2n'/(n'+8)` gives `2/3,6/7,1,10/9` at `n'=4,6,8,10`. Thus the 4-star dominates at `n'=2` and is dominated by star8 at every checked even `n' >= 4`.
  3. **PROVED within the stated finite search classes.** Over the 12-edge local pool `P = {(mu,0),(mu,-e_mu),(mu,e_mu) : mu=0..3}`, exhaustive exact evaluation of all `4095` nonempty subsets gives a unique maximum `W=15887/32704` at `n'=2` (outgoing 4-star; 15 subsets exceed `2/5`; runner-up `80671/180096`) and maximum `W=2/3` at `n'=4` (15 ties including star8). Deterministic mixed-degree hill climbs over `P` (800/150/40 proposals at `n'=2,4,6`) find no support above `15887/32704`, `2/3`, `6/7` respectively.
  4. **OPEN:** the global finite-`n'` maximum over all supports and all multi-indices; finite-`beta_W` all-order actual 4D SU(2) Wilson coherence, weighted coherence, seams/common-mode, M2, mass gap and Clay. No actual-Wilson statement is claimed here.
- **Scope:** exact finite-dimensional product-Gaussian product-law testbed on the 4D straight-path `b=2` no-wrap cube geometry, pure-Python 3 standard library, exact `Fraction` arithmetic, deterministic, no file reads. Product-Gaussian sharp constant `K_W^*=2` and diagonal coherence `R_coh<=n'^3` are prior results; this report adds finite-`n'` extremal/boundary values only and does not alter any actual-Wilson bound.
- **Constants:** `W_4star(2)=15887/32704`, `R_coh=15887/2063`, `L=2063/8176`, diagonal-only `W_diag=16399/32704` (refuted); `W_star8_raw(2)=8372479/20970496`; `W_4star(4)=1044495/1572608`, `W_4star(6)=3976709/5308224`, `W_4star(8)=67076111/83885056`; exact gap to raw star8 `927261199/10715923456`; exact gap to `2/5` `14027/163520`; upper gap `51381/163520`; runner-up `80671/180096`; collinear `n'=2` `R=24/11`, `L=11/60`, `W=1/10`.
- **Files:** `certify.py`, `certify.log` (`TOTAL PASS=21 FAIL=0`, all corruption tests detected; deterministic, exact `Fraction`, pure stdlib). Run `python3 certify.py > certify.log`.
- **One-line public summary:** Exact finite-`n'` full-Gram computation shows the 4-star weighted coherence at `n'=2` is `15887/32704`, strictly larger than the special 8-star value `8372479/20970496` and the star8-law value `2/5`, while exhaustive 12-edge local-pool searches confirm the 4-star maximum at `n'=2` and star8 (`2/3`) at `n'=4`.
- **Opening exploited:** the prior finite-`n'` full-Gram extremal opening left open after the sharp global constant `K_W^*=2` and the finite-`n'` upper bound `2n'/(n'+3)` were proved; the special raw 8-star value at `n'=2` had been recorded without deciding whether star8 is the finite-`n'` maximizer.
- **Ledger item moved:** finite-`n'` boundary/testbed-boundary item gains the exact `n'=2` extremal boundary value and the explicit correction that star8 is not extremal at `n'=2`; weighted-coherence finite-`n'` bracket gains lower bound `K_W(2) >= 15887/32704` with upper `4/5` and an exhaustive local-pool table at `n'=2,4`. Global finite-`n'` maxima and actual-Wilson all-order targets remain open.

---

## 1. Exact full-Gram engine

For the 4D straight-path `b=2` product-Gaussian block-average testbed, a finite support `S` consists of coarse straight paths `e=(mu,z)` with two half-sites `p0=2z` and `p1=p0+e_mu` (unit vector in direction `mu`) on a legal no-wrap torus; a cube anchor `x` of side `n'` (even `>=2`) contains a half-site `p` iff `x_j <= p_j <= x_j+n'-1` for all `j=0..3`. For multi-index `m_e >=1`, put `p_e=2^{-m_e}` and `p_A=prod_{e in A} p_e`.

Anchors partition into `N_I` inside anchors (some path has both half-sites inside) and cut states `(A_x,sigma_x)`. With state counts `N_{A,sigma}`, `N_A=sum_sigma N_{A,sigma}`, `C=sum_{A!=empty} N_A`, the exact full cross-`A` Gram identities are
```
N = sum_{s,t} N_s N_t [ p_{A_s u A_t} 1{agree on A_s cap A_t} - p_{A_s} p_{A_t} ],
D = sum_A p_A(1-p_A) N_A,
T_0 = N_I + sum_A (1-p_A) N_A,
R_coh = N/D,   L = D/T_0,   W = N/(n'^2 T_0) = R_coh L/n'^2.
```
`certify.py` implements this engine from the definitions with exact `Fraction` arithmetic. The diagonal-only numerator `N_diag = sum_A [p_A sum_sigma N_{A,sigma}^2 - p_A^2 N_A^2]` is kept only to detect the known erratum.

## 2. The `n'=2` 4-star boundary beats star8

**Proposition 1 (exact finite arithmetic).** At `n'=2` with `m_e=1`:
1. The outgoing 4-star `S_4 = {(mu,(0,0,0,0)) : mu=0..3}` has `N_I=15`, `C=33`,
   ```
   R_coh = 15887/2063,   L = 2063/8176,   W = 15887/32704,
   ```
   while the diagonal-only formula gives `W_diag = 16399/32704` (refuted).
2. The raw 8-star `S_8` has `N_I=47`, `C=65`, `R_coh=8372479/1048831`, `L=1048831/5242624`, `W=8372479/20970496`.
3. Exact comparisons:
   ```
   W_4star(2) - W_star8_raw(2) = 927261199/10715923456 > 0,
   W_4star(2) - 2/5            = 14027/163520 > 0,
   4/5 - W_4star(2)            = 51381/163520 > 0.
   ```
Thus star8 is not the `n'=2` maximizer, and its extrapolated law value `2/5` is below the 4-star value. The repaired upper bound `2n'/(n'+3)=4/5` is not saturated at `n'=2`.

**4-star closed form and crossing.** Direct evaluation at `n'=2,4,6,8` matches
```
W_4(n') = (n'^6 - n'^3/4 + 15/256) / (n'^6 + 2n'^5 - n'^2/16).
```
Hence the 4-star dominates at `n'=2` and is dominated by star8 at every checked even `n' >= 4`:

| `n'` | `W_4star` | `W_star8` | `W_star8_raw` | upper `2n'/(n'+3)` |
|---:|---:|---:|---:|---:|
| 2 | **15887/32704** (~0.48578) | 2/5 extrapolated | **8372479/20970496** (~0.39925) | 4/5 |
| 4 | 1044495/1572608 | **2/3** | - | 8/7 |
| 6 | 3976709/5308224 | **6/7** | - | 4/3 |
| 8 | 67076111/83885056 | **1** | - | 16/11 |
| 10 | - | **10/9** | - | 20/13 |

## 3. Exhaustive finite local-pool extremal tables and hill climbs

The 12-edge local pool `P = {(mu,(0,0,0,0)), (mu,-e_mu), (mu,e_mu) : mu=0..3}` contains the outgoing 4-star, the incoming 4-star (second shell of star8), and the next collinear extension in each axis.

**Exhaustive exact search over all 4095 nonempty subsets (unit degrees):**
- `n'=2`: unique maximum `W=15887/32704` at the outgoing 4-star; 15 subsets exceed `2/5`; best non-4-star runner-up `80671/180096 (~0.44793)`.
- `n'=4`: maximum `W=2/3`, attained by 15 supports including star8; no subset exceeds `2/3`.

**Deterministic mixed-degree hill climbs over `P` (fixed seeds, degrees `m_e in {1,2,3}`, supports up to 14 edges):**
- `n'=2`, 800 proposals: best `15887/32704` at the outgoing 4-star, all `m_e=1`;
- `n'=4`, 150 proposals: best `2/3` at star8, all `m_e=1`;
- `n'=6`, 40 proposals: best `6/7` at star8, all `m_e=1`.

**Scope guard.** These are exact finite computations over the stated pool/proposal classes; they do not prove a global finite-`n'` maximum over all supports and multi-indices. They certify the new `n'=2` boundary value, the failure of star8 extremality at `n'=2`, the finite local-pool maxima, and that degree inflation does not improve the 4-star at `n'=2` (`m=2` gives `3141887/10484736 < 15887/32704`).

## 4. Certificate and corruption tests

`python3 certify.py > certify.log` yields **`TOTAL PASS=21 FAIL=0`**, `ALL CERTIFICATE CHECKS PASSED` (deterministic, pure stdlib, exact `Fraction`, no file reads).

- **A (11 checks):** 4-star closed-form regression at `n'=2,4,6,8`; exact `n'=2` values; `n'=4` full-vs-diagonal erratum; star8 law at `n'=4,6,8,10`; star8 special `n'=2` values; dominance and exact gaps; crossing check; boundary formula identities; collinear `n'=2` `24/11,1/10,11/60`.
- **B (3):** exhaustive 4095-subset pool at `n'=2` (unique maximum, runner-up, count above `2/5`); exhaustive pool at `n'=4` (maximum `2/3`).
- **C (3):** deterministic mixed-degree hill climbs at `n'=2,4,6` do not exceed the stated maxima.
- **D (4 corruption tests, all detected):** diagonal-only numerator gives `16399/32704`; tampering `n'=2` 4-star to `2/5` or raw star8 value breaks strict dominance; using the star8 law `2/5` at `n'=2` fails equality with raw star8; degree inflation `m=2` at `n'=2` lowers `W` to `3141887/10484736`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
