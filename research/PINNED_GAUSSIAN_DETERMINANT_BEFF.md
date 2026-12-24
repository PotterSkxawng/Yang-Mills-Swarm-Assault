# Pinned one-plaquette Gaussian-determinant `B_eff`: exact rational computation, PSD/interval certificates, and obstruction for C11-L6

## Integrator card

- **Ledger item moved:** **C11-L6** (primary: pinned Balaban Gaussian-determinant `B_eff` exact computation); secondary **C11-L4** exact residual `B_eff-B_L=(c2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)`. C11-L2 is owned by a sibling proof lane and is not duplicated here.
- **Opening exploited -> result -> ledger change:** earlier report §5.3 exact single-plaquette SU(2) Wilson dual-jet model (`c2^pure=1507/6144`, `L_{S_W}=-167/384`, `Q_{S_W}=1/8`, `L_{S_W^2}=5/8`, `Q_{S_W^2}=0`) plus `research/C2_UNIFORM.md` §0/§4.1 Gaussian-determinant decomposition and exact 0D determinant toy (`5/4`) and earlier report §2.3 residual. Result: exact rational pinned one-plaquette determinant-source computation `B_eff^pin=5511863/18874368=0.292029009924995...`, Sylvester PSD/Hessian determinant-jet certificate, certified rational-interval separation `B_eff^pin > B_L(13)+1/8`, exact tau-source-normalization minimum certificate, and exact mass-parameter straddle `c2^pure(1)=1507/6144 > B_L(13) > c2^pure(2)=1957/41472`. Ledger change: C11-L6 moves from "only bare single-plaquette values, pinned determinant value not computed" to **exact pinned one-plaquette Gaussian-determinant value computed and certified**; actual 4D Balaban `B_eff` remains **OPEN** with the exact local-data obstruction recorded.
- **Exact claims and labels:**
  - `PROVED (exact rational arithmetic, finite pinned one-plaquette model)`:
    `H0` is positive definite with leading Sylvester minors `[5/4,25/16,125/64,75/32,45/16,27/8,63/16,147/32,343/64,49/8,7,8]`, `det H0=8`; `det H(A,B=0)=8-(43/12)A0A1+O(A^2)`; `E1_A_xy=43/192`; exact 12-dimensional determinant-source jet `E1(A,B)=-1/2 log det H(A,B)` (40 quadratic `B` coefficients); `Ldet_xy=-366019/6291456`, `Qdet_xy=967/9216`, `c2_tail=882359/18874368`, `c2_pure=1507/6144`, **`B_eff^pin=5511863/18874368`**.
  - `NUMERICAL (proof-grade certified rational intervals; exact rational enclosures)`:
    `B_L(13) in [0.149213105997, 0.149213105998]` (exact rational `lo/hi` in `certificate.json`, width `<10^-40`); `B_eff^pin - B_L(13) > 1/8`; `B_eff^pin > B_L(13).hi + 1/8`; tau-polynomial minimum `11822548666469/49838800502784 > B_L(13).hi + 1/16` at `tau_*=1098057/3960832`.
  - `COUNTEREXAMPLE / OBSTRUCTION (pinned finite-model class only; not 4D SU(2) Wilson)`:
    mass-parameter family `c2^pure(m2=1)=1507/6144 > B_L(13).hi` while `c2^pure(m2=2)=1957/41472 < B_L(13).lo`; source-normalization family `B_eff(tau)=c2^pure+tau Ldet_xy+tau^2 Qdet_xy` has exact minimum above `B_L(13)+1/16`. Hence pinned local one-plaquette determinant data cannot identify the actual 4D Balaban `B_eff` without the actual block map/source matching.
  - `OPEN`: actual 4D SU(2) Wilson Balaban `B_eff`, actual `(M0,R_G)`, `(R1) c2^0=B_L`, `(R3)` feedback cancellation; no 4D value is claimed or promoted from this finite model.
- **Scope:** pinned single-plaquette SU(2) Wilson finite model: 4 links, 12 fluctuation coordinates, `m2=1`, two background dual variables `A0,A1`, Gaussian determinant `E1(A,B)=-1/2 log det H(A,B)`; `B_eff^pin=c2^pure+c2_tail` is the one-step (`M0=0`) determinant-dressed local value. **Not** a 4D Balaban block, **not** the actual Wilson continuum coefficient.
- **Constants:** `c2^pure=1507/6144=0.245279947916667`; `Ldet_xy=-366019/6291456≈-0.0581773`; `Qdet_xy=967/9216≈0.104926215278`; `c2_tail=882359/18874368≈0.0467490620083`; `B_eff^pin=5511863/18874368≈0.292029009925`; `B_L(13)≈0.1492131059979`; `c2_pure(m2=2)=1957/41472≈0.0471884645062`; `B_eff^pin-B_L(13)>1/8`; `min_tau B_eff(tau)-B_L(13)>1/16`.
- **Files:** `REPORT.md`, `CLAIM.md`, `w39_210_engine.py`, `w39_210_checks.py`, `verify_certificate.py`, `certificate.json`, `w39_210_checks_output.txt`, `run_stdout.txt`, `verify_stdout.txt`, `verify_full_stdout.txt`, `table_pinned_cascade.csv`, `table_mass_scan.csv`.
- **One-line public summary:** Exact rational calculation and certified PSD/interval certificate for the pinned one-plaquette SU(2) Wilson Gaussian-determinant cascade, giving `B_eff^pin=5511863/18874368` and an exact local-data obstruction leaving the actual 4D Balaban `B_eff` open.
- **Reproducibility:** `python3 w39_210_checks.py` from this working directory (pure stdlib; deterministic; ~2 min) writes the certificate and log; `python3 verify_certificate.py --full` independently verifies it and reruns the exact engine (PASS=47 FAIL=0, full-engine diff PASS); **28 corruption mutations rejected, 0 escapes; total SUMMARY PASS=75 FAIL=0** (see run log).

## 1. Exact model and definitions

Take one SU(2) plaquette `P=U0U1U2U3`, `S_W=1-Re Tr(P)/2`, with four link exponentials `U_k=exp((1/2) sum_a sigma_a(B_{k,a}+bg_k delta_{a,0}))` expanded exactly to fluctuation degree 4, mass regulator `m2=1`, and background dual numbers `A0` (link 0, color 1) and `A1` (link 2, color 1) with `A0^2=A1^2=0`. There are `NV=12` fluctuation coordinates. The Hessian `H(A,B)=m2 I+Hess_B S_W(A+B)` is a `12x12` matrix of polynomials in the 12 fluctuation variables `B` truncated to degree <=2 with coefficients in the dual background ring (exact rational `Fraction`).

The `g=0` Gaussian determinant source (Smith B3(c)/Remark 4.3(a); `research/C2_UNIFORM.md` §1, §4.1) is

`E1(A,B) = -1/2 log det H(A,B)`.

Expanding `E1(A,B)=E1_0(A)+sum_i l_i(A) B_i+sum_{i<=j} q_{ij}(A) B_i B_j+O(B^3)` and using the covariance jet `C(A)=H(A,0)^-1` gives the exact 12-dimensional Wick determinant contribution

`F2^tail(A) = sum_i C_ii(A)(q_ii(A)+1/2 l_i(A)^2) + sum_{i<j} C_ij(A)(q_ij(A)+l_i(A) l_j(A))`,

the direct multivariate analogue of `F2^tail=1/2 C(E1_00+E1_0^2)` in `research/C2_UNIFORM.md` §4.1. Its background mixed derivative `c2_tail = d_{A0} d_{A1} F2^tail(0)` is the determinant-source contribution in the pinned one-step (`M0=0`) model. Adding the pure-Wilson local value `c2^pure=1507/6144` (independently reproduced from earlier report §5.3) gives the pinned determinant-dressed value

`B_eff^pin = c2^pure + c2_tail`.

**Scope warning:** this is a finite single-plaquette model with a mass regulator `m2=1` and no coarse-graining map `M0`; it is not the actual 4D Balaban/Smith block covariance or determinant. No statement about actual 4D Wilson `B_eff` is inferred numerically.

## 2. Exact results and certificates

### 2.1 PSD/Hessian determinant jet
- `H0` (constant `A=0,B=0` Hessian): symmetric `12x12`, leading principal minors `[5/4,25/16,125/64,75/32,45/16,27/8,63/16,147/32,343/64,49/8,7,8]`, all strictly positive (Sylvester positive-definite certificate), `det H0=8`.
- Determinant background jet at `B=0`: `det H(A,0)=8+0*A0+0*A1-(43/12)A0A1+O(A^2)`; hence `E1_A_xy = -1/2(D_xy/D0-D_x D_y/D0^2)=43/192`.
- Covariance jet `C0=H0^-1`, `Cx=-C0 Hx C0`, `Cy=-C0 Hy C0`, `Cxy=C0 Hx C0 Hy C0+C0 Hy C0 Hx C0-C0 Hxy C0` are exact rational matrices stored in `certificate.json`; independent verifier checks `C0 H0=I` and every jet identity.

### 2.2 Exact determinant-source Wick contribution
The exact truncated-ring computation gives `E1_l` supported on four color-1 link directions with `D` values `(0,47/192,43/192,0)` at index 0, `(0,43/192,43/192,0)` at indices 3 and 9, and `(0,43/192,47/192,0)` at index 6; `E1_q` has 40 exact quadratic coefficients. Contracting with the covariance jet yields:

- `Ldet_D = D(3231/4096, 0, 0, -366019/6291456)` -> `Ldet_xy=-366019/6291456≈-0.0581773`;
- `Qdet_D = D(0, 0, 0, 967/9216)` -> `Qdet_xy=967/9216≈0.104926215278`;
- `F2_D = D(3231/4096, 0, 0, 882359/18874368)` -> **`c2_tail=882359/18874368≈0.0467490620083`**;
- `c2^pure=1507/6144≈0.245279947916667` (reproduced exactly);
- **`B_eff^pin = 1507/6144 + 882359/18874368 = 5511863/18874368 ≈ 0.292029009924995`**.

### 2.3 Certified intervals and separation from `B_L(13)`
Exact rational Machin/atanh interval arithmetic (independent implementation in `verify_certificate.py`, both widths `<10^-40`) gives

- `pi in [3.141592653589793..., ...]` (width `<10^-40`),
- `log 13` enclosure (width `<10^-40`),
- `B_L(13)=17 log(13)/(3 pi^4) in [0.149213105997..., 0.149213105998...]`, exact rational `lo/hi` in `certificate.json`, width `<10^-40`.

Exact rational comparisons certify `B_eff^pin > B_L(13).hi + 1/8` (since `B_eff^pin-B_L(13)>0.1428>0.125`) and `B_eff^pin > B_L(13)`.

For the determinant-source normalization family `B_eff(tau)=c2^pure+tau Ldet_xy+tau^2 Qdet_xy` (`Qdet_xy>0`), the exact vertex is `tau_*=1098057/3960832` and the minimum is `11822548666469/49838800502784`, certified `> B_L(13).hi + 1/16`. Thus changing the one-step source normalization `tau` alone cannot make the pinned one-plaquette value equal `B_L(13)`.

### 2.4 Mass-parameter straddle (`COUNTEREXAMPLE` in the finite pinned model class)
Varying the regulator `m2` in `H=m2 I+Hess S_W` gives exact rational values (full table in `table_mass_scan.csv` / `certificate.json`):

| `m2` | `c2^pure(m2)` | decimal | `L_{S_W}` | `Q_{S_W}` |
|---|---|---|---|---|
| `1` | `1507/6144` | `0.245279947916667` | `-167/384` | `1/8` |
| `2` | `1957/41472` | `0.047188464506173` | `-109/576` | `1/12` |
| `3` | `12881/663552` | `0.019412193769290` | `-547/4608` | `1/16` |
| `1/2` | `1069/648` | `1.649691358024691` | `-13/12` | `1/6` |

In particular `c2^pure(1)=1507/6144 > B_L(13).hi` while `c2^pure(2)=1957/41472 < B_L(13).lo`: an exact rational straddle of `B_L(13)` by the pinned local coefficient. This certifies that local single-plaquette data plus a chosen regulator cannot decide the actual 4D Balaban `B_eff`; the actual block map `M0`, determinant source `R_G` and two-loop matching `(R1)` remain indispensable.

## 3. Ledger status and obstruction for actual 4D Balaban `B_eff`

- **C11-L6:** `OPEN` for actual 4D SU(2) Wilson (no 4D Balaban determinant / `M0,R_G` evaluation); **upgraded** from bare local values to the exact certified pinned one-plaquette Gaussian-determinant value `B_eff^pin=5511863/18874368` with PSD/interval certificates and an exact obstruction showing local pinned determinant data do not identify the 4D value.
- **C11-L4:** residual decomposition `B_eff-B_L=(c2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)`, `V_inf=(I-M0)^-1 R_G`, is illustrated exactly in the determinant-source class (`c2^0=c2^pure`, determinant contribution `Ldet_xy+Qdet_xy`); actual `(R1) c2^0=B_L` and `(R3) L(V_inf)+Q(V_inf,V_inf)=0` remain `OPEN` for Wilson.
- No claim is made that `B_eff^pin` equals `B_L(13)` (it is certified strictly larger by `>1/8`) or that the finite model refutes/proves actual Wilson `B_eff=B_L`. The obstruction is exact in the finite pinned class and isolates the missing 4D data.

## 4. Reproducibility and corruption tests

From this working directory (pure Python 3 stdlib, deterministic, no network):
```sh
python3 w39_210_checks.py
python3 verify_certificate.py [--full]
```
- `w39_210_checks.py` builds `certificate.json` (exact rational matrices/jets, `E1_l`/`E1_q`, exact `B_eff^pin`, certified intervals, tau/mass certificates), runs the independent verifier (canonical **PASS=47 FAIL=0**), then runs **28 deterministic corruption mutations** (mutating `H0`, Sylvester minors, determinant jet, `E1_A_xy`, `E1_l/q`, covariance jets, `Ldet/Qdet/F2`, `c2_pure`, `c2_tail`, `B_eff_pin`, interval endpoints, tau/mass fields, scope) - **all 28 rejected, 0 escapes**; final `SUMMARY PASS=75 FAIL=0`.
- `verify_certificate.py` re-derives Sylvester minors, determinant/covariance jet identities, determinant-source contraction, interval constants and inequalities from the certificate; `--full` also reruns the exact engine and diffs the canonical certificate. Output log: `w39_210_checks_output.txt`, `run_stdout.txt`, `verify_stdout.txt`, `verify_full_stdout.txt`; tables: `table_pinned_cascade.csv`, `table_mass_scan.csv`.

**Exact labels:** all exact rational identities, PSD/Sylvester certificate, determinant-source expansion, `B_eff^pin`, tau-minimum and mass-straddle are `PROVED` in the explicitly stated finite pinned one-plaquette model; interval enclosures are proof-grade certified rational intervals (labelled `NUMERICAL` in the ledger taxonomy where appropriate); the local-to-4D obstruction is `COUNTEREXAMPLE/OBSTRUCTION` in the finite pinned model class; actual 4D SU(2) Wilson Balaban `B_eff` and C11-L4 matching remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
