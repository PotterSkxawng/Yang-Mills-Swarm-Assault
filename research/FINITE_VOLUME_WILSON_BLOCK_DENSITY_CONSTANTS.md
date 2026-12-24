# Integrator card

- **Claims / labels:** (1) Exact cubical-block plaquette count `N_P(B)=6 n'^2(n'+1)^2` for `1<=n'<N` on a 4D periodic torus of side `N`, and `N_P(B)=6N^4` for the whole torus: `PROVED` exact finite-volume combinatorics (enumerated and certified). (2) Shape-independent bound `N_P(B)<=24 n'^4` for any block `B` of `n'^4` sites: `PROVED`; sharp on scattered blocks, with explicit constructions attaining `24 n'^4`. (3) Sharpened finite-volume Wilson block-density floor: `rho_B >= exp(-12 beta n'^2(n'+1)^2)` for cubical blocks (`1<=n'<N`), `rho_B >= exp(-48 beta n'^4)` for arbitrary blocks, and `rho_B >= exp(-12 beta N^4)` for the whole torus: `PROVED` finite volume; improves the inherited `exp(-768 beta n'^4)` by a uniform factor 16 and asymptotically by factor 64 for cubes. (4) The inherited `kappa=infinity` obstruction to a positivity-only density floor survives with the improved constant: `PROVED` finite-volume/abstract obstruction (not an actual-Wilson no-go). (5) Inherited weighted conditional-expectation/operator-representative constants rechecked on exact rational partitions: `PROVED` finite/abstract, no change.
- **Scope:** Exact finite-volume 4D SU(2) Wilson action combinatorics and the resulting bounded-action density inequality, plus finite-partition weighted-norm audits. No actual 4D SU(2) Wilson RG density floor, `(I1)`, extended `(I1)`, OPE subtraction, `(I2)`, reconstruction or mass-gap theorem is claimed; all such actual-Wilson inputs remain `OPEN`.
- **Constants:** `N_P(cube)=6 n'^2(n'+1)^2`; `N_P(B)<=24 n'^4`; density exponents (coefficients of `-beta`) `12 n'^2(n'+1)^2` (cube), `48 n'^4` (arbitrary block), `768 n'^4` (inherited). Ratios `E_old/E_gen=16`, `E_old/E_cube=64 n'^2/(n'+1)^2` (16 at `n'=1`, increasing to 64). In terms `s=1/n'`, cubical exponent is `12 s^{-4}(1+s)^2 <= 48 s^{-4} <= 768 s^{-4}`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=126 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Exact enumeration of 4D Wilson block plaquettes sharpens the finite-volume block-density lower bound from `exp(-768 beta n'^4)` to `exp(-12 beta n'^2(n'+1)^2)` for cubical blocks (`exp(-48 beta n'^4)` for arbitrary blocks) while preserving the positivity-only `kappa=infinity` obstruction.
- **Opening exploited:** The inherited finite-volume Wilson block-density theorem `rho_B >= exp(-768 beta n'^4)`, obtained by counting links through an inflated `(n'+1)^4`-vertex box (`N_P<=24(n'+1)^4<=384 n'^4`), together with its `kappa=infinity` consequence and the finite-state weighted conditional-expectation/operator-representative dictionary.
- **Ledger item moved:** Weighted density-floor / operator-representative-bound target for actual Wilson: the finite-volume density-floor constant is certified and improved by a factor 16 uniformly (asymptotically 64 for cubical blocks), the combinatorial bound is shown sharp for scattered blocks, and the inherited constant is recorded as valid but loose. The actual Wilson RG density/operator-representative floor itself remains `OPEN`.

---

## 1. Setup and inherited constant

Let `T_N^4 = (Z/NZ)^4` with `N>=2`, vertices `V`, unit links, and anchored plaquettes `(x; mu, nu)` (`x in V`, `1<=mu<nu<=4`); there are `6N^4` anchored plaquette terms. For `SU(2)` links, the Wilson action is
`S(U) = beta sum_p (1 - (1/2) Tr U_p)`, with `s_p := 1 - (1/2) Tr U_p in [0,2]` because `Tr U_p in [-2,2]`.

Let `B subset V` be a block of `n'^4` sites and `U_B` the links with at least one endpoint in `B`. Conditioning on the complement links, let `N_P(B)` be the number of anchored plaquettes containing at least one link of `U_B`, `S_B` the sum of `beta s_p` over those plaquettes, and `Z_B = integral exp(-S_B) dU_B` over product Haar. Then `e^{-2 beta N_P(B)} <= S_B <= 0` implies `e^{-2 beta N_P(B)} <= Z_B <= 1` and
`e^{-2 beta N_P(B)} <= Z_B^{-1} <= e^{2 beta N_P(B)}`, hence
`e^{-2 beta N_P(B)} <= rho_B := e^{-S_B}/Z_B <= e^{2 beta N_P(B)}`. (1)

The inherited bound (from the seed report's finite-volume block-density theorem) counts links touching an inflated box: `|links touching B| <= 4(n'+1)^4`, each link lies in 6 plaquettes, so `N_P(B) <= 24(n'+1)^4 <= 384 n'^4`, giving `rho_B >= exp(-768 beta n'^4)`. The intermediate inequality `(n'+1)^4 <= 16 n'^4` is sharp at `n'=1`, but that is only arithmetic sharpness; the plaquette count itself is far from sharp (at `n'=1`, `N_P=24`, not `384`).

## 2. Exact plaquette counts

**Lemma 1 (vertex incidence).** On `T_N^4` with `N>=2`, every vertex belongs to exactly `24` anchored plaquettes (`6` orientation pairs times `4` corners of a plaquette).

**Proof.** For each pair `mu<nu`, an anchored plaquette with anchor `x` has vertex set `{x, x+e_mu, x+e_nu, x+e_mu+e_nu}`; for a fixed vertex `v` there are exactly four anchors `x` placing `v` at one of these four corners (distinct modulo `N>=2`). `q.e.d.`

**Theorem 1 (shape-independent bound).** For every `B subset V` with `|B|=n'^4`,
`N_P(B) <= 24 n'^4`, hence `rho_B >= exp(-48 beta n'^4)`. (2)

**Proof.** A plaquette contains a link of `U_B` iff one of its vertices is an endpoint of that link, hence iff its vertex set meets `B` (if a vertex `v in B` lies on the plaquette, the two plaquette links at `v` lie in `U_B`). Therefore `N_P(B)` is the size of the union of the 24-plaquette stars of the vertices in `B`. Lemma 1 and the union bound give `N_P(B) <= 24|B| = 24 n'^4`. Insert into (1). `q.e.d.`

**Theorem 2 (exact cubical block count).** Let `B` be a translate of `{0,...,n'-1}^4`.
- If `1<=n'<=N-1`, then `N_P(B) = 6 n'^2(n'+1)^2`, hence
  `rho_B >= exp(-12 beta n'^2(n'+1)^2)`. (3)
- If `n'=N` (whole torus), then `N_P(B)=6N^4`, hence `rho_B >= exp(-12 beta N^4)`.

**Proof.** For an orientation pair `(mu,nu)`, the two fixed coordinates outside `{mu,nu}` must lie in the projection of `B`, giving `n'^2` choices. In the `(mu,nu)` plane, the anchored square with lower corner `(x_mu,x_nu)` meets `{0,...,n'-1}^2` iff each plane coordinate lies in `{-1,0,...,n'-1}` (mod `N`), which has `n'+1` values when `1<=n'<=N-1`; hence `(n'+1)^2` plane anchors. Summing the `6` pairs gives `6 n'^2(n'+1)^2`. For `n'=N` every anchored plaquette meets `B`, giving `6N^4`. Insert into (1). `q.e.d.`

**Corollary (comparison with the inherited constant).** For all `n'>=1`,
`12 n'^2(n'+1)^2 <= 48 n'^4 <= 768 n'^4`, and in terms of `s=1/n'`:
`exp(-12 beta n'^2(n'+1)^2) = exp(-12 beta s^{-4}(1+s)^2) >= exp(-48 beta s^{-4}) >= exp(-768 beta s^{-4})`.
Thus the density lower bound improves by a factor at least `16` uniformly, and by `64 n'^2/(n'+1)^2 -> 64` for large cubical blocks.

## 3. Sharpness of the combinatorial bounds

**Theorem 3 (scattered sharpness).** Fix `m>=1` and `N=4m`; put `B={0,4,...,4(m-1)}^4`, a set of `m^4` sites. Any two distinct sites have graph distance at least 4, so no anchored plaquette contains vertices from two different stars. Hence the stars are pairwise disjoint and `N_P(B)=24 m^4`. Thus the constant `24` in Theorem 1 cannot be improved for arbitrary blocks.

For cubical blocks, the exact values are `24, 216, 864, 2400, ...` for `n'=1,2,3,4,...`, far below the old box bound `24(n'+1)^4` (Table 1). The density inequality (1) is a lower bound obtained from the worst-case action; Theorem 3 sharpens the counting input, not the action saturation constant.

| `n'` | exact `N_P(cube)` | `24 n'^4` | `24(n'+1)^4` (old box) |
|---:|---:|---:|---:|
| 1 | 24 | 24 | 384 |
| 2 | 216 | 384 | 1944 |
| 3 | 864 | 1944 | 6144 |
| 4 | 2400 | 6144 | 15000 |
| 5 | 5400 | 15000 | 31104 |
| 6 | 10584 | 31104 | 57624 |

Table 1. Exact cubical `N_P=6 n'^2(n'+1)^2` versus the general union bound and the inherited link-box bound.

## 4. Sharpened density-exponent table

Write `E_old=768 n'^4`, `E_gen=48 n'^4`, `E_cube=12 n'^2(n'+1)^2` for the coefficients of `-beta`. Table 2 records exact integer/fraction comparisons (checked in `checks.py`).

| `n'` | `E_old` | `E_gen` | `E_cube` | `E_old/E_cube` |
|---:|---:|---:|---:|---:|
| 1 | 768 | 48 | 48 | 16 |
| 2 | 12288 | 768 | 432 | 256/9 |
| 3 | 62208 | 3888 | 1728 | 36 |
| 4 | 196608 | 12288 | 4800 | 1024/25 |
| 5 | 480000 | 30000 | 10800 | 400/9 |
| 6 | 995328 | 62208 | 21168 | 2304/49 |
| 7 | 1843968 | 115248 | 37632 | 49 |
| 8 | 3145728 | 196608 | 62208 | 4096/81 |

Table 2. Exact density exponents `rho_B >= exp(-E beta)`.

For the coarse block `n'=2n` used in the `kappa=infinity` discussion, `E_cube=48 n^2(2n+1)^2` versus inherited `E_old=12288 n^4` (asymptotically `192 beta n^4` vs `12288 beta n^4`: factor 64). The exact finite-`s` inequality `E_cube s^4=12(1+s)^2 <= 48` for `s=1/n'<=1` holds with equality only at `s=1`.

## 5. Effect on the `kappa=infinity` obstruction

In the inherited deterministic channel model, a floor `w_j >= exp(-c s_j^{-4})` has `g(s)=1/w_min(s) >= exp(c s^{-4})`, so `log g(s)/log(1/s) >= c s^{-4}/log(1/s) -> infinity`; equivalently `kappa_*=infinity`, and the `j=0` channel term `a g(a)` diverges faster than any power. The sharpened bound replaces the constant `c=768 beta` by `c=12 beta` for cubical blocks (asymptotically, and `c=48 beta` uniformly for `s<=1`), but the `exp(c s^{-4})` shape and the `kappa=infinity` conclusion are unchanged. Hence the same obstruction holds: bounded-action Gibbs positivity alone cannot supply a finite-`kappa` (`kappa<1`) density floor; any viable actual-Wilson floor must use additional RG cancellation or a different weighted norm. This is not an actual-Wilson no-go: the actual Wilson density/operator-representative floor remains `OPEN`.

## 6. Inherited weighted / operator-representative constant audits

Exact rational finite-partition checks confirm the inherited dictionary used by the density-floor reduction:
- For finite `G`-atoms with masses `p_A` and nonnegative `G`-measurable weights `w_A`, the weighted pointwise-domination / `L^1 -> L^infinity` constant is `C_WPD=max_A w_A/p_A`, the centered `L^1` constant is `C_WPD/2`, and the `L^2 -> L^2` constant is `max_A w_A`. Table 3 lists exact values on four partitions, each attained at an explicit maximizing atom (`checks.log` F1-F3).
- Uncentered `L^p` floor feasibility `w_A>=f` with constant `C` is equivalent to `p_A >= (f/C)^p`. At `f=1, C=2`: `p_A=1/100` fails both `p=1` and `p=2`; `p_A=1/4` fails `p=1` and passes `p=2`; `p_A=1/2` passes both; `p=infinity` gives `C=max w` with no atom-mass factor, so an `L^infinity` representative supplies no density floor. This rechecks the inherited `L^1`-versus-`L^2`/`L^infinity` distinction.
- On balanced `m`-ary depth-`3` towers (`m=2,3,4`), `p_j CP_{j,N}=m^{-N}` exactly at every level; on the uneven 3-child split `(1/2,1/4,1/4)`, `CP=sum rho^2=3/8 >= 1/3`. These match the inherited tower-martingale arithmetic.

| partition | `C_WPD` | squared `L^1->L^2` constant | `L^2->L^2` |
|---|---:|---:|---:|
| masses `(1/100,99/100)`, weights `(1,1)` | 100 | 100 | 1 |
| masses `(1/4,3/4)`, weights `(1,1)` | 4 | 4 | 1 |
| uniform 3 atoms, weights `(1,2,1/2)` | 6 | 12 | 2 |
| masses `(1/2,1/4,1/8,1/8)`, weights `(1,1/2,1/4,3/4)` | 6 | 9/2 | 1 |

Table 3. Exact finite-partition weighted conditional-expectation constants.

## 7. Certified checks and reproducibility

`checks.py` is a deterministic pure Python 3 stdlib script (no file reads, no third-party imports, exact `Fraction`/integer arithmetic; only bitmask popcount via `bin(x).count("1")` for Python 3.8 compatibility). `checks.log` records **TOTAL PASS=126 FAIL=0** across:
- **A (12 checks):** global enumeration of all anchored plaquettes on `N=2,3,4`: totals `6N^4` (`96,486,1536`), every site in exactly 24, local/global incidence sets identical, total incidences `24N^4`.
- **B (18 checks):** exact `N_P=6n^2(n+1)^2` for all `n<N` on `N=2,3,4,5`, with all `16/81/256` translations on `N=2,3,4` and 256 deterministic translations on `N=5`; whole-torus count `6N^4`.
- **C (4 checks):** exhaustive all `65535` nonempty subsets of the `N=2` torus: every subset obeys `N_P <= min(24|B|, 96)`; singleton count 24, full torus 96. Max `N_P` by size `k=1..16`: `24,48,68,88,96,96,96,96,96,96,96,96,96,96,96,96`.
- **D (12 checks):** scattered constructions `m=1..4` on `N=4m` attain `N_P=24m^4` (`24,384,1944,6144`) with pairwise disjoint site stars.
- **E (44 checks):** exact integer/fraction exponent comparisons `E_cube<=E_gen<=E_old`, ratio identities, `n'=2n` coarse-block table, and `s=1/n'` identities `E_cube s^4=12(1+s)^2<=48<=768` for `n'=1..8`.
- **F (36 checks):** finite-partition weighted-norm constants (Table 3), `L^p` floor feasibility, `L^infinity` no-floor audit, balanced `m`-ary tower `q=p_j CP=m^{-N}` (`m=2,3,4`, `N=3`) and the uneven 3-child `CP=3/8`.
- **G:** summary lines.

Run `python3 checks.py`; exit code 0 iff `FAIL=0`.

## 8. Relation to the ledger and remaining open leaves

- **What changed:** The finite-volume Wilson block-density lower bound, previously `exp(-768 beta n'^4)`, is certified as `exp(-12 beta n'^2(n'+1)^2)` for cubical blocks (`1<=n'<N`) and `exp(-48 beta n'^4)` for arbitrary `n'^4`-site blocks, with exact exhaustive enumeration and sharp scattered-block constructions. The inherited constant is valid but loose; the parenthetical "sharp at `n'=1`" applies only to `(n'+1)^4<=16n'^4`, not to `N_P` or the density exponent (`N_P(1)=24`). The inherited `kappa=infinity` obstruction survives with constant reduced from `768 beta` to `12 beta` (asymptotically for cubes; `48 beta` uniformly in `s<=1`).
- **What did not change:** the actual 4D SU(2) Wilson RG density/operator-representative floor, `(I1)` and extended `(I1)`, exact OPE subtraction, `(I2)`, Ward/F3, scalar reconstruction, mass gap, and Clay problem remain `OPEN`. This report contributes an exact finite-volume sharpening and a reproducible certified table, not an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
