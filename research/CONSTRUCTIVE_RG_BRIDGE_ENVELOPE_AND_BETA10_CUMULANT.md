# report (C08 B1) - Quantitative consumer bridge for constructive RG: exact KP wrapping envelope, norm separation, and the connected beta^10 coarse cumulant

**Slot:** report (Campaign C08, Bridge/Consumer 1) · **Wave:** report
**Scope:** every theorem below is exact finite algebra/computation or a named conditional transfer; **no actual 4D SU(2) Wilson theorem is claimed**.

---

## 0. B1 result card

1. **Sharp quantitative wrapping envelope (`PROVED` exact algebra).** If the finite-torus pressure error satisfies `|log Z_n - n^4 f| <= C_0 n^4 e^{-c a n}` for `n=n_0,2n_0`, then bulk cancellation gives
   ```
   |D(rho;n_0)| <= C_0 n_0^4 e^{-c a n_0} (16 + 16 e^{-c a n_0}).
   ```
   The universal constant `32` and the small-`q` constant `17` (`q=e^{-c a n_0}`) are envelopes: `16(1+q)<=32` for all `q in [0,1]`, and `16(1+q)<=17` **iff** `q<=1/16`. This replaces both the `32C` and `17C` wording by the exact q-dependent criterion. It strictly improves the consumer threshold definitions of report/106 and report, which imposed `32C` and `q<=1/16` separately: the exact condition is `C_0 n_0^4 e^{-c a n_0}(16+16e^{-c a n_0}) <= 2/137`. Certified critical values for sample constants: `(a,C_0)=(1,1) -> n_0^crit=19` (vs 20 with `32C`), `(0.5,1)->45` (vs 47), `(2,1)->8` (vs 9), `(1,100)->25` (vs 26), `(0.5,100)->56` (vs 57), `(1,10^4)->30` (vs 31).
2. **Norm specification (`PROVED` finite-group inequality + exact counterexample from report).** For a finite group `G` and any function `w:G->R`, with normalized Fourier coefficients `hat w(pi)`, `||hat w||_1 <= sqrt(|G|)||w||_2 <= |G| ||w||_infinity` (Cauchy-Schwarz + Parseval). Thus the unweighted character-basis cumulant norm is larger than the total-activity KP norm by at most `|G|` and can be strictly larger: on `Z_7`, the Legendre function has `||hat h||_1=6/sqrt(7)=2.2678`, while report's two densities `f_pm=1 +- (1/20)h` already prove `(UCA*)` does not imply the unweighted character `(CF)_SN`. The consumer-safe specification is the **total-activity KP norm** (or a weighted character norm); keep `(CF)_SN + (REF)_KP => (UCA*) => E` one-way.
3. **Independent exact terminal-landing cumulant (`PROVED` finite exact, re-certified here).** Exhaustive exact surface enumeration around the bent boundary of two orthogonal coarse plaquettes finds **1** area-8 surface (`I=1/128`) and **3** area-10 degree-2 surfaces (`I=1/512`), no degree-`>2` surface, no area 2/4/6. Exact `Fraction` series give
   ```
   E_f[chi_1(W_bent)] = 2 r_1^8 + 6 r_1^10 + O(r_1^12)
                      = beta^8/32768 - 7 beta^10/1572864 + O(beta^12),
   P_bent = a_1^2/2 = beta^8/32768 - beta^10/98304 + O(beta^12),
   E_f - P_bent = 6 r_1^10 + O(r_1^12) = 3 beta^10/524288 + O(beta^12) != 0.
   ```
   Hence the exact 4D one-step coarse action has a **non-vanishing connected two-coarse-plaquette cumulant already at beta^10**; a `(CB1)` reference with only single-plaquette terms (even an arbitrary single-plaquette potential matched to `a_1`) cannot match it through beta^10. This upgrades the report "starts at >= beta^10 (not computed)" open item and independently confirms report.
4. **Consumer chains and constants (§4).** Two distinct terminal routes to Smith `E` are certified conditionally: (i) `(CF)_SN + (REF)_KP => (UCA*) => D(2n_0)<=2/137 => D_N(h;ell_0)<=2/137` with exact bulk cancellation and the envelope above; (ii) exact block propagation `(CB0)_X => (B_tun)` (and `(CB1)` telescope with comparison budget `<1/4097`) feeding v4 `(B°)`/MAC chain to `E`. Literal `(UCA)` without a common activity family fails exactly (`D=16*2^4 log(1.01)=2.5472847 > 2/137`), while the same activity on both tori cancels identically (`16*2^4-(4)^4=0`). mass-gap routeI (`(H2)`, `(BL)`, `(X_avg)`, `BP_loc`) has no arrow from C08 spin-network signs or `(CF)_SN`; C16/O4/L10 supply no terminal landing; C07 strong-coupling frontiers do not cover the exact non-Wilson terminal action at crossover.

---

## 1. Theorem B1-1: exact defect envelope and quantitative `n_0^crit`

### 1.1 Setting and exact identities

Let `rho` be a translation-invariant positive terminal measure on periodic coarse tori `Lambda_n` (side `n`, `n^4` sites/plaquettes) with `Z_n=Z(rho;n)` and infinite-volume free energy per site `f`. Put
```
D(rho;n_0) := 16 log Z_{n_0} - log Z_{2n_0}.
```
Exact block pushforward (product-Haar disintegration of the block map) preserves partition functions up to a side-independent constant and gives `D_N(h;ell_0)=D(rho_*^{(N)};n_0)` (report Lemma 1.2; report (1.7); report §1.1). Smith's seed `E` is `exists ell_0 in 2M_B N, K: forall N>=K, D_N(h;ell_0)<=2/137`.

### 1.2 Theorem (exact defect envelope)

> **Theorem B1-1 (`PROVED` exact algebra).** Suppose that for a fixed terminal measure `rho` and fixed constants `C_0<infinity`, `c>0`, `a>0`,
> ```
> |log Z_n - n^4 f| <= C_0 n^4 e^{-c a n}   for n = n_0 and n = 2 n_0.
> ```
> Then
> ```
> |D(rho;n_0)| <= C_0 n_0^4 e^{-c a n_0} (16 + 16 e^{-c a n_0}).
> ```
> Consequently: (i) the unconditional envelope constant is `32`; (ii) the envelope constant `17` holds **if and only if** `e^{-c a n_0} <= 1/16`; (iii) the exact criterion for `|D|<=2/137` is
> ```
> C_0 n_0^4 e^{-c a n_0} (16 + 16 e^{-c a n_0}) <= 2/137.
> ```

*Proof.* Write `log Z_n = n^4 f + E_n` with `|E_n|<=C_0 n^4 e^{-can}`. Because `16 n_0^4-(2n_0)^4=0`, the bulk term cancels exactly:
`D=16 E_{n_0}-E_{2n_0}`. Therefore
`|D| <= 16 C_0 n_0^4 e^{-ca n_0} + C_0 (2n_0)^4 e^{-2ca n_0} = C_0 n_0^4 e^{-ca n_0}(16+16q)`, `q=e^{-ca n_0}`. Since `0<q<=1`, `16(1+q)<=32`; `16(1+q)<=17` iff `q<=1/16`; at `q=1/16` equality `17` holds, while at `q=1/15`, `16(1+q)=256/15>17`. ∎

*Remark (`PROVED`).* The standard Kotecký-Preiss/Mayer wrapping estimate for a translation-invariant polymer gas with KP norm `<=theta_*` supplies `|log Z_n-n^4 f| <= C_0(a,theta_*) n^4 e^{-c(a,theta_*) a n}` with constants independent of `N`; inserting those constants into the exact criterion above gives `n_0^crit`. This is a **`PROVED-CONDITIONAL`** consumer arrow on standard KP and on the existence of the KP constants; `(UCA*)`/`(CF)_SN` for actual 4D SU(2) Wilson remain `OPEN`.

### 1.3 Certified critical values

`checks.py` verifies with 60-digit `Decimal` that the minimal integer satisfying the exact criterion and failing at `n-1` is:

| `(a,C_0)` | `n_0^crit` exact envelope | `n_0^crit` using `32C` | value at exact root |
|---|---:|---:|---:|
| `(1,1)` | 19 | 20 | `1.168259e-02` |
| `(0.5,1)` | 45 | 47 | `1.110054e-02` |
| `(2,1)` | 8 | 9 | `7.375105e-03` |
| `(1,100)` | 25 | 26 | `9.679965e-03` |
| `(0.5,100)` | 56 | 57 | `1.087994e-02` |
| `(1,10^4)` | 30 | 31 | `1.212748e-02` |

The exact envelope is strictly sharper than the `32C` condition and does not require the separate clause `e^{-can_0}<=1/16`; consumer definitions that state `32C n_0^4 e^{-can_0}<=2/137 and e^{-can_0}<=1/16` are valid but stronger than necessary.

---

## 2. Theorem B1-2: norm separation and the canonical `(CF)_SN` specification

### 2.1 Exact finite-group Fourier bound

> **Theorem B1-2 (`PROVED` finite algebra).** Let `G` be a finite group of order `N_G`, `w:G->R`, `hat w(pi)=(1/N_G) sum_x w(x) pi(x)` in a unitary representation, and `||hat w||_1 := sum_pi d_pi ||hat w(pi)||_HS` (equivalently the sum of absolute normalized Fourier coefficients in an orthonormal basis). Then
> ```
> ||hat w||_1 <= sqrt(N_G) ||w||_2 <= N_G ||w||_infinity.
> ```
> On abelian `G=Z_7`, the Legendre symbol `h` has `||h||_infinity=1`, `||h||_2=sqrt(6/7)`, and `||hat h||_1=6/sqrt(7)=2.2678...`, so the first inequality is attained in the `ell^2` step and the ratio `||hat w||_1/||w||_infinity` can exceed `sqrt(N_G)`.

*Proof.* Normalized Fourier transform is unitary (`Parseval`): `||w||_2^2 = sum_pi d_pi ||hat w(pi)||_HS^2`. Cauchy-Schwarz gives `sum_pi d_pi ||hat w(pi)||_HS <= (sum_pi d_pi^2)^{1/2} ||hat w||_2 = sqrt(N_G)||w||_2`, using `sum_pi d_pi^2=N_G`. Also `||w||_2 <= sqrt(N_G)||w||_infinity`. For `Z_7` abelian, direct high-precision evaluation in `checks.py` gives `||hat h||_1=6/sqrt(7)` and `||hat h||_2=sqrt(6/7)`. ∎

**Consequence for `(CF)_SN`.** report's exact `Z_7` counterexample (`f_pm=1 +- (1/20)h`, `L=log(21/19)>1/10`) shows that the **unweighted character-basis cumulant norm** is not implied by a common total-activity KP bound `theta_*`; our inequality identifies the worst-case gap as at most `|G|=7` in the one-site model, which is exactly why a consumer must specify one norm. The non-circular definitions are:
- **`(CF)_SN` as total activity** `||w||_{KP,a}=sup_x sum_{P ni x}|w(P)|e^{a|P|}` (the same norm appearing in `(UCA*)`): then `(CF)_SN + (REF)_KP => (UCA*)` is definitional/triangle inequality, and `(UCA*) => E` is the KP wrapping theorem above.
- **Unweighted character-basis `(CF)_SN`** is strictly stronger and must be kept as a separate analyticity/cumulant target (not claimed equivalent); weighted character norms can be compared by the finite-group inequality with explicit weights.

This repairs the report `(CF)_SN <=> (UCA*)` overclaim (independently refuted by report) and fixes the consumer-side norm convention.

---

## 3. Independent exact terminal-landing cumulant at beta^10

### 3.1 Setup and exact enumeration

Take the `b=2` straight-path one-step exact block pushforward of 4D SU(2) Wilson theory. Let `P_1` be the coarse `(0,1)` plaquette and `P_2` the orthogonal `(0,2)` plaquette sharing one coarse edge; their pulled-back boundary is a 12-link bent loop `L_bent`. With the exact fundamental loop evaluator (`spinnet_surfaces.py`, report, credited) and exhaustive boundary-anchored surface enumeration in the window `(-2,4)x(-2,3)`:

- area 8: **1** surface (the flat `2x2` union of the two blocks), integral `1/128`;
- area 10: **3** surfaces, all link-degree 2, each integral `1/512`;
- no area 2,4,6 surfaces; no degree-`>2` all-fundamental surface through area 10.

The mod-2 parity/label exhaustion argument of report shows no other spin configuration contributes through order `beta^10` (a lone even-spin face on the flat union has at least two degree-1 links and zero Haar integral). Hence, with `r_1=c_1/c_0 = beta/4 + O(beta^3)` and fine expectation `2 r_1^8 + 6 r_1^10`:

```
E_f[chi_1(W_bent)] = 2 r_1^8 + 6 r_1^10 + O(r_1^12)
                   = beta^8/32768 - 7 beta^10/1572864 + O(beta^12).
```

The sum-of-single-plaquette prediction matched to the exact one-plaquette marginal `a_1=E[chi_1(W_P)]=2r_1^4+32r_1^8+O(r_1^10)` is

```
P_bent = a_1^2/2 = 2 r_1^8 + O(r_1^12)
       = beta^8/32768 - beta^10/98304 + O(beta^12),
```

which has **zero** `r_1^10` coefficient (for any single-plaquette potential with an arbitrary `r_1^10` term, `(a_1)^2/2` has no `r_1^10` monomial). Therefore

```
E_f - P_bent = 6 r_1^10 + O(r_1^12) = 3 beta^10/524288 + O(beta^12) != 0.
```

This is an exact `PROVED` finite-lattice/analytic-germ statement (independent re-run of the enumeration and exact `Fraction` series in `checks.py`; exact arithmetic: `E_f beta^10=-7/1572864`, `P_bent beta^10=-1/98304`, difference `=3/524288`; leading `6/4^10=3/524288`).

### 3.2 Consumer consequences for `(CB0)/(CB1)`

- The exact one-step coarse action is **not a sum of single-plaquette potentials through beta^10**. A `(CB1)` reference action must include the genuine multi-plaquette cumulant; matching `a_1` (even with a general single-plaquette potential) misses the bent two-plaquette observable at order `beta^10`.
- For `(CB1)`, the reference telescope has comparison budget `sum_r (2 epsilon_{r,1}+epsilon_{r,2}) < 1/4097` (or the `X`-budget `<1/8192`); the non-Wilson residual means the `beta^10` term must be carried by the reference class (no class theorem at crossover is known).
- `(CB0)/(CB1)` remain `OPEN` for actual Wilson; the exact computed residual is a **PROVED** obstruction to any single-Wilson/single-plaquette reference claim, not a counterexample to terminal landing itself.

---

## 4. Consumer chains, explicit implications, and campaign links

### 4.1 mass-gap route consumer chain (terminal polymer route)

```
(CF)_SN(total activity, uniform in N)
   + (REF)_KP (single fixed reference, same compatible family on n_0, 2n_0)
   => (UCA*)  [definitional/triangle inequality]
   => |log Z_n - n^4 f| <= C_0(a,theta_*) n^4 e^{-c a n}
   => |D(rho_*^{(N)}; n_0)| <= C_0 n_0^4 e^{-c a n_0}(16+16e^{-c a n_0}) <= 2/137
   => D_N(h; ell_0) <= 2/137   (exact block-pushforward defect invariance)
   => Smith E.
```
Labels: `(CF)_SN+(REF)_KP=>(UCA*)` (`PROVED-CONDITIONAL`, model-class/definitional); `(UCA*)=>E` (`PROVED-CONDITIONAL` on standard KP wrapping); `(CF)_SN`, `(UCA*)`, `E` for actual Wilson are `OPEN`.

### 4.2 mass-gap route consumer chain (terminal landing / spectral route)

```
(CB0)_X (exact coarse action in controlled strong-coupling class on fixed boxes, X<=1/8192)
   => X_{(2ST_0)^3}(ST_0;A_fine) <= 1/8192, psi_{ST_0}(A_fine)<=1/4097
   => (B_tun) along the tuning
   => Smith E  (via v4/MAC; budget constants 2/137, 1/8192, 1/4097).
(CB1): reference actions + sum_r(2 eps_{r,1}+eps_{r,2}) < 1/4097
   => (B_tun)/E by the exact one-step telescope.
```
Labels: block propagation and telescope (`PROVED` conditional on exact RG covariance); `(CB0)/(CB1)` actual Wilson `OPEN`. Constants: `2/137=0.014598540146`, `1/8192=1.220703125e-4`, `1/4097=2.440810349e-4`, `1/8194=1.220405174e-4`, `x_spec=0.0001220479662...` (exact `X/psi` root; report), `x_B=0.002711571818...` (consumer scalar root). Exact `X<=1/8194 => psi<1/4097` (sharp); `X<=1/8192` only gives `psi<1/4096`.

### 4.3 Explicit counterexamples / guards

- **Literal `(UCA)` without common activity family (`COUNTEREXAMPLE`, exact):** `a=1`, `theta_*=0.1`, `n_0=2`, `u=0.01`; separate tori activities give `D=16*2^4 log(1.01)=2.5472847>2/137`; the same activity on both tori gives `D=0`.
- **`(UCA*) =/=> unweighted character (CF)_SN (`COUNTEREXAMPLE`, report; independently bounded here):** `Z_7`, `f_pm=1 +- (1/20)h`, `||w||_{KP,1}=e/20<7/50`; unweighted character cumulants differ by `||hat W_+ - hat W_-||_1 >3/(5 sqrt7)>1/(2e)`.
- **Global spin-network sign is not `(CF)_SN` (`PROVED` separation):** local link tensors are positive in the spin-projector basis (`P_0 otimes P_0 + (1/3) P_1 otimes P_1`), 6j symbols are sign-indefinite (`{1/2 1/2 1; 1/2 1/2 1}=1/6`, `{1/2 1/2 1; 1/2 3/2 1}=-1/3`, `180/363` negative in twice-spins 1..4), abstract non-embeddable 4-plaquette support has `Amp=-1/8`; known embedded degree-2 amplitudes are positive (`S_8: 1/128,1/648,1/2187`, cube `1/16`, flat block `1/8`), but global `I(A)>=0` on all lattice-embeddable connected supports remains `OPEN`; even if proved, it gives no absolute cumulant bound and hence no arrow to `(CF)_SN`.
- **2D landing/no toy-to-4D arrow:** exact 2D `r_n->r_n^4`, `X_{2T_0}(T_0)->0` at thresholds `T_0=2,2,3` is a benchmark only; no path 2D -> 4D `(CB0)/(CB1)/E`.

### 4.4 Campaign and Wall links

| Campaign / wall | Explicit bridge edge | Status / guard |
|---|---|---|
| C07 non-KP polymer | Strong-coupling/polymer ceilings `beta<=0.3626` (or conditional `109/300`) and 2D/4D toy windows | For bare Wilson/special actions only; terminal exact action is non-Wilson at `beta_eff~1-2.2`, ratio `>=2.76` (6.07 to `0.3626`, 51.8 to `beta_*`); no C07 -> C08 terminal arrow |
| C08 -> C16 (O4c/LOC2/c2) | Shared reference/terminal data; O4 feeds literal L10/existence bookkeeping and conditional `PINNING` gate | No path O4/L10 -> Smith existence targets; O4c, uniform `c2<=B_L`, v4 `(P)` all `OPEN`; O4 does not supply `(CF)_SN`/`(CB0)` |
| C08 -> C17 (L10/CFN/(SI+)) | L10 stops in weak-coupling tube `x>=X_*`; terminal cumulant estimate at `x~O(1)` is a different input | No L10 -> `(UCA*)`/`(CF)_SN` implication; `(SI+)`, CFN normal form `OPEN` |
| C08 -> C18 / C19 | `E` feeds Smith existence/OS gates; `E1_scalar` needs `E+I2`; `WIGHTMAN_scalar` needs `E1_scalar+I1` | Actual `E`, `(I1)`, `(I2)`, mass gap `OPEN` |
| C08 -> mass-gap routeI | C08 spin-network sign/`(CF)_SN`/terminal landing address mass-gap route seed data | No C08 arrow to `(H2)`, `(BL)`, `(X_avg)`, `BP_loc`, `M2`, coherence/fibre; `(SO)/(CM)` and mass-gap routeI transport remain `OPEN` |
| C23 Lean | Exact rational cores (wrapping envelope, `Z_7` bound, bent `beta^10` coefficients) are finite formalizable facts | No Lean finite certificate is a hypothesis for any actual-Wilson target |

---

## 5. Files, reproducibility, credits

- `checks.py` -> `checks.log`: **43 PASS / 0 FAIL**; pure Python 3 stdlib + local `spinnet_surfaces.py`; exact `Fraction`/60-digit `Decimal`; no network, no shared-file writes, no `the public repository` edits.
  Sections: A exact constants/envelope; B `n_0^crit` table; C finite-group Fourier bound and Z7 values; D literal `(UCA)` counterexample/same-family cancellation; E exact bent-loop surface enumeration, exact series and connected `beta^10` residual.
- `spinnet_surfaces.py`: copied read-only from internal report `TERMINAL_LANDING` (exact SU(2) fundamental loop-network evaluator); credited, no external material.
- Internal credits: report (`TERMINAL_LANDING` exact coarse action, surface enumeration, 2D benchmark); report/104/105/106/108/109/110/111 (common specification, wrapping 17/32 repair, beta^10 bent cumulant, norm/positivity audits); report (B2 norm counterexample `Z_7`, spectral calibration and consumer DAG); report/224/228/417/360/376 (spin-network sign census and synthesis); report; report; report/060/062/064/182/184/186/189/249/320. External context only from the report verified survey (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0, existence only; Alpöge-Sussman cite-only no licence; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0 3D abelian Higgs; `scottnarmstrong/balaban-lean` Apache-2.0; Smith Zenodo 24094979 CC-BY-4.0; One Cube Hexagon `2610.00341v7` CC-BY-4.0; da Silva Jr Zenodo 25508176 MIT; unrefereed AI/rStation/arhancanli cite-only; no external 4D weak-coupling estimate closes any C08 target). No unlicensed material copied.

**Labels (final):** `PROVED` (exact finite arithmetic/enumeration, Fourier bound, analytic-germ bent cumulant, exact wrapping envelope), `PROVED-CONDITIONAL` (KP wrapping `(UCA*)=>E`, block-propagation/telescope consumer arrows), `COUNTEREXAMPLE` (literal `(UCA)`, `(UCA*)=/=>` unweighted character `(CF)_SN`, abstract non-embeddable spin amplitude), `OPEN` (actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(O4c)`, literal L10, `E`, mass-gap routeI, mass gap, Clay problem).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
