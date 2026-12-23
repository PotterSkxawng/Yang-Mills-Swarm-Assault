# report - Coarse-action spectral limits, fractional-moment UV-tail propagation, and the shortest principal-box `(CTL)_s` chain

**Slot:** report (Campaign C03, Proof/Breach 4 - synthesis proof thread) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; inherited/prior/external statements are `QUOTE`/`CLAIMED`. Every `PROVED` item is abstract trace-class/spectral analysis or exact finite-model arithmetic; **none is an actual 4D SU(2) Wilson principal-box theorem.**

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** No proof or counterexample is given for principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, or a mass gap. The new results close a genuine proof gap in the standard sufficient route to `(CTL)_s` and quantify the UV-tail input; they do not supply the missing Wilson dynamics.

2. **New Theorem A (fractional-moment continuity / UV-tail propagation; `PROVED`).** Let `A,B` be positive compact self-adjoint contractions with eigenvalues in `[0,1]` and `ε=Tr|A-B|`. For `p≥1`, `|Tr A^p-Tr B^p|≤p ε`. For `0<q<p<1` and every `h∈(0,1)`,
   \[
   |\operatorname{Tr}A^p-\operatorname{Tr}B^p|
   \le (p+2^p)h^{p-1}\varepsilon+2^{p-q}h^{p-q}\bigl(\operatorname{Tr}A^q+\operatorname{Tr}B^q\bigr).
   \tag{A.1}
   \]
   Optimizing `h` gives explicit relative-error control `O(C_q^{(1-p)/(1-q)}ε^{(p-q)/(1-q)})`. Thus a uniform low-moment bound at some `q<p` propagates trace-norm approximation of transfer operators to all higher fractional trace moments.

3. **New Theorem B (rigorous coarse-action limit theorem; `PROVED-CONDITIONAL` on `(ALIM*)+(M_q)`).** On a fixed compatible principal box, if the exact coarse normalized transfer operators `R_K` converge in trace norm to `R_∞` and satisfy uniform Schatten/moment bounds `sup_K Tr R_K^q<∞` for every `q>0`, then for every sector `e` and every `t>0`,
   \[
   L_{e,N_0}^{(s_0)}(t;A_K)=\operatorname{Tr}_{e,\mathrm{exc}}R_K^{tN_0}
   \longrightarrow \operatorname{Tr}_{e,\mathrm{exc}}R_\infty^{tN_0}
   =\operatorname{Tr}_{e,\mathrm{exc}}e^{-tH_\infty},\qquad
   H_\infty=-N_0\log R_\infty .
   \tag{B.1}
   \]
   Hence `(CTL)_{s_0}` holds along `N_K=L^K N_0`. Moreover `(P)` holds iff every sector of `R_∞` has **infinite rank**; finite rank `k_e` leaves exactly `k_e` atoms and escapes the tail. This closes the `PROOF SKETCH WITH GAPS` trace-norm/fractional-moment step of report Prop. 2.1, corrects the missing `N_0` factor in its displayed `H_∞`, and weakens its injectivity condition to infinite rank.

4. **Sharpness of Theorem A/B (`COUNTEREXAMPLE`).** Trace-norm convergence alone does not imply `(CTL)` for `0<tN_0<1`: the positive normalized diagonal family
   \[
   R_K=\operatorname{diag}\bigl(1,K^{-2},\ldots,K^{-2},0,\ldots\bigr)
   \quad(M_K=\lfloor K^{3/2}\rfloor\text{ copies of }K^{-2})
   \]
   satisfies `Tr_exc R_K=M_K K^{-2}≤K^{-1/2}→0` (so `R_K→diag(1,0,…)` in trace norm), yet `Tr_exc R_K^{1/2}=M_K K^{-1}≥K^{1/2}-K^{-1}→∞`. The uniform small-`q` moment hypothesis `(M_q)` is therefore essential, not a technical convenience. At `K=10^4` the trace-norm error is `10^{-2}` while the half-moment is `100` (`checks.log` §B).

5. **Synthesis corrections integrated into the shortest chain.** The all-`L≥2` aligned straight-path sectorwise block-spin equivariance (`QUOTE`/audit report/036/039; composite-centre `Z_4,Z_6` and non-straight gauge-covariant counterexample report) is valid on **exact rescaled tori**. For principal floor boxes `T_N=floor(Ns)`, the exact step `T_{LM}=L T_M` holds iff `{Ms}<1/L`; along `N_K=L^K N_0` for all `K` iff `N_0 s∈Z` (`PROVED`; report R5, report Prop. 4.1). Hence the full-floor equivalence `(CTL)_s⇔(RG-LIM)_s` for irrational `s` needs a separate box-smoothing/comparison input; compatible rational boxes are exact. The `(CTL)⇔(U)+(V)` classification, `(P)` infinite-atom criterion, finite-sampling barriers, and `(FV-LIM)_tr` vs `(FV-LIM)_inf` separation (report, report) are consistent with Theorems A-B and are used below.

6. **Certified computation (`checks.log`; 124 PASS / 0 FAIL).** Exact rational/float checks cover: (i) Theorems A/B inequality instances and the trace-norm counterexample; (ii) all-`L` anisotropic `Z_2`/`Z_3` twisted block-spin identities including even `L`; (iii) floor-compatibility failures; (iv) exact 2D SU(2) principal tuning `N^2[-log(I_2(β_N)/I_1(β_N))]=1` at `N=4,8,16,32` (`β_N=24.4942098,96.4986634,384.4996724,1536.4999185`), exact `E_{1/2}=2`, convergence of `E_j` to `(8/3)j(j+1)` and of sector traces, uniform coarse-box moments `Tr R_K^q` at `q=0.25,0.5,1`, and the inequality of Theorem A on the coarse diagonal spectra; (v) threshold `s*=2.1225989508` with `X_cont(s*)=1/8192` to displayed precision.

---

## 1. Inherited principal-box setting and the exact chain

Fix `s>0`, `N≥1`, `T_N:=floor(Ns)`, `s_N:=T_N/N→s`, and the normalized positive trace-class Wilson transfer operator `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T_{(2T_N)^3}(β_N)‖` on gauge-invariant spatial functions, `H_{N,s}=-N log R_{N,s}≥0`, centre decomposition `e∈Z_2^3`, ordered excited levels `E_{e,j}^{(N,s)}` (`j_e=1` neutral vacuum removed, `j_e=0` for `e≠0`), and sector traces
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\qquad(t>0),\qquad
X_N(s)=\log\!\bigl(1+\sum_e L_{e,N}^{(s)}(s_N)\bigr).
\tag{1.1}
\]
These are exact finite-`N` identities (`QUOTE` report §1).

**Definitions (`QUOTE`).**
- `(CTL)_s`: for every `e∈Z_2^3` and every `t>0`, `L_{e,N}^{(s)}(t)→L_{e,\infty}^{(s)}(t)∈[0,∞)`.
- `(P)(s)`: ordered levels converge finitely for every `e,j` with no escaping tail (equivalently, under `(CTL)_s`, every sector limit has infinitely many atoms).
- `(FV-LIM)_tr` and `(FV-LIM)_inf`: per report R4, `(FV-LIM)_tr=(CTL)` in trace form; `(FV-LIM)_inf=(CTL)∧(P)` (infinite discrete limit spectrum in every sector).
- `(RG-LIM)_s`: convergence of fixed-coarse-spacing coarse traces along a block-compatible sequence.

**Inherited exact results (audited; `QUOTE`/`PROVED`).**
1. report Thm. 2.1/2.2: under `(CTL)_s`, limit traces are Laplace transforms of unique locally finite counting measures with integer multiplicities and no finite accumulation; ordered levels converge in `[0,∞]`; `(P)` holds iff every sector has infinitely many finite atoms.
2. report Thm. 3.1 / report Thm. 1: `(CTL)⇔(U)+(V)⇔(U)+(I)`, where `(U)`: `∀t>0 sup_N L_N(t)<∞`, `(V)`: vague convergence of counting measures, `(I)`: convergence at positive integer times. Here `(U)` is uniform bound of exponential moments, not tightness of the counting measures; `(V)` alone fails without `(U)` (report R1).
3. report/036/039 + report: straight-path aligned blocking preserves the spatial centre holonomy and sector label for every integer `L≥2` (indeed any composite centre; even `L` included); sectorwise nonzero spectra and energies match identically on exact rescaled tori. A non-straight gauge-covariant map `h_y↦h_y+W` scales the holonomy `W↦(S+1)W` and changes/merges sectors (report §5.2), so straight-path/aligned intertwining is essential.
4. report R5 / report Prop. 4.1: for `T_N=floor(Ns)`, `T_{LM}=L T_M` iff `{Ms}<1/L`; hence `T_{L^K N_0}=L^K T_{N_0}` for all `K` iff `N_0s∈Z`, i.e. always on a compatible rational subsequence when `s∈Q`, never on a fixed cofinal sequence for irrational `s`. The shifted-time lemma report Lemma 2.3 does not control incompatible spatial boxes. This does not affect Theorems A-B below, which are stated on exact compatible boxes.
5. report R2-R4 / report Thm. 2: single-time `(B°)`/`(B_tun)` bounds and `(P)` do not imply `(CTL)`; UV clouds can hide above the trace at one time and diverge as `t↓0`; endpoint `t=s` is sharp. Finite-sample collisions (report; minimal pairs report Thm. 1) show finite integer-time data cannot replace all-`t` without a uniform rank bound.

---

## 2. New Theorem A - fractional-moment continuity and UV-tail propagation (`PROVED`)

**Setting.** Let `A,B` be positive compact self-adjoint operators with eigenvalues `(a_j),(b_j)⊂[0,1]` counted with multiplicity, `Tr|A-B|<∞`. Write `Tr A^p=∑a_j^p` (`p>0`), `ε:=Tr|A-B|`, `C_q:=Tr A^q+Tr B^q` for `0<q<1`.

**Lemma A.1 (eigenvalue matching; standard).** `∑_j|a_j-b_j|≤||A-B||_1=ε` (Wielandt-Hoffman/Lidskii inequality extended to trace-class self-adjoint operators).

**Theorem A.2 (`PROVED`).**
1. If `p≥1`, then `|Tr A^p-Tr B^p|≤p ε`.
2. If `0<q<p<1`, then for every `h∈(0,1)`,
   \[
   |\operatorname{Tr}A^p-\operatorname{Tr}B^p|
   \le (p+2^p)h^{p-1}\varepsilon+2^{p-q}h^{p-q}C_q.
   \tag{A.1}
   \]
   In particular, if `ε≤C_q` and `h:=(ε/C_q)^{1/(1-q)}≤1`, then
   \[
   |\operatorname{Tr}A^p-\operatorname{Tr}B^p|
   \le \bigl(p+2^p+2^{p-q}\bigr)\,C_q^{(1-p)/(1-q)}\,\varepsilon^{(p-q)/(1-q)}.
   \tag{A.2}
   \]

*Proof.* (1) `x↦x^p` is `p`-Lipschitz on `[0,1]`, so `|a^p-b^p|≤p|a-b|`; sum and use Lemma A.1.
(2) Fix `h∈(0,1)`. Split indices into:
- **both `a_j,b_j≥h`:** mean value theorem (`x↦x^p` has derivative `≤p h^{p-1}` on `[h,1]`) gives `|a_j^p-b_j^p|≤p h^{p-1}|a_j-b_j|`.
- **at least one `<h` and `max(a_j,b_j)<2h`:** then `a_j^p+b_j^p≤(2h)^{p-q}(a_j^q+b_j^q)` since `x^{p-q}≤(2h)^{p-q}` for `x<2h`.
- **at least one `<h` and the other `≥2h`:** say `a_j<h≤b_j/2`; then `|a_j-b_j|=b_j-a_j≥b_j/2`, hence `|a_j^p-b_j^p|≤b_j^p≤(2|a_j-b_j|)^p`. Also `|a_j-b_j|≥b_j-h≥h`, so `|a_j-b_j|^p=|a_j-b_j|\cdot|a_j-b_j|^{p-1}≤h^{p-1}|a_j-b_j|` (as `p-1<0`). Contribution `≤2^p h^{p-1}|a_j-b_j|`.
Summing gives `(p+2^p)h^{p-1}ε+2^{p-q}h^{p-q}C_q`. Optimizing `h` gives (A.2). ∎

**Corollary A.3 (UV-tail propagation).** Suppose `R_K→R` in trace norm on a fixed operator space and `sup_K Tr R_K^q≤C_q<∞` for a fixed `0<q<1`. Then for every `p>q`, `Tr R_K^p→Tr R^p`; if `p<1`, with explicit rate `(A.2)` in `ε_K=||R_K-R||_1`; if `p≥1`, with rate `pε_K`. In particular if `ε_K→0` and `sup_K Tr R_K^q<∞` for all `q∈(0,1)`, then `Tr R_K^p→Tr R^p` for every `p>0` (all fractional moments). For finite commuting centre projections `Π_e`, apply the same bound to `A_e=Π_eAΠ_e`, `B_e=Π_eBΠ_e`; since `∑_e||A_e-B_e||_1≤||A-B||_1`, sectorwise bounds sum.

**Sharpness (counterexample; `COUNTEREXAMPLE`).** The `R_K` in §0(4) are positive normalized trace-class contractions on `ℓ²`, with `R_K→diag(1,0,…)` in trace norm but `Tr_exc R_K^{1/2}→∞`; no uniform `q`-moment bound for `q≤1/2` holds. Thus trace-norm convergence alone cannot give fractional traces below exponent `1`; the hypothesis `(M_q)` in Theorem B is indispensable. (Standard rank-one smoothing `(1-δ_K)R_K+δ_K|v⟩⟨v|` with `δ_K≪K^{-1/2}` makes the finite matrices strictly positive/positivity improving while preserving both limits; see `checks.log` B for the diagonal model.)

---

## 3. New Theorem B - rigorous coarse-action limit theorem (`PROVED-CONDITIONAL`)

**Setting.** Fix a compatible principal box: `s_0=T_0/N_0>0` with `T_0,N_0∈N`, and a cofinal block sequence `N_K=L^K N_0` (`L≥2` integer) with exact torus sides `T_{N_K}=L^K T_0` (so no floor mismatch on this sequence). Let `A_K^{(N_0)}:=B_L^K A_{W,β_{N_K}}` be the exact straight-path coarse actions on the fixed coarse torus of spacing `1/N_0`, and `R_K` their normalized positive transfer operators on the fixed coarse spatial torus, with centre projections `Π_e` (`e∈Z_2^3`). Assume:

- **`(ALIM*)` trace-norm action limit:** for every `e∈Z_2^3`, `R_{K,e}:=Π_e R_K Π_e→R_{\infty,e}` in trace norm as `K→∞`, where `R_{\infty,e}` are positive trace-class operators, `λ_1(R_∞)=1` in `e=0`, and `R_{K}` commute with `Π_e` for all `K`.
- **`(M_q)` uniform fractional moments:** for every `q>0` (equivalently every `q∈(0,1)`, since `q≥1` follows from `q=1` and `λ≤1`), `sup_{K,e} Tr R_{K,e}^q<∞`.

**Theorem B.1 (`PROVED-CONDITIONAL` on `(ALIM*)+(M_q)`).** For every `e∈Z_2^3` and every `t>0`,
\[
L_{e,N_0}^{(s_0)}(t;A_K)=\operatorname{Tr}_{e,\mathrm{exc}}\!\bigl(R_K^{tN_0}\bigr)
\longrightarrow L_{e,\infty}(t):=\operatorname{Tr}_{e,\mathrm{exc}}\!\bigl(R_{\infty}^{tN_0}\bigr)
=\operatorname{Tr}_{e,\mathrm{exc}}\!\bigl(e^{-tH_\infty}\bigr),
\tag{B.1}
\]
where `H_\infty:=-N_0\log R_\infty` and `Tr_{e,exc}` removes the neutral vacuum eigenvalue `1` in `e=0` (`δ_{e,0}`). Hence `(CTL)_{s_0}` holds along `{N_K}`. Explicitly, for `p=tN_0≥1` the error is `≤p ε_{K,e}`; for `0<p<1`, choose any `0<q<p` and apply (A.2) with `A=R_{K,e}`, `B=R_{\infty,e}` (or `(A.1)` with `h`).
**Sector escape/rank criterion:** let `r_{\infty,e,1}≥r_{\infty,e,2}≥…` be the positive eigenvalues of `R_{\infty,e}` (ordered, multiplicity counted, padded with `0`), and `E_{e,j}^{(\infty,s_0)}:=-N_0\log r_{\infty,e,j}∈[0,∞]`. Then `E_{e,j}^{(N_0,s_0)}(A_K)→E_{e,j}^{(\infty,s_0)}` for every `j`. Consequently:
- if `rank(R_{\infty,e})=∞` for every `e`, then every `E_{e,j}^{(\infty,s_0)}<∞` and `(P)(s_0)` holds;
- if `rank(R_{\infty,e})=k_e<∞`, then exactly `k_e` excited atoms survive in sector `e` and `E_{e,j}^{(N_0,s_0)}(A_K)→+∞` for every `j>k_e` (tail escape); `(P)` fails in sector `e` and `(FV-LIM)_inf` fails while `(FV-LIM)_tr=(CTL)` still holds.

*Proof.* By exact all-`L` aligned block-spin equivariance on compatible tori (report/036/039; report), `E_{e,j}^{(N_0,s_0)}(A_K)=E_{e,j}^{(N_K,s_0)}(A_{W,β_{N_K}})`, hence `L_{e,N_0}^{(s_0)}(t;A_K)=∑_{j≥j_e}r_{K,e,j}^{tN_0}`, where `r_{K,e,j}` are the ordered eigenvalues of `R_{K,e}` (`r_{K,0,1}=1` vacuum excluded; `e≠0` no vacuum). Trace-norm convergence plus Lemma A.1 gives `∑_j|r_{K,e,j}-r_{\infty,e,j}|≤ε_{K,e}:=||R_{K,e}-R_{\infty,e}||_1→0`; in particular ordered eigenvalues converge individually. Applying Theorem A.2 to `R_{K,e},R_{\infty,e}` with `p=tN_0>0` gives `Tr_{e,exc}R_{K,e}^p→Tr_{e,exc}R_{\infty,e}^p=L_{e,\infty}(t)`, using `(M_q)` for `p<1`. Note the factor `N_0`: `L_{e,N_0}^{(s_0)}(t)=Tr_{e,exc}R^{tN_0}`, so `H_\infty=-N_0 log R_\infty` (report Prop. 2.1 displayed `H_\infty=-log`; this is a normalisation erratum repaired here). For the rank criterion: since `R_{\infty,e}` is compact positive, if infinitely many positive eigenvalues exist they can be ordered as `r_{\infty,e,j}>0` for all `j` (accumulating only at `0`); if finite rank `k_e`, `r_{\infty,e,j}=0` for `j>k_e`. Continuity gives `E_j^K=-N_0 log r_{K,e,j}→-N_0 log r_{\infty,e,j}∈[0,∞]` (with `r=0` corresponding to `+∞`), including `j>k_e` diverge to `+∞`. The limit Laplace measure therefore has `k_e` atoms, matching the report dichotomy. Injectivity of `R_{\infty,e}` implies infinite rank (sufficient) but finite-dimensional kernel is irrelevant; only infinite rank is equivalent. ∎

**Remarks.**
- **What was missing in report Prop. 2.1.** Its proof sketch said “uniform Schatten-`p` bound (for some `p<t`)” without allowing `p<1`/all small `q`, and used trace-norm convergence + eigenvalue continuity without the uniform small-eigenvalue tail control. Theorem A-B supply both: one needs `sup_K Tr R_K^q<∞` for all `q>0` (or at least for a sequence `q↓0`), not a single `p>1`; and trace-norm convergence alone is insufficient by the §2 counterexample. The modified `H_\infty` factor `N_0` and rank vs injectivity distinction are minor but necessary for exact statements.
- **Where the actual Wilson difficulty sits.** `(ALIM*)` would follow from uniform convergence of exact coarse local action densities plus analytic/Schatten kernel bounds (report `(ALIM)`); `(M_q)` is a uniform fractional-Schatten bound on the coarse transfer operators, equivalent to uniform control of the small-eigenvalue UV tail. Neither is proved for principal-tuned 4D SU(2) Wilson. The theorem is the shortest rigorous sufficient route from fixed-coarse-spacing convergence to the full principal-box trace/spectral limit and `(P)`.
- **Incompatible floor boxes.** The theorem gives `(CTL)_{s_0}` for the exact compatible box `s_0`. If `s` is irrational, `(CTL)_s` on `T_N=floor(Ns)` requires an additional **box-stability/smoothing lemma** (explicitly missing; report R5, report Prop. 4.1). If `s∈Q`, choosing `N_0` a multiple of the denominator of `s` makes the floor boxes exact and gives the full block-sequence equivalence `(CTL)_s⇔(RG-LIM)_s`. No continuity of the limit in `s` is proved here.

---

## 4. Tightness propagation: two-sequence criterion (`PROVED` synthesis)

For completeness, the shortest equivalent form of `(CTL)` used in the chain is:

**Proposition C.1 (`PROVED`; strengthens report Cor. 3.2).** Fix one sector with completely monotone `L_N(t)=∑e^{-tE_{N,j}}<∞` (`t>0`). Then:
1. `(U)` (`∀a>0 sup_N L_N(a)<∞`) is equivalent to `sup_N L_N(t_k)<∞` for some sequence `t_k↓0`.
2. `(CTL)` is equivalent to `(i)` `sup_N L_N(t_k)<∞` for a sequence `t_k↓0` and `(ii)` `L_N(s_m)` converges for a sequence `s_m→s_*>0`.
Both conditions are sharp: (i) without (ii) fails on an alternating `O(1)` atom plus escaping tower; (ii) without (i) fails on a cloud `M_N=e^{aN}` at energy `N` with convergence at times `>a` but divergence at `t<a`.

*Proof.* (1) Log-convexity by Hölder: for `t_k<t<t_{k+1}`, `L_N(t)≤L_N(t_k)^θL_N(t_{k+1})^{1-θ}`; for `t≥t_1`, `L_N(t)≤L_N(t_1)`. Thus countable bounds give `(U)`; conversely `(U)` gives bounds at any `t_k↓0`.
(2) `(i)` gives `(U)` by (1). For any `a>0`, `|L_N(z)|≤L_N(Re z)≤sup_N L_N(a)<∞` on `{Re z≥a}`; each `L_N` is holomorphic on `Re z>0` (dominated convergence of derivatives, using `L_N(a/2)<∞`). Since `s_*∈{Re z>a}` for `a<s_*` and `L_N(s_m)` converges with accumulation at `s_*`, Vitali's theorem gives convergence on `{Re z>a}`; letting `a↓0` gives all real `t>0`. Converse trivial. Sharp examples are the standard positive spectra (cf. report §3.2, report R1-R3, report Thm. 2). ∎

This criterion separates exactly the two missing Wilson inputs: **UV control** (`(U)`/`(M_q)` at arbitrarily small `t`/`q`) and **existence/uniqueness of the spectral limit** (`(V)`/`(I)`/`(ALIM*)`), and shows why single-time `(B_tun)` is strictly weaker.

---

## 5. Certified computations (`checks.py` → `checks.log`; 124 PASS / 0 FAIL)

All code is pure Python 3 stdlib (`math`, `fractions`), deterministic, reads no files. Summary by section:

- **§A constants/floor/exact block-spin.** `c=1/8192`; exact floor-compatibility criterion `floor(Lms)=L floor(ms)⇔{ms}<1/L` on rational examples and failure for `s=√2` by `K≥2`; exact anisotropic `Z_2` twisted transfer identities `r_f^{L_t}=(\tanhβ)^{L_sL_tS_c}` and `Z_3` Fourier ratio `(7/10)^{L_sL_tS_c}` for `(L_s,L_t)=(2,2),(2,3),(3,5),(4,2)` (even/odd included), all exact Fractions/float to `1e-15`.
- **§B Theorem A and counterexample.** Multiple diagonal positive contractions verify `(A.1)` for `(p,q)=(0.25,0.1),(0.5,0.25),(0.75,0.5),(0.9,0.2),(1,0.5),(2,1)` and the Lipschitz bound for `p≥1`. Counterexample table: at `K=10^2` trace-norm error `0.1`, half-moment `10`; `K=10^4` error `0.01`, half-moment `100`; exact inequality `M_K K^{-2}≤K^{-1/2}` and `M_K K^{-1}≥K^{1/2}-K^{-1}` verified.
- **§C exact 2D SU(2) principal tuning.** Scaled Bessel `log(I_n e^{-x})` by positive log-sum-exp series and asymptotic expansion (agree to `<1e-13` at `x=20,24,30`). Tuned `β_N` for `N=4,8,16,32` (`σ=s=1`):
  `N  β_N          N²(-log I2/I1) E_{1/2}   N²/β_N`
  `4  24.4942098   1.0000000000    2.000000  0.653216`
  `8  96.4986634   1.0000000000    2.000000  0.663222`
  `16 384.4996724  1.0000000000    2.000000  0.665800`
  `32 1536.4999185 1.0000000000    2.000000  0.666450`
  `E_j^{(32)}` vs `(8/3)j(j+1)`: `j=1/2: 2.000000000 vs 2`; `j=1: 5.333332391 vs 16/3`; `j=3/2: 9.999995757 vs 10`; `j=2: 15.999988121 vs 16`; `j=5/2: 23.333306935 vs 70/3`; `j=3: 31.999949089 vs 32`.
  Sector traces converge at `t=0.5,1,2` with errors decreasing by factors `~1/60` per doubling (e.g. `parity=0,t=0.5`: `1.51e-4,9.03e-6,5.58e-7,3.48e-8`). Coarse fixed `N_0=4` sequence eigenvalues `r_{K,j}=e^{-E_j^{(N_K)}/4}` has uniform moments: `Tr R_K^{0.25}=4.0157879,4.0057059,4.0050962,4.0050585 → 4.0050560`; `q=0.5: 2.7967797,2.7935295,2.7933346,2.7933226 → 2.7933218`; `q=1: 1.9748111,1.9738806,1.9738251,1.9738217 → 1.9738214`. The `R_∞` spectrum is Gaussian (`E_j=(8/3)j(j+1)`), has infinite rank, so `(P)` holds in this exact 2D SU(2) model (`PROVED` in 2D, not 4D). Theorem A inequality verified on the exact `N=16` vs `N=32` coarse diagonal spectra (`p=0.25,0.5,0.75`). Threshold `s*=2.1225989508` solves `X_cont(s*)=1/8192` (`X=1.220703124999e-4`).
- **Finite-atom branch / 2D `Z_2`.** Tuned `Z_2` `L(t)=e^{-2σts}` gives `L(t)=0.818731,0.980199,0.998002` at `t=0.1,0.01,0.001`, `lim_{t↓0}=1` (`k=1` finite atom, not `(P)` infinite atoms); fixed-β escape has `k=0`. This realizes the finite-atom alternative of Theorem B and report R4.
- **3D systems (quoted/audited, not re-run).** The dimension-general theorems A-C apply to 3D transfer operators. The exact/numeric 2+1D `Z_2` and 3D spatial `Z_2` Kogut-Susskind data of report/`PRINCIPAL_COUNTEREXAMPLES` (`QUOTE`/`NUMERICAL`, not new here) realize the same finite-atom branches: confined `β=0.3` traces collapse to `0` (`k=0`); deconfined 2+1D `Z_2` `β=1.5` has three near-degenerate flux atoms (`X→log4`), and 3D `Z_2` `λ=2` has seven near-degenerate flux atoms (`X→log8`), with neutral excitations escaping; both have `(CTL)`-compatible finite-atom limits and fail `(P)`/`(B_tun)`. No 4D Wilson claim is made.

---

## 6. Consumer bridge to actual 4D Wilson and the shortest rigorous chain

**Shortest chain (with exact labels).**
1. Finite-`N` definitions and centre decomposition: exact (`PROVED`, report).
2. All-`L≥2` aligned straight-path sectorwise block-spin equivariance on exact rescaled tori: `PROVED` (report/036/039; report read-teamed); non-straight counterexample and floor criterion included.
3. Time/UV splitting: `(CTL)⇔(U)+(V)⇔(U)+(I)` (`PROVED`, earlier working reports) and Proposition C.1 two-sequence reduction (`PROVED` here).
4. Coarse-action limit: `(ALIM*)+(M_q) ⇒ (CTL)_{s_0}` and spectrum/`(P)` criterion (`PROVED-CONDITIONAL`, Theorem B here); fractional-moment lemma and sharp trace-norm counterexample (`PROVED`/`COUNTEREXAMPLE`, Theorem A here).
5. Principal floor boxes: exact for compatible rational `s_0`; irrational floor `s` additionally needs **Box-Stability `(BS)_s`** (missing; report R5, report Prop. 4.1).
6. Actual 4D SU(2) Wilson: the missing inputs are `(ALIM*)` (trace-norm convergence of exact coarse transfer operators along the tuned RG trajectory), `(M_q)` (uniform fractional-Schatten/UV-tail bounds for all small `q`), `(BS)_s` for irrational `s`, and infinite rank of `R_∞` in every sector for `(P)`. **None is proved; `(CTL)_s`, `(P)`, `(FV-LIM)_tr/inf`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap remain `OPEN` for actual 4D SU(2) Wilson.**

**Consumer consequences.** (i) Teams proving coarse-action convergence must prove trace-norm convergence **and** uniform small-`q` fractional moments; a single Schatten `p>1` bound or trace-norm convergence alone is insufficient by §2. (ii) Teams proving `(P)` need infinite rank (positive-eigenvalue tail), not merely kernel triviality or a finite-rank positive limit. (iii) For irrational principal boxes, exact RG-limit statements apply only on compatible exact boxes; do not claim full-floor `(CTL)_s⇔(RG-LIM)_s` without `(BS)_s`. (iv) `(B_tun)`/`(FV-LIM)_tr` consumers do not need `(P)`; compact-resolvent/gap consumers need `(FV-LIM)_inf=(CTL)∧(P)`. (v) No circularity: no external or toy result is used as an actual Wilson estimate.

---

## 7. Audit flags / errata integrated (attribution)

- **report R1-R5 / report Thm. 1-5** (red-team): vague convergence needs `(U)`; `(B°)` boundary `t=s`; `(P)` alone ⇏ `(CTL)`; `(FV-LIM)_tr` vs `_inf`; floor compatibility; non-straight sector-label break. All incorporated; no conflict with Theorems A-C.
- **Errata to report Prop. 2.1** (an earlier working report): missing `N_0` in `H_∞=-N_0 log R_∞`, injectivity→infinite rank weakening, and Schatten hypothesis must cover arbitrarily small `q>0` (not single `p>1`); proof completed via Theorem A. The old statement is true in spirit under stronger uniform analytic bounds but its displayed formula/proof sketch need these repairs.
- **Inherited constants verified:** `c=1/8192`, `s*=2.1225989508`, 2D SU(2) `E_j` limits, `β_N` values, `E_{1/2}=2`; 2D `Z_2/Z_3` block identities. No external new literatures used; internal antecedents credited above.
- **Limitations:** Theorems A/B are abstract/conditional; 2D SU(2) and 2D finite-group checks are reduced models; 3D data are quoted lower-dimensional finite-torus testbeds; no 4D principal-tuned actual-SU(2) computation is possible with current inputs. Actual 4D Wilson status: **`OPEN`**.

**Reproducibility.** `cd the working archive && python3 checks.py > checks.log` → **SUMMARY CHECKS=124 FAIL=0; ALL CHECKS PASSED** (no file reads, deterministic). This report is submitted public-only via `the release process/submit_public.py --wave report --slot report`; the permanent integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
