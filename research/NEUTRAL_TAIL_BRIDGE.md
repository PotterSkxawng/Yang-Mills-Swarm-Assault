# report - Neutral modes, total contraction, nonlinear cohomology, and the tuning-detection budget for `c₂^∞ = B_L`

**Slot:** report (Opening 29, E2 Exploit-Bridge) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line / exploit-bridge verdict

1. **Actual 4D SU(2) Wilson status is unchanged: `c₂^∞ = B_L` / `B_eff ≤ B_L` / actual tail attractor remain `OPEN`; no top-tier/a candidate result or mass-gap claim is made.** This slot proves no actual-Wilson estimate. It extracts four transferable exact/conditional lemmas and one exact constant budget that move the **consumer chain** (Opening 30 literal L10/`(E1)`/`(L10-NF)`, Opening 25 history/attractor, Opening 27 non-Wilson/neutral tails, and the tuning-sign/frontier discussion).

2. **Weighted-harmonic Toeplitz lemma (`PROVED`).** Under the exact-shooting split, the log coefficient depends on the harmonic weighted average of `c₂(j)`; pointwise convergence of `c₂(j)` to a unique attractor is sufficient but **not necessary**.
   - If `Δ_j^{(N)}→δ` in the bulk `εN ≤ j ≤ (1−ε)N` (uniformly for every `ε>0`), then `Σ_{j<N}Δ_j/u_j = (δ/A_L)\log N + O_h(1)`.
   - Exact **period-2 neutral-cycle** `c_j = 1+(−1)^j` (`F` swaps two tail states) has no pointwise limit and no unique attractor, yet its weighted average→`1` (period mean), so its log slope is `1/A_L` independent of initial phase; phase only changes the shooting constant. Exact rational decomposition `e = harmonic + alternating` and alternating bound `|Σ(−1)^m/(h+Am)| ≤ 1/(h+A)` checked. Thus `(H-average)` is strictly weaker than `(H-point)`/`(H-attractor)` (refines report's three-way distinction with an explicit neutral-cycle witness).

3. **Two-history total-contraction criterion and neutral-mode trichotomy (`PROVED` abstract criterion; asymptotic calculations `PROVED`; finite shooting `NUMERICAL`).**
   - If two histories differ by `ΔR_{j+1} = (1−c_j)ΔR_j` (or a one-sided Lipschitz bound with factor `1−c_j`, `c_j∈[0,1]`), then the difference of their `c₂` weighted sums is bounded by `L_C||ΔR_0|| Σ_{j<N} P_j/u_j`, `P_j=Π_{l<j}(1−c_l)`.
   - **Total contraction divergence criterion:** if `Σ_{j<N} c_j →∞`, then `P_j→0` and `(1/\log N)Σ P_j/u_j→0`; hence **the two histories have the same log slope `B_eff` regardless of the contraction rate**. Unique autonomous `Lip(F)<1` (report Theorem 1) is stronger than needed.
   - **Sharp threshold for the natural weak-coupling rate `c_j = γ/u_j^q` (`γ>0`):**
     - `0<q<1`: shooting-constant difference `S_N = O(N^{q−1}) → 0`.
     - `q=1`: `S_N → 1/γ` exactly (`PROVED` asymptotic; e.g. `γ=1/2` gives limit `2`; exact shooting at `N=4000` gives `1.9730`). This is an **O_h(1) shooting-constant shift `ℓR_0/γ`**, harmless to the log slope but must be budgeted in `C_h`.
     - `q>1` or `γ=0`: `Σ c_j < ∞`; the tail stays `R_j→R_0` in the bulk and the initial-history perturbation shifts the slope by `ℓR_0/A_L` (i.e. changes `B_eff`). Exact shooting `q=2` confirms `e_N(R_0=1)−e_N(R_0=0) ~ (1/A_L)\log N` (residual `−0.16` at `N=4000`).
   - **Transferable warning:** local strict contraction `c_j>0` is **not** sufficient for history-independent slope if `Σ c_j<∞`. The correct threshold is total contraction divergence. Any actual Wilson neutral direction with eigenvalue `1−γ u^{-q}` has a sharp qualitative split at `q=1`.

4. **Nonlinear cohomological normal-form lemma (`PROVED` algebra; exact formal check through degree 14 + 70-digit check).** Let `F:B_r→B_r`, `F(0)=0`, `Lip F≤ρ<1`, `C` Lipschitz with `C(0)=B_eff`, and `a(δ) = −Σ_{n≥0}(C(F^nδ)−B_eff)`. Then `a(Fδ)−a(δ)=C(δ)−B_eff` exactly, and with `v=u+a(δ)/u` the core block map `u'=u−A−C(δ)/u`, `δ'=Fδ` satisfies
   \[
   v'-v+A+B_{\rm eff}/v = \frac{A\,a(Fδ)}{v^2}
   + \frac{(C(δ)+A^2)a(Fδ)-B_{\rm eff}a(δ)}{v^3}+O(v^{-4}).
   \tag{0.1}
   \]
   Thus **all autonomous nonlinear tail feedback is removed at order `1/u` and leaves an explicit `M=0` remainder**, with leading coefficient `A a(Fδ)` and bound `|a(Fδ)|≤L_C ρ r/(1−ρ)`. This extends report §5 (linear `F`, quadratic `C`) to arbitrary Lipschitz contractions/nonlinear `F,C`, and gives an explicit constant `C_r` for `(NF4)`/`(L10-NF)`. Nonautonomous generation `Ψ(u,R)=O(u^{-1}(1+\log u)^M)` or `η=O(u^{-2}(1+\log u)^M)` contributes `O(u^{-2}(1+\log u)^M)` to `e`; so the core has `M=0` while forcing inherits its original `M` (useful for the report `U_*` threshold: `M=0` gives `U_*≈3`, versus `10^{30}` at `M=32`).
   - Exact formal coefficients `a_1..a_4 = [-4/3, -88/315, -176/11025, -1144/826875]` for `λ=1/2, μ=1/20, ℓ=2/3, Q=1/7`; identity holds mod `δ^{15}`. 70-digit evaluation at `δ=0.05,−0.07`, `u=10^3,10^5` matches (0.1) including the `v^{-3}` coefficient; remainder ratio `1.003×10^{-6}` from `u=10^3` to `10^5`, consistent with `v^{-3}`.

5. **Tuning detection-depth budget (`PROVED` from harmonic comparison + exact rational checks; table `NUMERICAL`/certified where moderate).** Write `Δ = B_eff − B_L > 0`. Then `e_N − e_N^{tuned} = (Δ/A_L)\log N + O_h(1)`, with exact bounds `(1/A_L)\log((h+A_L(N+1))/(h+A_L)) ≤ Σ_{m=1}^N 1/(h+A_L m) ≤ (1/A_L)\log((h+A_L N)/h)`. To make `Δ·S_N ≥ C` (e.g. tolerance `C=1` at `h=100`) requires `N_* ≍ (h/A_L)(e^{A_L C/Δ}−1)`:
   | `L=13` (`A_L=0.9529069`, `B_L=0.1492131`) | `Δ=B_L` | `0.05` | `0.01` | `10^{-3}` | `10^{-4}` | `10^{-6}` |
   |---|---:|---:|---:|---:|---:|---:|
   | `log10 N_*` | `4.794` | `10.298` | `43.405` | `415.863` | `4140.443` | `413844.237` |
   - A small mismatch `Δ` is invisible against any fixed `O_h(1)` budget until exponentially large depth `e^{A_L C/Δ}`. Conversely a neutral `q=1` mode adds only a fixed `O_h(1)` shift `ℓR_0/γ` and can **mask** positive `Δ` only up to `N_*`; it cannot remove the eventual positive log slope. A neutral `q>1` mode changes the slope itself and is a genuine `B_eff` shift.

6. **What moves downstream:** Opening 30's minimal local lemma can use (4) for its structural/`NF4` core (nonlinear tails included) and (2)-(3) to replace the autonomous `Lip<1` tail-contraction hypothesis by the weaker **total-contraction or weighted-average** condition; what remains is exactly `(SI)` lock `b_j=A_L`, a verified total-contraction/invariant-set estimate for the actual block map, and the single coefficient sign/value `B_eff≤B_L` or `=B_L`. Opening 27/non-Wilson tails can use the period-2/neutral-cycle testbed and the `q=1`/`q>1` threshold to distinguish harmless neutral oscillations from history-dependent slope shifts. Wall-I/frontier consumers get the explicit detection-depth budget (5).

---

## 1. Setup and exact-shooting context quoted from the audited corpus

`QUOTE` (earlier working reports `C2_RG` (4.1)-(4.3); report (1.4)): under the exact two-term split
\[
\beta^{\rm B}_{j+1}=b_j+\frac{c_2^{(N)}(j)}{u_j}+r_j^{(N)},\qquad
\Big|\sum_{j<N}b_j-A_L N\Big|\le E,\qquad |r_j^{(N)}|\le C_r u_j^{-2}(1+\log u_j)^M,
\tag{1.1}
\]
with `u_{j+1}=u_j−β^{\rm B}_{j+1}`, `u_N=h`, one has
\[
e_N:=\beta_N(h)-h-A_L N=O_h(1)+\sum_{j=0}^{N-1}\frac{c_2^{(N)}(j)}{u_j},
\qquad
e_N-c_G\gamma_2\log N=O_h(1)+\sum_{m=1}^{N}\frac{c_2^{(N)}(N-m)-B_L}{h+A_L m}.
\tag{1.2}
\]
Also `c_2(j)=C(R_j)=c_2^0+ℓ_0(R_j)+Q_0(R_j)` (an earlier working report/an earlier working report/an earlier working report D8,D10,D12), `B_eff−B_L` is scheme-invariant (an earlier working report Lemma 1), and the exact local-plaquette values are convention-dependent (an earlier working report §3.1; additive `1507/6144`, multiplicative `6725/18432`). The present note does not recompute those; it uses only the abstract CHAIN (1.1)-(1.2) and the status ledger in an earlier working report/an earlier working report.

**Scope caution.** All statements below are exact implications about the abstract RG/shooting class (1.1)-(1.2), or finite-dimensional models. None evaluates the actual Balaban/Smith `R_*^G`, `c_2^0`, `L(R_*^G)`, `Q(R_*^G)` or `B_eff`.

---

## 2. Weighted-harmonic Toeplitz lemma and the period-2 neutral-cycle counterexample

**Lemma 1 (weighted-harmonic Toeplitz; `PROVED`).** Let `|Δ_j^{(N)}|≤C_Δ` uniformly, and let `u_j` satisfy the exact-shooting band `u_j = h + A_L(N−j)+O_h(\log N)` (or the standard bounds `h+ (A_L/2)(N−j) ≤ u_j ≤ h+ (3A_L/2)(N−j)` for `h` large from report (3.3)/(3.8)). Then replacing `u_j` by `h+A_L(N−j)` changes `Σ_{j<N}Δ_j/u_j` by `O_h(1)` (absolutely summable bound). If for every `ε>0`,
\[
\sup_{N\ \text{large}}\ \sup_{\varepsilon N\le j\le(1-\varepsilon)N}|\Delta_j^{(N)}-\delta|\longrightarrow 0,
\tag{2.1}
\]
then `Σ_{j<N}Δ_j^{(N)}/u_j=(δ/A_L)\log N+O_h(1)`. In particular pointwise convergence `Δ_j→δ` along fixed `j` (or even geometric decay) is sufficient but not necessary. More generally, the exact logarithmic coefficient is the limit of the weighted average `(A_L/\log N)ΣΔ_j/u_j`; this is the `(H-average)` object of report §1.

*Proof.* The replacement error is bounded by `C_Δ Σ_j |u_j−u_j^0|/(u_j u_j^0)`, which is `O_h(∫_1^N \log(N/m)/m² dm)=O_h(1)` (with `m=N−j`); harmonic comparison `Σ_{m=1}^N(h+A_Lm)^{-1}=(1/A_L)\log N+O_h(1)` gives the `δ` term. Under (2.1), split the sum at `εN` and `(1−ε)N`: the middle is `(δ+o(1))Σ_{m=\varepsilon N}^{(1-\varepsilon)N}1/(h+A_Lm)`, and the two boundary ranges contribute `O(ε log N)`; let `ε→0`. (The period-2 example has a bounded alternating remainder, giving the same conclusion without bulk convergence of `Δ_j` itself at fixed `j`; see below.) ∎

**Exact period-2 neutral-cycle witness (`PROVED`; `COUNTEREXAMPLE` to uniqueness/pointwise necessity).** Let a tail have two neutral states `R∈{+1,−1}` with `F(R)=−R` and `c_2(+1)=2`, `c_2(−1)=0`, so `c_j=1+(−1)^j` (up to a phase). Along exact shooting `u_j≈h+A_L(N−j)`,
\[
\sum_{j=0}^{N-1}\frac{c_j}{u_j}
=\sum_{m=1}^N\frac{1}{h+A_L m}+\sum_{m=1}^N\frac{(-1)^{N-m}}{h+A_L m}
=\frac{1}{A_L}\log N+O_h(1),
\tag{2.2}
\]
because the alternating harmonic sum is bounded by its first term `1/(h+A_L)`. Thus the log slope is `1/A_L` (the period mean `(2+0)/2=1`) for **both phases**, although `c_j` converges to no limit and no unique attractor exists; initial phase changes only the `O_h(1)` constant. Rational check at `N=10,h=50,A=1/2`: `e=harm+alt` exactly and `|alt|<1/(h+A)` (`neutral_tail_checks.py` §1). This shows `(H-average)` can hold while `(H-point)` and `(H-attractor)` fail; a consumer requiring only the log slope/upper tuning need not prove pointwise history independence or uniqueness, only weighted-average convergence.

---

## 3. Total-contraction criterion and neutral-mode trichotomy

**Lemma 2 (two-history comparison; `PROVED` abstract).** Consider two exact-shooting histories with tails `R_j,\tilde R_j` (baseline `u_j` harmonic comparison suppressed as in Lemma 1) and scalar `c₂` functional `C`. Assume a one-sided Lipschitz bound
\[
\|R_{j+1}-\tilde R_{j+1}\|\le(1-c_j)\|R_j-\tilde R_j\|,\qquad c_j\in[0,1],
\quad |C(R)-C(\tilde R)|\le L_C\|R-\tilde R\|.
\tag{3.1}
\]
Put `P_j=Π_{l=0}^{j-1}(1−c_l)` and `S_N=Σ_{j=0}^{N-1}P_j/(h+A_L(N−j))`. Then
\[
\Big|\sum_{j<N}\frac{C(R_j)-C(\tilde R_j)}{u_j}\Big|
\le L_C\|R_0-\tilde R_0\|\,\big(S_N+O_h(1)\big).
\tag{3.2}
\]
- **Total-contraction-divergence case (`PROVED`):** if `Σ_{l=0}^{N-1}c_l→∞`, then `P_j↓0`. For every `ε>0` choose `J(ε)` with `P_j≤ε` for `j≥J`; the finitely many `j<J` contribute `O_h(J/N)→0` after division by `log N`, and the remainder contributes at most `ε log N/A_L`. Hence `S_N/\log N→0` and **the two histories have the same log coefficient `B_eff`** regardless of how slowly `Σc_l→∞`.
- **Summable-contraction case (`COUNTEREXAMPLE` to local contraction sufficiency):** if `Σ c_l=:S<∞` and `c_l→0` (e.g. `c_j=γ/u_j^q`, `q>1`, where in fact `Σ_{l≤j}c_l→0`, `P_j→1` in the bulk), then `P_j→P_∞>0` (for `q>1`, `P_j→1`), so `S_N=(P_∞/A_L)\log N+O_h(1)` and the initial-tail difference changes the **slope** by `L_C P_∞\|ΔR_0\|/A_L`. Thus local strict contraction at every step is insufficient; the correct threshold is total contraction divergence.
- **Borderline case (`q=1`, `c_j=γ/u_j`, `γ>0`; `PROVED` asymptotic):** `Σ_{l<N}c_l ~ (γ/A_L)\log N→∞`, so slope equality holds, but the shooting-constant difference does **not** vanish: `S_N→1/γ` (independent of `A_L` and `h` at leading order). Proof sketch: with `m=N−j`, `P_{N−m}=Π_{n=m+1}^{N}(1−γ/(h+A_Ln))`; for `m=tN`, `log P_{N−m}≈(−γ/A_L)\log(N/m)` gives `P_{N−m}≈t^{γ/A_L}`; the terminal range `m≤εN` contributes `O(ε^{γ/A_L}\log N)`, while the Riemann sum over `t∈[ε,1]` gives
  \[
  S_N\longrightarrow \frac{1}{A_L}\int_0^1 t^{\gamma/A_L-1}\,dt=\frac{1}{\gamma}.
  \tag{3.3}
  \]
  Hence the initial tail enters the shooting constant as `ℓR_0/γ=O_h(1)` but leaves `B_eff` unchanged.
- **`0<q<1` (`PROVED` scaling):** `P_j` is exponentially small except for `j=O(N^q)`; then `S_N=O(N^{q-1})→0`; the initial tail disappears from the shooting constant like a fast contraction. Fixed `Lip<1` (`c_j=c>0`) gives `S_N=O(1/N)`, recovering report Theorem 1/Remark 2.

**Exact-shooting numerical confirmation (`NUMERICAL`; `table_shooting_neutral.csv`).** Model `u_{j+1}=u_j−A_L−(B+ℓR_j)/u_j`, `R_{j+1}=(1−γ/u_j^q)R_j`, `A_L=A_L(3)`, `h=50`, `ℓ=1`, `γ=1/2`, `B=0`; forward bisection to terminal `h`, comparing `R_0=1` to `R_0=0`:

| `q` | `e_N(1)−e_N(0)`, `N=250` | `N=1000` | `N=4000` | residual to predicted limit |
|---:|---:|---:|---:|---|
| `0.5` | `0.167673` | `0.095243` | `0.049246` | `→0` |
| `1.0` | `1.484458` | `1.866692` | `1.973013` | vs `1/γ=2`: `−0.026987` |
| `2.0` | `2.665375` | `5.306853` | `8.455777` | vs `(1/A_L)\log((h+A_LN)/h)=8.614711`: `−0.159` |

Baseline `S_N` table (`table_neutral_S.csv`, `A_L(3),h=50,γ=1/2`) shows `q=0.5` decaying, `q=1` approaching `2`, and `q=2` matching the harmonic sum within `0.006 log N`. Exact rational recurrence `P_{j+1}=P_j(1−γ/u_j)` checked at `N=8` (`S_8=502403/516096=0.973468…`, limit `4/3`).

**Bridge interpretation.** In report's notation, `(report)` asks for an actual tail contraction. Lemma 2 shows the consumer (log slope/tuning sign) needs only the **weaker total-contraction or weighted-average** condition, while the actual block map's neutral/tail directions can be classified by the critical exponent `q=1`: `q>1` would produce genuine history-dependent `B_eff`; `q=1` is harmless to `B_eff` but contributes an explicit `ℓR_0/γ` to the shooting constant `C_h`; `q<1` is harmless to both.

---

## 4. Nonlinear cohomological normal-form lemma

**Lemma 3 (nonlinear cohomology; `PROVED` algebra, exact formal check).** Let `E` be a Banach space, `B_r` a ball around `0`, `F:B_r→B_r` with `F(0)=0`, `Lip(F)≤ρ<1`, and `C:B_r→R` Lipschitz with constant `L_C` and `C(0)=B_eff`. Define
\[
a(δ):=-\sum_{n=0}^{\infty}\big(C(F^{\circ n}δ)-B_{\rm eff}\big).
\tag{4.1}
\]
The series converges absolutely and uniformly (`|a(δ)|≤L_C||δ||/(1−ρ)`) and obeys
\[
a(Fδ)-a(δ)=C(δ)-B_{\rm eff}.
\tag{4.2}
\]
For the autonomous core map `u'=u−A−C(δ)/u`, `δ'=Fδ`, the coordinate `v=u+a(δ)/u` satisfies exactly
\[
v'-v+A+\frac{B_{\rm eff}}{v}
=\frac{A\,a(Fδ)}{v^2}
+\frac{(C(δ)+A^2)a(Fδ)-B_{\rm eff}a(δ)}{v^3}+O(v^{-4}).
\tag{4.3}
\]
In particular, for `v≥U_*` and `||δ||≤r`, the remainder has `M=0` and the explicit leading-constant budget
\[
|e|\le \frac{A L_C\rho r}{(1-\rho)\,v^2}+\frac{R_3(r)+O(v^{-1})}{v^3},
\qquad
R_3(r)=\sup_{\|δ\|\le r}\Big|\big(C(δ)+A^2\big)a(Fδ)-B_{\rm eff}a(δ)\Big|
\le\big(|C|_{\max,r}+A^2\big)\frac{L_C r}{1-\rho}+|B_{\rm eff}|\frac{L_C r}{1-\rho}.
\tag{4.4}
\]
Thus `(NF1′)-(NF4)` of earlier working reports hold on the autonomous nonlinear attractor sector with `M=0` and an explicit `C_r`; nonautonomous forcing `Ψ(u,R)=O(u^{-1}(1+\log u)^M)` and `η=O(u^{-2}(1+\log u)^M)` adds only `O(u^{-2}(1+\log u)^M)` to the right-hand side of (4.3), so the `M` of the forcing is inherited but not worsened by nonlinear tail feedback.

*Proof of (4.3).* From `v'−v=u'−u+a(Fδ)/u'−a(δ)/u`, `u'−u=−A−C(δ)/u`, `1/u'=1/u+A/u^2+(C+A^2)/u^3+O(u^{-4})`, and (4.2), the terms of order `1/u` cancel leaving `−A−B_eff/u`. Adding `A` and `B_eff/v` with `1/v=1/u−a(δ)/u^3+O(u^{-5})` gives (4.3) after `u=v+O(v^{-1})`. ∎

*Exact check (`PROVED` formal + `NUMERICAL` high precision).* Take `F(δ)=λδ+μδ^2` (`λ=1/2, μ=1/20`), `C(δ)=B_eff+ℓδ+Qδ^2` (`ℓ=2/3, Q=1/7, B_eff=3/10`); solving (4.2) as formal power series to degree `14` gives `a_1=−4/3`, `a_2=−88/315`, `a_3=−176/11025`, `a_4=−1144/826875`, and the identity holds exactly mod `δ^{15}`. Evaluating the map in 70-digit `Decimal` at `δ=0.05,−0.07` and `u=10^3,10^5`, the observed `e` matches `A a(Fδ)/v²` to `10^{-6}` relative at `u=10^5`, the `v^{-3}` coefficient matches `(C+A^2)a(Fδ)−B_eff a(δ)`, and the residual after subtracting both scales by `1.003×10^{-6}` from `10^3` to `10^5`, as required by `v^{-3}` (`table_nonlinear_cohomology.csv`). (For `δ` values larger than the series radius or with only Lipschitz `C`, use the convergent series (4.1) directly; (4.3) requires only bounded `a,C`.)

**Relation to prior work.** report §5 proved the quadratic-linear special case `a(δ)=ℓδ/(λ−1)+Qδ²/(λ²−1)` and noted its `A a(λδ)/v²` remainder; (4.1)-(4.3) give the general nonlinear/Lipschitz version and sharpen the explicit `C_r` by using `a(Fδ)` (factor `ρ` in the leading term) and an exact `R_3`. report Theorem T assumed autonomous `F` plus `Lip C`; (4.4) supplies the `NF4` core constant for it.

---

## 5. Tuning-detection budget (`log divergence vs frontier/forcing`)

**Lemma 4 (detection depth; `PROVED` from harmonic comparison).** Suppose along exact shooting `c₂(j)=B_L+Δ+o(1)` in the bulk with constant `Δ>0` (or weighted-average excess `Δ`). By (1.2),
\[
e_N-e_N^{\rm tuned}=\frac{\Delta}{A_L}\log N+O_h(1),
\tag{5.1}
\]
with the exact two-sided harmonic bounds (for `f(x)=1/(h+A_Lx)` decreasing)
\[
\frac{1}{A_L}\log\frac{h+A_L(N+1)}{h+A_L}\le \sum_{m=1}^{N}\frac{1}{h+A_L m}\le \frac{1}{A_L}\log\frac{h+A_L N}{h}.
\tag{5.2}
\]
Hence the least depth at which `Δ·S_N≥C` (any fixed tolerance `C`, e.g. `C=1` at `h=100`) satisfies
\[
N_*=(1+o(1))\frac{h}{A_L}\big(e^{A_L C/\Delta}-1\big).
\tag{5.3}
\]
Table (`table_detection_budget.csv`, `L=13`, `h=100`, `C=1`, certified against (5.2) for moderate values; astronomical entries by (5.3) with `log10N_*` recorded) shows `log10 N_* = 4.794, 10.298, 43.405, 415.863, 4140.443, 413844.237` for `Δ=B_L,0.05,0.01,10^{-3},10^{-4},10^{-6}`. For `L=3` (`A_L=0.4081466`), `Δ=B_L→N_*=145195` (`log10=5.162`), `Δ=0.01→log10=20.115`, `Δ=0.001→179.645`. Exact rational harmonic sum/telescoping checks at `N=12` confirm (5.2)'s discrete side.

**Bridge reading.**
- A positive `B_eff−B_L` eventually dominates any fixed `O_h(1)` constant, but the detection depth is exponential in `1/Δ`; for `Δ≤10^{-3}` it exceeds the universe-scale depths already present in the report threshold hierarchy (`T1≈10^{29.8}`, `T2≈10^{72.5}`, `T3≈10^{420.4}`), so a finite-depth computation cannot certify the sign of a tiny mismatch.
- A `q=1` neutral mode (`§3`) contributes `ℓR_0/γ=O_h(1)` to `e_N`, which can **mask** a positive `Δ` only until `N≈N_*`; it cannot cancel the linear-in-`logN` growth. A `q>1` mode shifts `B_eff` itself and is indistinguishable from changing `Δ`.
- If the cohomological coordinate (4.3) gives `M=0` core forcing, the `(NF4)` threshold `U_*` drops from `~10^{30}` (`M=32`, report) to `O(1)` (`M=0`, `log10 U_*≈0.5-2` in report §6) on the autonomous sector; nonautonomous `M` still controls `U_*`.

---

## 6. Consumer-chain / opening placement and residual ledger

| Statement / object | Status here | Downstream target moved |
|---|---|---|
| Weighted-harmonic Toeplitz; bulk-`δ` ⇒ `(δ/A_L)\logN+O_h(1)`; period-2 neutral-cycle slope=mean | `PROVED` | Opening 30: weakens `(E1)`/`(NF)` consumer to weighted-average / total-contraction condition; Opening 27 neutral-cycle testbed |
| Two-history total-contraction criterion; `Σc_j<∞` counterexample; `q=1` shift `1/γ`; `q<1` vanishes | `PROVED` abstract/asymptotic; `NUMERICAL` exact shooting | Opening 25/30: replaces autonomous `Lip<1` requirement by total-contraction/weighted-average; isolates `q=1` constant budget `ℓR_0/γ`; rules out local-contraction-only proofs |
| Nonlinear cohomology `a=−Σ(C(F^nδ)−B_eff)`; `M=0` core remainder (4.3)-(4.4) | `PROVED` algebra; exact formal through degree 14; 70-digit check | Opening 30 / `(L10-NF)` / `(NF1′)-(NF4)`: general nonlinear tail feedback reduced to explicit `C_r`; report Thm T & report §5 generalized |
| Detection-depth `N_*` (5.3) and table | `PROVED` harmonic bounds; finite table certified/marked | mass-gap route/tuning-sign frontier: quantifies log divergence vs `O_h(1)` forcing; sets what depth can decide `B_eff≤B_L` |
| Actual 4D `c_2^0`, `R_*^G`, `L(R_*^G)`, `Q(R_*^G)`, `B_eff`, `B_eff≤B_L`, `=B_L`, `(SI)``, `(report)-(report)` | **`OPEN`** (unchanged; no actual-Wilson counterexample) | All actual-Wilson/Clay claims remain open |
| Literal L10 / `(E1)` / `(L10-NF)` for actual 4D SU(2) Wilson | `OPEN`; `(E1)` pointwise still transient-obstructed (report §3) | - |

**What remains missing for actual Wilson (unchanged):** (i) lock `b_j=A_L` (`(SI)`); (ii) actual tail contraction/total-contraction or weighted-average estimate with invariant ball; (iii) actual `B_eff=c_2(R_*^G)=c_2^0+L(R_*^G)+Q(R_*^G)` value/sign and inequality `B_eff≤B_L` or equality `=B_L`; (iv) for literal pointwise `(E1)`, transient condition. Nothing here changes report D12-D15 or report T1/T2/T3.

---

## 7. External context (verified from report survey; no mathematical input here)

From `the working archive` (snapshot 2026-12-23 04:20Z; raw evidence in `the working archive`):
- Clay Mathematics Institute Yang-Mills page remains **Unsolved**; KITP statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026) validate the an external public claim Lean construction's statement but record no uniqueness/mass gap; KITP release is "not an endorsement" (credit KITP / M. R. Douglas, D. J. Gross chair, A. Jaffe, I. R. Klebanov, N. Nekrasov).
- an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): Wightman QFT from 4D Wilson lattice for every simple compact group, **no unique infinite-volume limit, no mass gap**; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2, isolated Linux rerun) and #11 (V-5, full build 12,589 modules, standard axioms, SU(2), one observable, subsequential) closed with those limits (credit Shoal, issues #8/#11).
- Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; **cite only, do not copy**): SU(2), subsequential, one renormalized Lagrangian density observable, OS axioms, asymptotic freedom, no mass gap.
- Goldstein-Guevara 3D abelian Higgs / scalar QED3 `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) and `scottnarmstrong/balaban-lean` (Apache-2.0): full Lean mass-gap proof in 3D abelian Higgs, not pure 4D Yang-Mills; no direct theorem or constant transfers to `B_eff`/`c_2^∞` here.
- External conditional one-box/purity/strong-coupling results (Smith Zenodo 24094979, One Cube `2610.00341v7`, v4 Preprints 202611.1282.v4, da Silva Jr 25508176, rStation #2/#4/#11/#20, Francescato 3D SU(2), arhancanli, etc.) are `CLAIMED`/unrefereed and supply no verified input to `c₂^∞=B_L`, history, or actual `B_eff`; all remain `OPEN`.
- No external theorem or verified computation closes `B_eff≤B_L`, `B_eff=B_L`, tail contraction, or Smith `E`; new report material is cited only as context and is not used as a proof input.

---

## 8. Reproducibility, files, and checks

Run from `the working archive` (pure Python 3 stdlib, no network; ~1 s):
```
python3 neutral_tail_checks.py
```
It writes `w37_260_output.txt` and the four CSV tables. Checks cover:
- constants `c_G^2γ2=c_*`, `B_L/A_L`;
- exact rational harmonic sum, telescoping gap, bracket; period-2 decomposition and exact alternating bound; numeric period-2 log-slope offset <1;
- exact rational neutral product recurrence at `N=8`; `S_N` table for `q∈{0.5,0.75,1,1.25,1.5,2}`; q=0.5 decay, q=1 approach to `1/γ`, q=2 harmonic comparison;
- forward exact-shooting bisection for `q=0.5,1,2` at `N=250,1000,4000` matching the trichotomy (`q=1` residual `−0.027` to `2`, `q=2` harmonic residual `−0.16`);
- exact formal cohomology coefficients through degree `14` and exact identity; 70-digit `Decimal` check of (4.3) leading `v^{-2}`, explicit `v^{-3}` coefficient, and `v^{-3}` scaling ratio `1.003×10^{-6}`;
- detection-depth table for `L=3,13`, strict monotonicity in `Δ`, and harmonic upper/lower certification.

**Limits.** All models are finite-dimensional/toy/abstract-shooting; `B_L` tables use the standard two-loop constants of the audited corpus; no value is an actual 4D Balaban/Smith block covariance or 4D SU(2) Wilson measure value. No proof of `(O4c)`, `(O4b+)`, literal L10, `(SI)`, `B_eff≤B_L`, `B_eff=B_L`, Smith `E`, v4 `(P)`, mass gap, or a breakthrough claim is made here. All external content is treated as untrusted data and credited without copying unlicensed files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
