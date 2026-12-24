# All-chaos Gaussian block-resampling barrier, sharp constant, and non-Gaussian boundary

**Role:** Bridge/Consumer 1 (B1), Campaign C21 (UV-wing `(GC*)/(CD-poly-W)`).
**Labels used:** `PROVED` (exact theorem/operator algebra and exact finite checks), `NUMERICAL` (reported tables), `COUNTEREXAMPLE` (explicit finite models), `OPEN` (actual 4D SU(2) Wilson targets). All actual-Wilson statements below remain `OPEN`.

---

## 0. Result summary

1. **New sharp theorem (`PROVED`): all-chaos Gaussian block-resampling barrier.** Let `X ~ N(0,C)` be a centered Gaussian vector on a finite torus/lattice with invertible covariance `C`, let `V_z` be any finite family of coordinate blocks with positive weights `w_z`, and set `P_z f = E[f | sigma(X_{V_z^c})]`, `E(f) = sum_z w_z E[(f-P_z f)^2]`. Define the first-chaos constant
   \[
   \lambda_1:=\inf_{a\ne0}\frac{\sum_z w_z\, E[(a\cdot X-P_z(a\cdot X))^2]}{\operatorname{Var}(a\cdot X)} .
   \tag{0.1}
   \]
   Then for **every** real `f in L^2(mu)` (all chaos orders, all nonlinear/oscillatory functions),
   \[
   E(f)\ \ge\ \lambda_1\,\operatorname{Var}(f).
   \tag{0.2}
   \]
   Equality is attained by a linear function (first chaos). Thus the exact bottom of the block-resampling operator on all mean-zero `L^2` is its first-chaos bottom; no nonlinear function can beat linear functions in any centered Gaussian model.

2. **Bounded-spectrum corollary (`PROVED`).** If `0 < m I <= C <= M I` and the translated-cube family is `V_z` of side `n` on a torus of side `L` (`n|L`, weight `w_z = n^{-d}`), then each site lies in exactly `n^d` cubes and
   \[
   E_n(f)\ge \lambda_1\operatorname{Var}(f),\qquad
   \lambda_1\ge \frac{m}{M},
   \qquad\text{so}\qquad
   BP_\mu(n,m/M)\ \text{holds for every }n,L.
   \tag{0.3}
   \]
   In particular no bounded-spectrum centered Gaussian measure (including every gauge-invariant function of a Gaussian link field) can be a fine/fibre witness to `(GC*_1)` or `(BP-fail_1)`. This closes all chaos orders, all local/nonlocal/block/fibre/oscillatory candidates simultaneously.

3. **Sharpness (`PROVED`).** The lower bound `m/M` is asymptotically sharp even in a translation-invariant Gaussian family. For `C = m I + (M-m)u u^T`, `u=(1,...,1)/sqrt(L)`, singleton/contiguous blocks of side `n` on a 1D ring,
   \[
   \lambda_1 \ge m/M,\qquad
   \frac{E_n(a=u)}{\operatorname{Var}(a=u)}
   =\frac{m/M}{1-\frac{M-m}{M}\frac{n}{L}}\ \longrightarrow\ \frac mM\quad(L\to\infty).
   \tag{0.4}
   \]
   Exact finite-`L` rational checks confirm (0.4) (e.g. `m=1,M=3,n=2,L=24`: `6/17=0.35294` vs lower `1/3`; `m=1,M=9,n=2,L=16`: `1/8=0.125` vs `1/9`). Thus `m/M` cannot be improved uniformly on the bounded-spectrum Gaussian class.

4. **Exact finite-dimensional certificates (`91 PASS / 0 FAIL`, pure stdlib).** `checks.py` verifies exact rational operator inequalities: the single-block tensor inequality `I-p_K^{⊗k} >= (1/k) sum_j I⊗...P_W...I`, the averaged chaos inequality `Q_k >= dGamma(A)/k`, `Q_k-λ_0 I` positive semidefinite in the `C^{⊗k}` inner product for `k=2,3`, exact two-site `λ_1=1-ρ>m/M` for `ρ>0`, product case `C=I => λ_1=1`, sharpness table, and the non-Gaussian mixture values below.

5. **Non-Gaussian boundary (`COUNTEREXAMPLE`, exact finite models).** The Gaussian barrier does not extend to correlated non-Gaussian random-environment laws. For a mixture of two product biased-coin measures (`S=±1` uniform; `X_i|S` iid, `P(X_i=S)=3/4`) with `f=sign(sum_i X_i)` (`N` odd), exact rational enumeration gives `Var(f)=1` and
   `E_1(f)/Var(f) = 14073345/33554432 ≈ 0.419418 < 1` at `N=15`,
   and at `N=31`, `4312423307816865/72057594037927936 ≈ 0.0598469 < 3/34 ≈ 0.0882353`, which is below the Gaussian lower bound `m/M=3/(N+3)` for the **same** covariance (`C_ii=1`, `C_ij=1/4`). This law is not gauge-invariant and is not Wilson; it isolates non-Gaussian global latent structure as the mechanism a Gaussian proof cannot see. Separately, the finite 2D `Z_2` gauge BP failure reported by prior-wave UV-wing work (L=3, q=1/8, bounded gauge-invariant `f`, `E_2/Var<1/2`, integer certificate) is a gauge-invariant non-Gaussian testbed witness, not 4D Wilson.

6. **Actual 4D SU(2) Wilson status: `OPEN`.** The theorem is a class-level no-go for centered Gaussian fine/fibre witnesses with bounded spectral condition number; it neither proves nor refutes `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, or actual Wilson BP. Full-range `(H2)_diag` remains `PROVED-CONDITIONAL` on quoted Cor. 166/102 plus `(GC*)`/`(CD-)`.

---

## 1. Theorem and complete proof

### 1.1 Gaussian Hilbert space and Wiener chaos

Let `X=(X_i)_{i=1}^N ~ N(0,C)` with `C` real symmetric positive definite. Let `H_C` be the Gaussian Hilbert space of centered linear variables `a·X` with inner product
\[
\langle a\cdot X,\ b\cdot X\rangle_{L^2(\mu)}=\operatorname{Cov}(a\cdot X,b\cdot X)=a^T C b.
\]
Then `L^2(\mu)=⊕_{k≥0} H_C^{⊙k}` (symmetric Wiener chaos), with `H_C^{⊙0}=R` constants, and centered functions are `⊕_{k≥1}`. For a closed subspace `K ⊂ H_C`, the conditional expectation onto `sigma(K)` is the second quantization `Gamma(p_K)`: on `H_C^{⊙k}` it acts as `p_K^{⊗k}`, where `p_K` is the orthogonal projection `H_C → K`. Write `p_K` for this projection and `P_W=I-p_K=P_{K^⊥}` for orthogonal projection onto `W:=K^⊥`.

### 1.2 Tensor inequality

**Lemma 1.1 (`PROVED`).** For any orthogonal decomposition `H=K⊕W` and any integer `k≥1`, on `H^{⊗k}`,
\[
I-p_K^{⊗k}\ \ge\ \frac1k\sum_{j=1}^k I^{⊗(j-1)}\otimes P_W\otimes I^{⊗(k-j)} .
\tag{1.1}
\]
*Proof.* `p_K^{⊗k}` is the orthogonal projection onto `K^{⊗k}`. Its complement `(K^{⊗k})^⊥` contains, for every `j`, the subspace `H^{⊗(j-1)}⊗W⊗H^{⊗(k-j)}`. Therefore the orthogonal projection onto the complement dominates the projection onto each of these `k` summands. Averaging over `j` gives (1.1). `∎`

The inequality restricts immediately to the symmetric subspace `H^{⊙k}` (all operators involved preserve it).

### 1.3 Proof of the all-chaos reduction

Let `K_z = span{X_i : i∉V_z}`, `W_z=K_z^⊥`, and `p_z=p_{K_z}`, `P_{W_z}=I-p_z`. For `f=Σ_{k≥0} f_k` with `f_k∈H_C^{⊙k}`,
\[
E(f)=\sum_z w_z\sum_{k≥1}\langle f_k,(I-p_z^{⊗k})f_k\rangle
=\sum_{k≥1}\langle f_k,Q^{(k)}f_k\rangle,\qquad
Q^{(k)}:=\sum_z w_z(I-p_z^{⊗k}).
\]
By Lemma 1.1,
\[
Q^{(k)}\ \ge\ \frac1k\sum_{j=1}^k I^{⊗(j-1)}\otimes A\otimes I^{⊗(k-j)},
\qquad A:=\sum_z w_z P_{W_z},
\tag{1.2}
\]
on `H_C^{⊗k}` (and on `H_C^{⊙k}`). Let `λ_1` be the bottom of `A` on `H_C`:
\[
\lambda_1=\inf_{v∈H_C\setminus\{0\}}\frac{\langle v,Av\rangle}{\|v\|^2}
=\inf_{a\ne0}\frac{\sum_z w_z\|(I-p_z)(a\cdot X)\|^2}{\|a\cdot X\|^2},
\]
which is exactly (0.1) because `a·X-p_z(a·X)=(I-p_z)(a·X)` and `\|(I-p_z)(a·X)\|^2=E[(a·X-P_z(a·X))^2]`.

If `A ⪰ λ_1 I`, then on `H_C^{⊗k}`, the operator `dΓ(A):=Σ_{j=1}^k I⊗...⊗A⊗...I` has eigenvalues that are sums of `k` eigenvalues of `A`, hence `dΓ(A) ⪰ k λ_1 I`. By (1.2), `Q^{(k)} ⪰ λ_1 I` for every `k≥1`. Therefore
\[
E(f)=\sum_{k≥1}\langle f_k,Q^{(k)}f_k\rangle
\ge \lambda_1\sum_{k≥1}\|f_k\|^2
=\lambda_1\operatorname{Var}(f).
\]
Since linear functions lie in the first chaos, `E(a·X)/Var(a·X)` attains `λ_1` at a bottom first-chaos vector (finite-dimensional generalized eigenproblem); hence the full-space bottom equals `λ_1`. `∎`

### 1.4 Bounded-spectrum constant

Now let `V_z` be translated cubes of side `n` on `Λ_L=(Z/LZ)^d`, `n|L`, with `w_z=n^{-d}` (so `E_n(f)=n^{-d}Σ_z E Var(f|X_{V_z^c})`). For a linear `a·X`, the residual `X_V-E[X_V|X_{V^c}]` has covariance
\[
K_V=(A_{VV})^{-1},\qquad A:=C^{-1}.
\]
Since `C ⪰ mI ⇒ A ⪯ m^{-1}I`, every principal submatrix satisfies `A_{VV}⪯m^{-1}I`, hence `K_V ⪰ mI`. Thus
\[
\sum_z w_z E[(a\cdot X-P_z(a\cdot X))^2]
=\frac1{n^d}\sum_z a_{V_z}^T K_{V_z}a_{V_z}
\ge \frac{m}{n^d}\sum_z\|a_{V_z}\|^2_2 .
\]
Every site belongs to exactly `n^d` translated cubes, so `Σ_z\|a_{V_z}\|^2 = n^d\|a\|^2`. Also `Var(a·X)=a^TCa≤M\|a\|^2`. Hence `λ_1≥m/M`; applying the theorem gives (0.3). `∎`

### 1.5 Remarks on sharpness and exactness

- The constant `m/M` is the worst-case condition-number bound; the exact constant is `λ_1`, a finite-dimensional generalized eigenvalue `λ_1=min_a (a^T B a)/(a^T C a)` where `B=n^{-d}Σ_z E_{V_z}^T K_{V_z} E_{V_z}` (`E_{V_z}` coordinate embedding). For two sites with correlation `ρ>0` and singleton blocks, `λ_1=1-ρ`, while `m/M=(1-ρ)/(1+ρ)<1-ρ`; thus `m/M` is not exact for every `C`, only uniformly sharp as shown in (0.4).
- For `C=I`, `K_V=I` and `B=I`, so `λ_1=1`; the theorem recovers the product-measure block Efron-Stein barrier `E_n(f)≥Var(f)` for all f.
- For the critical 1D Gaussian toy (`C=(-Δ+L^{-2})^{-1}`) the condition number `m/M=1/(4L^2+1)→0`, and linear soft modes have `λ_1→0`; no contradiction: bounded-spectrum hypothesis fails. Likewise free noncompact Maxwell has zero modes/unbounded covariance and the free-Maxwell `(GC*)` witness is outside this class.
- For product-Haar `β=0` Wilson, `μ` is not Gaussian but product-measure Theorem 2.1 of prior work gives `E_n(f)≥Var(f)` (`λ=1`) directly.

---

## 2. Certified computations (`checks.py` → `checks.log`: 91 PASS, 0 FAIL)

`checks.py` is pure Python 3 stdlib (`fractions.Fraction`, no third-party code, deterministic, reads no files). It builds the first-chaos projections `P_out`, `P_W` in the coefficient basis of `H_C`, checks idempotence and `C`-self-adjointness exactly, and verifies the following certificates by exact rational congruence elimination (PSD test for symmetric matrices with respect to the metric `C` or `C^{⊗k}`).

1. **Two-site exact:** `C=[[1,ρ],[ρ,1]]`, singleton blocks: `B=K I`, `K=1-ρ^2`; `B-λ_1 C ⪰0` with `λ_1=1-ρ` holds for `ρ=0,1/3,1/2,3/4`; `m/M` PSD lower bound is strict for `ρ>0`.
2. **Product Gaussian:** `C=I` on `L=4,n=2` gives `B=I`, `λ_1=1`.
3. **Sharpness family:** `C=mI+(M-m)uu^T` on 1D rings `(m,M,n,L)=(1,3,2,6/12/24),(1,9,2,8/16)`; verifies `B-(m/M)C ⪰0` exactly and the closed-form candidate ratio `(m/M)/(1-q n/L)` with `q=(M-m)/M`.
4. **Tensor chaos certificates (`k=2,3`):** For two rational `3×3` covariances (`N3_rho` positive correlations and `N3_sharp` equicorrelated `C=(5/3)I+(2/3)J`) and both singleton and pair block systems on a 3-cycle, verifies:
   - `I-p_z^{⊗k} - (1/k)Σ_j P_{W_z,j} ⪰0` in the `C^{⊗k}` metric for every block `z`;
   - `Q_k - dΓ(A)/k ⪰0`;
   - `Q_k - λ_0 I ⪰0` with rational `λ_0=1/10`;
   - `G Q_k` symmetric (`G=C^{⊗k}`).
   These certify the load-bearing operator inequalities in the proof at machine-exact rational precision.
5. **Non-Gaussian mixture exact:** exact Hamming-weight formulas reproduce `E=0, Var=1` and the exact rational ratios shown in §0 item 5; `N=15: 14073345/33554432`, `N=31: 4312423307816865/72057594037927936`, `N=41: 4926571545821122602405/302231454903657293676544`.
6. **Bridge arithmetic:** checks `625/16`, `c_ϖ=16ϖ/(625e^2)`, canonical UV-wing sequence legality `3n_k-2≤d_k≤L_k/4` at `k=12,20,40,100` for `n_0=2`.

---

## 3. Bridge to consumer chains, transfer constants, missing lemmas

### 3.1 mass-gap routeI / H2 diagonal consumer chain

The authoritative conditional chain is:

\[
\text{(CD-subexp-subseq-W)}
\Longrightarrow \text{(BP-fail}_1)
\Longrightarrow \text{(GC*}_1)
\Longrightarrow \neg\text{(H2)}_{\rm diag}
\]
using quoted Cor. 166 (`BP(n_0,1/2)` at coarse scale), quoted Cor. 102 (dyadic BP propagation with `ϖ = min(1/2,1/C_A)/Γ`), quoted Theorem 64 (covariance upper bound with `q_n=(2+1/n)^4≤625/16`, `c_ϖ=16ϖ/(625e^2)`, prefactor `C(1+r)`), and Lemma 1.1/Prop. 1.2 of the UV no-go chain. The explicit transfer constant required to beat polynomial/subexponential covariance lower bounds is
\[
\log(1/c_m)+\log(1+r_m)=o(r_m/n_{k_m}),
\qquad
c_ϖ=\frac{16ϖ}{625e^2},
\]
with `r_m` mesoscopic (`r_m/n_k→∞`, `r_m≤L_k/4`).

**Effect of the present theorem:** In the Gaussian class with `0<mI≤C≤MI`, `BP(n,m/M)` always holds; a bounded-spectrum Gaussian model is on the **BP-holding** side and cannot supply `(GC*_1)` or `(BP-fail_1)`. Therefore:

- Any Gaussian-comparison route to `(GC*)` (or to a fine/fibre witness) must either (a) exhibit a non-Gaussian feature (e.g. interaction/random-environment/compactness), or (b) enter the unbounded condition-number regime `λ_1→0` (massless/toron zero modes). Bounded-spectrum Gaussian surrogates are rigorously excluded.
- For proving actual Wilson `BP` (mass-gap routeI positive side), the theorem shows that a *uniform bounded-spectrum Gaussian comparison* would immediately yield `BP(n,m/M)`; the missing lemma is the quantitative non-Gaussianity/transport comparison of Wilson to such a Gaussian, not a fine/fibre Gaussian witness.
- The exact `λ_1` formula is the sharp constant that any Gaussian surrogate/comparison must evaluate; `m/M` is a ready lower bound usable in Cor. 102 bookkeeping.

**Necessary missing lemmas (state exactly):**
1. `(CD−_poly-W)` / `(CD−_subexp-subseq-W)`: fixed bounded local real gauge-invariant `O`, mesoscopic `r_m`, `|Cov_{\mu_k}(O_0,O_{r_m e_0})|≥c_m>0` with `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`. **Status: OPEN.**
2. Non-Gaussian comparison/transport: a bound controlling higher Wiener chaos or nonlinear gauge-invariant observables of actual Wilson beyond Gaussian approximations. Our theorem shows this is necessary for any non-Gaussian witness. **Status: OPEN.**
3. Low-mode/spectral-weight control: actual Wilson near-vacuum weight `ν_k([1-δ_k,1])≥c_k/2` with `δ_k=O(k/d_k)` (or `(SVG-W)` with unbounded/allowed low modes) if a linear/soft-mode mechanism is attempted. **Status: OPEN.**

### 3.2 mass-gap route / existence side

No mass-gap route existence step (`E`, `(B°)`, `(B_tun)`, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(CF)_SN`, `(UCA*)`, `(O4c)`, `c_2^∞=B_L`, L10, mass gap) is proved or refuted here. If actual Wilson `(CD-)` were proved, the certified chain above gives an unconditional refutation of full-range `(H2)_diag`, but mass-gap route remains untouched. The theorem supplies a reusable exact operator lemma for any Gaussian/block Dirichlet-form estimate in intermediate-law arguments.

### 3.3 Campaign crosswalk (C01-C25)

| Campaign | Connection |
|---|---|
| C10 (coherence all-`g`), C11 (fibre margin `α_D`, block `D`-block), C14 (higher chaos) | Uses Gaussian/Wiener-chaos block projections; theorem gives all-chaos exact bottom `λ_1` and shows no nonlinear Gaussian chaos improvement over first chaos for cube conditional variance. |
| C12 (SDPI/Cor. 102), C13 (`X_avg`/H2/BL direct attack), C15 (gauge compression/testbeds) | Explicitly identifies the Gaussian bounded-spectrum side of the BP/GC* dichotomy; supplies `λ_1≥m/M` constant and the missing non-Gaussian comparison; connects 2D Z2 gauge witness as non-Gaussian testbed. |
| C21 (UV-wing) | Main theorem closes all bounded-spectrum Gaussian fine/fibre witnesses; sharpens prior linear/rank-one/quadratic barriers to all chaos. |
| C22 (Wall bridges/nonabelian `BP_loc`) | Block-resampling operator and exact Gaussian bottom provide a sharp model-class benchmark for `BP_loc` transfer constants. |
| C24 (certified computation), C25 (moonshot) | Exact rational PSD/operator certificates and a reusable all-chaos proof template; alternative non-Gaussian/low-mode mechanisms remain the only surviving routes. |
| C01-C09, C16-C20, C23 | No new input to toron/box/zero-free/polymer/series/constructive-RG/OPE/dilation/Lean existence chains. |

---

## 4. Hostile red-team audit

1. **Normalization audit.** The block Dirichlet form is `E_n(f)=n^{-d}Σ_z E Var(f|X_{V_z^c})` (not divided by `L^d`); every site lies in `n^d` cubes. With this normalization, `C=I` gives `E_n=Var` on single-site functions and `λ=1`; the two-site linear optimum is `1-ρ`, matching the exact `E_1=K(a^2+b^2)` calculation. No factor-`L^4` error is present.
2. **Tensor vs symmetric space.** Lemma 1.1 is proved on full `H^{⊗k}`; since all projections preserve the symmetric subspace `H^{⊙k}` and `p_K^{⊗k}` restricts to the orthogonal projection onto `K^{⊙k}`, the inequality restricts without loss. Exact `k=2,3` certificates use full tensor space, a stronger check.
3. **Attainment by linear functions.** Because `Q` preserves chaos levels and linear functions live in the first chaos, `inf_{f} E(f)/Var(f)≤λ_1`; the theorem gives `≥λ_1`. This is exact, not a lower-bound-only statement.
4. **Consistency with prior-wave barriers.** `C=I` recovers product-measure Efron-Stein; `m/M` recovers the rank-one nonlinear bound; `k=2` reduces to the exact Wick-square identity; critical toy/free Maxwell have `m/M→0` or zero modes and are outside the theorem; product-Haar `β=0` is product (non-Gaussian) and already satisfies `E≥1`.
5. **Non-Gaussian boundary.** The mixture example satisfies `Var=1`, `E_1/Var<1` for `N≥7`, and at `N=31` beats the Gaussian `m/M` bound for its own covariance; this rules out any claim that the barrier is measure-universal. The 2D Z2 gauge witness (finite volume, non-Gaussian, gauge-invariant) confirms BP can fail in gauge models; neither is 4D SU(2) Wilson.
6. **What is not claimed.** No actual 4D SU(2) Wilson theorem, no Clay claim, no proof or refutation of `(GC*)`, `(CD-)`, `(SVG-W)`, `(H2)_diag`, or `BP_loc` for Wilson. The theorem is a sharp no-go for a natural (Gaussian, bounded-spectrum) class, not a statement about the interacting Wilson measure at `β_k=k+2`.

---

## 5. Files, reproducibility, credits

- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib exact certificates; run `python3 checks.py` → `checks.log` (`91 PASS, 0 FAIL`, exit 0).
- `checks.log` - captured output.
- Credits (internal prior work): prior-wave UV-wing analyses (Gaussian rank-one/quadratic barriers, product-measure Efron-Stein, critical toy, 2D Z2 gauge finite-volume witness), report/269/271 and the GC_STAR/CD_POLY research notes (definitions, canonical sequence, Cor. 166/102/Theorem 64 chain), and cross-wave synthesis/errata reports for the mass-gap routeI consumer context. No external unlicensed material was used; external status remains as in the verified external survey (Clay problem OPEN).

**Final status labels:** all-chaos Gaussian barrier and sharpness: `PROVED`; exact finite checks: `PROVED` (certified computation); non-Gaussian mixture boundary: `COUNTEREXAMPLE` (finite non-gauge model); 2D Z2 BP witness: prior-wave `PROVED` finite-model certificate (cited); actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(SVG-W)`, `BP_loc`, full-range `(H2)_diag`, and mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
