# VOLUME_BARRIER_LEMMA.md - 4D volume barrier for fixed-box defect transfer: abstract block-RG formulation, proof, and Smith/Bałaban check

**Companion files:** `volume_barrier_check.py`, `volume_barrier_check_output.txt` (pure Python stdlib; exact rational arithmetic where noted, floating point only for log thresholds).

**Status vocabulary (used strictly):**
- `QUOTE` - verbatim from a named source/locator.
- `PROVED` - complete elementary argument in this file (algebra/analysis only; no new 4D Yang-Mills theorem).
- `PROVED-CONDITIONAL` - proved here from explicitly named hypotheses.
- `PROOF SKETCH WITH GAPS` - outline with missing steps named.
- `TOY` / `NUMERICAL (TOY)` - finite-dimensional/algebraic/numerical check only; never gauge-theory evidence.
- `OPEN` / `HYPOTHESIS` - unproved analytic input in 4D Yang-Mills.
- `CONJECTURE` / `BARRIER` - explicitly flagged guess, programme, or obstruction assessment.

---

## 0. Executive summary

1. **Object.** This file isolates and proves the 4D volume-barrier lemma proposed as task T3/P-B2 in `SIGMA_TRANSFER_PORT.md` §4.4(b), §6. It is an obstruction lemma, not a route to a 4D Yang-Mills mass gap.
2. **Abstract block-RG hypothesis `H_vol(a,υ)` (`HYPOTHESIS`).** §2 states a clean contraction/norm datum: bulk-scalar factorization; an abstract two-boundary discrepancy recursion on a normed space of local densities, with per-step irrelevant contraction `L^{-a}` and linear-response constants `a_0,b_0,c_0,d_0`; a volume-linear norm/localization axiom `E_{N,K}(S) <= C_norm S^4 (x_K+λ_K)`; and the explicit smallness condition `ε<1`.
3. **Lemma 1 (`PROVED`, two-boundary contraction).** Under the recursion, for every `ϱ∈(σ,1)` with `σ=L^{-a}`, `x_K+λ_K <= A_0 ϱ^K` with explicit
   `A_0=X_0(1+c_0/(1−ϱ))/(1−ε)`, `ε=ε_1+(c_0ε_1+d_0)/(1−ϱ)`, `ε_1=(a_0+b_0)σ/(ϱ−σ)`.
   With `ϱ=L^{-(a−υ)}` this gives the explicit endpoint comparison
   `E_{N,K}(S) <= C_H S^4 L^{-(a−υ)K}`, `C_H=C_norm A_0`
   (`PROVED-CONDITIONAL` on `H_vol(a,υ)`). This is the abstract derivation of report's `(C-vol)` from a block-RG contraction/norm hypothesis.
4. **Theorem 2 (`PROVED-CONDITIONAL`, 4D volume-barrier lemma).** With `S_K=L^{(s−1)K}`, `Γ:=a−υ−4(s−1)`,
   `|D_N(S_K)−D_K(S_K)| <= 32 C_H L^{-ΓK}` for all `N>=K`. If `s<1+(a−υ)/4` (`Γ>0`), the defect difference is `<=32 C_H L^{-ΓK}→0` with explicit `K_η`, giving fixed-box transfer at `M_0=S_{K_0}`. For `Γ<0`, no such conclusion follows from `H_vol(a,υ)`: an explicit abstract saturation datum satisfying `H_vol(a,υ)` (with `a_0` chosen so the recursion rate is `r∈(L^{-4(s−1)},L^{-(a−υ)})` and a sign flip between `S` and `2S`) has `D_N(S_K)−D_K(S_K)=32 C_H S_K^4 r^K→∞`. Thus the strict exponent condition `s<1+(a−υ)/4` is necessary for this architecture in the worst case.
5. **Combined with a direct reference bound `X_K<=C_X L^{xK}`.** The direct seed at depth `K` requires the lattice box `L^{sK}` to beat `X_K`, i.e. `s>x`. Hence the two-ingredient architecture (direct seed plus volume-linear transfer at one exponent `s`) can be seeded iff there is `s` with `x<s<1+(a−υ)/4`, i.e. iff `x<1+(a−υ)/4`. For the generic 4D power counting `a=2` (dim-6 irrelevant gauge-invariant operators), this is
   **`x < 3/2 − υ/4`** (`s < 3/2 − υ/4`),
   matching report §4.4(b) and `toy_transfer.py` Check 2. Explicit thresholds: choose `s=(x+s_max)/2`, `K_0=max(K_seed,K_transfer)` with constants in (5.11).
6. **Smith/Bałaban check (`QUOTE`/`PROVED` arithmetic; no escape found).** Smith Prop. 4.32(d)'s `C_B(S,h)e^{-dK}` is *not* volume-uniform in `S`: its displayed proof constants give `C_B(S,h) >= C(A_0^{Sm}+2)(1+16S^4) exp(32 E_* S^4)` (Smith's history-sum constant, written `A_0^{Sm}` here to distinguish it from the `A_0` of Lemma 1) (and at `S>=2,h>=e^{20}` the quoted `E_*-max` lower bound is `>=exp(256 c_A e^{20})`). At `S_K=L^{(s−1)K}` with `s>1` this grows like `exp(Θ L^{4(s−1)K})`, defeating every `e^{-dK}`. Smith's (a)/(b) bounds and Bałaban's `(B3)-(B4)` density bounds are volume-exponential and/or have no `K`-decay; Smith's exact-shooting theorem only controls the bare-coupling flow and supplies no mixing length. Smith's Prop. 4.32(d) is genuinely uniform in `K` at **fixed** `S` (the fixed-box route), which bypasses the growing-box count but still needs the open fixed-box seed `E`. No plausible Smith/Bałaban bound supplies a volume-uniform-in-`S` endpoint comparison or a direct exponent `x<3/2−υ/4`. A true-scale direct bound (`x≈1`) would satisfy the inequality, but no such 4D gauge bound is known.
7. **Labels.** `H_vol(a,υ)`, `(C-vol)`, `a=2` for the actual 4D YM block map, and any direct seed `X_K<=C_X L^{xK}` with `x<3/2−υ/4` are all `OPEN`/`HYPOTHESIS` for 4D Yang-Mills. The only `PROVED` content is the abstract algebra/calculus in §§3-5 and the arithmetic checks in §7. No unconditional advance is claimed (`RESULTS.md` standing rule).

---

## 1. Setup, notation, and the defect-transfer algebra

Fix dimension `d=4` (with `d=2` noted where the O(3) comparison is intended). Let `L>=2` be the block factor. At cutoff depth `N`, spacing is `a_N=L^{-N}`. For a periodic 4-torus of physical side `S` (or aspect ratios in a fixed finite rational set, omitted for clarity), let `Z_N(S)` be the positive Wilson partition function, and define Smith's fixed-box defect
\[
D_N(h;S):=16\log Z_N(S)-\log Z_N(2S),\qquad 16=2^4.
\tag{1.1}
\]
The factor `16` cancels every bulk term proportional to the 4-volume `S^4`:
\[
\log Z_N(S)=b_N S^4+\log I_N(S),\qquad b_N\ \text{independent of }S,
\tag{1.2}
\]
gives `D_N(h;S)=16 log I_N(S)−log I_N(2S)`.

For `N>=K>=1` and a common side `S`, define the scalar-stripped endpoint log difference
\[
E_{N,K}(S):=\bigl|\log I_N(S)-\log I_K(S)\bigr|.
\tag{1.3}
\]
The following is the finite algebra of `SIGMA_TRANSFER_PORT.md` Lemma T (there `PROVED`; re-proved here for self-containment).

**Lemma 0 (abstract defect transfer; `PROVED`).** Assume (1.2). Then for all `N>=K>=1`, all `S>0`,
\[
\bigl|D_N(S)-D_K(S)\bigr|
\le 16\,E_{N,K}(S)+E_{N,K}(2S).
\tag{1.4}
\]
If in addition `E_{N,K}(S)<=C S^4 δ_K` for all `S` in the considered class and all `N>=K`, then
\[
\bigl|D_N(S)-D_K(S)\bigr|\le (16+16)C S^4\delta_K=32\,C S^4\delta_K.
\tag{1.5}
\]

**Proof.** Using (1.2),
`D_N(S)−D_K(S)=16[log I_N(S)−log I_K(S)]−[log I_N(2S)−log I_K(2S)]`. Add and subtract nothing further: the absolute value is at most `16|...|+|...|<=16E_{N,K}(S)+E_{N,K}(2S)`, which is (1.4). For (1.5), `E_{N,K}(2S)<=C(2S)^4δ_K=16 C S^4δ_K`; adding `16 C S^4δ_K` gives `32 C S^4δ_K`. ∎

**Remark 0.1 (sharpness of 32 and the sign caveat).** For the class of bounds in (1.5), the constant `32` is sharp: if the endpoint errors at `S` and `2S` have opposite signs (`E_{N,K}(S)=+C S^4δ`, `E_{N,K}(2S)=−16 C S^4δ`), then `16E(S)−E(2S)=32 C S^4δ` (the sign is absorbed in the definition of `E`, which bounds the absolute value). If instead the endpoint error is the same pure volume term `a_N S^4` at both sides (a side-independent per-site coefficient, as with a constant density), then `16E(S)−E(2S)=0`: the leading volume term cancels in `D` because `D` is bulk-subtracted. The `+` triangle inequality (1.4) therefore gives the worst-case bound over sign/`S`-dependence, not an equality for every model; see Remark 5.3.

**Remark 0.2 (the growing-box ansatz).** Following report §4.4(b), take a reference box at depth `K` with physical side
\[
S_K=L^{(s-1)K}\quad (s\in\mathbb R),\qquad v_K=S_K^4=L^{4(s-1)K},\qquad
\text{lattice side at depth }K:\ S_K/a_K=L^{sK}.
\tag{1.6}
\]
If the endpoint comparison has the volume-linear form `E_{N,K}(S)<=C_H S^4 δ_K` with `δ_K:=L^{-(a-υ)K}` (`a>0`, `0<υ<a`), then (1.5) on `S=S_K` gives
\[
\bigl|D_N(S_K)-D_K(S_K)\bigr|\le 32\,C_H\,L^{[4(s-1)-(a-υ)]K}
=32\,C_H\,L^{-\Gamma K},\qquad
\Gamma:=a-\upsilon-4(s-1).
\tag{1.7}
\]
This is the entire exponent count; the new work of §§2-5 is to derive the `S^4 L^{-(a−υ)K}` input from an abstract block-RG contraction/norm hypothesis, and to make the necessity/sharpness statement precise.

---

## 2. The abstract block-RG contraction/norm hypothesis `H_vol(a,υ)`

The point here is to replace the analytic 4D RG by explicit abstract axioms, so that every implication below is pure algebra/analysis. We do **not** claim these axioms hold for 4D Yang-Mills; see the ledger in §8.

**Definition 1 (abstract block-RG datum of type `(a,υ)`; `HYPOTHESIS`).** Fix `L>=2`, `a>0`, `0<υ<a`, and constants `X_0>=0`, `a_0,b_0,c_0,d_0>=0`, `C_norm>0`. Let `(Z_N(S))_{N>=0,S}` be a family of positive partition functions on periodic 4-tori with scalar-stripped logs `log I_N(S)` and `D_N(S)=16 log Z_N(S)−log Z_N(2S)` satisfying (1.2). Let `(\mathcal E,\|\cdot\|_E)` be a real normed space of local densities on 4-tori. Call the datum `H_vol(a,υ)` if, for every `N>=K>=1` and every side `S` in the class, there exist sequences `x_0,...,x_K>=0` and `λ_0,...,λ_K>=0` (depending on `N,K`) such that:

**(V1) Reference bound and terminal shooting.** `x_0<=X_0`, `λ_K=0`, and for `0<=t<=K`,
\[
x_t\le L^{-at}X_0+\sum_{0\le s<t}L^{-a(t-s)}\bigl(a_0 x_s+b_0\lambda_s\bigr),
\qquad
\lambda_t\le \sum_{t\le s\le K}\bigl(c_0 x_s+d_0\lambda_s\bigr).
\tag{2.1}
\]
**(V2) Norm/localized endpoint comparison.** There is a terminal discrepancy density `\Delta_{N,K}^{(S)}\in\mathcal E` with
\[
\|\Delta_{N,K}^{(S)}\|_{\mathcal E}\le x_K+\lambda_K=x_K
\tag{2.2}
\]
and
\[
E_{N,K}(S)=\bigl|\log I_N(S)-\log I_K(S)\bigr|
\le C_{\rm norm}\,S^4\,\|\Delta_{N,K}^{(S)}\|_{\mathcal E}.
\tag{2.3}
\]
**(V3) Quantitative contraction condition.** Put `ϱ:=L^{-(a−υ)}∈(L^{-a},1)` and
\[
\varepsilon_1:=\frac{(a_0+b_0)L^{-a}}{L^{-(a-\upsilon)}-L^{-a}}=\frac{a_0+b_0}{L^{\upsilon}-1},
\qquad
\varepsilon:=\varepsilon_1+\frac{c_0\varepsilon_1+d_0}{1-L^{-(a-\upsilon)}}.
\tag{2.4}
\]
Require `ε<1`.

**Interpretation of the symbols (not extra hypotheses; for comparison with the shared files).**
- `x_t` is the norm of the discrepancy of the inherited irrelevant activities of the two constructions at common layer `t`; `λ_t` is the difference of the current inverse couplings (`λ_K=0` is the exact-shooting terminal matching).
- `L^{-a}` is the per-step contraction factor of the irrelevant complement in the chosen normed class (`σ:=L^{-a}` in Lemma 1). In Smith's proof of Prop. 4.32, Step 2, the corresponding factor is `L^{-α}` from the fading-memory estimate (F1), so `a=α`; see §7. In `RG_LEMMA_SPEC_CORRECTED.md` (H3), a contraction `\|\mathcal L_x\|<=ρ<1` corresponds to `a:=−log_L ρ`.
- `a_0,b_0,c_0,d_0` are the linear-response constants of the two-boundary recursion. For Smith's (F1)-(F3) one may take `a_0=C_{\rm ir}C_{\rm old}\gamma^2`, `b_0=C_{\rm ir}C_w h^{-1}`, `c_0=C_{\rm pol}`, `d_0=C_{\rm pol}h^{-1}`, with `h^{-1}<=\gamma^2` along the admitted trajectory; `X_0` is the class cap at layer `0`. The smallness `ε<1` is Smith's `ε(γ)<=1/2` step (choosing `γ` small); in `RG_LEMMA_SPEC` language it is the contraction margin analogous to (H4c)/(C3).
- Axiom (V2) is a **norm-localization** assumption: the terminal log-partition difference is at most the terminal 4-volume `S^4` times the per-site/local norm. It is the clean volume-linear form; Smith's actual proof produces a volume-exponential prefactor instead of `S^4`, which is strictly worse and is checked in §7.

**Remark 2.1 (relation to the sigma-model inputs).** In O(3), the contraction `q<L^{-2+υ}` and the two-boundary iteration of Proposition 6.3 give the per-site exponent density difference `δ_K=L^{-(2−υ)K}`; integrating it over the terminal torus of volume `v` gives `E(v)<=D_H v δ_K`. This is exactly (V2) with `C_norm=D_H`, `S^4` replaced by `v=m_K^2`, and `a=2` (the 2D dimension-4 irrelevant spin operator). In 4D the volume is quartic but the leading irrelevant gauge-invariant operator has dimension 6 (gap `a=2`), producing the volume-barrier mismatch. `H_vol` is the abstract skeleton of that comparison.

**Remark 2.2 (what is not assumed).** `H_vol` does not assume positivity/reflection positivity, gauge covariance/Gauss law, absence of marginal `F\tilde F`, or control of large fields beyond what (V1)-(V3) encode. It is a conditional analytic statement; in particular it is **not** proved for 4D YM even if `(H1)-(H5)` of `RG_LEMMA_SPEC` were proved, because (V1)-(V2) require an additional two-boundary endpoint norm/localization estimate (the analogue of Smith F1-F3 plus Step 3 with a clean `S^4` bound).

---

## 3. Lemma 1: abstract two-boundary contraction (`PROVED`)

**Lemma 1.** Let `0<σ<1`, `X_0>=0`, `a_0,b_0,c_0,d_0>=0`, and let `x_t,λ_t>=0` (`0<=t<=K`) satisfy
\[
x_t\le \sigma^t X_0+\sum_{0\le s<t}\sigma^{t-s}(a_0 x_s+b_0\lambda_s),\qquad
\lambda_t\le \sum_{t\le s\le K}(c_0 x_s+d_0\lambda_s),\qquad x_0\le X_0,\ \lambda_K=0.
\tag{3.1}
\]
Fix any `ϱ∈(σ,1)` and set
\[
\varepsilon_1:=\frac{(a_0+b_0)\sigma}{\varrho-\sigma},\qquad
\varepsilon:=\varepsilon_1+\frac{c_0\varepsilon_1+d_0}{1-\varrho}.
\tag{3.2}
\]
If `ε<1`, define
\[
A_0:=\frac{X_0\bigl(1+\dfrac{c_0}{1-\varrho}\bigr)}{1-\varepsilon}.
\tag{3.3}
\]
Then for every `0<=t<=K`,
\[
x_t+\lambda_t\le A_0\,\varrho^t,\qquad\text{and in particular}\qquad
x_K+\lambda_K=x_K\le A_0\,\varrho^K.
\tag{3.4}
\]

**Proof.** Define `Θ:=max_{0<=t<=K} ϱ^{-t}(x_t+λ_t)<∞`. First,
\[
\sum_{s=0}^{t-1}\sigma^{t-s}\varrho^s
=\varrho^t\sum_{d=1}^{t}(\sigma/\varrho)^d
\le \varrho^t\,\frac{\sigma/\varrho}{1-\sigma/\varrho}
=\varrho^t\,\frac{\sigma}{\varrho-\sigma}.
\tag{3.5}
\]
Using `x_s+λ_s<=Θϱ^s` and `(\sigma/\varrho)^t<=1` in the first inequality of (3.1),
\[
x_t\le \sigma^t X_0+(a_0+b_0)\Theta\sum_{s<t}\sigma^{t-s}\varrho^s
\le \varrho^t\Bigl[\Bigl(\frac{\sigma}{\varrho}\Bigr)^t X_0+\varepsilon_1\Theta\Bigr]
\le \varrho^t(X_0+\varepsilon_1\Theta).
\tag{3.6}
\]
In the second inequality of (3.1),
\[
\lambda_t\le \sum_{s=t}^{K}(c_0 x_s+d_0\lambda_s)
\le \sum_{s=t}^{K}\varrho^s\bigl[c_0(X_0+\varepsilon_1\Theta)+d_0\Theta\bigr]
\le \varrho^t\,\frac{c_0(X_0+\varepsilon_1\Theta)+d_0\Theta}{1-\varrho}.
\tag{3.7}
\]
Adding (3.6) and (3.7),
\[
x_t+\lambda_t\le \varrho^t\left\{X_0\Bigl(1+\frac{c_0}{1-\varrho}\Bigr)
+\Theta\Bigl[\varepsilon_1+\frac{c_0\varepsilon_1+d_0}{1-\varrho}\Bigr]\right\}
=\varrho^t\bigl[X_0(1+c_0/(1-\varrho))+\varepsilon\Theta\bigr].
\tag{3.8}
\]
Divide by `ϱ^t`, take the supremum over `t`: `Θ<=X_0(1+c_0/(1−ϱ))+εΘ`, hence `Θ<=A_0` since `ε<1`. This gives (3.4). ∎

**Corollary 1.1 (`σ=L^{-a}`, `ϱ=L^{-(a−υ)}`; `PROVED`).** With `σ=L^{-a}` and `0<υ<a`, choose `ϱ=L^{-(a−υ)}`; then `σ/ϱ=L^{-υ}<1`, `σ/(ϱ−σ)=1/(L^υ−1)`, and (3.2)-(3.3) read
\[
\varepsilon_1=\frac{a_0+b_0}{L^\upsilon-1},\qquad
\varepsilon=\varepsilon_1+\frac{c_0\varepsilon_1+d_0}{1-L^{-(a-\upsilon)}},
\tag{3.9}
\]
\[
A_0=\frac{X_0\bigl(1+c_0/(1-L^{-(a-\upsilon)})\bigr)}{1-\varepsilon},
\qquad
x_K\le A_0 L^{-(a-\upsilon)K}.
\tag{3.10}
\]
If `ε<1`, the bound holds for every `K>=0` uniformly in `N,K,S`. ∎

**Remark 3.1 (where `υ` enters).** `a` is the intrinsic contraction exponent (`σ=L^{-a}`); `υ` is the **loss/slack** in the two-boundary estimate. The analytic content of (3.9)-(3.10) is that choosing a slower test rate `ϱ=L^{-(a−υ)}>σ` gives a finite geometric-series constant `A_0`, provided the linear-response constants satisfy `ε<1`. This mirrors O(3) `q<L^{-2+υ}` and `δ_K=L^{-(2−υ)K}` and avoids the large denominators `(1−σ)^{-1}` when `σ` is close to `1/L^a`; `υ` is not a physical exponent.

---

## 4. Lemma 2: abstract endpoint comparison (`PROVED-CONDITIONAL` on `H_vol`)

**Lemma 2.** Assume `H_vol(a,υ)` with constants `X_0,a_0,b_0,c_0,d_0,C_norm` and `ε<1` as in (2.4). Then for all `N>=K>=1` and all considered `S>0`,
\[
E_{N,K}(S)=\bigl|\log I_N(S)-\log I_K(S)\bigr|
\le C_H\,S^4\,L^{-(a-\upsilon)K},
\qquad
C_H:=C_{\rm norm}\,A_0
=C_{\rm norm}\,\frac{X_0\bigl(1+c_0/(1-L^{-(a-\upsilon)})\bigr)}{1-\varepsilon}.
\tag{4.1}
\]
**Status:** `PROVED-CONDITIONAL` on `H_vol(a,υ)`.

**Proof.** Axiom (V2) gives `E_{N,K}(S)<=C_norm S^4(x_K+λ_K)=C_norm S^4 x_K` because `λ_K=0`. Axiom (V1) is (3.1) with `σ=L^{-a}`; Corollary 1.1 gives `x_K<=A_0 L^{-(a−υ)K}` if `ε<1`, which is axiom (V3). Multiplying yields (4.1). ∎

**Remark 4.1 (special cases).**
(i) If `a_0=b_0=c_0=d_0=0`, then `ε=0`, `A_0=X_0`; `x_K<=X_0 L^{-aK}`, and (4.1) holds with `C_H=C_norm X_0` (no slack needed).
(ii) If only the irrelevant discrepancy is present (`b_0=c_0=d_0=0`), `ε=(a_0/(L^υ−1))`, so `ε<1` iff `a_0<L^υ−1`; this is `a_0`-small, analogous to a weak-coupling/fading-memory margin.
(iii) If `b_0=c_0=0` but `d_0>0`, `ε_1=a_0/(L^υ−1)`, `ε=ε_1+d_0/(1−L^{-(a−υ)})`; the coupling-response constant `d_0` costs `(1−ϱ)^{-1}`.
(iv) For Smith's constants, `a_0,b_0~γ^2`, `d_0~γ^2` (since `h^{-1}<=γ^2`), and `c_0=C_pol` is `O(1)`; hence `ε=O(γ^2(1+L^{a−υ}/(L^{a−υ}−1)))`, which can be made `<1` by taking `γ` small while holding `ϱ` fixed - this is exactly the small-`γ` choice in Smith's Prop. 4.32 Step 2. ∎

---

## 5. Theorem 2: the 4D volume-barrier lemma (`PROVED-CONDITIONAL`)

**Theorem 2 (volume-barrier lemma).** Fix `L>=2`, `a>0`, `0<υ<a`, and suppose `H_vol(a,υ)` holds with `C_H` as in (4.1). Let `s∈R`, `S_K:=L^{(s−1)K}`, and
\[
\Gamma:=\Gamma(a,\upsilon,s):=a-\upsilon-4(s-1).
\tag{5.1}
\]
Then:

**(a) Two-cutoff defect bound (`PROVED-CONDITIONAL`).** For all `N>=K>=1`,
\[
\bigl|D_N(S_K)-D_K(S_K)\bigr|
\le 16E_{N,K}(S_K)+E_{N,K}(2S_K)
\le 32\,C_H\,L^{[4(s-1)-(a-\upsilon)]K}
=32\,C_H\,L^{-\Gamma K}.
\tag{5.2}
\]

**(b) Sufficiency and explicit `K_0` (`PROVED-CONDITIONAL`).** Suppose
\[
s<s_{\max}:=1+\frac{a-\upsilon}{4}
\qquad\Longleftrightarrow\qquad
\Gamma>0.
\tag{5.3}
\]
Then for every `η>0` and every
\[
K\ge K_\eta:=\max\left\{1,\left\lceil \frac{\log(32C_H/\eta)}{\Gamma\log L}\right\rceil\right\},
\tag{5.4}
\]
one has `|D_N(S_K)−D_K(S_K)|<=η` for all `N>=K`. If in addition the reference seed bound `D_K(S_K)<=ε_0` holds for all `K>=K_{\rm seed}`, then for
\[
K_0:=\max\{K_{\rm seed},K_{\varepsilon_0}\},\qquad M_0:=S_{K_0}=L^{(s-1)K_0},
\tag{5.5}
\]
one has
\[
D_N(h;M_0)\le D_{K_0}(h;M_0)+32C_H L^{-\Gamma K_0}\le 2\varepsilon_0
\qquad\text{for all }N\ge K_0.
\tag{5.6}
\]
The box `M_0` is fixed once `K_0` is chosen and is independent of `N`; at depth `N` its lattice side is `M_0/a_N=L^{(s−1)K_0+N}`.

**(c) Sharpness/necessity for the abstract hypothesis (`PROVED`).** Let
\[
s>s_{\max}\quad\Longleftrightarrow\quad \Gamma<0,\qquad
\text{i.e. }4(s-1)>a-\upsilon.
\tag{5.7}
\]
Then `H_vol(a,υ)` admits a datum for which the defect difference in (5.2) grows exponentially with `K`:
\[
D_N(S_K)-D_K(S_K)=32C_H S_K^4 r^K=32C_H L^{[4(s-1)+\log_L r]K}\longrightarrow\infty
\tag{5.8}
\]
for any `r` with `L^{-4(s-1)}<r<L^{-(a-\upsilon)}`, with `D_K(S_K)=0` (and `N>=K+1`). Consequently no bound of the form `D_N(S_K)<=ε_0+o(1)` follows from `H_vol(a,υ)` when `s>s_{\max}`. At `s=s_{\max}` (`Γ=0`), the triangle-inequality bound (5.2) is the non-vanishing constant `32C_H` and gives no uniform smallness; see Remark 5.3.

**(d) Combined direct-seed exponent (`PROVED-CONDITIONAL`).** Suppose in addition that a direct preliminary mixing/doubling bound is available with exponent `x`:
\[
X_K\le C_X L^{xK}\quad(C_X<\infty,\ x\in\mathbb R),
\tag{5.9a}
\]
and that it supplies the reference seed in the box `S_K=L^{(s−1)K}` (`L^{sK}` lattice sites) whenever the box beats `X_K` by a fixed factor `θ>=1`:
\[
L^{sK}\ge \theta X_K,\quad K\ge K_{\rm direct}
\quad\Longrightarrow\quad
D_K(h;S_K)\le\varepsilon_0.
\tag{5.9b}
\]
Then a sufficient window exists iff
\[
x<s_{\max}=1+\frac{a-\upsilon}{4}.
\tag{5.10}
\]
In particular, `x<1+(a−υ)/4` is necessary for the two-ingredient (direct seed + volume-linear transfer at one exponent `s`) architecture. When `x<s_max`, an explicit choice is
\[
s:=\frac{x+s_{\max}}{2},\qquad
K_{\rm seed}:=\max\left\{K_{\rm direct},1,\left\lceil\frac{\log(\theta C_X)}{(s-x)\log L}\right\rceil\right\}
=\max\left\{K_{\rm direct},1,\left\lceil\frac{2\log(\theta C_X)}{(s_{\max}-x)\log L}\right\rceil\right\},
\tag{5.11a}
\]
\[
K_{\rm transfer}:=\max\left\{1,\left\lceil\frac{\log(32C_H/\varepsilon_0)}{4(s_{\max}-s)\log L}\right\rceil\right\}
=\max\left\{1,\left\lceil\frac{\log(32C_H/\varepsilon_0)}{2(s_{\max}-x)\log L}\right\rceil\right\},
\qquad
K_0:=\max\{K_{\rm seed},K_{\rm transfer}\},
\tag{5.11b}
\]
with `M_0=S_{K_0}` and `D_N(h;M_0)<=2ε_0` for all `N>=K_0`.

**Proof.**
(a) Lemma 0 (1.4) plus Lemma 2 (4.1) at `S=S_K` and `2S_K`; `S_K^4=L^{4(s−1)K}` gives (5.2).
(b) `Γ>0` iff `4(s−1)<a−υ` iff (5.3). For `K>=K_η`, `32C_H L^{-ΓK}<=32C_H L^{-ΓK_η}<=η`. Then (5.6) is the triangle inequality with `D_{K_0}(h;M_0)<=ε_0` and `η=ε_0`.
(c) Construct the saturated datum. Set `σ:=L^{-a}`, `ϱ:=L^{-(a−υ)}`. Fix `s>s_max` and choose `r∈(L^{-4(s−1)},ϱ)` (nonempty because `L^{-4(s−1)}<L^{-(a−υ)}=ϱ`). Set
\[
C_{\rm norm}=1,\quad X_0=C_H,\quad a_0:=\frac{r}{\sigma}-1>0,\quad b_0=c_0=d_0:=0,
\]
and for each `K` take the sequences
\[
x_t:=X_0 r^t,\quad \lambda_t:=0\qquad(0<=t<=K).
\]
We verify `H_vol(a,υ)`. First, by induction (or the identity in the proof below),
\[
\sigma^t X_0+a_0\sum_{s=0}^{t-1}\sigma^{t-s}x_s
=X_0\Bigl[\sigma^t+a_0\sigma^t\sum_{s=0}^{t-1}(r/\sigma)^s\Bigr]
=X_0 r^t=x_t
\]
because `r=σ(1+a_0)` and the geometric sum equals `((r/σ)^t−1)/a_0`; the `λ` inequality is `0<=0+0`, and `λ_K=0`. Next,
\[
\varepsilon=\varepsilon_1=\frac{a_0\sigma}{\varrho-\sigma}=\frac{r-\sigma}{\varrho-\sigma}<1
\]
because `r<ϱ`. Thus (V1),(V3) hold. For (V2)/(2.3), define a family for all pairs `(N,K)`: set `\log I_N(S):=0` on all sides not of the form `S_K` or `2S_K` (after passing to an infinite subsequence of `K` so that the sides `S_K,2S_K` are pairwise distinct). At side `S_K`, set
\[
\log I_N(S_K):=0\quad(N\le K),\qquad
\log I_N(S_K):=C_H S_K^4 r^K\quad(N\ge K+1),
\]
and at side `2S_K`, set
\[
\log I_N(2S_K):=0\quad(N\le K),\qquad
\log I_N(2S_K):=-C_H(2S_K)^4 r^K\quad(N\ge K+1).
\]
Then all `I_N(S)>0`. For the pair `(N,K)` with `N>=K+1`: `|\log I_N(S_K)-\log I_K(S_K)|=C_H S_K^4 r^K=C_{\rm norm}S_K^4 x_K` and `E_{N,K}(2S_K)=C_H(2S_K)^4 r^K=C_{\rm norm}(2S_K)^4 x_K`, so (2.3) holds (with equality). For any other pair `(N,K')`: if `K'<=K` the same amplitudes are bounded by `C_{\rm norm}S^4 X_0 r^{K'}` because `r^K<=r^{K'}`; if `K'>K` both `\log I_N` and `\log I_{K'}` take the same value `0` or `A_K` at the given side, so `E=0`; and at sides not in the distinguished set, `E=0`. Thus (V2)/(2.3) holds for every pair. Moreover `D_K(S_K)=16\log I_K(S_K)-\log I_K(2S_K)=0`, while for `N>=K+1`,
\[
D_N(S_K)-D_K(S_K)
=16\bigl(C_H S_K^4 r^K\bigr)-\bigl(-C_H(2S_K)^4 r^K\bigr)
=32 C_H S_K^4 r^K,
\]
which is (5.8) and tends to `∞` since `L^{4(s−1)}r>1` by choice of `r`. (This is an abstract saturation datum; it is not claimed to be a local lattice gauge model - see Remark 5.3.)
(d) The seed hypothesis (5.9b) gives `D_K(S_K)<=ε_0` for `K>=K_seed` (with `K_seed` from (5.11a)) because `X_K<=C_X L^{xK}` and `s>x` implies `L^{sK}>=θ C_X L^{xK}>=θ X_K` for `K>=K_seed`. The transfer bound (5.11b) comes from `32C_H L^{-ΓK}<=ε_0` with `Γ=4(s_max−s)=2(s_max−x)>0`. Thus if `x<s_max`, (5.11) supplies the stated `K_0` and `M_0`. Conversely, if `x>=s_max`, then no `s` satisfies `x<s<s_max`; for `s<=x` the implication (5.9b) is not guaranteed by (5.9a), and for `s>=s_max` the transfer conclusion fails in the abstract saturation datum of (c) (strictly for `s>s_max`; at `s=s_max` the triangle-inequality bound is constant). Hence (5.10). ∎

**Corollary 2.1 (explicit 4D exponents; `PROVED-CONDITIONAL`).** In `d=4`,

(i) `s_max=1+(a−υ)/4`. For `a=2` (the generic dimension-6 irrelevant gauge-invariant operator gap):
\[
s_{\max}=\frac32-\frac{\upsilon}{4},
\qquad
\text{transfer requires } s<\frac32-\frac{\upsilon}{4},
\qquad
\text{a direct seed requires } x<\frac32-\frac{\upsilon}{4}.
\tag{5.12}
\]

(ii) If `(H3)` of `RG_LEMMA_SPEC_CORRECTED.md` is used directly with contraction norm `\|\mathcal L_x\|<=\rho<1` and no `L`-power is extracted, write `a:=−\log_L\rho>0`; then the same conclusions hold with
\[
s_{\max}=1+\frac{-\log_L\rho-\upsilon}{4},
\qquad
x<1+\frac{-\log_L\rho-\upsilon}{4}
\tag{5.13}
\]
for any `0<υ<−\log_L\rho`. If `ρ=L^{-2+υ_0}` or the operator has dimension `6`, `a=2` up to relabelling of the slack.

(iii) For `a=4` (the optimistic case in which all dimension-6 gauge-invariant operators cancel or are absent from the contraction channel), `s_max=2−υ/4`, so a crude direct exponent `x=1.9` with small `υ` would fit; see `toy_transfer.py` Check 2 and §7.4. No known reason exists for such cancellation in 4D YM. ∎

**Proof.** Substitute `a=2` (resp. `a=4`) in (5.3),(5.10) and (5.13) is the definition `ρ=L^{-a}`. ∎

**Remark 5.1 (volume power `p`; where the `4` comes from).** If the norm/localization axiom (2.3) is weakened to `E_{N,K}(S)<=C_H S^p L^{-(a−υ)K}` for some `p>=0` (and the rest of `H_vol` unchanged), then (1.4) gives
\[
|D_N(S_K)-D_K(S_K)|
\le (16+2^p)\,C_H\,L^{[p(s-1)-(a-\upsilon)]K},
\tag{5.14}
\]
so the transfer condition becomes `p(s−1)<a−υ`, i.e. `s<1+(a−υ)/p` (for `p>0`). For `p=4` this is `s<1+(a−υ)/4` and constant `32`; for `p=0` it is `s<∞` (no exponent barrier; constant `17`) - this is a genuine volume-uniform endpoint comparison. For `p∈(0,4)`, the barrier is weaker, and for a volume-exponential prefactor (Smith's actual bound) there is no finite `p`. Thus the barrier is precisely a `p=4` (volume-linear) phenomenon.

**Remark 5.2 (O(3) 2D comparison).** For `d=2` with `a=2`, the same proof gives `s_max=1+(2−υ)/2=2−υ/2`, and the condition `x<s<2−υ/2` is satisfied for `x=1.9`, `υ=0.05` with `s=1.9375`: `Γ=a−υ−2(s−1)=1.95−1.875=0.075>0`, so `L^{-ΓK}` decays and the box is feasible. This reproduces report §1.2 and Check 2 (with the correct `2^{d+1}=8` constant: the output file shows `log10 corr=−3.61` at `K=200,C_H=1,L=2`, versus `−3.01` in report's output which used the 4D constant 32 also for the 2D toy row; the sign/feasibility is unaffected). ∎

**Remark 5.3 (meaning of "necessary"; cancellation caveat).** The necessity in Theorem 2(c)-(d) is a statement about what follows from the **named abstract hypotheses** `H_vol(a,υ)` and the volume-linear norm bound (2.3), not an impossibility theorem for every conceivable RG. Two caveats are essential:
1. The saturation datum in (c) uses a sign flip between the endpoint errors at `S_K` and `2S_K` (`+C_H S_K^4 r^K` versus `−C_H(2S_K)^4 r^K`). If one additionally knows that the endpoint error is a pure volume term from a side-independent per-site density difference, the leading `S^4` term cancels between `S` and `2S` in `D_N−D_K` (Remark 0.1), and a sharper balance (effectively lower `p`, or finite-size excess rather than bulk term) could beat the barrier. `H_vol` as stated does not include such a side-independence/cancellation axiom.
2. In the actual 4D gauge theory, no `H_vol` or `(C-vol)` is proved at all; the barrier tells what any such proof must satisfy, not that a future proof cannot find extra cancellation or a volume-uniform estimate. In particular a genuine `p<4` bound (e.g. Smith's claimed `C_B(S,h)e^{-dK}` if `C_B` were bounded uniformly in `S`) would bypass the count; §7 shows Smith's actual constants are not bounded. ∎

---

## 6. Application to 4D pure Yang-Mills: the exponent count (`PROVED-CONDITIONAL`/`OPEN`)

In 4D pure Yang-Mills (gauge group `G`, faithful rep `ρ`, block factor `L`, terminal coupling `h`), the relevant facts are:

1. **`(M)` bulk factorization (`HYPOTHESIS`/parts `CLAIMED`).** Smith's Prop. 4.32(d) uses `D_r(h;S)=16\log Z_r(S)−\log Z_r(2S)=16\log I_{r,S}−\log I_{r,2S}` with `I_{r,S}=e^{v_r(h)S^4}Z_r(S)`. This is the 4D bulk-scalar cancellation (1.2), and is `QUOTE`/`PROVED` in the shared audits; it is not the hard part.
2. **`(C-vol)` from `H_vol(a,υ)` (`PROVED-CONDITIONAL`).** Lemma 2 derives `E_{N,K}(S)<=C_H S^4 L^{-(a−υ)K}` with explicit `C_H`, provided the abstract contraction/norm datum holds. For 4D YM, `H_vol(a,υ)` is `OPEN`; in particular the analogue of the two-boundary recursion (F1)-(F3) with a gauge norm, the volume-linear localization (2.3) (capped by `S^4`, not `S^4 e^{E_*S^4}`), and `ε<1` are unproved.
3. **`a=2` power counting (`PROOF SKETCH WITH GAPS`/`CONJECTURE` as an actual RG contraction).** In `d=4` a gauge-invariant local operator of dimension `Δ` scales with eigenvalue `L^{4−Δ}`. The marginal kinetic operator `S_W` has `Δ=4` (eigenvalue `1`; `F\tilde F` is excluded by `θ=0`/reflection symmetry in `H5`). The leading irrelevant gauge-invariant operators have `Δ=6` (e.g. `\operatorname{Tr}F_{\mu\nu}F_{\nu\rho}F_{\rho\mu}`, `(F^a_{\mu\nu}F^a_{\mu\nu})^2`, `(D_\mu F_{\mu\nu})^2`), hence eigenvalue `L^{−2}` and gap `a=Δ−4=2`. Existence of these operators is classical (`PROVED`); that the actual gauge-covariant block map generates them with nonzero coefficient and admits a norm contraction theorem at this rate is `OPEN` (and is the content of `(H3)`/`(E)`/L10 work in `RG_LEMMA_SPEC`/`CROSSOVER_DOSSIER`). If all dimension-6 operators were cancelled in the irrelevant channel (no known reason), `a=4` would give `s_max=2−υ/4`; otherwise `a<=2` generically gives `s_max<=3/2−υ/4`.
4. **Volume growth.** Terminal volume grows quartically: `v_K=S_K^4=L^{4(s−1)K}`, while `δ_K=L^{-(a−υ)K}` decays at exponent `a−υ`. For `a=2`, `4(s−1)<2−υ` forces `s<3/2−υ/4`; a direct reference bound at a growing box with `X_K<=C_X L^{xK}` needs `x<s`, hence `x<3/2−υ/4`. This is the quantitative barrier P-B2 of `SIGMA_TRANSFER_PORT.md`.
5. **Status in 4D YM.** `PROVED-CONDITIONAL` implication; all gauge inputs `H_vol(a,2)`, `(C-vol)`, `(E)`, and a direct seed with `x<3/2−υ/4` are `OPEN` (with Smith's `(C-unif)` at fixed `S` `CLAIMED`/unverified, and `E` explicitly not proved per `SMITH_AUDIT` §3). No new 4D YM theorem is claimed here.

---

## 7. Check against plausible Smith/Bałaban bounds: does any violate/escape the condition?

**Answer: No.** Every displayed Smith/Bałaban bound is either (i) uniform in depth `K` only at fixed box `S` (the fixed-box route, which bypasses the growing-box count but does not supply the seed `E`), or (ii) volume-exponential in `S^4` with no usable `K`-decay at a growing box. None supplies a volume-uniform-in-`S` endpoint comparison or a direct mixing exponent `x<3/2−υ/4`.

### 7.1 Smith Prop. 4.32: exact quoted form and constants (`QUOTE` + `PROVED` arithmetic)

`QUOTE (Smith Prop. 4.32, pp. 51-52; text lines 3340-3364; as quoted in SMITH_AUDIT §1.7 and E_RG.md §1.2)`: after decreasing `γ` by a condition depending only on fixed data, there are `d>0` independent of `S,h`, `C_S<∞` independent of `h`, and `ℓ_{S,h}∈(0,1]` depending on `S,h` only, such that for all `h>=h_1`, `N>=K>=1`:
\[
\ell_{S,h}\le I_{r,S}\le \ell_{S,h}^{-1}\quad(\mathrm a),\qquad
|I_{N,S}-I_{K,S}|\le C_S e^{-dK}\quad\Longrightarrow\quad
|\log I_{N,S}-\log I_{K,S}|\le \ell_{S,h}^{-1}C_S e^{-dK}\quad(\mathrm b),
\tag{7.1}
\]
\[
|D_N(h;S)-D_K(h;S)|\le C_B(S,h)e^{-dK},\qquad
C_B(S,h)=16\ell_{S,h}^{-1}C_S+\ell_{2S,h}^{-1}C_{2S}\quad(\mathrm d).
\tag{7.2}
\]
The proof's displayed constants (`QUOTE`, Smith proof Steps 3-4, text lines 3593-3623; extracted in E_RG.md (1.2b)) are
\[
C_S=C(1+S^4)e^{E_*S^4}(A_0^{\mathrm{Sm}}+2),\qquad
\ell_{S,h}=\min\bigl\{e^{-(c_Ah+E_-)S^4}\nu_S(\text{near-identity}),\ e^{-E_*S^4}\bigr\},
\tag{7.3}
\]
with `d=\min\{-\log\varrho,c_0\}=-\log\varrho` (since `\varrho∈(\max(L^{-α},e^{-c_0}),1)`), `E_*` a positive large-field majorant exponent independent of `r,S`, and `C,A_0^{\mathrm{Sm}},c_0` fixed constants (`A_0^{\mathrm{Sm}}` is E_RG's history-sum `A_0`, renamed here to avoid collision with Lemma 1's `A_0`). The actual Step 3 estimate is `\sum_h\int |w_{N,S}-w_{K,S}|d\nu_S\le C(1+S^4)e^{E_*S^4}A_0^{\mathrm{Sm}}\varrho^K` (line 3601), with `A_0^{\mathrm{Sm}}` independent of `K,N,h` (from the Step 2 recursion `x_t+\lambda_t\le A_0^{\mathrm{Sm}}\varrho^t`, (4.33)). `QUOTE`/`PROVED`: the `K`-rate `d` and the per-step fading-memory rate `α` satisfy `L^{-α}<\varrho<1`, hence `d<α\log L`; the per-step recursion in Step 2 is exactly the two-boundary recursion (3.1) with `σ=L^{-α}`, `a_0=C_{\rm ir}C_{\rm old}\gamma^2`, `b_0=C_{\rm ir}C_w h^{-1}`, `c_0=C_{\rm pol}`, `d_0=C_{\rm pol}h^{-1}`, `X_0` the class cap, and `\lambda_K=0`.

**Consequence A (fixed box `S`; no violation).** At fixed `S`, (7.2) gives `|D_N(h;S)−D_K(h;S)|<=C_B(S,h)e^{-dK}->0`. This is a genuine `(C-unif)` in depth `K` at fixed `S`: in the barrier theorem this corresponds to `s=1` (`S_K=S` fixed) and no volume growth; it does not address the growing-box conditions `s>1` or `s<1`, and it gives no bound on `D_K(h;S)` itself. The fixed-box route (`(R1)` of `SIGMA_TRANSFER_PORT`) is exactly Smith's Proposition 10.76: if `D_K(h;ℓ_0)<=ε_0` at one fixed box, (7.2) propagates smallness to all `N>=K`; the seed `E` is `OPEN` (`SMITH_AUDIT` §1.7/§3, Remark 10.77: "This paper does not prove it"). Hence at fixed `S` Smith does not violate the barrier; he avoids the growing-box count at the cost of leaving the seed as the entire IR problem.

**Consequence B (growing box `S_K=L^{(s−1)K}` with `s>1`; fails, no escape).** From (7.3), `\ell_{S,h}^{-1}=\max\{e^{(c_Ah+E_-)S^4}\nu_S^{-1},e^{E_*S^4}\}>=e^{E_*S^4}` and `\ell_{2S,h}^{-1}>=e^{16E_*S^4}`. Therefore
\[
C_B(S,h)\ge C(A_0^{\mathrm{Sm}}+2)\Bigl[16(1+S^4)e^{2E_*S^4}+(1+16S^4)e^{32E_*S^4}\Bigr]
\ge C(A_0^{\mathrm{Sm}}+2)(1+16S^4)e^{32E_*S^4}.
\tag{7.4}
\]
Equivalently, the E_RG.md (1.4) lower bound is
\[
C_B(S,h)\ge (A_0^{\mathrm{Sm}}+2)(1+16S^4)\exp\!\bigl(16S^4[E_*+\max(E_*,c_Ah+E_-)]\bigr).
\tag{7.5}
\]
At `S>=2`, `h>=h_1>=e^{20}`, the exponent is at least `256 c_A e^{20}=1.2420×10^{11}c_A` (taking `E_*=O(1)`, `E_-` lower order); `NUMERICAL` in `volume_barrier_check_output.txt` Check 6: `log10 C_B >= 5.394×10^{10}` for `c_A=1,E_*=1,E_-=0`, and the one-cutoff `C_Be^{-dK}<=1/274` needs `K>=1.242×10^{11}` for `d=1` (E_RG (0.4),(P3)). At `S=S_K=L^{(s−1)K}` with `s>1`,
\[
C_B(S_K,h)e^{-dK}\ge C(A_0^{\mathrm{Sm}}+2)(1+16S_K^4)\exp\bigl(32E_* L^{4(s-1)K}-dK\bigr),
\tag{7.6}
\]
which grows super-exponentially in `K` (for `E_*>0`; even if only the `c_Ah+E_-` branch has positive coefficient, the same holds for `h>|E_-|/c_A`). Thus the proved bound (7.2) does not even imply `E_{N,K}(S_K)->0`; in the abstract template it corresponds to a prefactor `C_H(S_K)` growing like `exp(Θ L^{4(s-1)K})`, i.e. worse than any finite volume power `p`. No finite `a` can compensate for `exp(Θ L^{4(s-1)K})`. The per-step rate `α` from (F1) satisfies `|V^{(s)}(X,\cdot)|<=O(1)L^{-(t-s)(4+α)}e^{-\kappa d_s}(X)` with `α>0` unspecified (Smith line 3506); no proof gives `α>2` (`a>2`), and even if it did, the `S^4 e^{E_*S^4}`/`\ell^{-1}` prefactor in (7.3) would still kill every growing box `s>1`. Hence Smith's Prop. 4.32 does not violate/escape the volume barrier.

**Consequence C (absolute value bound from Prop. 4.32(a); not a seed).** Since `D_N=16\log I_{N,S}−\log I_{N,2S}` and `|\log I_{r,S}|<=log(1/\ell_{S,h})`, (7.1a) gives (E_RG.md (1.5))
\[
0<D_N(h;S)\le 16\log\frac1{\ell_{S,h}}+\log\frac1{\ell_{2S,h}}
\le 32\max(E_*,c_Ah+E_-)S^4+16\log\nu_S^{-1}+\log\nu_{2S}^{-1}.
\tag{7.7}
\]
At `S>=2` the leading coefficient is `>=512\max(E_*,c_Ah+E_-)`, at least `~2.5×10^{11}` versus target `2/137=0.0146…` (E_RG (P2)). This has no `K`-decay at fixed `S` (the `I_{r,S}` bound is uniform in `r`, not decaying), so as a bound on `D_N` it corresponds to effective `a=0`; the barrier condition `s<1+(0−υ)/4<1` fails for every `s>=1`. It is not a seed. `QUOTE`/`PROVED arithmetic`.

**Consequence D (Smith `§10` dyadic amplification; unrelated to growing-box transfer).** Lemma 10.75/Prop. 10.76 (`SMITH_AUDIT` §1.7) amplify a small fixed-box seed `D_N(h;\ell_0)<=2/137` outward to dyadic sides `2^j\ell_0` at fixed `h`; they do not construct a seed at a growing physical box and do not claim a direct mixing bound `X_K`. They neither violate nor bypass the barrier; they are the downstream use of the fixed-box seed `(R1)`.

### 7.2 Smith Theorem 4.8 and Prop. 4.9: exact shooting is only coupling flow (`QUOTE`/`PROVED`)

Theorem 4.8(i)-(iii) and Prop. 4.9 give (via E_RG (0.5), (1.6)):
\[
|\beta_N(h)-h-A_LN|\le 2E+R(h,N),\qquad R(u,m)\le \frac{2C_1}{A_L}\bigl(1+\tfrac12\log(u+A_Lm)\bigr)^{20}\log\Bigl(1+\frac{A_Lm}{u}\Bigr),
\tag{7.8}
\]
\[
|\beta_{j+1}^B(g_0,\dots,g_j)-b_j|\le C_1g_j^2(1+\log(1/g_j))^{20},\qquad |\sum_{j<n}b_j-c_Gn\log L|\le E.
\tag{7.9}
\]
These control the bare coupling along the exact-shooting family and the one-loop coefficient `c_G`; they give **no** bound on `D_N(h;S)`, on transfer eigenvalues, or on a mixing length `X_K`. There is therefore no exponent `x` to compare with `3/2−υ/4`. If one heuristically converts the physical scale to a direct mixing length, the true weak-coupling correlation length in lattice units at depth `K` is `~L^K` times an unknown physical factor (so true-scale `x≈1`), while a crude "twice the true scale" bound has `x≈2` (report §4.4(b)). A hypothetical sharp bound `X_K<=C L^{(1+o(1))K}` (`x≈1`) would satisfy `x<3/2−υ/4` for small `υ` and would **not** be obstructed by the volume barrier-it would be a major new nonperturbative result, not a violation of the lemma. The crude `x≈2` bound lies on the excluded side, consistent with the barrier. No Smith theorem supplies either.

### 7.3 Bałaban's printed bounds and L10 (`QUOTE`/`BARRIER`)

From `SMITH_AUDIT` §2.2 and `E_RG.md` §1.5:
- Bałaban `(B3)-(B4)` (as used in Smith (4.5), line 119-124 E_RG) give the complete-density bounds
  `\chi_k\exp[-g_k^{-2}A(U_k)-E_-|T^{(k)}|]<=\rho_k<=\exp[E_+|T^{(k)}|]` with `E_\pm` independent of `k`, torus and configuration, and local activity estimates. These are per-site volume-exponential bounds; they do not give a finite-size defect `D_N` or an endpoint difference decaying in `K` at a growing box.
- Bałaban `(B3)(d)` gives the per-step irrelevance envelope `|V^{(s)}(X,\cdot)|<=O(1)L^{-(t-s)(4+\alpha)}e^{-\kappa d_s}(X)` (`\alpha>0` unspecified), whose summation over domains yields the `L^{-\alpha(t-s)}` per-site fading memory used by Smith (F1); this is the only RG contraction rate visible in print. It is not tied to `L^{-2}`; no theorem proves `\alpha>=2`, and if `\alpha<2` the barrier is only stronger. Moreover, the RG I/LF2 theorems are conditional on the effective coupling sequence remaining in `]0,\gamma]` for unspecified small `\gamma`, and the finite-torus constants may depend on the torus (`E_RG` §1.5); no torus-uniform defect estimate follows.
- Bałaban L10 (second-order/coupling-flow paper) is unpublished/incomplete (`GAP_SPEC`/`E_RG` B-RG4) and, in any case, controls only the coupling increment; it supplies no endpoint comparison or mixing length. Large-field `R`-operation bounds are UV stability, not an IR seed.
Thus no Bałaban bound violates/escapes the exponent condition. If a future gauge-norm block-RG proof gave `a=2` (or `a<=2`) and `H_vol(a,υ)`, the barrier applies; if it gave `a>2` (cancellation of dim-6 operators) or a volume-uniform `p<4` endpoint bound, the count would weaken, but neither is plausible from the printed estimates.

### 7.4 What would count as violating/escaping, and current status

| Potential escape | Effect on barrier | Available? |
|---|---|---|
| Volume-uniform endpoint `E<=C_H δ_K` independent of `S` (`p=0`) | Removes the exponent condition entirely (`(5.14)` constant 17) | No. Smith's `C_B(S,h)` grows at least like `exp(32E_*S^4)`; Bałaban has no comparable `K`-decay. |
| Sub-quartic `E<=C_H S^p δ_K`, `p<4` | Weakens to `s<1+(a−υ)/p` | No such bound exists. |
| Cancellation of all dim-6 operators (`a=4`) | `s_max=2−υ/4`; crude `x=1.9` might fit | No known reason; dim-6 operators exist and are generated in generic block RG (`CONJECTURE`/`OPEN`). |
| Direct seed `X_K<=C_X L^{xK}` with `x<3/2−υ/4` | Satisfies the window; would make the architecture feasible | No such gauge bound; a true-scale `x≈1` would qualify if proved, but all known/crude scales are `x>=2` or absent. |
| Pure volume term with side-independent per-site coefficient | Cancels in `D_N−D_K`; triangle bound `32` not saturated | Not implied by `H_vol`; would require an extra side-independence axiom (Remark 5.3). |

**Verdict.** No plausible Smith/Bałaban bound violates the exponent condition or escapes it. Smith's `(C-unif)` is uniform in depth `K` only at fixed side `S`; at growing `S` its constants grow faster than any power of `S` (and at least `exp(32E_*S^4)`), so it fails the volume-linear test. The only Smith route that avoids the growing-box exponent count is the fixed-box seed route, whose missing seed `E` is precisely the open crossover/IR problem (`SMITH_AUDIT` §0, §1.7; `RESULTS.md` priority list).

---

## 8. Numerical/toy verification (`TOY`/`NUMERICAL` only) and status ledger

`volume_barrier_check.py` (pure stdlib) produces `volume_barrier_check_output.txt`; none of it is 4D gauge-theory evidence.

- **Check 1 (`PROVED` algebra check, exact `Fraction`)**: `16E(S)+E(2S)=(16+16)CS^4δ=32CS^4δ` for `E(S)=CS^4δ`, `E(2S)=C(2S)^4δ`; pass.
- **Check 2 (`TOY`/exact rational exponent table)**: `L=2, υ=1/20, C_H=1`; `s_max` values:
  - 4D `a=2`: `s_max=1.4875`; `x=1.9` NO, `x=1.5` NO, `x=1.2` YES with `s=1.3438`, `Γ=0.575`, `log10` correction at `K=200` `−33.11`;
  - 4D hypothetical `a=4`: `s_max=1.9875`; `x=1.9` YES with `s=1.9438`, `Γ=0.175`, `log10` correction `−9.03`;
  - 2D O(3) `a=2`: `s_max=1.9750`; `x=1.9` YES with `s=1.9375`, `Γ=0.075`, `log10` correction `−3.61` (using `2^{d+1}=8`; report output used 32 in both dimensions and displayed `−3.01`, a constant-only difference).
- **Check 3 (`TOY` explicit thresholds)**: for the feasible 4D `a=2, υ=0.05, x=1.2` row (`θC_X=2, ε_0=2^{-10}, C_H=1, L=2`): `K_seed=7`, `K_transfer=27`, `K_0=27`; `32C_H L^{-ΓK_0}=0.000700<=ε_0=0.000977`; pass.
- **Check 4 (`TOY` sharpness)**: `a=2,υ=0.05`: at `s=1.6` (`Γ=−0.45`) `32C_H2^{0.45K}` at `K=5,10,20` is `1.52e2, 7.24e2, 1.64e4` (grows); at `s=1.4875` (`Γ=0`) it is `32.0` constant.
- **Check 5 (`NUMERICAL` two-boundary majorant)**: parameters `σ=0.25, ϱ=0.258816, a_0=b_0=1e-4, c_0=1, d_0=1e-5, X_0=1` give `ε=0.0133<1`, `A_0=2.3809`; fixed-point terminal `M_K=1.911e-6<=A_0ϱ^K=3.211e-6` for `K=10`; pass.
- **Check 6 (`NUMERICAL` on quoted Smith formulas)**: `h=e^{20}, S=2, c_A=1, E_*=1, E_-=0`: exponent `16S^4[E_*+\max(E_*,c_Ah+E_-)]=1.2420e11`; `log10` lower bound for `C_B` `>=5.394e10`; one-cutoff `K>=1.242e11` (`d=1`); at `s=1.1` and `K=10,20,50` the lower bound for `C_B` is `1.24e11, 1.99e12, 8.14e15` in log scale (super-exponential); illustrates (7.6).

**Status ledger.**

| Item | Status | Locator |
|---|---|---|
| Lemma 0 (`|D_N−D_K|<=16E(S)+E(2S)`, constant 32 under `S^4` bound) | `PROVED` | §1; report Lemma T |
| Abstract datum `H_vol(a,υ)` (`V1`-`V3`) | `HYPOTHESIS` | §2 |
| Lemma 1 / Corollary 1.1 (two-boundary contraction, explicit `A_0,ε`) | `PROVED` | §3 |
| Lemma 2 (endpoint comparison `E<=C_H S^4 L^{-(a−υ)K}` from `H_vol`) | `PROVED-CONDITIONAL` on `H_vol` | §4 |
| Theorem 2(a)-(b) (defect bound; `s<1+(a−υ)/4` suffices; explicit `K_η,K_0`) | `PROVED-CONDITIONAL` on `H_vol` | §5 |
| Theorem 2(c) (sharpness for `s>s_max` via saturated abstract datum) | `PROVED` (abstract) | §5 |
| Theorem 2(d) (window `x<s<1+(a−υ)/4`; explicit `K_seed,K_transfer`) | `PROVED-CONDITIONAL` on `H_vol` + direct seed | §5 |
| `a=2` for the actual 4D YM block map (dim-6 gap) | `OPEN`; dim-6 operators classical `PROVED`; generation/contraction `PROOF SKETCH WITH GAPS`/`CONJECTURE` | §6; report §4.4(b) |
| `H_vol(a,υ)` for 4D YM; `(C-vol)`, `(E)`; direct seed `x<3/2−υ/4` | `OPEN` | §6; SIGMA_TRANSFER_PORT §2.4, §4.6 |
| Smith Prop. 4.32(a)-(d) formulas, proof constants `C_S,ℓ_{S,h},C_B` | `QUOTE`; arithmetic consequences `PROVED` | §7.1; primary lines 3340-3364, 3593-3623; SMITH_AUDIT §1.7; E_RG §1.2 |
| Smith fixed-box `(C-unif)` bypass needs seed `E`; `E` unproved | `QUOTE`/`OPEN` | §7.1; SMITH_AUDIT §1.7, §3; Remark 10.77 |
| Smith/Bałaban bounds do not violate/escape the exponent condition | `PROVED` arithmetic + `BARRIER` assessment | §7.1-7.4 |
| Smith Thm 4.8/Prop 4.9 coupling-only; no `X_K` | `QUOTE`/`PROVED` reading | §7.2; E_RG §1.4 |
| Bałaban `(B3)-(B4)` volume-exponential; per-step `α` unspecified; L10 incomplete | `QUOTE`/`BARRIER` | §7.3; SMITH_AUDIT §2.2; E_RG §1.5 |
| Numeric/toy checks | `TOY`/`NUMERICAL` | §8; `volume_barrier_check_output.txt` |

---

## 9. Structured exit summary and limitations

- **Deliverable:** `VOLUME_BARRIER_LEMMA.md` - abstract block-RG contraction/norm datum `H_vol(a,υ)`, two-boundary contraction lemma with explicit `A_0,ε`, derived volume-linear endpoint comparison `E<=C_H S^4 L^{-(a−υ)K}`, theorem giving the volume-barrier exponent condition `s<1+(a−υ)/4` (for `a=2`: `s<3/2−υ/4`), combined window `x<s<1+(a−υ)/4` and hence `x<3/2−υ/4`, sharpness countermodel, explicit constants and thresholds, and a Smith/Bałaban bound check.
- **What is proved:** only the abstract algebra/analysis (Lemma 0, Lemma 1, Lemma 2 `PROVED-CONDITIONAL` on `H_vol`, Theorem 2, the countermodel, arithmetic in §7). No 4D gauge-theory hypothesis is proved; no mass gap, crossover, or seed is claimed.
- **What is open:** `H_vol(a,2)` and hence `(C-vol)` for 4D YM; the actual `a=2` norm contraction and operator generation; any direct weak-coupling mixing bound with `x<3/2−υ/4`; Smith's fixed-box seed `E`; Smith/Bałaban total constants; the crossover/landing. `RESULTS.md`: no unconditional result entry arises from this file.
- **Barriers/limits:** the necessity is worst-case over the stated abstract hypotheses; it does not exclude a genuine volume-uniform `(p<4)` endpoint bound, a side-independent volume-term cancellation, or all dim-6 cancellation (`a=4`); none exists in Smith/Bałaban or elsewhere today.
- **Files:** `VOLUME_BARRIER_LEMMA.md`, `volume_barrier_check.py`, `volume_barrier_check_output.txt`.

*End of VOLUME_BARRIER_LEMMA.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
