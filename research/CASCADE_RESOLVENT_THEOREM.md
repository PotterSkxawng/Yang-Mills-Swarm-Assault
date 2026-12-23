# Campaign C16 / P1: Resolvent-coboundary cascade theorem, sharp infinite-dimensional history obstructions, and the exact `B_eff` residual

**Role:** Proof/Breach 1, Campaign C16
**Reproducibility files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no network); `checks.log` (**SUMMARY PASS=50 FAIL=0 TOTAL=50**)
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every new positive result below is infinite-dimensional Banach-space operator theory or exact finite combinatorics; every new sharpness construction is a model-class counterexample. None is an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict card

1. **New theorem (`PROVED`, infinite-dimensional Banach spaces): the linear tail cascade needs no contraction.** Let `X` be a real or complex Banach space, `M∈L(X)` power-bounded (`C_M:=sup_{n≥0}‖M^n‖<∞`), and `1∉σ(M)` (for power-bounded `M` this is equivalent to surjectivity of `I−M`, Lemma 1 below). For every `R,δ∈X`, `ℓ∈X^*`, `c0∈ℝ`, define `V_0=δ`, `V_{j+1}=MV_j+R`, and `c2(j)=c0+ℓ(V_j)`. Then for all `h,A>0` and `N≥1`, with `S_N:=Σ_{j=0}^{N-1}c2(j)/(h+A(N-j))`,
   \[
   S_N=\frac{B_{\rm eff}}{A}\log N+\rho_N,\qquad
   B_{\rm eff}=c0+\ell\big((I-M)^{-1}R\big),\qquad
   |\rho_N|\le \frac{|B_{\rm eff}|}{A}\Big(1+\frac{\pi^2 h}{6A}\Big)+\frac{2C_M\|\ell\|\,\|(I-M)^{-1}(\delta-z_*)\|}{h+A},
   \tag{0.1}
   \]
   where `z_*=(I−M)^{-1}R`. Thus `B_eff` is independent of the initial tail `δ`; the full `N`-dependent history effect is `O_h(1)`, with an explicit bound proportional to `‖(I−M)^{-1}(δ−z_*)‖`. No contraction, spectral gap, or finite-dimensionality is required.
2. **New sharpness counterexamples (`PROVED`/`COUNTEREXAMPLE`):**
   - **Residual spectrum at 1 (infinite-dimensional, no eigenvalue 1):** the unilateral shift `S` on `ℓ²(ℕ_0)` is an isometry (`C_M=1`), has no point spectrum at 1, yet `1∈σ_r(S)`; with `R=e_0`, `δ=0`, `ℓ(x)=Σ_n x_n/(n+1)` (`‖ℓ‖=π/√6`), one has `ℓ(V_j)=H_j` and `S_N/ \log N ≥ (1/(A\log N))\log(N/2)\log(1+AN/(2h))\to\infty`, so **no finite `B_eff` exists**. This refutes any infinite-dimensional extension resting only on “1 is not an eigenvalue”.
   - **Eigenvalue 1:** `M=1,R=1,ℓ=id,δ=0` gives `S_N/log N→∞` (even `~N/A`); with `R=0`, `δ=1` vs `δ=0` changes the log coefficient by `1/A`. This is the sharp visible/neutral obstruction in the linear class.
   - **Quadratic channel with 1 not in spectrum:** `M=-1` (`I−M=2` invertible, `C_M=1`), `R=0`, `Q(v)=v²`; history `δ=1` gives `S_N=\sum 1/(h+Am)=(1/A)\log N+O_h(1)` (`B_eff=1`), history `δ=0` gives `B_eff=0`. Hence the linear theorem is sharp: a quadratic observable can destroy history independence even when `I−M` is boundedly invertible and `M` is power-bounded.
   - **Non-power-bounded `M=2,R=0,δ=1`:** `c2(j)=2^j`, exponential growth, no log regime.
3. **Exact residual for the campaign chain.** Under the audited conditional inputs `(S),(L)` and the weakened linear-tail hypothesis `(LIN_pb)` (power-bounded `M_0`, `1∉σ(M_0)`) plus the quadratic-channel summability condition `(QM)`, the cascade `c2^∞=c2^{\rm loc}(z_*)=c2^0+L(z_*)+Q(z_*)` with `z_*=(I−M_0)^{-1}R_G` is `PROVED-CONDITIONAL`; the initial-history transient in the shooting excess is `O_h(1)` with the exact bound (0.1), replacing the contraction assumption of `C2_UNIFORM` by operator-theoretic power-boundedness/invertibility. **`B_eff=B_L` (and even `B_eff≤B_L`) for actual 4D Wilson remains `OPEN`:** `R_G`, `M_0`, `c2^0` and the two-loop matching constant are not evaluated in the audited corpus, and the structural axioms (additivity, scheme covariance, finite jets, exact semigroup) do not determine the sign/value.
4. **Inherited line-by-line inputs audited, no new closure:** printed Balaban RG2 Lemmas 1-2 give complex-`B` analyticity at the stated product domains; if read real-analytically, joint real-analyticity complexifies on a smaller polydisc (Lemma 4 below), closing `(A1-C)` only `PROVED-CONDITIONAL` on that reading (missing `BP_RG2_COMPLEX_B.md` remains a citation flag, not a mathematical gap). The 23-pairing / 463-monomial / 271-weighted enumeration is independently reproduced by `checks.py` (`PROVED` finite combinatorics). `(LOC2*)⇒(O4c)` remains `PROVED-CONDITIONAL` on the named readings `(W),(H),(A),(TL),(B5')`; print-only `(O4c)` remains `OPEN`.
5. **Actual 4D SU(2) Wilson status:** `c2^∞=B_L`, history/step independence of the actual Balaban-Smith tail, `(O4c)` unconditional, Smith `E`, `(H1)/(H2)`, and mass gap remain `OPEN`; Clay unsolved. no breakthrough claim.

---

## 1. Infinite-dimensional resolvent-coboundary theorem

### 1.1 Lemma 1 (surjectivity = bijectivity for power-bounded `M`; `PROVED`)

Let `M∈L(X)` on a Banach space `X` satisfy `C_M=sup_{n≥0}‖M^n‖<∞`. Then:
\[
1\notin\sigma(M)\iff I-M\text{ is bijective}\iff I-M\text{ is surjective}.
\tag{1.1}
\]
Moreover `‖(I−M)^{-1}‖≤C_{\rm inv}<∞` whenever these hold.

**Proof.** `1∉σ(M)⇒I−M` bijective is the definition of the resolvent set. Suppose `I−M` is surjective but not injective; pick `0≠v∈ker(I−M)` and `z∈X` with `(I−M)z=v`. Then `Mz=z−v`; since `Mv=v`, induction gives `M^n z=z−nv` for every `n≥0`. Power-boundedness yields `n‖v‖≤‖z‖+C_M‖z‖` for all `n`, impossible for `v≠0`. Hence `I−M` is bijective; `X` is Banach, so the bounded inverse theorem gives `C_{\rm inv}=‖(I−M)^{-1}‖<∞`. ∎

**Remark.** In infinite dimensions `1∉σ_p(M)` (“no eigenvalue 1”) is strictly weaker: the unilateral shift has `σ_p(S)=∅` yet `1∈σ_r(S)` (§2.2). The correct infinite-dimensional replacement of the finite-dimensional “1 is not an eigenvalue” is full invertibility of `I−M` (equivalently spectral exclusion `1∉σ(M)`), not point-spectrum exclusion.

### 1.2 Lemma 2 (Abel summation for cascades; `PROVED`)

Let `(b_j)_{j≥0}` satisfy `|b_j|≤B`, and let `q_0≤q_1≤…≤q_{N-1}` be real weights. Then
\[
\Big|\sum_{j=0}^{N-1}(b_j-b_{j+1})q_j\Big|
\le B\big(q_0+q_{N-1}+(q_{N-1}-q_0)\big)=2B\,q_{N-1}.
\tag{1.2}
\]
**Proof.** Summation by parts:
`Σ_{j=0}^{N-1}(b_j−b_{j+1})q_j=b_0q_0−b_Nq_{N-1}+Σ_{j=1}^{N-1}b_j(q_j−q_{j-1})`; take absolute values and use `Σ_{j=1}^{N-1}(q_j−q_{j-1})=q_{N-1}−q_0`. ∎

### 1.3 Lemma 3 (harmonic mass; `PROVED`)

For every `h,A>0` and `N≥1`,
\[
T_N(h,A):=\sum_{m=1}^N\frac1{h+Am}
=\frac1A\log N+r_N,\qquad
|r_N|\le\frac1A\Big(1+\frac{\pi^2h}{6A}\Big).
\tag{1.3}
\]
**Proof.** Write `δ_0=h/A`. Then `T_N=(1/A)Σ_{m=1}^N 1/(m+δ_0)`, and
`0≤H_N−Σ_{m=1}^N1/(m+δ_0)=Σ_{m=1}^N δ_0/[m(m+δ_0)]≤δ_0Σ_{m≥1}m^{-2}=δ_0π^2/6`. Also `0≤H_N−\log N≤1` for all `N≥1`. ∎ (Using `π²<10` gives the rational bound `(1/A)(1+5h/(3A))`, certified numerically in `checks.py`.)

### 1.4 Theorem 1 (`PROVED`)

Assume `X` Banach, `M∈L(X)`, `C_M=sup_{n≥0}‖M^n‖<∞`, and `1∉σ(M)`. Let `R,δ∈X`, `ℓ∈X^*`, `c0∈ℝ`, and set
\[
V_j=\sum_{a=0}^{j-1}M^aR+M^j\delta,\qquad c2(j)=c0+\ell(V_j).
\]
Put `z_*:=(I−M)^{-1}R`, `B_eff:=c0+ℓ(z_*)`, `w:=δ−z_*`, and `z:=(I−M)^{-1}w`. Then for all `h,A>0`, `N≥1`, (0.1) holds. Consequently:
\[
\frac{S_N}{\log N}\longrightarrow \frac{B_{\rm eff}}{A}\quad(N\to\infty),
\tag{1.4}
\]
and for two initial histories `δ,δ'∈X`,
\[
S_N(\delta)-S_N(\delta')
=\sum_{j=0}^{N-1}\frac{\ell(M^j(\delta-\delta'))}{h+A(N-j)},\qquad
\big|S_N(\delta)-S_N(\delta')\big|
\le\frac{2C_M\|\ell\|\,\|(I-M)^{-1}(\delta-\delta')\|}{h+A}.
\tag{1.5}
\]
**Proof.** Since `R=(I−M)z_*`, we have `Σ_{a=0}^{j-1}M^aR=z_*−M^jz_*`, hence `V_j=z_*+M^jw` exactly. Therefore `c2(j)=B_eff+ℓ(M^jw)`. Writing `w=(I−M)z` gives `M^jw=M^jz−M^{j+1}z`; set `b_j:=ℓ(M^jz)`, so `|b_j|≤C_M‖ℓ‖‖z‖=:B`. With `q_j:=1/(h+A(N-j))` (increasing in `j`, `q_{N-1}=1/(h+A)`), Lemma 2 gives `|Σ_{j=0}^{N-1}ℓ(M^jw)q_j|≤2B/(h+A)`. Adding `B_eff T_N(h,A)` and using Lemma 3 yields (0.1). Equation (1.5) applies the same argument with `B_eff=0` to `w=δ−δ'`. ∎

**Remarks.**
1. **Strict weakening of `(LIN)`:** a contraction `‖M^n‖≤Cρ^n` or rational decay is not used; only bounded orbit norms plus spectral exclusion of 1. This closes the infinite-dimensional caveat left `OPEN` in a prior report §2.2 and gives an explicit `O_h(1)` constant (the finite-dimensional spectral classification survives, in stronger form, in every Banach space).
2. **Finite-dimensional corollary:** if `dim X<∞` and `M` has spectral radius `≤1`, no Jordan blocks on `|λ|=1`, and `1∉σ(M)`, then `M` is power-bounded and Theorem 1 applies; this recovers the homogeneous linear cascade log coefficient without any contraction hypothesis and shows the transient is uniformly `O_h(1)` with explicit bound (0.1).
3. **Sharpness of the bound:** for `M` unitary and `R=0`, `ℓ` fixed, `δ` arbitrary, (1.5) is attained up to constants by `M=-1` oscillations: `|S_N(δ)-S_N(0)|→|Σ_{m≥1}(-1)^m/(h+Am)|·|\ell(\delta)|>0`, so the `O_h(1)` history envelope cannot be improved to `o(1)` in general.

---

## 2. Sharpness counterexamples (`PROVED` / `COUNTEREXAMPLE`)

### 2.1 Eigenvalue 1 (stationary neutral mode)

On `X=ℝ`, `M=1`, `R=1`, `δ=0`, `ℓ=id`, `c0=0`: `V_j=j`, so
`S_N=Σ_{j=0}^{N-1}j/(h+A(N-j))≥(N/2)^2/(h+AN/2)→∞`, indeed `S_N≳(N/A)\log N`. No finite `B_eff` exists. With `R=0`, `δ=1` vs `0`, `c2(j)≡1` vs `0`, so the log coefficient changes by `1/A`: history dependence. This is the finite-dimensional obstruction isolated in a prior report, now embedded in the exact theorem's necessity: `1∈σ_p(M)` violates `1∉σ(M)`.

### 2.2 Residual spectrum without eigenvalues: unilateral shift (`OPEN` infinite-dimensional warning resolved)

Let `X=ℓ²(ℕ_0)`, `S e_n=e_{n+1}`. Then `‖S^n‖=1` (`C_M=1`), `σ_p(S)=∅` (if `Sz=z`, then `z_n=z_0` for all `n`, not in `ℓ²`), yet `I−S` is not surjective: `e_0∉Ran(I−S)`. (Solving `z−Sz=e_0` gives `z_0=1`, `z_n=z_{n−1}`, so `z_n=1` for all `n`.) Take `R=e_0`, `δ=0`; then `V_j=Σ_{a=0}^{j-1}e_a`. Let `w_n=1/(n+1)∈ℓ²` (`‖w‖₂=π/√6`) and `ℓ(x)=Σ_n w_nx_n∈X^*`. Then `ℓ(V_j)=H_j:=Σ_{n=1}^j1/n`. For `j=N−m`, `m≤N/2`, `H_{N−m}≥H_{\lfloor N/2\rfloor}`, hence
\[
S_N=\sum_{j=1}^{N-1}\frac{H_j}{h+A(N-j)}
\ge H_{\lfloor N/2\rfloor}\sum_{m=1}^{\lfloor N/2\rfloor}\frac1{h+Am}
\ge \frac{\log(N/2)}{A}\log\!\Big(1+\frac{A\lfloor N/2\rfloor}{h}\Big),
\tag{2.1}
\]
so `S_N/\log N≳(\log N)^2/(A\log N)\to∞`; there is **no finite `B_eff`**. This is a genuine infinite-dimensional obstruction absent in finite dimensions: `1∉σ_p(S)` but `1∈σ_r(S)`. It justifies replacing “no eigenvalue 1” by `1∉σ(M)` in the infinite-dimensional cascade hypothesis (Lemma 1, Theorem 1). `checks.py` verifies the exact lower bound and `S_N/\log N` growth at `N=50,100,200` and the Decimal lower bound beyond 2 at `N=10^4`.

### 2.3 Quadratic channel breaks history independence even when `I−M` is invertible

On `X=ℝ`, `M=−1` (`C_M=1`, `1∉σ(M)`, `(I−M)^{-1}=1/2`), `R=0`, `c0=0`, observable `c2(j)=Q(V_j)=V_j²` (no linear `L` term). For history `δ=1`, `V_j=(−1)^j`, so `c2(j)=1` for all `j`, and `S_N=T_N(h,A)=(1/A)\log N+O_h(1)` with `B_eff=1`. For history `δ=0`, `V_j=0`, `S_N=0`, `B_eff=0`. Thus a quadratic observable (the actual `Q(V)` in `c2^loc(V)=c2^0+L(V)+Q(V)`) can make `B_eff` history-dependent even when the linearized map is invertible and power-bounded. This is the clean infinite-dimensional warning matching prior reports' finite-dimensional quadratic-neutral classification; it shows why a quadratic-channel condition `(QM)` (or contraction) is indispensable for `Q`-dependent tails.

### 2.4 Non-power-bounded linear map

`M=2,R=0,δ=1,ℓ=id`: `c2(j)=2^j`, `S_N≥2^{N-1}/(h+A)`, no logarithmic regime. Power-boundedness in Theorem 1 cannot be dropped.

---

## 3. Consequence for `c2^∞`, history independence and the exact `B_eff` residual

### 3.1 Linear and quadratic cascade forms

In the Smith/Balaban chain (audited conditional objects; see `a prior report file`, `research/O4AC_PROOF.md`, `research/C2_UNIFORM.md`):
\[
V_{j+1}=M_0V_j+R_G^{(j)}+E_j(V_j,g_j),\qquad
c_2^{(N)}(j)=c_2^{\rm loc}(V_j)=c_2^0+L(V_j)+Q(V_j),
\tag{3.1}
\]
where `L` is linear, `Q` quadratic, `R_G^{(j)}=R_G+O(e^{-cu_j})`, and `‖E_j‖≤C_g g_j^2(1+‖V_j‖)` (`E_j(0)=O(g_j^2)`). Replacing `(LIN)` contraction `‖M_0^{k←j}‖≤C_{\rm ir}L^{-α(k-j)}` by:

- **`(LIN_pb)`** `M_0` is power-bounded on the localized tail Banach space and `1∉σ(M_0)` (equivalently `I−M_0` bijective, with `C_{\rm inv}<∞`);
- **`(QM)`** for `w=δ−z_*` in the admitted initial-tail ball, the scalar quadratic channel has uniformly bounded harmonic sums: `sup_{N,h,A}|Σ_{j=0}^{N-1}Q(M_0^jw)/(h+A(N-j))|<∞` (e.g. contraction gives exponential decay; or `Q∘M_0^j` is a scalar coboundary; a prior report's cohomology gives this for contractive `F` and Lipschitz feedback);

we obtain the following infinite-dimensional refinement of `C2_UNIFORM` §3.2-3.3:

**Theorem 2 (`PROVED-CONDITIONAL` on `(S),(L),(LIN_pb),(QM)` and the Smith summation inputs).** Put `z_*=(I−M_0)^{-1}R_G`, `B_eff:=c_2^{\rm loc}(z_*)=c_2^0+L(z_*)+Q(z_*)`. Then `z_*` is finite, `B_eff` is independent of the initial tail `δ=V_0`, and the linear-transient contribution to the weighted shooting excess
\[
S_N(\delta)=\sum_{j=0}^{N-1}\frac{c_2^{(N)}(j)-B_{\rm eff}}{h+A_L(N-j)}
\]
satisfies
\[
|S_N^{\rm lin}(\delta)-S_N^{\rm lin}(\delta')|
\le\frac{2C_M\|L\|\,\|(I-M_0)^{-1}(\delta-\delta')\|}{h+A_L},
\tag{3.2}
\]
with explicit `O_h(1)` bound (0.1) for each history; the only scenario-dependent contribution to the log coefficient of `S_N` is `c_2^{\rm loc}(z_*)`. Consequently, under the Smith exact-shooting identity,
\[
e_N-c_G\gamma_2\log N
=\frac{B_{\rm eff}-B_L}{A_L}\log N+O_h(1),
\qquad B_L=c_*\log L=\frac{17}{3\pi^4}\log L,
\tag{3.3}
\]
and upper trajectory tuning `(H1)` holds iff `B_eff≤B_L`, two-sided pinning iff `B_eff=B_L` (same sign table as prior reports, now with `(LIN)` weakened from contraction to power-bounded invertibility plus `(QM)`). ∎ (Modulo the nonlinear `E_j` and cutoff terms, which are summable by the same `g_j^2/u_j` estimates as `C2_UNIFORM` §3.2; no new analytic gauge input is introduced.)

**Important logical status.** `(LIN_pb)` and `(QM)` are statements about the actual Balaban/Smith block map. They are **not proved** in the audited corpus; `(LIN_pb)` is strictly weaker than `(LIN)` for the linear part but `(QM)` is an extra condition on the quadratic observable, and our §2.3 counterexample shows neither can be dropped. Thus Theorem 2 is an exact structural theorem, not an actual-Wilson closure.

### 3.2 Exact residual and obstruction ledger

Under Theorem 2, the entire residual between the actual tuning coefficient and the continuum two-loop value is the single scheme-covariant number
\[
\Delta_{\rm tun}:=B_{\rm eff}-B_L
=c_2^0+L(z_*)+Q(z_*)-c_*\log L,\qquad c_*=\frac{17}{3\pi^4},\quad B_L=c_*\log L.
\tag{3.4}
\]
The audited corpus establishes:

1. **Exact structural identities / invariance (`PROVED` or `PROVED-CONDITIONAL`):** `c_G=11/(3\pi^2)`, `c_*=c_G^2\gamma_2` with `\gamma_2=51/121` exactly (`c_G^2\gamma_2=17/3` rational before `π^{-4}`); `B_L/A_L=17/(11π^2)`; scheme covariance `A'=A,B'=B` under tangent-to-identity Laurent changes and `B'=B+aA` under `u→u+a\log u` (so `Δ_tun` is scheme-invariant when the target transports); tail-dependent coboundary `B'(R)=B(R)+s(R)-s(F(R))` vanishes at fixed points; exact `c_2^0` local 23-pairing Wick formula and exact quadratic law `c_2^{\rm loc}(V)=c_2^0+L(V)+Q(V)`; `(LOC2*)⇒(O4c)` with Cauchy-min and 23 connected pairings.
2. **Exact non-determination (`COUNTEREXAMPLE` in model classes):** `(O4a)+(O4b+)+(O4c)` do not imply `c_2=c_*\log L` or even `c_2≤B_L` (exact Gaussian toy `r=1+θA_0+A_1, t=λA_0A_1` gives `c_2=θ+λ`; prior reports); finite jets at the pure-Wilson point do not determine `B_eff` (analytic `T_θ` and flat `C^∞` families); exact additive semigroups admit arbitrary slope `b` in `B(L)=b\log L`; local gauge-invariant `S_W,S_W^2` tails realize both signs of feedback (`L(S_W^2)=5/8>0`); quadratic neutral modes break history independence (prior reports, and §2.3 above). **No structural axiom or finite computation in the corpus forces `B_eff=B_L` or `B_eff≤B_L` for actual Wilson.**
3. **The only missing actual-Wilson inputs:** evaluation/control of `R_G`, `M_0` and `c_2^0` in a fixed Balaban-Smith scheme; proof of `(LIN_pb)`+`(QM)` for the actual tail (or the stronger `(LIN)` contraction); the two-loop matching computation identifying `c_*` with `17/(3π^4)` in that scheme; and `(H1)`/Smith `E`/v4 `(P)` as before. All are `OPEN`.

---

## 4. Line-by-line input audit for the campaign chain (inherited, verified/qualified)

1. **Complex-`B` holomorphy (`PROVED-CONDITIONAL`; complexification lemma `PROVED`).** Printed Balaban RG2 Lemma 1 (`rg2.txt:190`, eq. `(1.34)`) and Lemma 2 (`rg2.txt:226`) state `V'_k,V_k(Y,U,J,B)` are defined and analytic on `U^c_{k+1}(…)×{B: |B|<ε_1g_k^{-1} on Y}`; line 232 uses `G^c`-valued gauges and line 212 analyticity in `B'`. If the `B`-domain is complex, holomorphy in `B` is literal. If only real-analyticity is read, the following elementary lemma suffices.
   **Lemma 4 (real-analytic complexification; `PROVED`).** If `F(U,J,B)` is holomorphic in `(U,J)` near `(U_0,J_0)` and jointly real-analytic in real `B` on an open neighbourhood, then `F` extends holomorphically in `(U,J,B)` to a product polydisc around `(U_0,J_0,B_0)`, with constants enlarged by a fixed factor.
   *Proof.* Expand `F=Σ_{α,β}c_{αβ}(U,J)B^α` about the real open set; absolute convergence on `|B|<ρ` uniformly in a complex `(U,J)`-polydisc, and each `c_{αβ}` holomorphic and Cauchy-bounded on the product, gives normal convergence of the double series on a smaller product polydisc. ∎
   Status: `(A1-C)` is closed conditional on printed RG2 “analytic” meaning (at least) real-analytic; the missing note `BP_RG2_COMPLEX_B.md` is a citation flag, not a mathematical obstruction. Smith `B3(b)` (`sec03.tex:176-181`) already states `V_U,W_U` holomorphic on `{|z(b)|<ε_1}` and Lemma 4.13 proof (`sec03.tex:1090-1104`) explicitly uses Cauchy on complex lines.
2. **Tree localization / Cauchy-min (`PROVED` elementary lemma; readings `(W),(H),(A),(TL)` conditional).** If `f` is holomorphic in a bidisc of radius `2r` and `|∂_{A(b_j)}f|≤M_j e^{-δT({b_j}∪F)}`, Cauchy in the second variable plus the tree union inequality `T({b_1,b_2}∪F)≤T({b_1}∪F)+T({b_2}∪F)≤2max` gives `|∂_{b_1}∂_{b_2}f|≤(min(M_1,M_2)/r)e^{-(δ/2)T({b_1,b_2}∪F)}` (sharp extremal `czw`; discrete `ceil(T_{12}/2)`). The `(LOC2*)` row-sum convention (operator row sums, tree metric `T(B∪F)`, torus split separating inside/outside `ℓ/4` ball) and `(B5')`/Lemma 5.19 old-family uniformity are named readings of the audited Balaban/Smith statements; **print-only `(O4c)` remains `OPEN`**, with no counterexample found.
3. **23 pairings / 463 monomials / 271 weighted bound (`PROVED`, independently reproduced by `checks.py`).** Pairings `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15` (`1+3+1+3+15=23`); all 23 tensor-covariance hypergraphs connected; `vvCCC` splits `9` one-cross + `6` three-cross. Base factors `s=n_{\rm tensors}+n_{\rm cov}=(2,3,3,4,5)`; ordered two-derivative product-rule terms `s²` give `1·4+3·9+1·9+3·16+15·25=4+27+9+48+375=463`; Wick-prefactor-weighted sum `4+27+9/2+48+375/2=271`.
4. **Exact constants (`PROVED` arithmetic / certified brackets).** `c_G=11/(3π^2)=0.3715110066885718…`; `c_*=17/(3π^4)=0.0581738994432112…`; `γ_2=51/121`; `(11/3)^2·(51/121)=17/3` exact; `B_L/A_L=17/(11π^2)=0.15658728381…`; `B_L(3)=0.063910560808055…`, `B_L(13)=0.149213105997897…`; `π²/6=1.644934…` (ensures `(1/(n+1))∈ℓ²`). `checks.py` verifies all exact identities and brackets.

---

## 5. Certified computation (`checks.py` → `checks.log`, 50 PASS / 0 FAIL)

Run from `the working archive`: `python3 checks.py`. Pure Python 3 stdlib, deterministic, no network. Sections:

- **A (exact `Fraction`):** four power-bounded rational matrices (diagonal with ±1; 90° rotation; 3-cycle matrix with `M³=I` and `‖M^n‖_∞≤2`; contracting upper-triangular), verifying `C_M` bounds, `V_j=z_*+M^j(δ−z_*)` exactly for `j=0..15`, exact telescoping remainder identity, the explicit bound `|remainder|≤2C_M‖ℓ‖‖(I−M)^{-1}w‖/(h+A)`, two-history bound (1.5), and `π²`-rational harmonic mass bound; Decimal high-precision harmonic-bound check at `N=2000`.
- **B (sharpness):** exact rational lower bounds `S_N≥m²/(h+Am)` for eigenvalue 1 (`N=50..400`); exact history shift `T_N`; exact lower bound `S_N≥H_mΣ_{m'≤m}1/(h+Am')` for the unilateral shift (`N=50,100,200`), growth of `S_N/\log N`, Decimal lower bound `>2` at `N=10^4`; quadratic `M=-1` history-dependent `T_N`; exponential `M=2`.
- **C (combinatorics/constants):** brute-force matchings and connectedness for all 23 Wick pairings; `463` and `271`; exact `c_G²γ_2` rational; `B_L/A_L`; certified `B_L(3),B_L(13)` brackets; `ℓ²` weight norm.

No file reads outside slot, no external packages, no writes outside `the working archive`.

---

## 6. Status ledger, limits, credits

| Statement | Status | Witness |
|---|---|---|
| Lemma 1: power-bounded `M`: `1∉σ(M)⇔I−M` bijective`⇔`surjective | `PROVED` | §1.1 |
| Lemma 2 Abel cascade bound; Lemma 3 harmonic mass bound | `PROVED` | §1.2-1.3 |
| Theorem 1 infinite-dimensional resolvent-coboundary cascade with explicit `O_h(1)` bound and history bound (1.5) | `PROVED` | §1.4 |
| Unilateral shift residual spectrum: no eigenvalue 1, power-bounded, yet no finite `B_eff` for chosen `(R,ℓ)` | `COUNTEREXAMPLE` (infinite-dim class) | §2.2; `checks.py` §B |
| Eigenvalue 1 and non-power-bounded counterexamples | `COUNTEREXAMPLE` | §2.1, §2.4 |
| Quadratic channel breaks history independence with `I−M` invertible | `COUNTEREXAMPLE` | §2.3 |
| Theorem 2 conditional Wilson cascade with `(LIN_pb)+(QM)`, exact residual `B_eff−B_L` | `PROVED-CONDITIONAL` | §3.1-3.2 |
| Complexification Lemma 4; `(A1-C)` conditional on RG2 analyticity | `PROVED` / `PROVED-CONDITIONAL` | §4.1 |
| 23 pairings / 463 monomials / 271 weighted; exact constants | `PROVED` | §4.3-4.4; `checks.py` §C |
| Print-only `(LOC2*)`/`(O4c)`; actual `(LIN_pb)/(QM)`; `R_G,M_0` evaluation; `B_eff=B_L` or `≤B_L`; Smith `E`, `(H1)/(H2)`, mass gap | `OPEN` | §3-4; inherited corpus |
| breakthrough actual 4D Wilson result | none; Clay unsolved | - |

**Credits (internal audited corpus; no external files copied):** `a prior report file`, `research/O4AC_PROOF.md`, `research/O4AB_PROOF.md`, `research/C2_UNIFORM.md`, `research/C2_ATTRACTOR.md`, `research/WILSON_C2.md`, `research/SHOOTING_ERROR.md`; slots a prior report, a prior report, a prior report, a prior report, prior reports, a prior report, a prior report; printed Smith `sec03.tex` locators and Balaban RG2 OCR `rg2.txt` locators as audited there. External context (read only via audited prior reports survey, not proof inputs): Clay YM page (Unsolved); the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique infinite-volume limit, no mass gap); Alpöge-Sussman (no licence, cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Goldstein-Guevara `marikgoldstein/qed3-mass-gap`/Hexagon `2611.00321v2`,`2611.00369v2` (3D abelian Higgs, not 4D pure YM); Smith Zenodo 24094979 (CC-BY-4.0). No unlicensed material copied.

**Limits.** Theorem 1 is abstract Banach-space operator theory; §2 examples are finite/infinite operator or quadratic-model counterexamples, not actual Wilson measures. Theorem 2 is conditional on named Balaban/Smith readings and `(LIN_pb)+(QM)`; no value of `R_G,M_0,c_2^0` or proof of `B_eff=B_L`/`≤B_L` for 4D SU(2) Wilson is supplied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
