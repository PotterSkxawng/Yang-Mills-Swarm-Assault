# Weighted Coherence (W), Lemma L Counterexample, Sharp Weighted Lower Bound K_W >= 2, and Actual-Wilson Obstruction

## Integrator card

- **Exact claims / labels**
  1. **Product-Gaussian 4D straight-path all-`g`/all-order coherence `R_coh(g) <= n'^3`, sharp `C=1`** - `PROVED` (inherited model-class theorem, accepted and checked).
  2. **Exact full-Gram weighted coherence formulas; 4-star corrected law** - `PROVED` exact finite arithmetic; `ERRATUM` to prior-wave 4-star and overlapping-cut weighted values that omitted negative cross-`A` Gram terms. Corrected 4-star: `R_coh=(n'^6-n'^3/4+15/256)/(n'^3+15/256)`, `R_w=(n'^6-n'^3/4+15/256)/(n'^6+2n'^5-n'^2/16)`; at `n'=4`, `R_coh=1044495/16399`, `R_w=1044495/1572608`.
  3. **Lemma L (`L(g):=D(g)/(n'^4 A(g)) <= 1/n'`) is FALSE** - `COUNTEREXAMPLE` for `n'>8`: 8-edge vertex star gives exact `L=2/(n'+8)`, so at `n'=10`, `L=1/9>1/10`; at `n'=8` equality. **Weighted coherence lower bound `K_W >= 2` (supremum, not attained)** - `PROVED` exact: 8-edge vertex star has `R_coh=n'^3`, `R_w=2n'/(n'+8) -> 2`; values `2/3, 6/7, 1, 10/9, 6/5` at `n'=4,6,8,10,12`. This refutes the conditional `K_W=1` theorem and the `K_W >= 5/6` lower-bound reading of the 4-star/8-star tables. Exact sharp `K_W` remains `OPEN` in `[2, infty)` (`L<=1/2` gives `R_w<=n'/2` for fixed `n'`).
  4. **Finite-`n'` sharpness boundary** - `PROVED` finite / `ERRATUM`: collinear adjacent pair attains `R_coh=n'^3` exactly for `n'>=3`; at `n'=2`, exact `R_coh=24/11=(3/11)n'^3`, `R_w=1/10`, `L=11/60`. "Every even `n'>=2`" sharpness wording is wrong at `n'=2`.
  5. **Actual 4D SU(2) Wilson all-`g`/all-order `R_coh<=C n'^3`, weighted `(W)`, seams/common-mode elimination** - `OPEN`. No actual-Wilson proof or counterexample is claimed. `PROVED` obstruction to the current lift: the product-Gaussian proof consumes edge-factorized product Gram weights and independent half-link cut counts absent for Wilson; old A-seam orthogonality is false (`<W_{e,+},W_{ef,++}>=1/8`); dense reflection-positive common-mode Gaussian has `R_coh=3N(N-V)/(3N-V)=Theta(n'^4)` (non-Wilson). `PROVED` exact Wilson `V_2` arithmetic forces `C>=1` and is compatible with `C=1`.
- **Scope:** Every positive theorem below is an exact finite-dimensional theorem for the non-gauge 4D straight-path product-Gaussian testbed (coarse side `n`, cube side `n'=2n`, legal no-wrap torus) or exact model-class Hilbert-space arithmetic, except the explicitly separate Wilson `V_2` coefficient arithmetic. Nothing here is an actual 4D SU(2) Wilson proof, mass-gap proof, or Clay claim.
- **Constants:** `R_coh=n'^3` sharp `C=1`; `K_W >= 2` (sup); `R_w^{star8}=2n'/(n'+8)`; `L^{star8}=2/(n'+8)`; `L^{collinear}(n'=2)=11/60`; `R_coh^{collinear}(n'=2)=24/11`; `q_2(n')=(2n'^2-2n'+1)/[128(n'+1)(n'+3)] -> 1/64`; `A_0=(n'+1)(n'+3)/n'^2 -> 1`; seam `T_full=64n'^3-216n'^2+248n'-97`, `R_w=4n'^3-18n'^2+28n'-15`.
- **Files:** `exact_coh.py` (exact `Fraction` full-Gram engine), `checks.py` (certificate), `checks.log` (`TOTAL PASS=270 FAIL=0`), `search_weighted.py` (finite exact search log/sanity), `check_star8.py` (direct star8 enumeration including `n'=10`).
- **One-line public summary:** Exact full-Gram weighted coherence on the 4D product-Gaussian coherence testbed refutes Lemma L and the `K_W=1` claim, proves `K_W>=2` via an 8-edge vertex star, corrects overlapping-cut weighted formulas, fixes the `n'=2` sharpness boundary, and isolates why the `C=1` mechanism does not lift to actual Wilson coherence.
- **Opening exploited:** the repaired product-Gaussian sharp `C=1` coherence theorem (exact cross-`A` Gram + signed-packing/BOCV/parallel-slice proofs) and its 4-star weighted-coherence lower bound; extended from diagonal coherence to the full weighted Gram (`W`).
- **Ledger item moved:** weighted coherence `(W)` / Lemma L / sharp weighted constant `K_W` (primary); finite-`n'` sharpness boundary; actual-Wilson coherence non-lift verdict and consumer inputs.

---

## 1. Exact setting and full-Gram weighted formulas

Fix a finite set `S` of coarse paths `e=(z,mu)` on a 4D legal no-wrap torus with cube side `n'` even (coarse side `n=n'/2`). Each coarse path carries two iid standard normal half-link variables `phi_{e,0},phi_{e,1}`, with `c_e=(phi_{e,0}+phi_{e,1})/sqrt(2)`, `d_e=(phi_{e,1}-phi_{e,0})/sqrt(2)`, `u_{e,sigma}=(c_e+sigma d_e)/sqrt(2)`. For a coarse Hermite monomial `He_alpha(c)=prod_{e in S}He_{m_e}(c_e)` put `p_e=2^{-m_e}`, `p_A=prod_{e in A}p_e`, `alpha! = prod_{e in S} m_e!`.

For a cube anchor `x`, let `A_x subset S` be the set of paths cut by the cube (exactly one endpoint inside), `sigma_x in {+-}^{A_x}` the cut signs, `N(A,sigma)=#{x:(A_x,sigma_x)=(A,sigma)}`, and `N_I=#{x: some e in S has both endpoints inside x}` (cubes with an edge inside have `w_x=0`). Write `B=N_I+sum_{A,sigma}N(A,sigma)(1-p_A)`.

The exact cross-`A` Gram is (`PROVED`)
\[
\frac{\langle W_{A,\sigma},W_{B,\tau}\rangle}{\alpha!}
=p_{A\cup B}\,\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B .
\tag{1}
\]
Consequently the full-Gram numerator, diagonal denominator, `L`, and weighted coherence are
\[
N=\sum_{s,t}N_sN_t\Big(p_{A_s\cup A_t}\mathbf 1\{s\sim t\}-p_{A_s}p_{A_t}\Big),\quad
D=\sum_s N_s\,p_{A_s}(1-p_{A_s}),\quad
B=N_I+\sum_s N_s(1-p_{A_s}),
\tag{2}
\]
\[
R_{\rm coh}=\frac{N}{D},\qquad L=\frac{D}{B},\qquad R_w=\frac{N}{n'^2B}=\frac{R_{\rm coh}L}{n'^2}.
\tag{3}
\]
The diagonal-only formulas in (2) for `N` (drop the `-p_Ap_B` and cross terms `p_{A\cup B}` for `A != B`) are valid only when all cut sets are pairwise disjoint; overlapping cut sets with compatible signs have strictly positive cross terms and overlapping cut sets with incompatible signs have negative cross terms. Both were omitted in prior-wave weighted formulas.

## 2. Main results

### 2.1 Four-star erratum (`PROVED` exact)

For the 4-star `S={e_0,e_1,e_2,e_3}` at one coarse vertex (directions `0..3`, all `m_e=1`), exact full-Gram enumeration gives for `n'>=4`:
- `N_I=n'^4-1`; four single-cut states `A={e_mu}` with count `n'^3`; one all-four state with count `1`.
- The single-cut signs and all-four sign are incompatible on the shared edge, producing cross terms `-n'^3/4` (for all four single edges) in `N`.

Hence the exact laws are
\[
D=n'^3+\frac{15}{256},\qquad
N=n'^6-\frac{n'^3}{4}+\frac{15}{256},\qquad
B=n'^4+2n'^3-\frac{1}{16},
\tag{4}
\]
\[
\boxed{\ R_{\rm coh}=\frac{n'^6-n'^3/4+15/256}{n'^3+15/256},\qquad
R_w=\frac{n'^6-n'^3/4+15/256}{n'^6+2n'^5-n'^2/16},\qquad
L=\frac{n'^3+15/256}{n'^4+2n'^3-1/16}.\ }
\tag{5}
\]
Exact values `n'=4,6,8`: `R_coh = 1044495/16399, 3976709/18437, 67076111/131087`; `R_w = 1044495/1572608, 3976709/5308224, 67076111/83885056`. The old prior-wave numerator `n'^6+15/256` omitted the `-n'^3/4` negative cross term and gives `1048591/1572608` at `n'=4`; `R_w(n')=1-2/n'+O(n'^{-3})` still tends to `1` from below. `L` was unaffected because it uses only diagonals and cut counts.

### 2.2 Eight-edge vertex star: Lemma L is false and `K_W >= 2` (`PROVED` exact)

Take the 8 coarse edges incident to one coarse vertex: four outgoing `(mu,0)` and four incoming `(mu,-e_mu)`, `mu=0,1,2,3`, all `m_e=1` (`p_A=2^{-|A|}`). Exact full-Gram enumeration (`check_star8.py` direct at `n'=4,6,8,10,12`; `checks.py` exact state enumeration at `n'=4,6,8` plus closed form) gives:
- admissible cut states are exactly the 8 single-edge cuts `A={e}`, each of count `n'^3`, pairwise disjoint (no cross terms);
- `N_I=n'^3(n'+4)`;
- `D=8*n'^3*(1/4)=2n'^3`;
- `B=N_I+8*(1/2)n'^3=n'^3(n'+8)`;
- `N=8*n'^6*(1/4)=2n'^6`.

Therefore
\[
\boxed{\ R_{\rm coh}=n'^3,\qquad L=\frac{2}{n'+8},\qquad R_w=\frac{2n'}{n'+8}\ \xrightarrow[n'\to\infty]{}\ 2.\ }
\tag{6}
\]
Table:

| `n'` | `N_I` | `R_coh` | `L` | `n'L` | `R_w` |
|---:|---:|---:|---:|---:|---:|
| 4 | 512 | 64 | `1/6` | `2/3` | `2/3` |
| 6 | 2160 | 216 | `1/7` | `6/7` | `6/7` |
| 8 | 6144 | 512 | `1/8` | `1` | `1` |
| 10 | 14000 | 1000 | `1/9` | `10/9` | `10/9` |
| 12 | 27648 | 1728 | `1/10` | `6/5` | `6/5` |

**Consequences.**
1. **Lemma L (`L<=1/n'`) is false** for all `n'>8`: `2/(n'+8)>1/n'` iff `2n'>n'+8` iff `n'>8`. Exact witness `n'=10`: `L=1/9>1/10`.
2. **`K_W=1` is refuted**, and the conditional proof of the sharp weighted constant via `R_coh<=n'^3` plus Lemma L collapses at its Lemma L premise. In particular the prior-wave claim `K_W>=1`, conditional `K_W=1` and the `K_W>=5/6` lower-bound reading are superseded.
3. **`K_W>=2` (supremum, not attained)** in the product-Gaussian testbed: `R_w^{star8}=2n'/(n'+8)<2` for every finite `n'` and tends to `2`. The values `R_w=2/3,6/7` at `n'=4,6` match the earlier 8-star table, but the sequence does not approach `1`: it crosses `1` at `n'=8` and approaches `2`.
4. **Sharp weighted constant remains open.** For every monomial `p_A<=1/2`, so `p_A(1-p_A)<=(1/2)(1-p_A)` and `L=D/B<=1/2`; orthogonality across `alpha` extends this to all mean-zero `g`. Combined with `R_coh<=n'^3`, this gives only the non-uniform bound `R_w<=n'/2` for fixed `n'`. Whether `K_W=2` (equivalently `L(g)<=2/n'` for all mean-zero coarse `g`) remains `OPEN`; our finite exact search over structured and random configurations up to 5 edges found no `n'L>1` except the 8-star family (which approaches 2).

### 2.3 `n'=2` collinear sharpness boundary (`PROVED` finite / `ERRATUM`)

For the adjacent collinear pair `S={ (0,(0,0,0,0)), (0,(1,0,0,0)) }`, `alpha=(1,1)`:
- **`n'=2`:** exact states `N_I=16`; `A={e}`, sign `1`, count `8`; `A={f}`, sign `1`, count `8`; `A={e,f}`, signs `(1,0)`, count `8`. Then `D=11/2`, `N=12`, `B=30`, so
  \[
  R_{\rm coh}=\frac{24}{11}=\frac{3}{11}n'^3,\qquad L=\frac{11}{60},\qquad R_w=\frac{1}{10}.
  \]
- **`n'=4`:** only two single-cut states count `64` each; `N_I=320`, `R_coh=64=n'^3`, `L=1/12`, `R_w=1/3`.
- **`n'=6`:** `N_I=1512`, `R_coh=216=n'^3`, `L=1/16`, `R_w=3/8`.

At `n'=2` the cube at longitudinal anchor `1` cuts both paths, producing the extra `A={e,f}` state and reducing the ratio to `3/11`. Thus sharpness attainment `R_coh=n'^3` requires `n'>=3` (for even cube side `n'=2n`, `n'>=4`). The earlier statement "`R_coh=n'^3` for every even `n'>=2`" is an `ERRATUM`; the bound `R_coh<=n'^3` itself survives at `n'=2`.

### 2.4 Actual 4D SU(2) Wilson coherence and weighted `(W)`: verdict `OPEN`

**Actual-Wilson target.** For actual 4D SU(2) Wilson block averages, all-`g`/all-order `R_coh(g)<=C n'^3`, weighted `(W)`, seam/common-mode elimination `(SO)/(CM)`, uniform fibre margin `alpha_D=O(1)`, M2 transport, and mass gap remain `OPEN`. No actual-Wilson proof or counterexample is established here.

**Why the product-Gaussian `C=1` mechanism does not lift in its current form (exact obstruction):**
1. **Edge factorization fails.** The product-Gaussian proof uses the exact product-edge Gram `p_{A\cup B}-p_Ap_B` with scalar weights `p_A=prod_{e in A}2^{-m_e}` and orthogonal multi-index sectors. Actual Wilson block averages are functions of shared Haar link variables; character expansion replaces scalar edge weights by an infinite SU(2) character sum with overlapping plaquette support, so the signed-packing/BOCV/parallel-slice hypotheses (nonnegative scalar atom weights, one scalar probability per path) are not present.
2. **Independent half-link cut counts fail.** The signed-packing argument needs only the marginal cut-sign bounds `sum_{s:e in A_s,sigma_e=tau}w_s<=1`, derived from independent half-link Gaussian variables and `n'^3` cut anchors per sign. Wilson coarse variables share links across neighboring cubes; conditioning on exterior links does not reduce to independent scalar half-link observations, and the marginal-bound-only proof has no Wilson analogue.
3. **A-seam orthogonality is false already before Wilson.** Exact counterexample `alpha=(1,1)`: `<W_{e,+},W_{ef,++}>=1/8`, norms `||W_e||^2=1/4`, `||W_{ef}||^2=3/16`, opposite signs on `A={e,f}` give `-1/16`. Any sign-Gram shortcut that assumes `A!=A' => <W_A,W_A'>=0` is invalid.
4. **Common-mode/reflection-positivity insufficiency.** The dense reflection-positive common-mode Gaussian family has exact `R_coh=3N(N-V)/(3N-V)` (`N=16,V=1: 720/47`), which grows linearly in `N`; in fixed-aspect 4D scaling `N~n'^4` this is `Theta(n'^4)>>n'^3`. Positivity, reflection positivity, and bounded covariance alone cannot prove `C n'^3`; locality/pathwise independence or Wilson-specific seam/common-mode damping is load-bearing.
5. **Wilson `V_2` forces `C>=1` (exact arithmetic, re-verified).** The leading Wilson channel obeys
   \[
   R_{\rm coh}^{(2)}=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}<n'^3,\qquad
   \frac{R_{\rm coh}^{(2)}}{n'^3}=1-\frac{n'-1}{n'(2n'-1)}\nearrow 1,
   \]
   with weighted quotient `q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]<1/64 ->1/64`, `A_0=(n'+1)(n'+3)/n'^2->1`, and exact identity `1/64-q_2=(10n'+5)/[128(n'+1)(n'+3)]`. Thus any actual-Wilson constant must satisfy `C>=1`; `C=1` is not excluded, but no upper bound is proved. Values: `n'=4: R_coh^(2)/n'^3=25/28, q_2=5/896`; `n'=6: 61/66, 61/8064`; `n'=8: 113/120, 113/12672`; `n'=20: 761/780, 761/61824`.

**Named missing Wilson inputs for lifting:** `(WC)` all-`g`/all-order actual-Wilson coherence bound `R_coh<=C n'^3`; uniform fibre margin `alpha_D=O(1)`; Wilson-specific seam/common-mode elimination `(SO)/(CM)` (replacing edge independence); SU(2) character-chaos coherence beyond order `beta_W^2`; level-uniform SDPI/Gram `(M1)-(M4)/(H1)`; thermal trace/tuned-box `(B°)/(CTL)_s/(P)`; constructive RG `(CF)_SN/(UCA*)`; existence inputs `(O4c)/c_2^inf=B_L/L10/(I1),(I2)`.

### 2.5 Transport, seams, and consumer bridge (`PROVED` algebra / `PROVED-CONDITIONAL`)

- Exact fibre sandwich: `kappa <= alpha_D W/n'^2` with `W=n'^2 Lambda`; diagonal coherence route `kappa <= alpha_D C/n'` (`C=1` in product-Gaussian testbed); weighted route `kappa <= alpha_D K_W/n'^2` (now conditional on the open sharp `K_W>=2`, not on the refuted `K_W=1`). Scalar block `A=1, C=1/n', D=1/n'^2` saturates `kappa=1=alpha_D W/n'^2` with `alpha_D=n'^2`.
- Seam offset polynomial `T_full(n')=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831,44783` at `n'=2,4,6,8,10`); `R_w(n')=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15` (`1,65,369,1105,2465`), with `16R_w<=T_full` exact.
- Consumer chain `PROVED-CONDITIONAL`: product-Gaussian `C_coh=1` and `K_W>=2` are testbed facts only; actual-Wilson use requires the named open inputs above. No Clay/Tier claim.

## 3. Exact certification

Pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files. Run from this directory:
```
python3 checks.py > checks.log
```
Result: `TOTAL PASS=270 FAIL=0`, `ALL earlier report CHECKS PASSED`.

Certified sections:
- **A.** Cross-`A` Gram values `1/8`, `-1/8`, `1/4`, `3/16`, `-1/16`, `-1/4`.
- **B.** Single-edge exact laws `R_coh/n'^3=(2^m-2)/(2^m-1)`, `R_w=2n'(p-2p^2)/(n'+1-2p)`, `L=2p(1-p)/(n'+1-2p)` for `n'=4,6,8`, `m=1..4`.
- **C.** Collinear pair all `n'=2,4,6` including boundary `R_coh=24/11`, `R/n'^3=3/11`, `R_w=1/10`, `L=11/60`.
- **D.** Aligned transverse pair `n'=4,6`: `R/n'^3=1/11,4/21`; `R_w=1/25,2/25`; `L=11/100,7/100`.
- **E.** 4-star corrected formulas `n'=4,6,8`, explicit failure of old `+15/256` numerator.
- **F.** 8-edge star formulas `n'=4,6,8` by direct state enumeration, `n'=10,12` closed form from the exact eight-single-cut state structure; `L>1/n'` and `R_w>1` for `n'>8`; `sup R_w=2`.
- **G.** Lemma L and `L<=1/2` scan on chains/stars/transverse/single configurations `n'=4,6`.
- **H.** Wilson `V_2` exact arithmetic and identities `n'=4,6,8,12,20,100,1000`.
- **I.** Scalar transport saturation, seam polynomials, `16R_w<=T_full`, dense RP witness `720/47` and linear-in-`N` growth.

Supporting: `exact_coh.py` (exact engine), `search_weighted.py` (deterministic seed search, no violations of `n'L<=1` outside 8-star `n'>8`), `check_star8.py` (direct `n'=4..12` 8-star enumeration log).

## 4. Scope and credits

All product-Gaussian statements are exact finite-dimensional theorems or exact finite arithmetic for the non-gauge 4D straight-path testbed and do not assert actual 4D SU(2) Wilson, mass-gap, or Clay results. Inherited inputs: repaired product-Gaussian coherence theorem (exact cross-`A` Gram, BOCV/signed-tag/parallel-slice proofs), prior 4-star weighted table (corrected here), and Wilson `V_2` channel arithmetic. No external material copied; all code is pure Python stdlib written here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
