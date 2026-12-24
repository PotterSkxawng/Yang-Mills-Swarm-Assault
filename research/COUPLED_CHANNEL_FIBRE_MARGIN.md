# Effective coupled-channel fibre margin: sharpening and correcting the `(W) <-> M2` criterion

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (finite-dimensional block-operator algebra): the exact effective coupled-channel fibre margin `c_* := kappa n'^2 / W = ||D^{-1/2} X||^2 / ||X||^2` (`X = C^* A^{-1/2}`, with `c_* := 0` when `X = 0`) satisfies the identity
     `kappa = c_* W / n'^2` and the sharp two-sided bracket
     `1 / lambda_max(D) <= c_* <= alpha_D := 1 / lambda_min(D)`.
     It is the smallest constant in `kappa <= c W / n'^2`, with exact spectral formula and equality criteria.
  2. `COUNTEREXAMPLE` (to the literal "iff" in the predecessor Corollary 2.2(c), block-operator class): an explicit admissible family with `W = 1`, `kappa = 1 / n'^2` (so `(W)` holds with `K_W = 1` and M2 holds with `K_1 = 1`), `c_* = 1`, yet `alpha_D = 2^j -> infinity`. Thus `sup alpha_D < infinity` is **sufficient but not necessary** for uniform `(W) => M2`.
  3. `PROVED` (exact product-Gaussian all-chaos evaluation, `m >= 2`): a decoupled fibre eigenline `r` has `D r = r`, `C r = 0`; the coupled vector is a pure eigenvector with eigenvalue `lambda_+ = 1 + 2^{1-m}/n'`. Hence `alpha_D = 1` but `c_* = 1 / lambda_+ < 1`, with closed-form `W` and exact rational values for `m = 2, 3, 4`, `n' = 2, 4, 8`.
  4. `PROVED` (hidden-channel decoupling lemma): if `H_v = H_1 + H_2` orthogonally, `Ran X subset H_1`, and `D = D_1 + D_2`, then `W, kappa, c_*` depend only on `(A, C, D_1)` while `alpha_D = max(alpha_{D_1}, alpha_{D_2})`. A hidden channel with `lambda_min(D_2) -> 0` blows up `alpha_D` and leaves `(W), M2, c_*` untouched.
- **Scope.** All theorems are finite-dimensional block-operator algebra or exact model-class computations (product-Gaussian scalar testbed; hidden-layer gauge testbed imported from the predecessor). **Nothing here is an actual 4D SU(2) Wilson theorem.** Actual Wilson uniform fibre margin, uniform coupled-channel margin, `(W)`, SDPI margin and M2 remain `OPEN`.
- **Constants.** `c_* = kappa n'^2 / W`; `1/lambda_max(D) <= c_* <= alpha_D`; counterexample `W = 1, kappa = 1/n'^2, K_W = K_1 = 1, alpha_D = 2^j`; product Gaussian `c_* = 1/(1 + 2^{1-m}/n')`, `W = 2(1 - 2^{1-m})/(2^m + (2^m - 2)/n')`; reduced `m=2, n'=4` block `W = 2/9, kappa = 1/81, c_* = 8/9, alpha_D = 1`.
- **Files.** `REPORT.md` (this report); `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic); `checks.log` (112 PASS / 0 FAIL, including negative/corruption controls).
- **One-line public summary.** Exact coupled-channel fibre margin `c_*` corrects the weighted-coherence/M2 equivalence and separates harmless decoupled hidden modes from true fibre-margin blow-up.
- **Opening exploited.** The tension between the predecessor exact sandwich / Corollary 2.2(c) "iff" statement (`(W) <=> M2` uniformly iff `sup alpha_D < infinity`) and the same report's hidden-layer paragraph (fibre margin "not necessary for W or M2"). The seed's own all-chaos product-Gaussian block contains a decoupled fibre eigenline already at finite `alpha_D`, which is the finite-size signature of the same phenomenon.
- **Ledger item moved.** Principal: fibre-margin/M2 equivalence criterion and sharp constants (C06-L3), replacing `alpha_D` by `c_*` as the exact per-block constant and refuting the literal necessity of `sup alpha_D < infinity`. Direct consequences: necessity/sufficiency answer (C06-L7), hidden-mode scope (C06-L4), and exact missing-estimate refinement (C06-L8). No actual-Wilson item is closed.

---

## 1. Setup and the predecessor opening

On a finite torus with block map `c`, cube form `T = L' = [[A, C], [C^*, D]]` on `H_c (+) H_v`, `A = Q T Q > 0`, `D = P T P > 0`, `C = Q T P`. The predecessor defines
\[
W := n'^2 \|C^* A^{-1/2}\|^2,\qquad
\kappa := \|A^{-1/2} C D^{-1} C^* A^{-1/2}\| = \|D^{-1/2} C^* A^{-1/2}\|^2,\qquad
\alpha_D := \|D^{-1}\| = \lambda_{\min}(D)^{-1},
\]
and proves the exact sandwich
\[
\frac{W}{c_0 n'^2} \le \kappa \le \frac{\alpha_D W}{n'^2},\qquad c_0=(L/n)^4,\quad \lambda_{\max}(D)\le c_0.
\]
The lower edge is `W/(n'^2 lambda_max(D))`, and the upper edge uses `alpha_D`, the global worst-case inverse fibre eigenvalue. Corollary 2.2(c) of the predecessor asserted that for any class of block operators, uniform `(W) <=> M2` holds with finite constants **iff** `sup alpha_D < infinity`, "otherwise `(W)` alone cannot imply M2". The same report's local hidden-layer theorem says `alpha_D -> infinity` while `W` and `kappa` are unchanged, i.e. fibre margin is **not necessary** for `W` or M2. The two statements conflict unless "iff" is corrected by restricting `alpha_D` to the coupled channel. The exact replacement is the following.

## 2. Theorem 1 - Effective coupled-channel fibre margin (`PROVED`)

Let `X := C^* A^{-1/2} : H_c -> H_v`. Then `W = n'^2 ||X||^2` and `kappa = ||D^{-1/2} X||^2`. Define
\[
c_* :=
\begin{cases}
\dfrac{\kappa\, n'^2}{W} = \dfrac{\|D^{-1/2}X\|^2}{\|X\|^2}, & X\ne 0,\\[6pt]
0, & X=0.
\end{cases}
\]

**Theorem 1.**
1. *(Exact factorization)* `kappa = c_* W / n'^2` on every block (including `X=0`).
2. *(Sharp bracket)* `1/lambda_max(D) <= c_* <= alpha_D = 1/lambda_min(D)`; both edge bounds are attained. Write `tau := lambda_max(D)` for the lower edge `1/tau`.
3. *(Optimality)* `c_*` is the smallest constant `c` such that `kappa <= c W / n'^2` for the given block. For `X != 0`,
   \[
   c_* = \frac{\lambda_{\max}(X^* D^{-1} X)}{\lambda_{\max}(X^* X)}.
   \]
4. *(Equality criteria)* `c_* = alpha_D` iff some top right singular vector `g` of `X` (i.e. `||X g|| = ||X|| ||g||`) has nonzero `X g` in the eigenspace of `D` for `lambda_min(D)`. Similarly `c_* = 1/lambda_max(D)` iff some top right singular vector of `X` maps into the `lambda_max(D)` eigenspace of `D`.

*Proof.* (1) Substitute `W = n'^2 ||X||^2` and `kappa = ||D^{-1/2}X||^2`. (2) From `lambda_min(D) I <= D <= lambda_max(D) I` we get `(1/tau) I <= D^{-1} <= alpha_D I`; multiplying by `X` and taking the largest eigenvalue of `X^* D^{-1} X` gives `(1/tau)||X||^2 <= ||D^{-1/2}X||^2 <= alpha_D ||X||^2`. Divide by `||X||^2`. (3) Immediate from (1); for `X != 0`, `||D^{-1/2}X||^2 = lambda_max(X^* D^{-1} X)` and `||X||^2 = lambda_max(X^* X)`. (4) Let `S = X^*X >= 0` and `M = alpha_D S - X^* D^{-1} X >= 0` in the Loewner order. `c_* = alpha_D` iff `lambda_max(X^*D^{-1}X) = alpha_D lambda_max(S)`, iff some top eigenvector `g` of `S` satisfies `<g, M g> = 0`; since `M >= 0`, this is `Mg = 0`, i.e. `X g` lies in the `D^{-1}` top eigenspace, equivalently the `D` eigenspace at `lambda_min(D)`. The lower-edge criterion is identical with `D^{-1} - (1/tau)I >= 0`. ∎

**Remark 1 (relations to the seed sandwich and to Schur).** The theorem strictly refines both edges: `1/tau = 1/lambda_max(D) >= 1/c_0`, and `c_* <= alpha_D`. Since `alpha_D` can be much larger than `c_*` when the worst `D` eigenvector is weakly coupled or decoupled, the predecessor upper edge `kappa <= alpha_D W/n'^2` is valid but not sharp. For the Schur/SDPI side, `S_V = D - C^*A^{-1}C = D^{1/2}(I - Z Z^*)D^{1/2}` with `Z = D^{-1/2}C^*A^{-1/2}`, `||Z||^2 = kappa`; the exact scalar bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)` and the `(F)+(W) => (S)` consequence are independently certified in a companion lane of the same wave (credited there; cross-checked here in §6, not claimed as this report's primary result).

## 3. Counterexample to the literal "iff" (`COUNTEREXAMPLE` in the block class)

For `j >= 1`, set `n'_j = 2^{j+1}`, `eps_j = 2^{-j}`, `H_c = H_v = R^2`, and
\[
A = I_2,\qquad C = C^* = \frac{1}{n'_j} E_{11},\qquad D = \operatorname{diag}(1, \varepsilon_j).
\]
Then `T = [[A,C],[C^*,D]]` is positive semidefinite because its Schur complement is
`D - C^* A^{-1} C = diag(1 - 1/n_j'^2, eps_j) > 0` (for `n'_j >= 4`), and its largest eigenvalue is `max(1 + 1/n'_j, eps_j) <= 5/4 <= 2 <= c_0 = 16` on any legal fixed-ratio torus (`L/n >= 2`). Direct evaluation gives:
\[
X = \frac{1}{n'_j} E_{11},\quad \|X\|^2 = \frac{1}{n_j'^2},\quad W = 1,\quad
\kappa = \frac{1}{n_j'^2},\quad c_* = 1,\quad \alpha_D = \frac{1}{\varepsilon_j} = 2^j .
\]
Therefore:
- `(W)` holds uniformly with `K_W = 1`;
- M2 holds uniformly with `K_1 = 1`, since `kappa = 1/n_j'^2 <= 1/n_j'^2`;
- `c_* = 1` is uniformly bounded and `kappa = c_* W/n'^2`;
- yet `sup_j alpha_D = infinity`.

This refutes the literal "iff" / "otherwise `(W)` alone cannot imply M2" statement. The hidden zero mode sits in the `D` channel decoupled from `C`. The degenerate variant `A=1, C=0, D=eps_j` gives `W = kappa = c_* = 0` and M2 with `K_1 = 0`, again with `alpha_D -> infinity`.

**Corrected criterion.** Uniform fibre margin `sup alpha_D < infinity` implies `sup c_* <= sup alpha_D < infinity`, hence uniform `(W) => M2` with `K_1 = a_0 K_W`. It is **not necessary**. The exact per-block constant is `c_*`; a uniform bound `sup c_* <= a_0 < infinity` is sufficient for uniform `(W) => M2` with `K_1 = a_0 K_W`. (For a class whose bad sequences have `W` bounded below, `sup c_* < infinity` is also necessary; if `W -> 0` along the bad sequence, `c_* W = kappa n'^2` may stay bounded even with `sup c_* = infinity`, so the literally necessary and sufficient class condition remains `sup_{W <= K_W} c_* W <= K_1`.)

## 4. Theorem 2 - Product-Gaussian all-chaos exact evaluation (`PROVED`)

Use the predecessor product-Gaussian chaos-`m` testbed: orthonormal basis `B_a = He_a(phi_0) He_{m-a}(phi_1)` (`a=0,...,m`), Gram `G_a = a!(m-a)!`, and diagonal `T` with eigenvalues `lambda_a = 1` for `a=0,m` and `lambda_a = 1 + 1/n'` for `1 <= a <= m-1`. The coarse vector is `qhat_a = binom(m,a)` with `||qhat||^2 = 2^m m!`.

**Theorem 2 (all `m >= 2`).**
1. `r := B_0 - B_m` lies in `H_v` and satisfies `T r = r`, `C r = Q T r = 0`, `D r = r`.
2. Let `v := P T qhat`. Then `v in H_v`, `v` is orthogonal to `r`, and `v` is an exact eigenvector of `D`:
   \[
   D v = \lambda_+ v,\qquad \lambda_+ := 1 + \frac{2^{1-m}}{n'}.
   \]
3. Consequently
   \[
   \alpha_D = 1,\qquad c_* = \frac{1}{\lambda_+} = \frac{1}{1 + 2^{1-m}/n'} < 1,\qquad
   W = \frac{2(1-2^{1-m})}{2^m + (2^m - 2)/n'},\qquad
   \kappa = \frac{W}{n'^2 \lambda_+}.
   \]
For `m=1`, `T qhat = qhat`, hence `C = 0`, `W = kappa = c_* = 0`, `alpha_D = 1`.

*Proof.* Write `L = 1 + 1/n'`. Since `qhat_a = binom(m,a)`, using `sum_a binom(m,a)^2 a!(m-a)! = 2^m m!` and the two endpoint terms gives
\[
c_0 := \frac{\langle \hat q, T \hat q\rangle}{\langle \hat q,\hat q\rangle}
= L - \frac{2^{1-m}}{n'}.
\]
Thus `v_a = (lambda_a - c_0) qhat_a` equals `(2^{1-m}-1)/n'` at `a=0,m` and `(2^{1-m}/n') binom(m,a)` for `1 <= a <= m-1`. It follows that `v` is `G`-orthogonal to `qhat` (so `v in H_v`) and to `r`. Applying `T`:
\[
T v - \lambda_+ v = \mu\,\hat q,\qquad
\mu := \frac{2^{1-m}(1-2^{1-m})}{n'^2},
\]
because at endpoints `(1 - lambda_+) v_a = mu` and at interior indices `(L - lambda_+) v_a = mu binom(m,a)`. Since `v in H_v` and `Q` is the `G`-orthogonal projection onto `span(qhat)`, we obtain `P T v = T v - mu qhat = lambda_+ v`, i.e. `D v = lambda_+ v`. Because `v` is a nonzero eigenvector of `D` with eigenvalue `lambda_+ > 1` and `r` is an eigenvector with eigenvalue `1` orthogonal to `v` (and `r` spans `ker C`), the spectral formula gives `c_* = <v,D^{-1}v>/||v||^2 = 1/lambda_+`. The formula for `W` follows from `||v||^2 = 2 m! (1 - 2^{1-m}) / n'^2`, `W = n'^2 ||v||^2 / <qhat,T qhat>`, and `kappa = c_* W/n'^2`. ∎

**Exact rational table** (verified in §7; `alpha_D = 1` throughout):

| `m` | `n'=2` `(W, kappa, c_*)` | `n'=4` `(W, kappa, c_*)` | `n'=8` `(W, kappa, c_*)` |
|---|---|---|---|
| 1 | `(0, 0, 0)` | `(0, 0, 0)` | `(0, 0, 0)` |
| 2 | `(1/5, 1/25, 4/5)` | `(2/9, 1/81, 8/9)` | `(4/17, 1/289, 16/17)` |
| 3 | `(3/22, 1/33, 8/9)` | `(3/19, 3/323, 16/17)` | `(6/35, 1/385, 32/33)` |
| 4 | `(7/92, 7/391, 16/17)` | `(7/78, 7/1287, 32/33)` | `(7/71, 7/4615, 64/65)` |

**Reading.** Even with no hidden zero mode, `alpha_D = 1` overestimates the true coupled-channel constant by the factor `lambda_+ = 1 + 2^{1-m}/n' > 1`; the worst fibre direction `r` is decoupled from `C`. This is the exact seed-model instance explaining why `alpha_D` is conservative. Adding a hidden channel with `lambda_min -> 0` (below) drives `alpha_D` to infinity while all three coupled quantities `W, kappa, c_*` stay fixed.

## 5. Hidden-channel decoupling lemma and ledger consequences

**Lemma 3 (decoupling, `PROVED`).** Suppose `H_v = H_1 + H_2` orthogonally, `Ran X subset H_1` (equivalently `C H_2 = 0`), and `D = D_1 + D_2` in the same orthogonal splitting. Then `W` and `kappa` depend only on `(A,C,D_1)` and `c_*` equals the coupled-channel constant of `D_1`; meanwhile `alpha_D = max(alpha_{D_1}, alpha_{D_2})`.

*Proof.* `||X||`, `X^*D^{-1}X = X^*D_1^{-1}X` do not see `D_2`. `alpha_D = max(1/lambda_min(D_1), 1/lambda_min(D_2))`. ∎

**Exact reduction of the `m=2, n'=4` product-Gaussian block.** In an orthonormal basis `{q, u, r}` with `D_u = 9/8`, `D_r = 1`, `A = 9/8`, `C = 1/8` (all other entries zero), `W = 2/9`, `kappa = 1/81`, `c_* = 8/9`, `alpha_D = 1`. Appending a hidden channel `h` with `D_h = eps` and zero coupling leaves `W, kappa, c_*` unchanged and gives `alpha_D = 1/eps`, which diverges as `eps -> 0`. The predecessor hidden-layer theorem realizes exactly such a zero-coupling decaying channel in the local product `SU(2) x Z2` gauge Gibbs class; the global hidden mode `T sigma = 0` is the degenerate `C = 0` instance.

**Ledger consequences (exact scope marked).**
- **C06-L3 (fibre-factor equivalence and sharp constants).** The exact per-block identity is `kappa = c_* W/n'^2` with `c_*` characterized in Theorem 1; the literal "iff `sup alpha_D < infinity`" in predecessor Corollary 2.2(c) is `COUNTEREXAMPLE`/refuted, and the corrected statement is: uniform `alpha_D` bound is *sufficient*, `c_*` is the exact constant, and decoupled hidden modes do not affect `(W) => M2`.
- **C06-L7 (is fibre margin sufficient, necessary, or only conservative?).** For `(W) => M2`: fibre margin is **sufficient, not necessary, and conservative** (`kappa <= c_* W/n'^2 <= alpha_D W/n'^2`, both inequalities sharp on explicit blocks; strict in product-Gaussian chaos `m >= 2`). For the Schur/SDPI margin: `alpha_SDPI >= alpha_D`, so fibre margin (or an equivalent bad-mode exclusion) *is necessary* for a finite SDPI margin, but not sufficient alone; `(F)+(W)` yields the explicit bound `alpha_SDPI <= 1/(1/a0 - K_W/n'^2)` (equivalently `a0/(1 - a0 K_W/n'^2)`), cross-checked against the independent companion certification and proven sharp on `T_c = [[1,c],[c,1]]`. Decoupled hidden modes that are harmless for M2 still blow up `alpha_D` and `alpha_SDPI` if `S_V` retains the small eigenvalue, so M2 control cannot replace SDPI control.
- **C06-L4 (hidden-layer scope).** Hidden/topological fibre modes split into (i) modes in a `D`-invariant subspace orthogonal to `Ran C^*`, harmless to `W, kappa, c_*, M2` but fatal to `alpha_D`/SDPI; (ii) coupled modes affecting `c_*`. In the product-Gaussian block and predecessor hidden-layer/global mode all such modes are explicit. This remains a non-Wilson/model-class obstruction; actual SU(2) Wilson has no such hidden layer available by fiat.
- **C06-L8 (actual-Wilson missing estimates).** For an M2-only target the exact needed analytic input is a uniform **coupled-channel** bound `sup c_* <= a_0 < infinity` plus `(W)`; the stronger uniform `alpha_D` bound is not logically necessary for M2. If the consumer needs `S_V`/SDPI/Gram control, a uniform all-fibre `alpha_D` bound (or a direct `S_V` lower bound) remains necessary; under `(F)+(W)` the separate `(S)` assumption can be absorbed with explicit constants. **All actual 4D SU(2) Wilson inputs `(F),(W),(S),(B)` and both `sup alpha_D` and `sup c_*` uniform bounds remain `OPEN`.**

## 6. Schur/SDPI cross-reference (credited companion overlap)

For the scalar block `T_c = [[1,c],[c,1]]` (`A=D=1, C=c`): `alpha_D = 1`, `kappa = c^2`, `S_V = 1 - c^2`, `alpha_SDPI = 1/(1-c^2) = alpha_D/(1-kappa)`, attaining the upper edge. With `alpha_D <= a0` and `W <= K_W`, the predecessor sandwich gives `kappa <= a0 K_W / n'^2`, hence
\[
\alpha_{\rm SDPI} \le \frac{\alpha_D}{1-\kappa} \le \frac{a_0}{1 - a_0 K_W/n'^2}
= \frac{1}{1/a_0 - K_W/n'^2}
\]
whenever `a0 K_W < n'^2`. This is the same bound as `S_V = D - C^*A^{-1}C >= (1/a0 - K_W/n'^2) I`; sample `n'=4, a0=2, K_W=1` gives `16/7`. Both expressions and the scalar equality family are verified in `checks.py` §D; the bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)` is the primary certified theorem of the independent companion certification lane in this wave, not a new claim here.

## 7. Certified checks and reproduction

`checks.py` is pure Python 3 stdlib (`fractions.Fraction`, `math.comb/factorial`), deterministic, and exits `0`; `checks.log` records **112 PASS / 0 FAIL**. Sections:
- **§A (17 checks):** S1 family, exponential family, aligned/upper/lower/tie/zero-coupling diagonal 2-channel blocks; verifies `kappa = c_* W/n'^2`, bracket, attained bounds.
- **§B (19 checks):** 5-member sequence `j=1..5` of the counterexample to the literal `iff` (`n'=4,8,16,32,64`), exact PSD/`lambda_max <= c0`, uniform `(W)` `K_W=1`, M2 `K_1=1`, unbounded `alpha_D = 2,4,8,16,32`; degenerate `C=0` variant; negative control `alpha_D > c_*`.
- **§C (65 checks):** exact rational compression for `m=1..4`, `n'=2,4,8`; explicit decoupled eigenvector `r`; exact `D^{-1}` solve; pure coupled eigenvector `D v = lambda_+ v`; general `W` formula; closed-form `m=2`; reduced `m=2, n'=4` block and hidden-channel extension `eps = 1/2, 1/16, 1/1024`.
- **§D (8 checks):** scalar Schur equality family `c=1/2,3/5,4/5`; `(F)+(W) => (S)` arithmetic equality `a0/(1-a0 K_W/n'^2) = 1/(1/a0 - K_W/n'^2)` and sample `16/7`; negative control showing fibre margin alone does not bound SDPI (`c=99/100`: `alpha_D=1, alpha_SDPI=10000/199 > 50`).
- **§E (3 checks):** negative/corruption controls: `c_* != alpha_D` in the counterexample, lower sandwich check in the reduced block, `X=0` convention.

**Credits and inputs.** Read-only internal predecessor inputs: the fibre-margin synthesis report (exact sandwich, S1/S2 blocks, local product `SU(2) x Z2` hidden-layer decay theorem, product-Gaussian all-chaos spectrum, conditional SDPI consumer constants), the coherence/fibre audit report (scope and S2 non-realizability), and the layered-separator report (scope discipline for hidden modes). Companion exact-certification lane credited for the independent Schur bracket and sandwich-edge audit; scout and ledger-officer lanes credited for lane mapping and missing-estimate DAG. No external material copied; no unlicensed repository content used.

## 8. Scope, limitations, and OPEN list

- Theorems 1 and 2 and Lemma 3 are exact finite-dimensional linear algebra / exact rational compression; they are `PROVED` in that scope.
- The counterexample of §3 is `COUNTEREXAMPLE` to the literal class-level "iff" statement and lives in the admissible block-operator class `0 <= T <= c_0 I`; whether the particular `2 x 2` block arises from a full 4D lattice conditional-expectation system is not claimed. The product-Gaussian and hidden-layer calculations show the same decoupling phenomenon in actual block-Markov testbeds supplied by the predecessor.
- **Actual 4D SU(2) Wilson:** uniform `alpha_D`, uniform `c_*`, `(W)`, M2, `(S)`, `(B)`, the mass gap and the Clay problem remain `OPEN`. This report does not claim any actual-Wilson bound; it isolates which fibre estimate is logically required for M2 versus SDPI/Gram.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
