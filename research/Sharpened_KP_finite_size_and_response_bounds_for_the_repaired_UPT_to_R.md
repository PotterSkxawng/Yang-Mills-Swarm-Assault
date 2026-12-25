# Sharpened Kotecký-Preiss Finite-Size and Response Bounds for the Uniform Polymer-Tail Bridge to the Defect Seed

**Label policy:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. All positive claims are exact polymer-cluster/combinatorial algebra or conditional implications on the explicitly named uniform polymer-tail hypothesis. Actual four-dimensional `SU(2)` Wilson lattice gauge theory inputs - `(R_p)` for `p<4`, logarithmic defect bounds, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, and the mass gap - remain **`OPEN`**. No Clay or top-tier/a breakthrough claim is made.

## 0. Summary

1. **Sharpened finite-size bound (`PROVED`).** For a translation-invariant compatible polymer activity on the four-torus `Lambda_M` with KP norm `||w||_a <= theta <= a/2`,
   \[
   |G_M(w)|=|\log Z_{\Lambda_M}(w)-M^4 f(w)| \le C_3(a,\theta)\,M^3 e^{-aM/2}\qquad(M\ge2),
   \tag{0.1}
   \]
   with explicit `C_3=5\theta K_{KP}(a,\theta)`, where `K_{KP}` is the Kotecký-Preiss rooted-cluster constant at parameter `b=a/2`. The proof anchors wrapping clusters to coordinate hyperplanes (`4M^3` sites instead of `M^4`) and uses total wrapping-cluster size `>=M` (instead of `>=M/2`).
2. **Sharp polynomial exponent (`PROVED` lower bound / abstract counterexample).** A straight-segment activity `w(P)=\theta e^{-aS}/(4S)` on length-`S` straight segments satisfies `||w||_a<=theta` uniformly on all larger tori and gives
   \[
   G_S(w)=-\theta S^2(S-1)e^{-aS}+O(\theta^2S^4e^{-2aS}),
   \tag{0.2}
   \]
   so `|G_S(w)|\sim\theta S^3e^{-aS}`. No estimate `O(S^p e^{-cS})` with `p<3` can hold. Whether the exponential constant in (0.1) can be improved from `a/2` to `a` is left `OPEN`.
3. **Sharpened response bound (`PROVED`).** For `w_t=(1-t)w_0+tw_1` in the KP ball and `||w_1-w_0||_a<=eta`,
   \[
   |G_M(w_1)-G_M(w_0)|\le K_{KP}\,\eta\,M^4 e^{-aM/2},
   \tag{0.3}
   \]
   giving `C_resp^*(a,\theta)=K_{KP}\operatorname{Sup}_*(a)` with the exact scalar supremum
   \[
   \operatorname{Sup}_*(a):=\sup_{M\ge2}M^4e^{-aM/2}
   =\begin{cases}(8/a)^4e^{-4},&0<a\le4,\\16e^{-a},&a\ge4.\end{cases}
   \tag{0.4}
   \]
   Relative to the previous scalar supremum `\sup_MM^4e^{-aM/4}`, `\operatorname{Sup}_*(a)\le\frac1{16}\sup_MM^4e^{-aM/4}` for every `a>0` (equality for `0<a\le4`; strict exponential gain for `a>4`).
4. **Sharpened conditional bridge (`PROVED-CONDITIONAL`).** In the activity form `(UPT_act)` of the uniform all-torus polymer-tail hypothesis:
   - `(UPT_act)=>(RESP_*)=>(R_0)` with `C_0^*=C_resp^*C_{\mathrm{act}}A_0`; if `K_{KP}` is the constant used previously, `C_0^*\le C_0/16`. The defect bound is `17C_0^*` and the two-box seed margin is `(R_0)+(|D_{K_0}(\ell_0)|\le2/137-17C_0^*x_{K_0})=>E`.
   - `(UPT_act)=>(RR_{\mathrm{diag}})=>E` directly, with `M_N=\ell_0L^N`, `x_N=aM_N/4`,
     \[
     |D_N(h;\ell_0)|\le24C_3(4/a)^3x_N^3e^{-2x_N}.
     \tag{0.5}
     \]
     An exact threshold is the unique root `x_*\ge3/2` of `24C_3(4/a)^3x^3e^{-2x}=2/137`; a closed sufficient choice is
     \[
     x_{\mathrm{safe}}=\max\!\Bigl(3,\ \ln\frac{137\cdot41472\,C_3}{2a^3}-3\Bigr),\qquad
     K_0=\max\!\Bigl(N_0,\Bigl\lceil\frac1{\ln L}\ln\frac{4x_{\mathrm{safe}}}{a\ell_0}\Bigr\rceil\Bigr).
     \tag{0.6}
     \]
     Sample `a=2,\theta=1,K_{KP}=1` (`C_3=5`): previous cutoff `x_safe≈29.5879`; new exact root `x_*\in(8,9)` and `x_safe=9` is valid (conservative formula `11.3896`).
5. **Obstructions (`COUNTEREXAMPLE`, abstract positive-partition class).** `(R_0)` alone never supplies `E`: `Z_r(S)=e^{1/100}` has zero residual and zero response but `D=3/20>2/137`. A one-diagonal-torus reference admission is insufficient: `G_N(\ell_0)=0`, `G_N(2\ell_0)=1/50` gives `D_N(\ell_0)=-1/50` and fails `E`. Hence the second diagonal torus in `(RR_{\mathrm{diag}})` is essential.

## 1. Setting and inherited constants

On `\Lambda_S=(\mathbb Z/S\mathbb Z)^4`, a polymer is a nonempty finite connected site set, a translation-invariant compatible activity satisfies `Z_{\Lambda_S}(w)=\sum_{\mathcal C\text{ compatible}}\prod_{P\in\mathcal C}w(P)`, `f(w)=\lim_{S\to\infty}S^{-4}\log Z_{\Lambda_S}(w)`, and `G_S(w)=\log Z_{\Lambda_S}(w)-S^4f(w)`. Set `||w||_a=\sup_x\sum_{P\ni x}|w(P)|e^{a|P|}` and let `||w||_a\le\theta\le a/2`. Put `b=a/2` and `u(Q)=|w(Q)|e^{b|Q|}`. Then
\[
\sum_{Q\nsim P}u(Q)e^{b|Q|}=\sum_{Q\nsim P}|w(Q)|e^{a|Q|}\le\theta|P|\le b|P|.
\tag{1.1}
\]
Kotecký-Preiss gives a finite `K_{KP}` such that for every polymer `P_0`,
\[
\sum_{\mathcal C\ni P_0}|\Phi(\mathcal C)|\prod_{Q\in\mathcal C\setminus\{P_0\}}u(Q)\le K_{KP}e^{b|P_0|}.
\tag{1.2}
\]
The bridge quantities are `D_N(S)=16\log Z_N(S)-\log Z_N(2S)=16G_N(S)-G_N(2S)`, `\rho_{N,K}=G_N-G_K`, and `D_N-D_K=16\rho_{N,K}(S)-\rho_{N,K}(2S)`. The defect seed `E` is `\exists\ell_0,K_0\ \forall N\ge K_0:\ |D_N(h;\ell_0)|\le2/137`.

## 2. Sharpened finite-size bound

**Theorem 1 (`PROVED`).** Under the hypotheses above, for every integer `M\ge2`,
\[
|G_M(w)|\le 5\theta K_{KP}\,M^3e^{-bM}=C_3M^3e^{-aM/2}.
\tag{2.1}
\]

*Proof.* In the finite-volume cluster decomposition, clusters that lift injectively to `\mathbb Z^4` cancel exactly against the corresponding translational terms of `M^4f(w)`. Every remaining cluster (wrapping on the torus, or an infinite-volume pressure-tail cluster whose projection to the torus is not injective) has total size `\sum_{Q\in\mathcal C}|Q|\ge M`: a wrapping cluster contains a noncontractible closed walk of length at least `M`, and a non-injective cluster contains a connected path joining two distinct sites congruent modulo `M`.

For wrapping clusters rooted at `P_0`, using `\prod_{Q\in\mathcal C}|w(Q)|=(\prod_{Q\in\mathcal C}u(Q))e^{-b\sum_{Q\in\mathcal C}|Q|}` and (1.2),
\[
\sum_{\mathcal C\ni P_0,\ \mathrm{wrapping}}|\Phi(\mathcal C)|\prod_{Q\in\mathcal C}|w(Q)|
\le e^{-bM}u(P_0)K_{KP}e^{b|P_0|}
=K_{KP}e^{-bM}|w(P_0)|e^{a|P_0|}.
\tag{2.2}
\]
Summing over all `P_0\ni x` gives at most `K_{KP}\theta e^{-bM}` for each site `x`. Every wrapping cluster intersects at least one coordinate hyperplane `H_\mu=\{x_\mu=0\}` (it winds in some coordinate). Each `H_\mu` has `M^3` sites, so absolute values give
\[
\sum_{\mathcal C\ \mathrm{wrapping}}|\Phi(\mathcal C)|\prod|w(Q)|\le4M^3K_{KP}\theta e^{-bM}.
\tag{2.3}
\]
For the pressure tail, write `f(w)` as the sum over translation classes in `\mathbb Z^4`. A class with union size `|U|\ge M` has exactly `|U|` translates containing the origin, so its pressure weight is `|U|^{-1}` times the sum over those translates. Rooting at one polymer through the origin and applying (1.2) with the size condition gives rooted sum `\le K_{KP}\theta e^{-bM}`; hence
\[
M^4|f_{\mathrm{tail}}|\le M^4\cdot\frac1M K_{KP}\theta e^{-bM}=K_{KP}\theta M^3e^{-bM}.
\tag{2.4}
\]
Adding (2.3) and (2.4) proves (2.1). ∎

**Sharpness of `M^3` (`PROVED` lower bound).** Fix `S` and `\theta\in(0,a/2]`; put `w_S(P)=\theta e^{-aS}/(4S)` on every straight segment of length `S` in a coordinate direction (and `0` otherwise), viewing the rule on `\Lambda_M` for `M\ge S`. On `\Lambda_M`, `M>S`, each site lies on `4S` segments, so `||w_S||_a=4S\cdot\theta e^{-aS}/(4S)\cdot e^{aS}=\theta`; on `\Lambda_S` each site lies on `4` full cycles, so `||w_S||_a=\theta/S\le\theta`. The first-order term of `\log Z_{\Lambda_S}` is `4S^3w_S=\theta S^2e^{-aS}`, while the first-order term of `S^4f(w_S)` is `S^4\cdot4w_S=\theta S^3e^{-aS}`. Hence
\[
G_S(w_S)=-\theta S^2(S-1)e^{-aS}+O(\theta^2S^4e^{-2aS}),
\tag{2.5}
\]
so `|G_S(w_S)|\sim\theta S^3e^{-aS}` for fixed small `\theta>0` and `S\to\infty`. Thus `p=3` is the sharp polynomial exponent; the upper exponential rate `a/2` in (2.1) is not claimed optimal.

## 3. Sharpened uniform response

**Theorem 2 (`PROVED`).** Let `w_t=(1-t)w_0+tw_1`, `||w_t||_a\le\theta\le a/2`, and `||w_1-w_0||_a\le\eta`. Then for every `M\ge2`,
\[
|G_M(w_1)-G_M(w_0)|\le K_{KP}\,\eta\,M^4e^{-aM/2}.
\tag{3.1}
\]
Consequently `|G_M(w_1)-G_M(w_0)|\le C_{\mathrm{resp}}^*(a,\theta)\eta`, where
\[
C_{\mathrm{resp}}^*(a,\theta)=K_{KP}\operatorname{Sup}_*(a),\qquad
\operatorname{Sup}_*(a)=\begin{cases}(8/a)^4e^{-4},&0<a\le4,\\16e^{-a},&a\ge4.\end{cases}
\tag{3.2}
\]

*Proof.* Differentiate `G_M(w_t)=\log Z_{\Lambda_M}(w_t)-M^4f(w_t)` in `t`. The derivative is a sum over non-cancelled clusters with one marked polymer `P_0` weighted by `\delta w(P_0)=w_1(P_0)-w_0(P_0)`; every such cluster has total size `\ge M` by the argument of Theorem 1. For fixed `P_0`,
\[
|\delta w(P_0)|\prod_{Q\ne P_0}|w_t(Q)|
=(|\delta w(P_0)|e^{b|P_0|})\Bigl(\prod_{Q\ne P_0}u_t(Q)\Bigr)e^{-b\sum_{Q\in\mathcal C}|Q|}.
\]
Using (1.2) for the product over `Q\ne P_0` and `\sum_{Q\in\mathcal C}|Q|\ge M`,
\[
\sum_{\mathcal C\ni P_0}|\Phi(\mathcal C)|\,|\delta w(P_0)|\prod_{Q\ne P_0}|w_t(Q)|
\le K_{KP}|\delta w(P_0)|e^{2b|P_0|}e^{-bM}
=K_{KP}|\delta w(P_0)|e^{a|P_0|}e^{-bM}.
\tag{3.3}
\]
Summing over all polymers `P_0` gives `\le K_{KP}\eta M^4e^{-bM}`, since `\sum_{P_0}|\delta w(P_0)|e^{a|P_0|}\le M^4\eta`. The pressure-tail marked clusters obey the same bound after the additional `1/|U|\le1/M` factor. Integrating `t\in[0,1]` yields (3.1). ∎

The derivative of `M^4e^{-aM/2}` is `M^3e^{-aM/2}(4-aM/2)`, so the interior maximum is at `M=8/a` (valid for `a\le4`); for `a\ge4` the function decreases on `[2,\infty)` and the maximum is at `M=2`. This proves (3.2). Let `\operatorname{Sup}_{\mathrm{old}}(a)=\sup_{M\ge2}M^4e^{-aM/4}`. For `0<a\le4`, `\operatorname{Sup}_*/\operatorname{Sup}_{\mathrm{old}}=1/16`. For `4\le a\le8`, the inequality `\operatorname{Sup}_*\le\operatorname{Sup}_{\mathrm{old}}/16` is equivalent to `a^4e^{4-a}\le256`, with equality at `a=4` and strict decrease for `a\ge4`. For `a\ge8`, `\operatorname{Sup}_*/\operatorname{Sup}_{\mathrm{old}}=e^{-a/2}\le e^{-4}<1/16` because `e^4>54>16`. Thus the new scalar response supremum is at least 16 times smaller for every `a>0` (equality only for `0<a\le4`).

## 4. Sharpened conditional bridge

Use the activity form `(UPT_{\mathrm{act}})`: for every cutoff `K`, fine depth `N\ge K`, and coarse torus `M=SL^K`, reference and perturbed activities `w^0,w^1` represent the coarse action and its perturbation with `||w^0||_a,||w^1||_a\le\theta\le a/2`, `||w^1-w^0||_a\le C_{\mathrm{act}}x_K`, `x_K\le A_0L^{-(a-\upsilon)K}`. Let `(RR_{\mathrm{diag}})` denote reference KP admission on the two diagonal tori `M_N=\ell_0L^N` and `2M_N` for all `N\ge N_0`.

**(a) Response -> `(R_0)`.** Theorem 2 on every coarse torus `M=SL^K` gives
\[
|G_{K,W_{N,K}}(S)-G_K(S)|\le K_{KP}C_{\mathrm{act}}x_K(SL^K)^4e^{-aSL^K/2}
\le K_{KP}C_{\mathrm{act}}A_0\operatorname{Sup}_*(a)L^{-(a-\upsilon)K}.
\]
Thus `(UPT_{\mathrm{act}})=>(RESP_*)=>(R_0)` with `C_0^*=K_{KP}\operatorname{Sup}_*(a)C_{\mathrm{act}}A_0`. If `K_{KP}` is the constant used in the previous bound, `C_0^*\le C_0/16`; hence `(R_0^D)` holds with `17C_0^*`, canonical inversion has factor `1/15`, round-trip `17/15`, and the two-box seed margin becomes `(R_0)+(|D_{K_0}(\ell_0)|\le2/137-17C_0^*x_{K_0})=>E`. The zero-reference budget `2/2329=2/(17\cdot137)` is unchanged, but for fixed `(UPT_{\mathrm{act}})` constants the admissible perturbation scale is at least 16 times larger.

**(b) Diagonal admission -> `E`.** For `N\ge N_0`, `G_N(\ell_0)=G_{M_N}(u_N)`, `G_N(2\ell_0)=G_{2M_N}(v_N)`, so
\[
|D_N(h;\ell_0)|\le16C_3M_N^3e^{-aM_N/2}+C_3(2M_N)^3e^{-aM_N}
=C_3(4/a)^3x_N^3(16e^{-2x_N}+8e^{-4x_N})
\le24C_3(4/a)^3x_N^3e^{-2x_N},
\tag{4.1}
\]
with `x_N=aM_N/4`. Let `x_*` be the unique root in `[3/2,\infty)` of `24C_3(4/a)^3x^3e^{-2x}=2/137` when the maximum exceeds `2/137`; otherwise any `x_{\mathrm{safe}}\ge3/2` works. For a closed form, `x^3e^{-x}\le27e^{-3}` for `x\ge3` gives `24C_3(4/a)^3x^3e^{-2x}\le(41472C_3/a^3)e^{-3}e^{-x}`, so
\[
x_{\mathrm{safe}}=\max\!\Bigl(3,\ \ln\frac{137\cdot41472\,C_3}{2a^3}-3\Bigr),\qquad
K_0=\max\!\Bigl(N_0,\Bigl\lceil\frac1{\ln L}\ln\frac{4x_{\mathrm{safe}}}{a\ell_0}\Bigr\rceil\Bigr)
\tag{4.2}
\]
ensures `|D_N(h;\ell_0)|\le2/137` for every `N\ge K_0`. Since `(UPT_{\mathrm{act}})=>(RR_{\mathrm{diag}})` (take `K=N`, fine depth `N`, physical sides `\ell_0,2\ell_0`), this proves `(UPT_{\mathrm{act}})=>E` directly, without using the response clause.

**(c) Sample comparison.** For `a=2,\theta=1,K_{KP}=1`, `C_3=5`. The previous cutoff is `x_{\mathrm{safe}}=\max(8,2\ln(137\cdot2^{24}/(54a^4)))=29.587880981`. New exact rational brackets `e^{-16}` and `e^{-18}` give `960\cdot8^3e^{-16}=5.531328908\times10^{-2}>2/137` and `960\cdot9^3e^{-18}=1.065854902\times10^{-2}<2/137`, so `x_*\in(8,9)`; `x_{\mathrm{safe}}=9` is valid and the conservative formula gives `11.389603896`. At `M=20`, the old bound `32M^4e^{-aM/4}` equals `232.4476`, while the new bound `24C_3M^3e^{-aM/2}` equals `1.9787\times10^{-3}<2/137`.

## 5. Obstructions and sharpness

1. **`(R_0)` alone never gives the seed.** Set `Z_r(S)=e^{1/100}` for all `r,S`. Then `F_r=0`, `G_r=1/100`, `\rho_{N,K}=0` (so `(R_0)` holds with `C_0=0` and zero response), but `D_r=15/100=3/20=0.15>2/137=0.0145985\ldots` everywhere; `E` fails. Any direct `(UPT)=>E` proof must use a diagonal reference seed, not only improved response bounds.
2. **One diagonal torus is insufficient.** Set `F_N=0`, `G_N(\ell_0)=0`, `G_N(2\ell_0)=1/50`, zero elsewhere. Then `Z_N=e^{G_N}>0`, each `G_N` has finite support so `F_N=0` is exact and `G_N=o(S^4)`; reference admission at `\ell_0` is trivial, but `D_N(h;\ell_0)=-1/50`, so `|D_N|=0.02>2/137` and `E` fails. Both tori `\ell_0,2\ell_0` are necessary.
3. **Sharp `M^3` polynomial.** Equation (2.5) is an abstract activity in the KP ball with `|G_S|\sim\theta S^3e^{-aS}`; no `O(S^p e^{-cS})` with `p<3` can hold.
4. **Scope guard.** All statements are in the abstract positive-polymer/positive-partition class; none is a 4D `SU(2)` Wilson theorem or counterexample.

## 6. Reproducibility and checks

A companion pure-Python-3-stdlib script (`fractions`, `decimal`, `math`, deterministic, no file reads) verifies the claims using exact rational Taylor bracket bounds for integer `e^{-n}`. It reports **106 PASS / 0 FAIL**: piecewise response scalar checks, old/new ratio `1/16` and `a^4e^{4-a}\le256`, exact brackets locating `x_*\in(8,9)`, conservative `x_{\mathrm{safe}}=11.389603896`, `M=20` bound comparison, straight-segment norm and `-(S-1)/S` ratios at `S=10,100,1027`, bridge constants `17,1/15,17/15,2/137,2/2329`, constant-family and one-torus witnesses, and formula consistency checks.

## 7. Opening, result, and ledger change

- **Opening exploited:** the previous uniform-polymer-tail bridge audit split `(UPT)` into diagonal-reference `E` and perturbation-response `(R_0)` clauses, both bounded by the `M^4e^{-aM/4}` KP finite-size envelope.
- **Result:** sharpened KP finite-size theorem `|G_M|\le5\theta K_{KP}M^3e^{-aM/2}` with sharp `M^3` lower bound; marked-cluster response theorem with exact scalar supremum `\operatorname{Sup}_*(a)` at least 16 times smaller than before; sharper `(UPT)=>E` cutoff and `(UPT)=>(R_0)` constant; obstructions showing `(R_0)` alone and one-torus admission are insufficient.
- **Status change:** the repaired bridge moves forward as a sharpened conditional implication in the abstract polymer class; actual 4D `SU(2)` Wilson `(UPT)`, `(R_0)`, `E`, and mass gap remain `OPEN`. No Clay or Tier claim.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
