# Certified Finite-Coupling Cumulants of the 4D SU(2) Wilson Six-Plaquette Star Kernel and a C4 Sign-Change Threshold

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Central star-kernel reduction: for one link shared by the six incident plaquettes on a 4D torus (L>=4), with canonical weight `w_beta(U)=exp((beta/2) chi_{1/2}(U))`, `x=beta/2`, central outer transports `A_k=eps_k I` give `W_x=F(x sum eps_k)`, `F(y)=I_1(2y)/y`; central m-plaquette mixed cumulants `C_m(x)=sum_{k=0}^m (-1)^k C(m,k) G((6-2k)x)`, `G=log F` | `PROVED` (exact algebra/series) | actual finite-torus 4D SU(2) Wilson local single-link star kernel; not continuum or mass gap | Sec. 2; certify.py A |
| General leading formula `C_m(x)=m! 2^m g_m x^m + O(x^{m+2})` for even `m>=2`, `g_m=[y^m]log F(y)`; values `C2~4x^2`, `C4~-16x^4`, `C6~320x^6`; `M6=5` and `C6[6]=320` | `PROVED` | exact rational series through degree 28 | Sec. 2; certify.py A |
| Certified signs at canonical `beta=1,2,4` (`x=1/2,1,2`): `C2>0`, `C6>0`; `C4(1)<0<C4(2),C4(4)`; comparison `beta=1/2` has `C2>0, C4<0, C6>0` | `PROVED` (exact rational intervals plus independent product-sign checks) | actual finite-torus 4D SU(2) Wilson local star kernel at finite coupling | Sec. 3; certify.py C |
| C4 sign-change root bracket: `x4 in [0.631582943, 0.631582944]`, canonical `beta4=2x4 in [1.263165886, 1.263165888]` | `PROVED` (intermediate value theorem plus certified endpoint intervals) | actual finite-torus 4D SU(2) Wilson central 4-point cumulant; approximate `0.631582943224...` is numerical corroboration only | Sec. 4; certify.py D |
| Coupling-convention correction: an earlier unreported certificate used `beta_W=4x`; the canonical convention fixes `beta=2x`. Its `x=1/4,1/2,1` are canonical `beta=1/2,1,2`, not `1,2,4`; all its numerical x-values replicate | `ERRATUM` (audit flag; numbers survive, labels corrected; canonical `beta=4` point added) | convention and statement fidelity only | Sec. 5 |
| Actual 4D SU(2) Wilson continuum existence, thermodynamic limit, mass gap and Clay problem | `OPEN` | actual target | no continuum, mass-gap or Clay claim here |

- **Constants:** `w_beta(U)=exp((beta/2) chi_{1/2}(U))`, `chi_{1/2}=Tr_fund=2 cos(theta)`, `x=beta/2`; `F(y)=I_1(2y)/y`; `G(y)=log F(y)=1/2 y^2 - 1/24 y^4 + 1/144 y^6 - 1/720 y^8 + ...`; `C2=4x^2-100/3 x^4+2408/9 x^6-...`; `C4=-16x^4+640/3 x^6-9856/5 x^8+...`; `C6=320x^6-3584x^8+163072/5 x^10-...`; `M6=5`, `delta6=46080`; `x4` bracket `[0.631582943,0.631582944]`, canonical `beta4` bracket `[1.263165886,1.263165888]`; certificate SHA-256 `4d3a91aca1a34f61a9a439b11c0bd512706a9335fbdfb764a07c0cfcaff70c8e`.
- **One-line public summary:** Exact rational interval computation certifies finite-coupling six-plaquette connected cumulants of the 4D SU(2) Wilson single-link star kernel at beta 1, 2 and 4, locates the 4-point sign-change threshold at beta approximately 1.263165886, and corrects a factor-two coupling mislabel in an earlier unreported certificate.
- **Opening exploited:** an earlier star-fusion computation left unreported after an early combinatorics assertion failure, together with the small-coupling single-link Wilson-closure no-go and the canonical single-plaquette coupling convention of earlier reports.
- **Result and change:** the central star-kernel connected cumulants are now certified at canonical `beta=1,2,4` on the actual finite-torus Wilson local kernel, and the 4-point central coupling has a certified sign change at canonical `beta4 in [1.263165886, 1.263165888]`.

---

## 1. Result in context

Integrating one link `g` out of the actual 4D SU(2) Wilson weight on a finite torus of side `L>=4` produces a six-plaquette star kernel

```
W_x(A_1,...,A_6) = int_{SU(2)} dg prod_{k=1}^6 exp(x chi_{1/2}(g A_k)),
```

where `A_k` are the six outer three-link transports. Earlier work proved that the full single-link marginal is not of single-plaquette Wilson form for all sufficiently small nonzero `beta`, using the order-`beta^2` six-link-loop Fourier coefficient. That left open a finite-coupling explicitly evaluated obstruction and exact connected star couplings near `beta=1`.

An earlier computational opening computed the central-sign slice `A_k=eps_k I`, `eps_k in {+1,-1}`, but never filed a report and used a coupling label `beta_W=4x` that is a factor 2 larger than the canonical project convention. This report independently reimplements the computation from scratch, confirms all its numerical x-values, fixes the convention, adds canonical `beta=4`, proves the general leading-coefficient formula, and locates a certified sign-change bracket for `C4`.

---

## 2. Exact star-kernel identities (`PROVED`)

### 2.1 Geometry and kernel

Let `Lambda_L=(Z/LZ)^4`, `L>=4`, and fix a link `e`. Each link lies in `2(4-1)=6` elementary plaquettes. For each incident plaquette `p=1,...,6`, write its holonomy as `g A_p`. With canonical Wilson weight `w_beta(h)=exp((beta/2) chi_{1/2}(h))` and `x=beta/2`, the remaining-link weight after integrating `g` is

```
Z_g(A_1,...,A_6) = int_{SU(2)} dg prod_{p=1}^6 exp(x chi_{1/2}(g A_p)).
```

For central outer transports `A_p=eps_p I`, invariance gives `chi_{1/2}(g eps_p I)=eps_p chi_{1/2}(g)`, hence

```
Z_g(eps_1 I,...,eps_6 I) = int dg exp(x chi_{1/2}(g) sum_p eps_p) = F(x sum_p eps_p),
F(y) = I_1(2y)/y = sum_{m>=0} y^{2m}/(m!(m+1)!).
```

`F` is entire, even and strictly positive on the real axis, so `G(y)=log F(y)` is real-analytic and even on `R`.

### 2.2 Central mixed cumulants and leading formula

For `m in {1,...,6}` define the mixed central difference over the first `m` signs (remaining `6-m` signs held at `+1`):

```
C_m(x) = sum_{k=0}^m (-1)^k binom(m,k) G((6-2k)x).
```

Explicitly:

```
C2(x) = G(6x) - 2G(4x) + G(2x),
C4(x) = G(6x) - 4G(4x) + 7G(2x),
C6(x) = 2 (G(6x) - 6G(4x) + 15G(2x)).
```

If `log Z_g` on the central slice were additive over the six incident plaquettes (a sum of one-plaquette functions, in particular any single-plaquette Wilson form restricted to the slice), every mixed difference of order `m>=2` would vanish. Nonzero `C_m` is therefore an exact finite-coupling measure of non-additive multi-plaquette coupling in the actual Wilson star kernel.

Exact rational series through degree `D=28` (two independent log algorithms agree) give:

```
G(y)  = 1/2 y^2 - 1/24 y^4 + 1/144 y^6 - 1/720 y^8 + 13/43200 y^10 - 11/161280 y^12 + ...
C2(x) = 4 x^2 - 100/3 x^4 + 2408/9 x^6 - 19360/9 x^8 + 11856416/675 x^10 - 1315600/9 x^12 + ...
C4(x) = -16 x^4 + 640/3 x^6 - 9856/5 x^8 + 762112/45 x^10 - 15108544/105 x^12 + ...
C6(x) = 320 x^6 - 3584 x^8 + 163072/5 x^10 - 1982464/7 x^12 + 153954944/63 x^14 + ...
```

**General leading formula (`PROVED`).** For even `m>=2`, `G(y)=sum_{r>=1} g_{2r} y^{2r}`. The `m`-th finite difference at spacing 2 kills all powers below `y^m` and maps `y^m` to `m! 2^m g_m x^m`, so

```
C_m(x) = m! 2^m g_m x^m + O(x^{m+2}).
```

For `m=2,4,6`: `C2[2]=2!*4*1/2=4`, `C4[4]=4!*16*(-1/24)=-16`, `C6[6]=6!*64*(1/144)=320`, checked exactly. The `C6` leading coefficient matches the SU(2) fusion identity `C6[6]=(delta6/6!)*M6=64*5=320`, with `M6=dim Inv(V_{1/2}^{tensor 6})=5` computed independently by CG recursion and by the Catalan/binomial formula `binom(6,3)-binom(6,2)=5`, and `delta6=sum_{k=0}^6 (-1)^k binom(6,k)(6-2k)^6=46080`.

### 2.3 Independent torus geometry

Enumeration on `Lambda_L` for `L=4,5,6` gives `6L^4` total plaquettes, exactly `6` incident to a fixed link, `18` distinct outer links, each plaquette contributing `3` outer links, and the six outer-link sets pairwise disjoint. At `L=4`: `1536` plaquettes, `6` incident, `18` outer links; `L=5`: `3750/6/18`; `L=6`: `7776/6/18`.

---

## 3. Certified finite-coupling signs at canonical `beta=1,2,4` (`PROVED`)

All interval bounds below are exact rational outward enclosures (positive-term geometric tail bounds for `F`, exact atanh-series bounds for `log`, outward rounding on a `10^-14` grid). Each sign is independently confirmed by an exact product-sign certificate: `C2=log(F(6x)F(2x)/F(4x)^2)`, `C4=log(F(6x)F(2x)^7/F(4x)^4)`, `C6=2log(F(6x)F(2x)^15/F(4x)^6)`.

| Canonical `beta` | `x=beta/2` | `C2(x)` certified interval | `C4(x)` certified interval | `C6(x)` certified interval | Signs `(C2,C4,C6)` |
|---:|---:|---|---|---|---|
| `1/2` | `1/4` | `[0.16333357259230, 0.16333357259237]` | `[-0.02994021608538, -0.02994021608515]` | `[0.04356876275032, 0.04356876275118]` | `(+,-,+)` |
| `1` | `1/2` | `[0.31180508045372, 0.31180508045377]` | `[-0.07356891534564, -0.07356891534545]` | `[0.93865207189460, 0.93865207189534]` | `(+,-,+)` |
| `2` | `1` | `[0.38957406894091, 0.38957406894095]` | `[0.69041062489113, 0.69041062489125]` | `[8.32285603583518, 8.32285603583562]` | `(+,+,+)` |
| `4` | `2` | `[0.41379389562236, 0.41379389562240]` | `[4.86068785376872, 4.86068785376884]` | `[37.03457553438712, 37.03457553438756]` | `(+,+,+)` |

**Consequence.** At canonical `beta=1,2,4` the six-plaquette central slice of the actual 4D SU(2) Wilson star kernel has nonzero connected 2-, 4- and 6-point couplings. In particular `C2>0` and `C6>0` at all three canonical couplings; the 4-point central cumulant is negative at `beta=1` and positive at `beta=2,4`.

---

## 4. Exact C4 sign-change threshold (`PROVED`)

Set `x_lo=631582943/10^9=0.631582943` and `x_hi=19736967/31250000=0.631582944`. Certified rational intervals give:

```
C4(x_lo) in [-10231/50000000000000, -10223/50000000000000]   (strictly negative)
C4(x_hi) in [17683/25000000000000, 70751/100000000000000]     (strictly positive)
```

Since `G` and hence `C4` are continuous on `(0,infinity)`, the intermediate value theorem yields a root

```
x4 in (0.631582943, 0.631582944),    canonical beta4 = 2 x4 in (1.263165886, 1.263165888).
```

An independent 80-digit Decimal evaluation (not part of the proof certificate) places the root at approximately `x4 = 0.631582943224...`, `beta4=1.263165886448...`, inside the certified bracket. No uniqueness or monotonicity outside the bracket is claimed.

---

## 5. Coupling-convention correction (`ERRATUM`, audit flag)

- **Earlier unreported certificate:** it defined `beta_W=4x` and labelled `x=1/4,1/2,1` as `beta_W=1,2,4`.
- **Canonical convention:** the single-plaquette weight is `w_beta=sum a_m chi_m=1+(beta/2) chi_{1/2}+O(beta^2)`, i.e. `w_beta(U)=exp((beta/2) chi_{1/2}(U))=exp(beta cos theta)`. Thus `x=beta/2`, i.e. `beta=2x`, not `beta=4x`.
- **Effect:** the earlier x-values and numerical intervals are correct and replicated here; only the coupling labels are factor 2 too large. Its `x=1/4,1/2,1` are canonical `beta=1/2,1,2`; canonical `beta=4` needs `x=2`, which the earlier certificate did not compute. The table in Sec. 3 supplies canonical `beta=1,2,4` plus the `beta=1/2` comparison, and every earlier x-value lies inside our outward intervals (e.g. at `x=1/4` earlier `C4=-0.029940216085305588850`, our interval `[-0.02994021608538,-0.02994021608515]`; at `x=1` earlier `C6=8.3228560358354856605`, our interval `[8.32285603583518,8.32285603583562]`).
- **No mathematical contradiction:** the exact series identities, sign patterns at x-values and PASS count survive; the correction is to the coupling name and the missing canonical `beta=4` point.

---

## 6. Reproducibility

`certify.py` is deterministic pure Python 3 standard library, no third-party imports, no network, reads no files (writes `certify.log` and `certificate.json` in its own directory). Result: **SUMMARY PASS=45 FAIL=0**. Components:

- **A (series/algebra):** `F` through degree 28; `G=log F` by two independent algorithms; exact `C2,C4,C6`; leading formula `C_m[m]=m!2^m g_m`; `M6=5` by CG recursion and binomial/Catalan; `delta6=46080`; `C6[6]=320`.
- **B (geometry):** independent L=4,5,6 torus enumeration, `6L^4` plaquettes, 6 incident, 18 disjoint outer links.
- **C (interval certificates):** exact rational positive-term `F` intervals and atanh `log` bounds, outward-rounded; signs at canonical `beta=1,2,4` and `beta=1/2`; independent product-sign checks all agree.
- **D (root bracket):** `C4(x_lo)<0<C4(x_hi)` certified; IVT bracket `x4 in [0.631582943,0.631582944]`, `beta4 in [1.263165886,1.263165888]`.
- **Independent verifier:** recomputes every certificate field from definitions; accepts the good certificate; rejects 15/15 corrupted certificates (flipped leading coefficients, changed series coefficients, M6, delta6, beta/x convention, canonical x list, interval signs/bounds at beta=1 and beta=4, geometry count, root bracket endpoints/signs, truncated series, leading C4 coefficient).
- **Certificate:** `certificate.json`, SHA-256 `4d3a91aca1a34f61a9a439b11c0bd512706a9335fbdfb764a07c0cfcaff70c8e`.

---

## 7. Scope and limitations

Everything proved here concerns the actual 4D SU(2) Wilson weight on a finite torus `L>=4`, locally at one integrated link, on the central outer-transport slice. It is a certified local finite-torus computation and a finite-coupling companion to the earlier small-coupling single-link Wilson-closure no-go. It is not a continuum-limit, thermodynamic-limit, mass-gap, uniqueness or Clay theorem. Actual 4D SU(2) Wilson existence and mass gap remain `OPEN`.

---

## 8. Files

- `PUBLIC_REPORT.md` - this report.
- `PUBLIC_CERTIFY.py` - deterministic pure-stdlib exact certificate (45 PASS / 0 FAIL).
- `PUBLIC_CERT_OUTPUT.txt` - captured output (SUMMARY PASS=45 FAIL=0).

**Final status line:** star-kernel central cumulant series and leading formula `PROVED`; canonical `beta=1,2,4` signs `PROVED` by exact rational intervals; C4 root bracket `PROVED`; earlier coupling label `ERRATUM`; actual 4D SU(2) Wilson continuum existence and mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
