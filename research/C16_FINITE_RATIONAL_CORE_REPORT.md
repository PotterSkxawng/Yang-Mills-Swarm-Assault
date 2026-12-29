# Machine-checked finite rational core for the C16 resampling-Poincare witness and barrier cluster

## Integrator card

- **Exact claims / labels.**
  1. **Lean 4 kernel-checked 2-bit tilted-parity SOS core (`PROVED`, finite rational algebra).** In `C16Core.lean` (imports only `Init`; no Mathlib, no `sorry`, no custom axiom, no `native_decide`), with `C eps a b c = a^2+b^2+2 eps a b+(1-eps^2)c^2` and `Q eps a b c = (1-eps)C eps a b c + eps(1-eps)(a-b)^2+(1-eps)(1+eps)^2 c^2`, Lean proves `Q - (1-eps)C = eps(1-eps)(a-b)^2 + (1-eps)(1+eps)^2 c^2`, `(1-eps)C <= Q` for `0 <= eps <= 1`, equality at `(a,b,c)=(1,1,0)` (witness `f=x1+x2`), exact ratio `Q/C = 1-eps` when `C != 0`, and non-sharpness `(1-eps)/(1+eps) < 1-eps` for `0 < eps < 1`.
  2. **Machine-checkable exact finite certificate (`PROVED`, exact finite computation).** `certificate.py` independently builds exact `Fraction` expectation matrices for the finite testbeds and stores explicit `M = L D L^T` PSD certificates (`D >= 0`, `L` unit lower) in `certificate.json`; a second pass re-reads the JSON and verifies every factorization exactly. Result: **63 PASS / 0 FAIL**, exit 0, **14 models** certified, **10/10 corruption mutations rejected**.
  3. **Finite parity / smooth-family / gauge-separator core (`PROVED` finite exact identities; `COUNTEREXAMPLE` abstract models only).** Exact enumeration over the four even-parity states `E3`; exact symbolic Gaussian-moment polynomial computation gives `E[(X1-X2X3)^2] = 3t+t^2` with `t=eps^2`, `E[X1^2]=1+t`, exact ratios `13/20`, `301/10100`, `30001/100010000` at `t=1/4,1/100,1/10000`, and the exact bound `3t - R(t) = 2t^2/(1+t) >= 0`; parity boundary `x1x2=1` has `Var(x1)=1`, `E1(x1)=0`; `flip12` fixes `x3` and the full even-flip group `K` is transitive on `E3` (finite gauge-compression separator).
  4. **Axiom, sorry and statement-fidelity audit (`PROVED` audit result).** `lean_build.log` exits 0; `#print axioms` for all 12 named theorems shows only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) or no axioms; no `sorryAx`, no `Lean.ofReduceBool`, no new axioms. All constants match the accepted C16 ledger exactly, including the adjudicated correction `lambda_1 = 1-eps` (the superseded formula is explicitly refuted by the exact witness ratio `1/2` at `eps=1/2`, since `2 > sqrt(3)` iff `4 > 3`).
- **Scope.** Finite product spaces of 2-4 bits, the finite `2x2` `Z2` plaquette-edge testbed, the finite even-parity code `E3` with abstract independent Gaussian noise, and finite-dimensional rational quadratic forms. Nothing here is a theorem about the actual 4D SU(2) Wilson measure: actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, mass gap and existence remain `OPEN`; no Clay-level claim is made.
- **Constants.** `lambda_1 = 1-eps`; `a/b = (1-eps)/(1+eps)`; `1/3` (4-bit parity tilt); `1/23` (3-bit mixed tilt); `1/81` (2x2 `Z2`, `t=1/2`); `68/21` (four), `68/25` (two), `136/25` (one) gauge-character ratios; smooth ratios `13/20`, `301/10100`, `30001/100010000`; decay `((1-t)/(1+t))^(L^2)` with denominators `81, 43046721, 3^36, 3^64` for `L=2,4,6,8` at `t=1/2`.
- **Files.** `C16Core.lean`, `lean_build.log`, `certificate.py`, `certificate.json`, `certificate.log`, `audit.py`, `audit.log`, `REPORT.md`.
- **One-line public summary.** The finite rational core of the C16 resampling-Poincare barrier and counterexample cluster is kernel-checked in Lean (exact SOS identity, witness ratio, non-sharpness, finite parity/separator enumeration, Gaussian tensor and sharpness arithmetic) and independently certified by exact rational LDL PSD certificates with 10/10 corruption controls, while actual 4D SU(2) Wilson targets remain open.
- **Opening exploited -> result -> ledger change.** Accepted finite-testbed/constant core of the UV-wing campaign (exact 2-bit parity tilt adjudication, bounded-density finite boxes, `2x2` `Z2` gauge sector, smooth parity+Gaussian moment identities, finite gauge-compression separator, Gaussian tensor/sharpness arithmetic) -> standalone Lean 4 proofs with axiom audit plus a reproducible exact certificate with stored second-pass-verified LDL factors and mutation controls -> **C16-L3** finite rational/algebraic core moved from prose/rational-check status to kernel-checked and independently certified; **C16-L6** finite-volume exact tests receive machine-checkable PSD certificates; **C16-L7** finite separator interface enumerated. Actual-Wilson components remain `OPEN`.

## 1. Lean 4 formalization (`C16Core.lean`)

### 1.1 Setting

The file uses only Lean `Init` and compiles with the pinned toolchain `leanprover/lean4:v4.37.0-rc2`. It declares the quadratic forms in the mean-zero character basis `(x1, x2, x1x2)` of the 2-bit space:

- `C eps a b c = a*a + b*b + 2*eps*a*b + (1 - eps*eps)*(c*c)`;
- `Q eps a b c = (1 - eps)*C eps a b c + (eps*(1-eps)*((a-b)*(a-b)) + ((1-eps)*(1+eps)*(1+eps))*(c*c))`.

The probabilistic interpretation (that `C` is the covariance and `Q` the singleton-block resampling quadratic form of the 4-state measure `rho = 1 + eps*x1*x2`) is not assumed in Lean; it is checked by exact enumeration in `certificate.py` (Section 2).

### 1.2 Proved theorems and proof chain

| Lean theorem | Statement | Proof mechanism |
|---|---|---|
| `Q_sub_eq_sos` | `Q eps a b c - (1-eps)*C eps a b c = eps(1-eps)(a-b)^2 + (1-eps)(1+eps)^2 c^2` | unfold `Q`; commutativity of `Rat.add` and `Rat.add_sub_cancel` |
| `rat_mul_self_nonneg` | `0 <= x*x` | `Rat.nonneg_total` case split and `Rat.mul_nonneg`, sign rewrites |
| `sos_nonneg` | `0 <= Q - (1-eps)C` for `0<=eps<=1` | `Rat.mul_nonneg` on factors; `Rat.add_nonneg` |
| `tilted_lower` | `(1-eps)C <= Q` | `Rat.le_iff_sub_nonneg` + `sos_nonneg` |
| `tilted_witness` | `Q eps 1 1 0 = (1-eps)C eps 1 1 0` | SOS terms vanish at `(1,1,0)` |
| `tilted_ratio` | `Q eps 1 1 0 / C eps 1 1 0 = 1-eps` if `C != 0` | `Rat.mul_div_cancel` after witness |
| `non_sharp` | `(1-eps)/(1+eps) < 1-eps` for `0<eps<1` | `Rat.div_lt_iff`, `Rat.mul_lt_mul_of_pos_left`, `Rat.lt_of_le_of_ne` |
| `E3_even`, `E3_moment_*` | integer enumeration over `E3={(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)}`: `y1=y2*y3`, four-state sums `sum y_i=0`, `sum y_i y_j=0` (`i!=j`), `sum y1y2y3=4` | kernel `decide` on `Int`/`Bool` |
| `E3_flip12_closed`, `E3_flip12_fixes_x3`, `E3_pairs_determine_x1`, `E3_x3_nonconstant` | `flip12(y)=(-y1,-y2,y3)` preserves `E3` and fixes `y3`; every pair of coordinates determines the third; `y3` takes both signs | kernel `decide` on finite `Bool` lists |
| `tensor_eigenvalue_bound` | `q <= k * (if q=0 then 0 else 1)` for `q<=k` (cross-multiplied `q/k <= 1_{q>=1}`) | Nat case split |
| `sharpness_values` | `4*5=2*(3*4-2)`, `8*11=4*(3*8-2)`, `16*23=8*(3*16-2)`, `32*47=16*(3*32-2)` | kernel `decide` on `Nat` |

### 1.3 Build and axiom audit

Build command: `lean C16Core.lean` with the pinned toolchain binary. `lean_build.log` ends with `EXIT=0` and has no errors. All twelve `#print axioms` lines were captured:

- `YM.C16.E3_moment_x2x3` and `YM.C16.sharpness_values`: `does not depend on any axioms`.
- The other ten named theorems: `depends on axioms: [propext, Classical.choice, Quot.sound]` only.
- No `sorryAx`, no `Lean.ofReduceBool`, no `native_decide`, no custom axiom.

`audit.py` strips comments and confirms the source contains no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, or `extern` token in code, and imports only `Init`.

## 2. Exact finite certificate (`certificate.py` -> `certificate.json`, `certificate.log`)

### 2.1 Method

All arithmetic uses `fractions.Fraction`; no floating point. For each finite model the script enumerates states, forms the exact measure from the positive rational raw density, builds the covariance matrix `C` and the resummed conditional-variance quadratic form `Q` in the nonconstant character basis, and forms `M = Q - c C`. It computes an exact symmetric `L D L^T` factorization without numeric pivoting: a negative diagonal pivot or a nonzero off-diagonal under a zero diagonal rejects PSD; otherwise `L` is unit lower and `D` is diagonal with nonnegative entries. Every accepted model is stored in `certificate.json`; after writing, the JSON is re-read and `M = L D L^T`, unit-lower `L`, and `D >= 0` are independently verified. Ten mutation controls tamper with coefficients, matrices, thresholds, stored factors, ratios, moments, parity states, and decay exponents; every one must be rejected.

### 2.2 Certified models

| Model | Size / condition | Certificate (all PASS) |
|---|---|---|
| 2-bit parity tilt `eps=1/10,1/2,3/4,9/10` | `rho=1+eps x1x2`, singleton blocks | `a=1-eps`, `b=1+eps`, `a/b=(1-eps)/(1+eps)`; exact `Q=(1-eps^2)diag(1,1,2)`, `C=[[1,eps,0],[eps,1,0],[0,0,1-eps^2]]`; `Q-(1-eps)C` SOS matrix identity; witness `x1+x2` has `Var=2+2eps`, `Q=2(1-eps^2)`, ratio `1-eps`; `lambda/(a/b)=1+eps>1` |
| 2-bit PSD models | `n=3` | `Q-(1-eps)C` PSD (rank 2 pivots); `Q-(a/b)C` PSD (rank 3 pivots) |
| 4-bit parity tilt `eps=1/2` | `rho=1+(1/2)x1x2x3x4`, `a/b=1/3`; singleton blocks (`m=1`) and cycle pairs (`m=2`) | both 15x15 matrices `Q-(1/3)C` PSD with full rank 15 LDL certificates |
| 3-bit mixed tilt `eps=±1/2` | `rho=1+eps x1+(eps/3)x1x2+(eps/2)x2x3`; `a=1/12`, `b=23/12`, `a/b=1/23` | 7x7 `Q-(1/23)C` PSD, rank 7 pivots for both signs |
| 3-bit product reference | `rho=1` | 7x7 `Q-C` PSD (4 positive pivots, zero block), singleton witness `x1` ratio `1` |
| `2x2` periodic `Z2` gauge model `t=1/2` | 256 edge configurations; raw `min=1/16`, `max=81/16`, `a/b=1/81`; product of plaquette spins `=1` all 256; 7-dim gauge-invariant character sector | 7x7 `Q_g-(1/81)C_g` PSD rank 7; diagonal character ratios four `68/21`, two `68/25`, one `136/25` |
| smooth parity+Gaussian family | `E3` even-parity code + independent `N(0,eps^2)`; `t=eps^2` | `E3` moments `EY=0`, `EYiYj=delta_ij`, `EY1Y2Y3=1`; exact symbolic `E[(X1-X2X3)^2]=3t+t^2`, `E[X1^2]=1+t`, `E[X1]=0`; ratios `13/20`, `301/10100`, `30001/100010000`; identity `3t-R(t)=2t^2/(1+t)` so `R(t)<=3t` |
| parity boundary `N=2` | support `x1x2=1` | `Var(x1)=1`, `E1(x1)=0`, `lambda_1=0` |
| gauge-compression separator `m=3` | `E3`, `flip12` | closure, `x3` invariance, `x3` nonconstant, `K` transitive (one orbit of size 4), noiseless `E1(x3)=0` |
| finite-volume decay | `Z2` torus `L=2,4,6,8` at `t=1/2` | exact `((1-t)/(1+t))^(L^2)`; `L=2` gives `1/81`; denominators `43046721`, `3^36`, `3^64` |

Overall: **TOTAL PASS=63 FAIL=0**, stored-certificate second-pass verification `models=14`, **10/10 mutations rejected**.

## 3. Statement-fidelity audit

| Certified claim | Accepted ledger constant/formula | Checked by | Scope / notes |
|---|---|---|---|
| 2-bit exact resampling constant | `lambda_1=1-eps`; `a/b=(1-eps)/(1+eps)` non-sharp by factor `1+eps` | Lean `tilted_lower`, `tilted_witness`, `tilted_ratio`, `non_sharp`; certificate 2-bit exact enumeration | finite 2-bit product family only; constants drop from both forms |
| Superseded formula erratum | old formula would give `>1/2` at `eps=1/2`, refuted by exact witness ratio `1/2` (`2>sqrt(3)` iff `4>3`) | certificate erratum check | correction recorded; no use of old formula |
| 4-bit / 3-bit bounded-density PSD | `Q-(a/b)C >= 0` with `a/b=1/3` (4-bit), `1/23` (3-bit) | stored LDL certificates, second-pass verify | finite product models; not a Wilson computation |
| `2x2 Z2` gauge sector | `a/b=1/81`; ratios `68/21`, `68/25`, `136/25` | exhaustive 256-state enumeration + 7-dim LDL certificate | finite toy gauge testbed; no Wilson transfer |
| Smooth counterexample moments | `E[(X1-X2X3)^2]=3eps^2+eps^4`, `Var(X1)=1+eps^2`, ratio `(3eps^2+eps^4)/(1+eps^2)` | symbolic polynomial algebra in `t=eps^2`, exact ratios and bound | abstract smooth family; not gauge theory, not Wilson |
| Parity boundary and separator | `E1(x1)=0<Var=1`; `flip12`-invariant `x3`; transitive `K` compresses invariants | Lean finite `E3` enumeration; certificate enumeration | abstract finite models only |
| Gaussian tensor/sharpness arithmetic | `q/k <= 1_{q>=1}`; `N/(3N-2)=2/5,4/11,8/23,16/47` | Lean `tensor_eigenvalue_bound`, `sharpness_values` | cross-multiplied integer form; not the full Gaussian theorem |
| Actual-Wilson targets | `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` | no claim | remain `OPEN`; full-range `(H2)_diag` remains conditional in prior ledger |

**Statement-fidelity limitations (explicit).** The Lean file does not encode probability measures, conditional expectations, or Gaussian integration. Its `Q` is defined in the SOS decomposition form; the exact 4-state identification with the expectation matrix `Q=(1-eps^2)diag(1,1,2)` and covariance `C=[[1,eps,0],[eps,1,0],[0,0,1-eps^2]]` is certified by exact enumeration in `certificate.py`, not by Lean. The Gaussian moment computation is exact symbolic polynomial arithmetic in Python, not Lean. The `R(t)<=3t` limit statement follows from the certified identity `3t-R(t)=2t^2/(1+t)` for `t>=0`. The Gaussian all-chaos operator theorem and the general bounded-density measure theorem are not re-formalized here; only their finite rational/algebraic cores and finite-box certificates are machine-checked.

## 4. Reproducibility

```
# from this package directory
lean C16Core.lean > lean_build.log 2>&1; echo EXIT=$? >> lean_build.log
python3 certificate.py > run.log 2>&1
python3 audit.py > audit.log 2>&1
```

Expected: Lean exit 0; certificate `TOTAL PASS=63 FAIL=0`; audit `AUDIT TOTAL PASS=0 FAIL=0` with no missing phrases. See `certificate.log`, `lean_build.log`, `audit.log` for captured output.

**Final labels.** Lean SOS identity/lower bound/witness/ratio/non-sharpness, finite `E3` enumeration/separator, tensor inequality and sharpness arithmetic: `PROVED` (finite rational/algebraic core). Finite PSD LDL certificates and smooth-family moment identities: `PROVED` (exact finite/symbolic computation). Parity boundary and smooth parity+Gaussian family as counterexamples to covariance/smoothness-only barriers: `COUNTEREXAMPLE` (abstract models only). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, mass gap, existence, Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
