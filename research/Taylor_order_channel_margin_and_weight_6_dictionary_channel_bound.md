# Integrator card

- **Exact claims / labels:**
  1. **PROVED (exact algebra/kinematics; major erratum to inherited C14-L3 margin):** Restoring the Taylor order `m` in the seed channel theorem (earlier report Thm 2.2) gives
     `sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`,
     with critical logarithm iff `m+d = w+kappa` (independent of `theta`). For the full parity-truncated Ward source (`m=0,1,2`; minimal weights `w=7,6,7`; allowed `d` of the same parity as `w`), after exact `{0,4,5}` subtraction the retained lowest channels are `(m=0,w=7,d=7)`, `(m=1,w=6,d=6)`, `(m=2,w=7,d=7)`. The exact worst exponent is
     `sigma_fixed(kappa) = max(1,kappa)` (not `1+kappa`), so the fixed-subtraction tolerance is `kappa<2` (not `kappa<1`). The old `m=0` formula `max(7-w,7-d+kappa)` overstates first-order channels by one power; `kappa<1` survives only as a sufficient subrange. The exact `(IB_eta)` window is `(0,1)` for `0<=kappa<=1` (endpoint `1` outside Smith's `(FT1)` range; log-closed iff net log power `Q<=0`), and `(0,2-kappa]` if `Q<=0`, else `(0,2-kappa)`, for `1<kappa<2`; `eta_max=min(1,2-max(1,kappa))`. Removing the first-order `d=6` channel alone is power-neutral (`sigma` stays `max(1,kappa)`); removing the whole `m=1` order lowers it to `kappa` (`0` with critical logarithm at `kappa=0`). Unweighted `kappa=0` gives `sigma=1` as before. Labels: **PROVED** finite algebra/kinematic; **ERRATUM E-earlier report** to earlier report/267 and the report dossier; actual-Wilson OPE coefficient/subtraction remains **OPEN**.
  2. **PROVED (finite B4 representation theory; sharpened certified actual-dictionary lower bound):** `Hom_{B4}(S_1,1)=3`, `Hom_{B4}(S_1,Lambda^2 R^4)=11`, with `S_1=Sym^1 R^4 (x) R^4 (x) V_4` (`dim 336`). The actual weight-6 dictionary contains a nonzero trivial word `C_6` (`C_6(F_0)=6`, B4-invariant on all 384 elements) and a nonzero `Lambda^2 R^4` word `A_{mu nu}=O_{mu nu}-O_{nu mu}`, `O_{mu nu}=sum_{rho,sigma}<F_{mu rho},D_nu D_sigma F_{rho sigma}>` (witness `(40,-399,-251,-61,106,124)`, B4-equivariant on all 384 signed permutations); `Lambda^2 R^4` is irreducible, so `A:Lambda^2 R^4 -> V_6` is injective. Composing `Hom(S_1,1)` with `C_6` and `Hom(S_1,Lambda^2)` with `A` gives linearly independent maps into distinct isotypic components, hence
     `dim Hom_{B4}(S_1,V_6) >= 3*1 + 11*1 = 14 <= 1373` (ambient `V_{6,big}`). This sharpens the inherited lower bounds `>=3` (trivial channel only) and `>=1` (Lambda^2 channel only); `14` is a lower bound, not an exact multiplicity. **PROVED finite**.
  3. **PROVED (finite-group/parity dictionary channel existence):** For every even `d>=6`, the gauge-invariant scalar words `C_6^a A_4^b` (`A_4=sum_{mu<nu}<F_{mu nu},F_{mu nu}>`, `6a+4b=d`, `A_4(F_0)=3`, `C_6(F_0)=6`) are nonzero in `V_d`, so `dim Hom_{B4}(S_1,V_d) >= 3` for every even `d>=6`. Hence B4/parity symmetry does not exclude first-order channels at any even `d>=6`; this is a statement about the local-polynomial dictionary, not about Wilson OPE coefficients (**OPEN**).
  4. **PROVED (finite algebra/kinematic; minor erratum):** Unique inclusion-minimal coincident subtraction remains `{0,4,5}` (`{4,5}` if connectedness kills `d_C=0`); low subtraction space dim `142` (`141`). The dictionary-aware sparse-dimension minimal-cutoff table of earlier report is certified on a rational grid; the unqualified scalar formula `m_min(kappa,theta)=floor(4+kappa-theta)+1` (report dossier) is not the minimal numeric cutoff when `theta>1+kappa` because dimensions `1,2,3` are absent (e.g. `(kappa,theta)=(0,3/2)`: formula `3`, actual minimal `0`; both remove `{0}`). **ERRATUM E-earlier report** (display/quantifier only).
  5. **PROVED (finite-volume/toy; no Wilson RG claim):** Exhaustive 4D torus `T=4` plaquette enumeration confirms `N_P(block n)=6 n^2(n+1)^2` for `n=1,2,3`, hence `N_P<=24n^4` and finite-volume conditional density `rho_B>=exp(-48 beta n^4)`. The inherited `768` bound is loose by factor `16` (arising from `24(n+1)^4<=384n^4`); both are positivity-only finite-volume bounds and neither supplies a finite-`kappa` actual-Wilson RG density floor (`kappa=infinity`, actual floor **OPEN**).
- **Scope:** Exact finite representation theory, exact rational algebra, finite-box enumeration, and kinematic channel bookkeeping. No actual 4D SU(2) Wilson OPE coefficient vanishing/nonvanishing, coincident subtraction map, density floor, `(I2)`, `E`, Ward/F3, Wightman reconstruction, or mass gap is proved or refuted here; all remain **OPEN**.
- **Constants:** `dim V4=21`, `dim V5=120`, `dim V6big=780`, `dim S1=336`, `Hom(S1,V6big)=1373=36+632+705`, order-zero `0/53`, `Hom(S1,1)=3`, `Hom(S1,Lambda^2)=11`, certified lower bound `14`, `C_6(F0)=6`, `A_4(F0)=3`, `A` witness `(40,-399,-251,-61,106,124)`; `sigma_m=max(7-w-theta,7-m-d+kappa-theta)`; `sigma_fixed=max(1,kappa)`, threshold `kappa<2`, `eta_max=min(1,2-max(1,kappa))`; subtraction `{0,4,5}` dim `142`/`141`; `N_P=6n^2(n+1)^2<=24n^4`, density exponents `48<768`.
- **Files:** `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic, no file reads), `checks.log` (**TOTAL PASS 44 FAIL 0**), this `REPORT.md`.
- **One-line public summary:** Restoring the Taylor order and parity/B4 selection corrects the weighted first-order channel margin to `sigma_fixed=max(1,kappa)` with tolerance `kappa<2`, while exact B4 character and jet calculations sharpen the actual weight-6 dictionary channel lower bound to 14 and certify the subtraction and finite-box algebra.
- **Opening exploited:** earlier report Theorem 2.2 (exact Taylor-order channel sum/parity table, already in the seed corpus); earlier report repair `Hom(S1,V6)>=3` via `C_6` and `Hom(S1,1)=3`; earlier report explicit `Lambda^2` word witness and sparse-dimension subtraction table; earlier report ambient `1373` and order-zero selection `0/53`; earlier report/311/320 channel and endpoint algebra; earlier report finite-volume plaquette count.
- **Ledger item moved:** **C14-L3** - channel/subtraction theorem `sigma(w,d;kappa,theta)` corrected to the order-aware `sigma_m`; full-source fixed-subtraction margin corrected to `max(1,kappa)`, threshold `kappa<2`; first-order `d_C=6` decision refined (nonvanishing dictionary map, certified lower bound 14, removal of `d_C=6` alone power-neutral); minimal subtraction `{0,4,5}` certified; sparse-cutoff and boundary errata recorded. Secondary corroboration only for C14-L6 finite-density count; C14-L7/L1 not claimed here.

---

## 1. Order-aware channel theorem and correction of the C14-L3 margin

### 1.1 Seed opening

earlier report Theorem 2.2 and Table 2.3 already proved that Smith's Ward/FT1 source keeps Taylor orders `m=0,1,2` in the test field `chi`, with parity `w == m+1 (mod 2)`, minimal weights `w=7,6,7`, and raw factor

```
R_m(w,d) = a^{w-7-theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa} (1+log(1/s_j))^P,
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta),
```

critical logarithm iff `m+d=w+kappa` (at `theta=0`). The earlier working reports synthesis (earlier report/311/320, earlier report/267, report dossier) subsequently used only the `m=0` specialization `sigma(w,d;kappa,theta)=max(7-w-theta,7-d+kappa-theta)` and, after `{0,4,5}` subtraction, took the smallest surviving dimension `d=6` to obtain `sigma=1+kappa` and `kappa<1`. That step is invalid for the full source for two independent reasons:

1. it drops the Taylor order `m` in the exponent on first-order channels (`m=1,w=6`);
2. at order zero (`m=0,w=7`), the channel `d=6` is absent: `Hom_{B4}(R^4 (x) V_4,V_{6,big})=0` (confirmed exactly in `checks.py` A6), and central parity allows only odd `d` at `m=0,w=7`.

### 1.2 Corrected full-source margin (PROVED)

For the parity-truncated Ward source the retained channels after exact `{0,4,5}` subtraction are:

| order `m` | minimal `w` | parity/selection allowed retained `d` | `sigma_m` at smallest `d` |
|---:|---:|---|---|
| `0` | `7` | odd `d>=7` (`d=6` forbidden by B4 and parity) | `max(0,kappa)` at `d=7` |
| `1` | `6` | even `d>=6` (`d=6` allowed and nonvanishing) | `max(1,kappa)` at `d=6` |
| `2` | `7` | odd `d>=7` | `max(0,kappa-2)` at `d=7` |

Taking the maximum gives

```
sigma_fixed(kappa) = max(1,kappa),        sigma_fixed(kappa)<2  iff  kappa<2.
```

At `kappa=0` this is `sigma=1`, unchanged; the old `1+kappa`/`kappa<1` line is an `m=0`-only artifact and is superseded for the full source. `kappa<1` remains a valid sufficient subrange. This is `checks.py` B8-B11 (exact rational `kappa` quarter grid `0..3`, retained dimensions through `21`); B11 shows that erroneously retaining the forbidden `(m=0,w=7,d=6)` reproduces exactly `1+kappa` and the old threshold `kappa<2` failure at `kappa=1`, isolating the source of the error.

### 1.3 Exact `(IB_eta)` window and power-neutrality (PROVED)

The per-step ratio to Smith's `(IB_eta)` RHS is

```
Q_j^(m,w,d) = L^m a^{w-6+theta} s_j^{m+d-w+1-kappa-eta},
```

bounded uniformly over `a,j` iff `kappa+eta <= m+d-5+theta` (`checks.py` B13 checks the retained channels). Combined with the `(FT1)` range `eta in (0,1)` and earlier report Theorem 2, the corrected window is:

- `0<=kappa<=1`: `(0,1)` (endpoint `eta=1` is outside `(FT1)`; boundedness at the exact exponent endpoint depends on net log power `Q=P-K<=0`);
- `1<kappa<2`: `(0,2-kappa]` if `Q<=0`, else `(0,2-kappa)`.

Thus `eta_max = min(1, 2-max(1,kappa))`, nonempty iff `kappa<2` (`checks.py` B12). Removing the first-order `d=6` channel alone leaves `(m=0,d=7)` giving `kappa` and `(m=1,d>=8)` giving `1`, so `sigma` stays `max(1,kappa)` (B9): removal of `d_C=6` alone is power-neutral. Only cancelling the entire `m=1` order lowers `sigma` to `kappa` (B10); at `kappa=0`, `(m=0,w=7,d=7)` is critical with a logarithm. This refutes both the old `kappa<1` threshold and the claim that `kappa<2` requires removing `d_C=6`.

### 1.4 Minimal subtraction and sparse cutoff

At `theta=0`, `m_min(kappa)=floor(4+kappa)+1` (`5+floor(kappa)`) is exact on the quarter grid (`checks.py` B17). Exact enumeration over downward-closed subsets of `{0,4,5,6,7,8}` for the full parity-truncated source confirms the unique inclusion-minimal passing set `{0,4,5}` (passing sets `{0,4,5}`, `{0,4,5,6}`, `{0,4,5,6,7}`, `{0,4,5,6,7,8}`) and connected `{4,5}` (B14-B16). For `theta>0`, the dictionary-aware table of earlier report (rows `theta>5+kappa`, `1+kappa<theta<=5+kappa`, `kappa<theta<=1+kappa`, `kappa-1<theta<=kappa`, `theta<=kappa-1`) is certified on the rational grid (B18). The unqualified scalar formula `floor(4+kappa-theta)+1` in the report dossier is not the minimal numeric cutoff when `theta>1+kappa` because allowed dimensions `1,2,3` are absent: at `(kappa,theta)=(0,3/2)` it gives `3`, whereas the minimal cutoff is `0`; both subtract the same set `{0}` (B19). This is a display/quantifier erratum only; no removed set changes.

---

## 2. First-order `d_C=6` dictionary decision and sharper lower bound

### 2.1 Exact B4 character facts (`PROVED`, checks.py A0-A12)

The 384 signed permutation matrices give exact characters via trace powers. Confirmed: `dim V4=21`, `dim V5=120`, `dim V6big=780`, `dim Lambda^2=6`, `dim DF=(R4 (x) Lambda^2)/Lambda^3R4=20`; `Lambda^2` is irreducible (`<chi,chi>=1`) and distinct from the trivial representation; `V4^{B4}=1`, `V5^{B4}=0`; `Hom(Sym^m R4 (x) R4,V4)=(0,3,0,12,0,31,0)`; `Hom(Sym^m R4 (x) R4,Lambda^2)=(0,1,0,3,0,8,0)`; `Hom(R4 (x) V4,V6big)=0`, `Hom(R4 (x) V4,V5)=53`, `Hom(R4 (x) V4,Lambda^2)=0`; `Hom(Sym^m R4 (x) R4 (x) V4,V6big)=(0,1373,0,6841,0,19142,0)` with `m=1` split `36+632+705=1373`; `Hom(S1,1)=3`; `Hom(S1,Lambda^2)=11`.

### 2.2 Explicit actual-dictionary words and lower bound 14 (`PROVED`)

`C_6(F)=sum_{mu,nu,rho}<F_{mu nu} x F_{nu rho},F_{rho mu}>` has `C_6(F_0)=6` and is invariant under all 384 B4 elements, hence spans a trivial subrepresentation of the actual weight-6 dictionary `V_6` (checks A13). The weight-6 local polynomial

```
O_{mu nu}(A) := sum_{rho,sigma}<F_{mu rho}, D_nu D_sigma F_{rho sigma}>,
A_{mu nu} := O_{mu nu} - O_{nu mu}
```

is gauge-invariant, antisymmetric, B4-equivariant as a map `Lambda^2 R^4 -> V_6`, and nonzero: on the integer linear su(2) connection `A_mu(x)=sum_i M_{mu i} x_i` with the witness matrix `M` recorded in `checks.py`, its six independent components are `(40,-399,-251,-61,106,124)` (A15); a direct polynomial-jet calculation verifies B4 covariance for all 384 signed permutations (A16). Since `Lambda^2 R^4` is irreducible, the nonzero equivariant map `A` is injective, giving a `Lambda^2` isotypic copy in `V_6`. Trivial and `Lambda^2` are inequivalent irreducibles, so composing the 3-dimensional `Hom_{B4}(S1,1)` with `C_6` and the 11-dimensional `Hom_{B4}(S1,Lambda^2)` with `A` gives a 14-dimensional subspace of `Hom_{B4}(S1,V_6)`:

```
14 = 3 + 11 <= dim Hom_{B4}(S1,V_6) <= dim Hom_{B4}(S1,V6big) = 1373.
```

This sharpens the inherited `>=3` (earlier report) and `>=1` (earlier report) statements. It is a certified lower bound only; the exact actual multiplicity is not claimed here. In particular ambient `1373` is not an actual multiplicity (E-C14-1), and no equality `dim Hom=14` is asserted.

### 2.3 First-order dictionary channels at every even `d>=6` (`PROVED`)

The weight-4 scalar `A_4=sum_{mu<nu}<F_{mu nu},F_{mu nu}>` has `A_4(F_0)=3>0`, and `C_6(F_0)=6>0`; every even `d>=6` is `6a+4b` with `a,b>=0` (A17, checked through `d=60`, and by the same identity for all even `d`). Thus `V_d` contains a nonzero trivial scalar word `C_6^a A_4^b`, and `Hom_{B4}(S_1,V_d)>=3` for every even `d>=6`. Combined with Section 1, this proves the dictionary-level existence of first-order channels at all even `d>=6` (in particular `d=8,10,...`), so removing `d=6` alone cannot remove the baseline `sigma=1`. It is not a statement about Wilson OPE coefficients, which remain dynamical and `OPEN`.

---

## 3. Exact rational channel testbed, finite-box count, and overclaim audit

### 3.1 Exact rational channel sums

`checks.py` B1-B4 evaluate the exact raw channel sum directly as a `Fraction` sum over `j=0..N-1` and compare with the closed form for all `(L,N,m,w,d,kappa,theta)` on grids: `L=16,N in {1,2,3,4},m in {0,1,2},w in {6,7,8},d in {0,4,5,6,7,8,9}` with `kappa,theta` quarter grid (16,380 cases), plus `L=4` half grid (7,056), `L=2` integer grid (5,040), `L=3` integer grid (4,032): **32,508 exact identities**, all with exact scaling factor bounded by the closed-form constant and critical logarithm iff `p=m+d-w-kappa=0`. B5-B7 reproduce Table 2.3 and the exact `kappa=3/2` first-order witness: `a^{3/2}raw = L(1-a^{1/2})/(1-L^{-1/2})` bounded, `a^{5/2}raw -> a`, proving the old `m=0` exponent overstates by one power.

### 3.2 Finite-box enumeration (toy/finite-volume only)

Exhaustive enumeration of all plaquettes of the 4D periodic torus `T=4` touching an `n^4` block gives `N_P(1)=24`, `N_P(2)=216`, `N_P(3)=864`, exactly `6n^2(n+1)^2` (`total=6T^4=1536`), matching `checks.py` C1. Hence `N_P<=24n^4` and `rho_B>=exp(-48 beta n^4)`; the inherited `exp(-768 beta n^4)` bound is valid but loose by factor `16` (`24(n+1)^4<=384n^4`). This is a finite-box positivity count only: it gives `kappa=infinity` at coarse scales in the bounded-action route and does not produce a finite-`kappa` actual-Wilson RG density floor (C2-C3).

### 3.3 Overclaim / erratum register

- **E-earlier report (major; supersedes inherited channel margin):** earlier report/267 and the report C14 dossier (following earlier report/311/320) state `sigma=1+kappa`, `kappa<1` for the full Ward source after `{0,4,5}` subtraction. Correct: `sigma_fixed(kappa)=max(1,kappa)`, threshold `kappa<2`; the discrepancy is the missing Taylor order `m` plus the B4-forbidden `m=0,d=6` channel. `kappa<1` is only a sufficient subrange; unweighted `sigma=1` is unchanged. earlier report's `kappa<2` tolerance is restored but its `sigma=0` remains false (first-order channels supply `sigma=1`).
- **E-earlier report:** earlier report Corollary 2.4(3) ("`kappa<2` tolerance requires removing `d_C=6` as well") is false: fixed `{0,4,5}` subtraction already gives `max(1,kappa)<2` iff `kappa<2`, and removing `d_C=6` alone is power-neutral.
- **E-earlier report:** The unqualified `m_min(kappa,theta)=floor(4+kappa-theta)+1` in the report dossier is not the minimal numeric cutoff for `theta>1+kappa` with sparse dimensions `{0} U {d>=4}` (e.g. `(0,3/2)` gives 3 vs actual 0); the earlier report dictionary-aware table is the correct statement; removed sets agree.
- **E-earlier report (scope):** Ambient `1373` is only an upper bound for actual `Hom(S1,V6)`; our certified actual-dictionary lower bound is `14`, not an exact multiplicity. Nonzero B4 dictionary words (`C_6`, `A_{mu nu}`, `C_6^a A_4^b`) and nonzero `Hom` spaces do **not** prove that the actual 4D SU(2) Wilson OPE coefficient of any `d_C=6,8,...` channel is nonzero; the Wilson coefficient, exact coincident subtraction map, density floor, `(I2)`, `E`, Ward/F3, Wightman reconstruction and mass gap are **OPEN**.
- **E-earlier report (toy-to-Wilson):** The exact finite-box torus count and the finite-group B4 character/map computations are finite/kinematic results only. No finite-volume positivity count, no toy/finite-dimensional model, and no conditional channel algebra is presented as an actual-Wilson theorem.

---

## 4. Files, reproducibility, credits

- `the working archive report/checks.py` - pure Python 3 standard library (`fractions`, `itertools`), deterministic, reads no files. Run `python3 checks.py > checks.log`; output **TOTAL PASS 44 FAIL 0** (A0-A17, B1-B19, C1-C3, D1-D4). Coverage: exact B4 characters and Hom tables; explicit `C_6` and `A_{mu nu}` witnesses with all-384 B4 invariance/equivariance; exact rational channel sums (32,508 identities); order-aware margin/eta/subtraction grid; finite-box torus enumeration; scope witnesses.
- `the working archive report/checks.log` - full PASS/FAIL log (`44` PASS, `0` FAIL).
- **Internal credits (read-only seeds):** earlier report Theorem 2.2/Table 2.3; earlier report ambient weight-6 characters and order-zero selection; earlier report/311/320 channel and endpoint algebra; earlier report order-zero selection; earlier report repair `Hom(S1,1)=3` with `C_6`; earlier report explicit `A_{mu nu}` witness and sparse-subtraction table. No external code copied.
- **External context only (no proof input):** Smith, "Yang-Mills mass gap" manuscript, Zenodo `24094979` (CC-BY-4.0); Clay problem remains unsolved. No public repository files were edited; submission is via the wave inbox only.

### Exact labels

- **PROVED:** Sections 1-2 exact algebra/kinematic/finite B4 results, explicit witnesses, exact rational identities, finite torus count.
- **ERRATUM:** E-earlier report (Taylor-order/B4-forbidden channel margin correction), E-earlier report (removal requirement), E-earlier report (sparse cutoff display), E-earlier report/5 (scope locks).
- **OPEN:** actual 4D SU(2) Wilson OPE coefficients and exact coincident subtraction of `d_C<=5` (including `d_C=6` dynamical decision), weighted/operator-representative density floor with finite `kappa`, `(I1)`, `(I2)`, `E`/Hyp. 10.16, Ward/F3, scalar/frame E1, Wightman reconstruction, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
