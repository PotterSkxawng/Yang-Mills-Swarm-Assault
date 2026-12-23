# report - C02 F1: Machine-checked rational core and a certified fixed-box Z2 threshold bracket

**Slot:** report (Campaign C02, Formalization/Reproducibility 1) · **Wave:** report
**Labels (strict):** `PROVED` / `PROVED-CONDITIONAL` / `NUMERICAL` / `COUNTEREXAMPLE` / `OPEN`. Everything here is exact finite rational arithmetic for explicit Z2 finite-box testbeds and Lean-checked finite rational lemmas; **no statement is an actual 4D SU(2) Wilson proof**.

## 0. Deliverables at a glance

1. **`PROVED` - new exact certified threshold bracket for the 4D Z2 `2×2×2` fixed-box trace.** Using only exact rational traces `Tr(T)`, `Tr(T²)`, symmetry/PSD trace bounds and exact rational-log enclosures, the fixed-box trace `X(1)=log(Tr T/λ_max)` on the 4D Z2 spatial `2×2×2` row transfer operator crosses `c=1/8192` between rational couplings `t=1/1000` and `t=1/625` (`t=tanh(β/2)`):
   - `t=1/1000` (`β≈0.002000000667`): `X(1)∈[4.80006720239×10^{-5}, 7.20014280357×10^{-5}]`, hence `X(1)≤7.20015×10^{-5}<c` (certified pass);
   - `t=1/625` (`β≈0.003200002731`): `X(1)∈[1.22884404421×10^{-4}, 1.84329359140×10^{-4}]`, hence `X(1)>c` (certified fail).
   Therefore the exact finite-box threshold satisfies `t_*∈(1/1000, 1/625)` and `β_*=2atanh(t_*)∈(0.002000000667,0.0032000068)`. Endpoints are exact `Fraction`s in `certs/brackets.json` (e.g. `Tr1_total` at `t=1/1000` is an explicit integer ratio; no floating point enters any endpoint). Verified by `code/verify_certificates.py`: **61 PASS / 0 FAIL** (`logs/verify_certificates.log`), including independent dense exact transfer-matrix cross-checks on 4D `2×1×1` and 2+1D `2×2`.
2. **`PROVED` in Lean 4 kernel - rational finite-box transfer-spectrum core.** `lean/YM/W38_032/Core.lean` (`import Init` only; no Mathlib, no `sorry`, no `axiom`, no `native_decide`) proves: exponentiated purity sandwich `Z ≤ Z²/Z₂ ≤ Z²` (i.e. `X≤P≤2X`), two-time bound `θ(2)≤θ(1)²`, sharp trace envelope `∑λ_j^T ≤ r^{T-k}∑λ_j^k`, rational division/order/rpow building lemmas, and exact 4D `(1,1,1)` spin-network dimension counts `dimTotal 1=15`, `2=99`, `3=421` by kernel `decide`. `AxiomAudit.lean` prints kernel axiom sets: `[propext, Classical.choice, Quot.sound]` for Prop theorems and **no axioms** for the dimension counts (`logs/lean_axiom_audit.log`; compile exit 0, `logs/lean_core.log`).
3. **Reproducibility/statement-fidelity audit.** Token scan of our Lean files and four public C02-related Lean modules (`W37B2/TransferTower`, `W37_377/Core`, `report/TraceCriterion`, `report/FiniteSpectrum`) finds **0** `sorry`/`admit`/`native_decide`/`implemented_by`/`extern`/axiom declarations (`logs/audit.log`, SHA-256 prefixes recorded). Public Mathlib modules are text-audited only (Mathlib not built locally); our Lean core is compiled and axiom-audited locally. Inherited constants `c=1/8192`, exact report Z2 engine conventions, and report `(1,1,1)` multiplicities `15,99,421,1359` were checked (our Lean `dimTotal` reproduces `15,99,421`). Copies of report's internal exact Z2 engine (`z2core.py`, `z2cert.py`, `certify_z2.py`) are used with attribution; all new certificate/verifier code is in `the working archive`.

## 1. Exact trace-bound theorem (`PROVED`, finite Z2 testbed)

Let `T_h = C diag(κ) C` be a centre-sector block of the Z2 row transfer operator on a spatial torus with rational `t=p/q`, where `C_{m,m'}=dval(m⊕m')` and `κ(m)=tanh(β)^{|m|}>0`. In the cycle-space Fourier basis, `C` has strictly positive eigenvalues `∏_f(q+p(-1)^{·})>0` (up to the positive normalization `q^P`), so `T_h` is positive semidefinite and `0≤λ_h≤Tr T_h`. Also `C_{00}=dval(0)=Σ_{S:∂S=∅}t^{|S|}≥1` and `C` is symmetric, so `T_{00}=Σ_m C_{0m}κ(m)C_{m0}≥C_{00}²≥1`, hence `λ_max≥1` (exact rational check `T00_diag≥1` in the certificate). With `M=max_h Tr T_h`, `0≤λ_max≤M` and:
\[
\log(\operatorname{Tr}T/M)\le X(1)\le \log\operatorname{Tr}T,\qquad
\log(\operatorname{Tr}T^2/M^2)\le X(2)\le \log\operatorname{Tr}T^2 .
\]
All logarithms are enclosed by exact rational atanh-series bounds with explicit geometric tails. Evaluating at `t=1/1000` and `t=1/625` gives the bracket in §0.1. This is a finite Z2 abelian testbed; it is **not** an actual 4D SU(2) Wilson statement.

## 2. Files and reproducibility

- `lean/YM/W38_032/Core.lean`, `lean/YM/W38_032/AxiomAudit.lean` - Lean 4 core + axiom audit (compile from `the working archive`: `lean -o ../build/YM/W38_032/Core.olean YM/W38_032/Core.lean`, then with `LEAN_PATH=../build` compile `AxiomAudit.lean`).
- `code/run_brackets_fast.py` → `certs/brackets.json`, `logs/certificates.log` (exact trace certificates; pure Python 3 stdlib, ~18 s).
- `code/verify_certificates.py` → `logs/verify_certificates.log` (**61 PASS / 0 FAIL**; dense exact cross-checks + exact recomputation).
- `code/z2core.py`, `code/z2cert.py`, `code/certify_z2.py`, `code/certify_all.py` - report internal exact Z2 engine copied with credit; `code/run_brackets_fast.py` and `verify_certificates.py` are new.
- `logs/audit.log` - import/banned-token/SHA-256 audit.

## 3. Scope / OPEN

Actual 4D SU(2) Wilson fixed-box `X_N(s)≤1/8192` at the principal crossover box remains **OPEN**; no actual-Wilson estimate, truncation-tail improvement for SU(2), or mass-gap claim is made. The next C02 consumer step is replacing the Z2 trace-bound testbed with certified SU(2) `(1,1,1)` character-expansion entries and larger-box transfer blocks. **Labels: §0.1-0.2 `PROVED` (finite Z2/Lean rational core); actual 4D SU(2) crossover trace `OPEN`.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
