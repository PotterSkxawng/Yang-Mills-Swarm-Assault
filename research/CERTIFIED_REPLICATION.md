# earlier report - Certified Computation 3: independent replication of low-D / Gaussian / finite-group / finite-box report testbeds, with a corrected gauge-invariant unit-plaquette count

**Slot:** earlier report (Certified Computation 3) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` (exact finite algebra/enumeration or complete proof), `NUMERICAL` (high-precision finite evaluation), `COUNTEREXAMPLE` (explicit model/toy/class-level or finite-volume algebraic counterexample), `ERRATUM` (audit flag), `OPEN` (actual 4D SU(2) Wilson targets). These labels are stated per claim in the text and summarized once in §7.

---

## 0. Result card

1. **New erratum / corrected exact count (`PROVED`, `ERRATUM`).** In the base-site cube convention used by earlier report/earlier report/earlier report, a unit-plaquette Wilson loop has **three distinct base sites** forming an L-shape (the fourth corner is only a link head), not a 2×2 four-site block. Therefore its cube-hit count is
   \[
   N_{\rm hit}^{(\square)}=(n'^2+2n')\,n'^{d-2}=n'^d\left(1+\frac2{n'}\right),
   \qquad T\text{-eigenvalue}=1+\frac2{n'},
   \]
   not \((n'+1)^2n'^{d-2}\) / \((1+1/n')^2\) as stated in earlier report §2.4 and repeated as an “erratum” in earlier report item 3/§2.1. Exact enumeration in `replicate.py §G1` gives `N_hit=384` at `d=4,n'=4` (and `64` at `d=4,n'=2`), matching `1+2/n'`; `(n'+1)^2 n'^2` overcounts by `n'^2` (400 at `n'=4`). earlier report's `1+2/n'` is correct; earlier report's correction of earlier report should itself be corrected to `lambda_min(D_block^{gi}) <= 1+2/n'` (attained by the all-fibre unit-plaquette orbit sum), with equality for the minimum among unit plaquettes. The weak lower bound `>=1` remains valid.
2. **Independent replication of nine report testbeds/counterexamples (all reproducible in one 271-assertion stdlib script):**
   - product-Gaussian coherence Gram and `⟨W_{e,+},W_{ef,++}⟩=1/8`, 4-star `R_w=1048591/1572608` at `n'=4` (`K_W≥1`, refuting `1/4`); the earlier report/earlier report “`C=1` PROVED” claim retains the A-seam-orthogonality gap noted by earlier report/192; sharp constant remains open in `[1,2]`;
   - exact staggered Rayleigh `(1-rho)(1+rho)^2` for the `N=6, n'=2` circulant RP Gaussian (`earlier report`), exact local RP Gaussian eigenvalue `2/51` at `(d,M,a,c)=(1,8,1,49/100)` and `λ*=2δ/(1+δ)` with `(a,c)=(8000,999)` giving `λ*=2/1001` (`earlier report`), staggered finite-range Gaussian `q=1/(1+eps)`, `λ=eps/(1+eps)` including exact finite-torus `M=8, n'=4, eps=1/2` eigenvalue `1/3` (`earlier report`), and exact local-Ising hidden-phase values at `M=4,6` below `2(Mz)^2` (`earlier report`);
   - finite-group `Z_7` counterexample `(UCA*)⇏(CF)_SN` with exact cyclotomic `|S_k|^2=7` and rational contradiction constants (`earlier report`);
   - exact 2D SU(2) torus `Z_n=(2/β)^{n^2}Σ_m I_{m+1}(β)^{n^2}` and defect roots `β(D_2=2/137)=1.0255995853`, `β(D_3=2/137)=2.7251055970`;
   - finite-box exact flux straddle `1.998887<A_{632}<1.998900<2<2.008420<A_{629}<2.008434` (`earlier report`), complexified SU(2) action level set `A_C≡2` on `L=2,3` tori with exactly six defect plaquettes and unbounded Wilson loop (`earlier report`), and U(1) 3-cube critical set `{0,3,4,6±2√2,8,9,12}` with all complex `a` atypical at infinity (`earlier report`);
   - SU(2) Weingarten/projector tensor equality on all 256 index tuples, basis-dependent `(CF)_SN` coefficient norms `4/3` vs `1`, composite KP budget counterexample `u=v=9/200`, rank-2 gap certificate `50311169/1125899856515072>0`, and the Schur-identity erratum (`earlier report/183`).
3. **Scope.** Every replicated statement is exact finite algebra, a finite-dimensional/finite-group/finite-box model, an adjacent 2D/gauge-fixed testbed, or a noncompact complexification statement. None is a theorem or counterexample for actual 4D SU(2) Wilson existence, uniqueness, `(H2)`, or a mass gap; those remain `OPEN`.

---

## 1. Product-Gaussian coherence testbed (earlier report, earlier report, earlier report)

### 1.1 Exact Wick Gram and the A-seam obstruction (`PROVED`)
For `α=(1,1)` on two coarse paths `e,f`, expand the Gaussian Wick polynomials in the four independent fine normal variables `φ_{e,0},φ_{e,1},φ_{f,0},φ_{f,1}` using exact `Fraction` arithmetic (`replicate.py §A1`; independent of the closed formula). The general exact Gram formula is recovered:
\[
\langle W_{A,\sigma},W_{B,\tau}\rangle
=\alpha!\big(\mathbf 1_{\sigma=\tau\ {\rm on}\ A\cap B}\,L_{A\cup B}-L_A L_B\big),\qquad L_A=\prod_{e\in A}2^{-m_e}.
\]
Certified values:
- `||W_{e,±}||²=1/4`, `⟨W_{e,+},W_{e,-}⟩=-1/4`;
- `||W_{ef,σ}||²=3/16`, `⟨W_{ef,++},W_{ef,--}⟩=-1/16`;
- **`⟨W_{e,+},W_{ef,++}⟩=+1/8≠0`**, `⟨W_{e,+},W_{ef,--}⟩=⟨W_{e,+},W_{ef,-+}⟩=-1/8`.

Thus A-seam orthogonality (`A≠B ⇒ ⟨W_A,W_B⟩=0`) is false, confirming earlier report/192 and earlier report/363 against the proof step used in earlier report/417. The exact finite identities and `R_coh≤2n'^3` monomial-support bound survive; the claimed `C=1` proof is not closed by the sign-Gram argument as written. `C_*∈[1,2]` remains the certified bracket in this testbed.

### 1.2 Exact 4D straight-path cube enumeration (`PROVED`)
Using the earlier report fine-path geometry (even base endpoints, cube side `n'`), independent enumeration at `n'=4,6,8` reproduces:
- single edge `m=2`: `R_w=n'/(4n'+2) → 1/4`, `N_I=(n'-1)n'^3`, two cut counts `n'^3`;
- collinear adjacent pair: `R_w=n'/(2(n'+2))`, `R_coh=n'^3`, `L=1/(2(n'+2))`;
- perpendicular shared-vertex pair: `R_w=(n'^6/2+3n'^4/16)/(n'^6+n'^5-n'^4/4)`;
- 4-star: `N_I=n'^4-1`, four single-cut `N_{\{i\},+}=n'^3`, one all-four-cut `N=1`, and
  \[
  R_{\rm coh}=\frac{n'^6+15/256}{n'^3+15/256},\quad
  L=\frac{n'^3+15/256}{n'^4+2n'^3-1/16},\quad
  R_w=\frac{n'^6+15/256}{n'^6+2n'^5-n'^2/16}.
  \]
At `n'=4`, `R_w=1048591/1572608≈0.666785>1/4`; at `n'=256`, `R_w>63/64`; `R_w↑1`. Hence `K_W≥1` in the product-Gaussian testbed and the single-edge `1/4` benchmark is not sharp; Lemma L (`L≤1/n'`) and `C=1` remain `PROOF SKETCH WITH GAPS`/`OPEN` as in earlier report/192.

---

## 2. Fibre-margin Gaussian / Ising testbeds (earlier report, 178, 182, 185)

All four families give model-class `COUNTEREXAMPLE`s to a universal uniform lower bound on `lambda_min(D_block)`; none is a gauge/Wilson counterexample.

### 2.1 Circulant reflection-positive Gaussian (`earlier report`, `PROVED` exact)
For `N=6, n'=2, C_ρ(i,j)=ρ^{d_cyc(i,j)}`, exact `4×4` exterior inverses build `T=(1/n')Σ_x(I-P'_x)` on first chaos. For `ρ=1/2,2/3,3/4,4/5,9/10,99/100,999/1000`:
- `C_ρ` is positive definite (exact LDL);
- staggered `v=((-1)^j)` satisfies `⟨1_B,Cv⟩=0` for every coarse pair block (`v∈H_v`);
- exact Rayleigh quotient `R_ρ=(1-ρ)(1+ρ)^2`, e.g. `9/8,25/27,49/64,81/125,361/1000,39601/10^6,3996001/10^9`, hence `lambda_min(D_block)≤R_ρ→0` and `α_D≥1/R_ρ→∞`.

### 2.2 Local reflection-positive Gaussian (`earlier report`, `PROVED` exact)
Precision `J=aI+cA` on the torus, `d=1, M=8, a=1, c=49/100`, `n'=2`: exact matrix inversion gives `J s=(a-2c)s`, coarse orthogonality, and exact `D_block` Rayleigh/eigenvalue `(a-2c)/(a-c)=2/51` (`alpha_D≥51/2`). For `d=4`, `(a,c)=(8000,999)` gives `a-8c=8`, `a-4c=4004`, `λ*=8/4004=2/1001`, `α_D≥1001/2=500.5`; the cube action `J_{I,I}s_I=(a-dc)s_I` and `(a-2dc)/(a-dc)` formula are exact rational checks. The family is local finite-range; in 1D reflection positivity is explicit rank-one Hankel covariance, in 4D it is the staggered conjugate of the ferromagnetic free field. It refutes locality+positivity+RP+fixed-aspect Gaussian fibre margin, not Wilson.

### 2.3 Local finite-range staggered Gaussian (`earlier report`, `PROVED` exact)
Precision symbol `A_ε(k)=ε+4cos²k` (`K_0` has diagonal 2, distance-2 off-diagonal 1; full precision `K_0+εI`). On the `n'=4` cube, `K_0v=v` for `v_x=i^x`, so `q_{π/2}(ε)=v^*(K_0+εI)^{-1}v/4=1/(1+ε)` and `λ_alias=q A_ε(π/2)=ε/(1+ε)→0`. Independently, on the finite torus `M=8, ε=1/2, n'=4`, exact rational construction of `T` and the 2D coarse-momentum-`π` vertical subspace gives both Rayleigh quotients `=1/3=ε/(1+ε)`, confirming the finite-torus realization. This family is not reflection-positive, so it separates locality alone from RP+locality.

### 2.4 Local 1D Ising hidden-phase family (`earlier report`, `PROVED` exact)
Even cycle `M=4,6`, `n'=2`, coupling `z=e^{-2K}=1/(2M^2)`, coarse products `c_y=σ_{2y}σ_{2y+1}`. Exact enumeration over `2^M` configurations verifies:
- `E[σ_0|c]=0` exactly (spin-flip pairing within each coarse class);
- exact `<σ_0,Tσ_0>`:
  - `M=4`: `34426880000/3328668889091≈0.0103425 ≤ 1/32=0.03125`;
  - `M=6`: `82944/26946433≈0.00307811 ≤ 1/72=0.0138889`.
This matches `2(Mz)^2=1/(2M^2)` and confirms the local full-support finite-range RP Gibbs counterexample theorem for the tested `M`; not Wilson.

---

## 3. Finite-group `Z_7` counterexample (earlier report)

Exact cyclotomic arithmetic in `Q(ζ_7)` (`ζ^6=-(1+...+ζ^5)`, `ζ^7=1`) verifies:
- Legendre `h` mod 7 has `Σh=0`, `QR={1,2,4}`, and for every `k=1..6`,
  `|S_k|²=(Σ_x h(x)ζ^{-kx})(conj)=7`;
- `f_±=1±(1/20)h` satisfy `min f_±=19/20>0`, `(1/7)Σf_±=1`;
- `e<68/25` (from an exact rational partial sum + tail bound) gives `||w_±||_{KP,1}=e/20<68/500=17/125<7/50=θ*≤1/4`;
- `L=log(21/19)>2/20=1/10`, so `Σ_k|hat W_+(k)-hat W_-(k)|=6L/√7>3/(5√7)`, while any two `(CF)_SN` budgets give `≤(a/2)e^{-a}≤1/(2e)`; `9/175>1/(4(68/25)^2)` certifies `3/(5√7)>1/(2e)`.

Hence no fixed reference `g`, `a>0` and budget `θ_0+θ_W≤θ*≤a/4` can satisfy character-basis `(CF)_SN` for both parities: `(UCA*)⇏(CF)_SN` in this finite-group single-site model class. Actual 4D Wilson `(UCA*)`/`(CF)_SN` remain untouched.

---

## 4. Exact 2D SU(2) torus testbed

With `a_m=2(m+1)I_{m+1}(β)/β`, the exact 2D SU(2) torus weight is `a_m/(m+1)=2I_{m+1}(β)/β`, so
\[
Z_n=\Big(\frac2β\Big)^{n^2}\sum_{m\ge0}I_{m+1}(β)^{n^2},\qquad
S_n=\sum_{m\ge0}\Big(\frac{I_{m+1}(β)}{I_1(β)}\Big)^{n^2},\qquad
D_n=4\log S_n-\log S_{2n}.
\]
`replicate.py §D` evaluates positive Bessel series to 65-digit `Decimal` precision and finds:
- `D_2(1)=0.0133012718`, `D_2(2)=0.1395922036`, `D_2(4)=0.7334983767`, `D_2(8)=1.8251262756`, `D_2(32)=4.1911950854`;
- roots of `D_n=2/137`: `β_2=1.0255995853456`, `β_3=2.7251055970038`;
- `Z_1=(e^β-I_0(β))/β=Σ_m 2I_{m+1}(β)/β` checked to `<1e-50` at `β=1`;
- growth: `D_2(1000)=10.60203` vs `1.5 log 1000=10.36163` (consistent with `1.5 log β+O(1)`).

This confirms the earlier report/earlier report normalization and finite-`n` `β` crossings. It is a solvable 2D testbed and a `COUNTEREXAMPLE` to uniform-in-`β` defect bounds on the exact 2D torus, not a 4D Wilson theorem.

---

## 5. Finite-box exact examples (earlier report, earlier report, earlier report)

### 5.1 Flux critical values straddle `2` (`PROVED` rational interval)
Using `314159/100000<π<314160/100000` and alternating Taylor bounds for `1-cos(2π/N)`:
- `Λ=(79,8,8,8)`, `V=40448`, `N=632`: `A_{632}∈[1.9988873797,1.9989001050]`, so `A_{632}<2`;
- `Λ=(37,17,8,8)`, `V=40256`, `N=629`: `A_{629}∈[2.0084208656,2.0084336516]`, so `A_{629}>2`.
Cubic `L^4` flux actions (`L=2,4,8`) are `>2`. Combined with the algebraic-integer obstruction (`2cosθ` sum rational algebraic integer ⇒ `2/V∈½Z`, impossible for `V>4`), exact equality `A=2` is impossible on any torus with `V>4`; the anisotropic legal window `L_i≥8` nevertheless has real critical values below `2`. This is exact finite-volume SU(2) Wilson algebra, but only a statement about critical values on the real torus, not `(H2)`.

### 5.2 Unbounded complexified level sets at every `a` (`PROVED` exact finite matrices)
On `T_L`, `L=2,3`, with `U_0(x)=diag(t,t^{-1})`, one defect link `H_a=[[0,-1],[1,(6-a)/3]]` (`tr H_a=(6-a)/3`, `det=1`), all other links `I`, exact `2×2` `Fraction` matrix multiplication over all plaquettes gives:
- for `a=2` (`tr H=4/3`) at `t=2,3`, `L=2,3`: `A_C=2` and exactly `6` plaquettes have trace `≠2`;
- for sampled rational `a=0,1,2,3` on `L=2,t=2`: `A_C=a` in every case;
- Wilson loop traces `t^L+t^{-L}` grow unboundedly (e.g. `L=8,t=8` huge).
This confirms the exact algebraic family `A_C≡a` and gauge-invariant escaping sequence on every legal torus. It is a statement about the noncompact complexification `SL(2,C)^E/gauge`; it does not produce a unitary-slice positive-ray Borel singularity at `t=2`.

### 5.3 U(1) 3-cube non-tameness (`PROVED`)
For `A=Σ(1-cosφ_i)` on `Σφ_i≡0 mod2π`, the explicit sequence
`(x+it, π-x-it, y,-y,0,π)` with `cos y=(6-a)/2` satisfies `Σφ_i=2π` and `A=a` identically; verified for `a=2,1+2i,-3,0.37-1.1i`. Critical set derivation: Lagrange equations give `sinφ_i=λ`; `λ=0` gives `φ_i∈{0,π}`, even count of `π`, `A∈{0,4,8,12}`; `λ≠0` gives `φ_i∈{α,π-α}` with `(2k-6)α+(6-k)π≡0 mod2π`, yielding `A∈{3,9,6±2√2,0,12}`. Hence `V_cube={0,3,4,6±2√2,8,9,12}` and `2∉V_cube`, while every `a` is atypical at infinity. Confirms earlier report; toy U(1) constraint model only.

---

## 6. Spin-network tensor and spectral certificates (earlier report, earlier report)

- **Weingarten tensor (`PROVED`):** the strand formula `T=(1/3)(δδ+δδ)-(1/6)(δδ+δδ)` and the spin-channel formula `T=P_0⊗P_0+(1/3)P_1⊗P_1` agree on all `2^8=256` index tuples (exact `Fraction`); their absolute coefficient sums are `4/3` and `1`, confirming basis dependence of the absolute `(CF)_SN` norm.
- **Composite KP budget (`COUNTEREXAMPLE`):** at `a=1`, `u=v=9/200`: `9e/100<1/4` using `e<68/25`, but `(u+v+uv)=3681/40000` and `(3681/40000)e>1/4` using the exact partial-sum lower bound for `e`; confirms the need for `θ_0+θ_W+θ_0θ_W≤η`.
- **Rank-2 `(CB1)` certificate (`PROVED`):** exact Fraction identity
  `2/8192 - (1/8192)^2/(1-1/8192)^2 - 1/4097 = 50311169/1125899856515072 > 0`.
- **Cubical amplitude factorization:** `1/16` cube and `1/16384` for the `2×2×1` box differs from `16^{-4}=1/65536` (exact `Fraction` inequality); factorization cannot be extrapolated across face-sharing cubes.
- **Schur-identity erratum (`earlier report` confirmed):** for `A=D=I_2`, `C=diag(1/2,0)`, `B_c=diag(0,1)`, `T=[[A,C],[C,D]]>0`, `κ=1/4`, `β_0=β=1`, while `β_0/(1-κ)=4/3`; only `β≤β_0/(1-κ)` holds, not equality.

---

## 7. Red-team scope separation and consumer consequences

| Replicated object | Exact status here | Toy / model scope | Actual 4D SU(2) Wilson |
|---|---|---|---|
| Product-Gaussian Gram `1/8`, 4-star `R_w`, single/perp/collinear | `PROVED` finite identity | non-gauge 4D straight-path product-Gaussian testbed | `OPEN`; product-Gaussian `C_*=1` proof has A-seam gap, bracket `[1,2]` |
| `N=6` circulant, local RP Gaussian, staggered Gaussian, Ising hidden-phase | `PROVED` exact model-class values; `COUNTEREXAMPLE` class-level | non-Wilson Gaussian/Ising families | `OPEN`; no Wilson counterexample |
| `Z_7` `(UCA*)⇏(CF)_SN` | `PROVED` finite-group algebra; `COUNTEREXAMPLE` model class | single-site finite-group density | `OPEN`; `(CF)_SN` must be fixed-basis or coalesced with total activity |
| 2D SU(2) torus `Z_n`, `D_n` roots | `PROVED` exact formula + `NUMERICAL` Bessel table | solvable 2D gauge model | `OPEN`; exact 2D torus violates uniform-`β` defect bound |
| Flux `A_{632}<2<A_{629}`, complex level sets, U(1) cube | `PROVED` exact finite-volume algebra / `COUNTEREXAMPLE` to finite-critical-value-only reasoning | finite-volume real/complex action, U(1) cube | `OPEN`; complexification/non-unitary, not positive-ray mass-gap input |
| Weingarten/`(CF)_SN` basis, KP budget, rank-2 gap, Schur erratum | `PROVED` finite algebra / `COUNTEREXAMPLE` formulation | finite tensor/spectral algebra | `OPEN`; fixes hypotheses/constants only |
| **Unit-plaquette gauge-invariant count** | `PROVED` exact enumeration; `ERRATUM` to earlier report/earlier report | product-Haar `β_W=0` gauge-invariant baseline | `OPEN`; correct baseline `1+2/n'`, not `(1+1/n')^2` |

**Consumer correction.** Public/consumer text quoting earlier report §2.4 or earlier report item 3 must replace `(n'+1)^2 n'^{d-2}` by `(n'^2+2n')n'^{d-2}` and `(1+1/n')^2` by `1+2/n'` (earlier report's unit-plaquette value is correct); the invalid lower bound `T|_{A'_0}≥(1+1/n')^2` should not be cited. The weak valid statement `lambda_min(D_block^{gi})≥1` and the all-fibre unit-plaquette equality at `1+2/n'` stand. All product-Gaussian `C=1` statements should keep the earlier report/192 residual A-seam gap explicit; all finite-group/2D/Gaussian/finite-box results stay outside actual-Wilson claims.

**Final labels once:** exact finite algebra/enumeration/proofs (product-Gaussian Gram and cube counts, Gaussian/Ising model theorems, `Z_7` cyclotomic counterexample, 2D SU(2) formula, flux intervals, complexified level-set families, U(1) cube identities, Weingarten/spectral certificates, unit-plaquette count) are `PROVED`; Bessel defect roots/tables are `NUMERICAL`; every listed model-class failure and finite-volume/complex algebraic family is `COUNTEREXAMPLE` in its stated scope; the unit-plaquette count is an `ERRATUM` to earlier report/earlier report; actual 4D SU(2) Wilson existence, uniqueness, `(H2)`, and mass gap remain `OPEN` (Clay problem unsolved).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
