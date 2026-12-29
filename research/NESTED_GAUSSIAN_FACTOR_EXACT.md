# Exact rational certificate of step dependence for nested Gaussian-factor constants

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact rational computation, finite-dimensional model):** In the 1D periodic quartic block-spin analogue with `L=2`, `lambda=1`, the nested Gaussian-factor second-moment constants `b_j = sum_x Pi_j(x) x^2` are not step-independent. Exact rational values are:
     - `M_c=2`: `b_0=0`, `b_1=-23/72`, `b_0-b_1=23/72`.
     - `M_c=4`: `b_0=17/72`, `b_1=3624365/3258288`, `b_0-b_1=-2855047/3258288 = -0.876241449497404...`.
     - `M_c=6`: `b_0=3861/42875`, `b_1=392193871/5415344424`, `b_0-b_1=584761800277/33168984597000 = +0.0176297769552429...`.
     - `M_c=8`: `b_0=103283/707472`, `b_1=23544389174390405/38421514448878176`, `b_0-b_1=-1727765090027348033/3701272558575264288 = -0.466802988076192...`.
     All are exact `Fraction` identities; `b_0 != b_1` at every tested size, and the sign of `b_0-b_1` varies with coarse size (`M_c=2,6` positive; `M_c=4,8` negative).
  2. **`PROVED` (analytic second-variation lemma):** For this model, if `U_{j+1}(W)` is the constrained minimizer on `D phi = W` and `phi_0(W)` is the quadratic-energy minimizer under the same constraint, then `U_{j+1}(W)=phi_0(W)+O(W^3)` and `K(U)=K_0+3 lambda diag(phi_0^2)+O(W^4)`; therefore `Pi_j = Hess_W log Z^(j)(0)` is given exactly by rational linear algebra on the cycle Laplacian and the constraint kernels `ker M^j`, `ker M^{j+1}`.
  3. **Independent numerical confirmation:** The exact values agree with the 12-digit central-difference/Newton table of the prior 1D block-spin audit within `1.9e-7` to `2.5e-6`, consistent with its `h=2e-3` finite-difference error; the exact rationals replace those numerical entries with zero-tolerance identities.
- **Scope:** Strictly the 1D scalar quartic block-spin model (the prior numerical audit's analogue). This is **not** a 4D SU(2) Wilson statement; actual-Wilson step invariance of `b_j`, increment positivity on the last `n_0` steps, `E`, `(I1)`, `(I2)`, mass gap and Clay remain `OPEN`.
- **Constants:** `L=2`, `lambda=1`; exact rationals above; prior numerical values `b_0=0.236110922647`, `b_1=1.112350097476` (`M_c=4`) and `b_0=0.145988666156`, `b_1=0.612791418719` (`M_c=8`).
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (41 PASS / 0 FAIL, pure Python 3 stdlib, deterministic).
- **One-line public summary:** Exact rational arithmetic certifies `b_0 != b_1` for the nested Gaussian factors of the 1D quartic block-spin analogue, upgrading the numerical model-class step-dependence counterexample to a zero-tolerance algebraic identity.
- **Opening exploited:** The prior model-class counterexample to step invariance (`b_0 != b_1` was computed by Newton minimization plus `h=2e-3` central differences) and its line-locked source obstruction. The new opening is an exact second-variation derivation at `W=0`, avoiding numerical minimization and finite differences entirely.
- **Ledger item moved:** Step invariance of the Balaban (B3)(c)/Smith second-moment constants. The model-class counterexample is upgraded from `NUMERICAL` to `PROVED` (exact rational certificate); the line-level source obstruction is unchanged; actual 4D SU(2) Wilson step invariance remains `OPEN`. Secondary consumer: the last-window closure of the UV-OS transfer chain remains conditional on the unsupported premise `b_j === b`.

## 1. Model and exact second-variation lemma

Let `M_c >= 1`, `L=2`, `lambda=1`, `B=L^(j+1)`, `n=M_c B`. On the periodic cycle of `n` sites, let
\[
S(\phi)=\tfrac12\phi^T K_0\phi+\frac{\lambda}{4}\sum_i \phi_i^4,
\qquad K_0=\text{cycle graph Laplacian }(\operatorname{diag}2,\ -1\text{ on neighbours}),
\]
and let `D` be the `M_c x n` block-average matrix, `(D phi)_q = (1/B) sum_{i in block q} phi_i`. For depth `j`, `U_{j+1}(W)` is the minimizer of `S` subject to `D phi = W` on the coarse `M_c`-cycle, and
\[
\log Z^{(j)}(W)=\tfrac12\log\det\bigl(K(U_{j+1}(W))|_{\ker M^j}\bigr)
-\tfrac12\log\det\bigl(K(U_{j+1}(W))|_{\ker M^{j+1}}\bigr),
\qquad K(\phi)=K_0+3\lambda\operatorname{diag}(\phi^2),
\]
with `ker M^0={0}` and `ker M^k` the block-sum-zero space for block size `L^k`.

**Lemma (`PROVED`).** Let `phi_0(W)` minimize the quadratic energy `1/2 phi^T K_0 phi` subject to `D phi=W`. Then:
1. `U_{j+1}(W)=phi_0(W)+O(W^3)` near `W=0`.
2. For any fixed basis `Z` of a subspace `V` contained in `ker(constant)` with `K_0` positive definite on `V`,
\[
\left.\frac{\partial^2}{\partial W_a\partial W_b}\log\det\bigl(Z^T K(U(W)) Z\bigr)\right|_{W=0}
=6\lambda\sum_i H_{ia}H_{ib}\,w_V(i),
\]
where `H_{ia} = ∂(phi_0)_i/∂W_a` and, with `Z` viewed as the `d x n` matrix of basis rows,
`w_V(i)=[Z^T (Z K_0 Z^T)^{-1} Z]_{ii}`, equivalently `w_V(i)=\sum_{r,s}Z_{r,i}(Z K_0 Z^T)^{-1}_{rs}Z_{s,i}`.
3. Consequently
\[
\Pi_j(a,b):=\left.\frac{\partial^2\log Z^{(j)}}{\partial W_a\partial W_b}\right|_{W=0}
=3\lambda\sum_i H_{ia}H_{ib}\,\bigl(w_{\ker M^j}(i)-w_{\ker M^{j+1}}(i)\bigr),
\qquad w_{\ker M^0}\equiv 0,
\]
and `b_j=\sum_{x=0}^{M_c-1}\Pi_j(0,x)\,d(x)^2` with signed periodic distance `d(x)`.

**Proof.** The constraint space `ker D = ker M^{j+1}` contains no nonzero constant (a constant has block average equal to itself), so `K_0` is positive definite on `ker D`. Quadratic stationarity of `phi_0` gives `K_0 phi_0 \in range(D^T)`, hence its projection to `ker D` vanishes. Write `U=phi_0+eta` with `eta in ker D`. Projecting the stationarity equation `K_0 U+\lambda U^{\circ 3}\in range(D^T)` onto `ker D` gives `K_0|_{\ker D}\eta = -P_{\ker D}(\lambda(\phi_0+\eta)^{\circ 3})`. Since `phi_0=O(W)`, `eta=O(W^3)` by the inverse function theorem (or a contraction estimate with `K_0|_{\ker D}` bounded below). Thus `K(U)=K_0+3\lambda diag(phi_0^2)+O(W^4)` because `3\lambda diag(2phi_0 eta+eta^2)=O(W^4)`. Now for `V` with basis `Z`, let `A_0=Z K_0 Z^T` (nonsingular since `K_0|_V>0`). Since `Delta K=K(U)-K_0=O(W^2)`,
\[
\log\det(A_0+Z\Delta K Z^T)=\log\det A_0+\operatorname{tr}(A_0^{-1}Z\Delta K Z^T)+O(W^4),
\]
as the quadratic term in `Delta K` is `O(W^4)`. The `W_aW_b` second derivative of `Delta K` at `0` is `3\lambda * ∂^2_{ab}(diag(phi_0^2))=6\lambda diag(H_a \odot H_b)`, where `H_a=(H_{ia})_i`. Taking the trace with `A_0^{-1}` gives the stated `6\lambda\sum_i H_{ia}H_{ib}w_V(i)`; subtracting the `V=\ker M^{j+1}` term from the `V=\ker M^j` term and multiplying by `1/2` gives item 3. ∎

**Exact evaluation of `phi_0`.** With `K^+=K_0^+` the pseudo-inverse on `1^\perp` (implemented as `(K_0+(1/n)11^T)^{-1}`), `D` maps constants to constants and on mean-zero coarse vectors `W_0` the response is
\[
\phi_0(W)=\bar W\,\mathbf 1_n+K^+D^T y,\qquad y=\bigl(QD K^+D^T Q\bigr)^+ W_0,
\]
which is also implemented with a rank-one regularized inverse `G+(1/M_c)11^T`; all operations are in `Fraction`. The identities `D H_a=e_a`, symmetry of `Pi_j`, and constraint satisfaction are asserted exactly in `checks.py`.

## 2. Exact rational results

`checks.py` computes the exact matrices for `M_c in {2,4,6,8}` and `j in {0,1}`:

| `M_c` | `j=0` sites `n`, block `B` | `b_0` exact | `j=1` sites `n`, block `B` | `b_1` exact | `b_0-b_1` exact |
|---|---|---|---|---|---|
| 2 | 4, 2 | `0` | 8, 4 | `-23/72` | `23/72` |
| 4 | 8, 2 | `17/72` (`0.236111111111...`) | 16, 4 | `3624365/3258288` (`1.112352560608...`) | `-2855047/3258288` (`-0.876241449497...`) |
| 6 | 12, 2 | `3861/42875` (`0.090052478134...`) | 24, 4 | `392193871/5415344424` (`0.0724227011789...`) | `584761800277/33168984597000` (`+0.0176297769552...`) |
| 8 | 16, 2 | `103283/707472` (`0.145988816518...`) | 32, 4 | `23544389174390405/38421514448878176` (`0.612791804594...`) | `-1727765090027348033/3701272558575264288` (`-0.466802988076...`) |

Thus `b_0 != b_1` is certified with zero numerical tolerance for four sizes, including a sign reversal at `M_c=6`. This directly refutes the step-identification `b_j === b` in the 1D quartic block-spin model class.

**Cross-check against the prior numerical audit.** The prior block-spin table (`h=2e-3` central differences, 12 decimals) versus the exact values:

| `M_c,j` | exact decimal | prior numerical | absolute difference |
|---|---|---|---|
| 4,0 | `0.236111111111111...` | `0.236110922647` | `1.8846e-7` |
| 4,1 | `1.112352560608516...` | `1.112350097476` | `2.4631e-6` |
| 8,0 | `0.145988816518534...` | `0.145988666156` | `1.5036e-7` |
| 8,1 | `0.612791804594726...` | `0.612791418719` | `3.8588e-7` |

The deviations are within the expected `O(h^2)` central-difference error and the stability shifts recorded in the prior audit (`-1.85e-6` for `M_c=4,j=1`); the exact limits are conclusive.

**Corruption controls.** For each `(M_c,j)`, `checks.py` adds a `10^-6` perturbation and confirms it is rejected against the expected exact rational; it also asserts the exact constraint `D H_a=e_a`, exact symmetry of `Pi_j`, and exact nonzero differences. `python3 checks.py > checks.log` yields **41 PASS / 0 FAIL**.

## 3. Ledger change and scope

- **Opening exploited -> result:** The prior numerical model counterexample `b_0 != b_1` -> exact rational certificate `b_0 != b_1` for `M_c=2,4,6,8` plus analytic second-variation lemma and independent numerical-table confirmation.
- **Ledger status change (step-invariance item):** model-class counterexample upgraded from `NUMERICAL` to `PROVED` exact rational; source obstruction line-locked by the prior audit unchanged. The conditional collapse `b_j === b => b=A_L` remains valid algebra on an unsupported premise. Actual 4D SU(2) Wilson step invariance remains `OPEN`.
- **No overclaim:** this is a finite-dimensional 1D scalar block-spin computation only; it is not a 4D SU(2) Wilson theorem and does not replace the missing exact RG identity needed for actual Wilson step invariance. The last-`n_0`-window gap for the actual-Wilson chain remains `OPEN`.

## 4. Reproduction and credits

- Run `python3 checks.py > checks.log` from this directory (pure Python 3 stdlib; deterministic). Output: `41 PASS / 0 FAIL` (runtime about 2--3 minutes on a shared machine; exact rational Gaussian elimination dominates).
- Files: `REPORT.md` (this note), `checks.py`, `checks.log`.
- Credits: the 1D quartic block-spin analogue and the numerical table are from the prior block-spin audit (its self-contained numerical script and report, archived in the project records); Smith's `sec03.tex` (Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0) supplies the Balaban/Smith per-step definitions. No external code copied; all computations here are pure stdlib and were derived independently.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
