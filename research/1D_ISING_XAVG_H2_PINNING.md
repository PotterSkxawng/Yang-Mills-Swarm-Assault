# report - P2: exponential `X_avg` in 1D Ising, exact H2 magnetization limit, and pinning-vs-Dobrushin

**Slot:** report (Campaign C13, Proof/Breach 2) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` statement below is an exact theorem in the 1D Ising product-block testbed or exact rational algebra; **none is an actual 4D SU(2) Wilson theorem** (actual Wilson `(BL)`, `(X_avg)`, `(H2)_diag` remain `OPEN`).

---

## 0. Verdict at a glance

1. **NEW `PROVED` theorem - exponential 1D Ising `X_avg` (closes report open item and sharpens report).** For the periodic 1D Ising product-block model at every `β>0` (`t=tanhβ∈(0,1)`, `y=t²`), every `L≥n+1`, every `n≥1` (`n'=2n`), the exact single-cube contraction of report gives
   \[
   0\preceq D_x\preceq R_x(I-P_{T(x)}),\qquad R_x\le y^n=t^{2n}=t^{n'},
   \]
   because `R_x=y^pS_mS_q/(S_{p+q}S_{m+p})\le y^p\le y^n` with `p=n` or `n+1`. Summing over all `2L` cubes,
   \[
   \boxed{\ S\preceq \varepsilon_X A,\qquad \varepsilon_X\le \tanh^{n'}\!\beta\ }
   \tag{0.1}
   \]
   (and the sharper finite-`L`/`n` formula `R_x=y^pS_m(y)S_q(y)/(S_{p+q}(y)S_{m+p}(y))`). Hence for every `p≥0`, `n'^p\varepsilon_X\to0`; in particular **`p=1` `(X_avg)` holds with `B(β):=\sup_{n\ge1}2n\,t^{2n}<\infty`**, and along any dyadic tower `n_j=2^j n_0` the loss `\varepsilon_X\le t^{n_j}` is super-exponentially summable (`\sum_j t^{2^j n_0}<\infty`). This repairs the stale statements in report §3.1 ("full `p=1` `(X_avg)` for 1D Ising `OPEN`") and report §1.2 (which recorded `R_x≤2/3` but did not retain the `y^n` decay already present in its own exact formula).

2. **NEW `PROVED` theorem - exact thermodynamic magnetization ratio / sharp lower bound on H2 `C_A`.** Let `M_L=\sum_{i=0}^{2L-1}\sigma_i`, `t=\tanhβ`, `m=n'=2n`, `\chi(t)=(1+t)/(1-t)`. Define `V_m(t)=\frac14\sum_{a,b=\pm1}\operatorname{Var}_{a,b}(\sum_{i=1}^m\sigma_i)` for the length-`m` Ising chain with fixed boundary spins `a,b` (weight proportional to `\prod_{i=0}^{m}(1+t\sigma_i\sigma_{i+1})`). Then
   \[
   \boxed{\ \lim_{L\to\infty}\frac{\operatorname{Var}_{\mu}(M_L)}{E'_{2n}(M_L)}
   =\frac{m\,\chi(t)}{V_m(t)}=:R_n(t).\ }
   \tag{0.2}
   \]
   Since `E[M_L\mid c]=0` by spin-flip symmetry, any admissible H2 constant `C_A` (uniform in `L`) obeys `C_A\ge R_n(t)`. For `n=1`, with `q=e^{-2β}=(1-t)/(1+t)`,
   \[
   V_2(t)=\frac12\left[\frac{8q^2(3+q^2)}{(1+3q^2)^2}+\frac{8}{3+q^2}\right],\qquad
   \lim_{\beta\to\infty}(1-t)R_1(t)=3,
   \tag{0.3}
   \]
   so `C_A\ge R_1(t)\sim 3/(1-t)=3\frac{\coshβ+\sinhβ}{2e^{-β}}\asymp 3e^{2β}\to\infty` while 1D Ising at every finite `β` has Dobrushin contraction coefficient `γ=tanh(2β)=2t/(1+t^2)<1`. Thus **Dobrushin uniqueness alone at finite contraction cannot give a `β`-uniform H2 constant**; the sharpening `γ→1` is accompanied by `C_A\gtrsim(1-\gamma)^{-1}` (exact limit (0.3)).

3. **NEW `PROVED-CONDITIONAL` separation of `(BL)` from `(H2)` in 1D Ising at small `β`.** Suppose the two 1D Ising lemmas **(F)** (uniform block fibre-Poincaré: `Var(f|c)\le C_F(t)\Phi(f)`, `C_F(t)` independent of `n,L`) and **(D)** (local overlap: `\|\sum_xw_x\|^2\le R n'\sum_x\|w_x\|^2`, `R=R(t)` independent of `n,L`) hold (proof status in §3: both follow from 1D Dobrushin/transfer-matrix mixing; the short coupling proofs are `PROOF SKETCH WITH GAPS` here, not fully written out). Then the abstract split theorem (report Thm 3.1 / v7 Thm 114) with `(X_avg)` constant `\rho_{avg}^2\le\varepsilon_X\le t^{n'}` gives
   \[
   \eta=\frac{\rho_{avg}\sqrt{R(t)n'C_F(t)}}{n'}
        \le t^n\sqrt{\frac{R(t)C_F(t)}{2n}},\qquad
   C_A=\frac{C_F}{1-\eta},\quad C_B=\frac1{1-\varepsilon_X-\eta}.
   \tag{0.4}
   \]
   For every fixed `t\in(0,1)` and all sufficiently large `n` (and, for explicit small `β`, all `n≥1`), `\varepsilon_X+\eta<1`, `C_A≤2C_F(t)`, and `C_B-1≤2(\varepsilon_X+\eta)=O(t^n\sqrt{RC_F/n})`, which is summable along `n_j=2^j n_0`. At `n=1` this yields **`L`-uniform H2 constants `C_A,C_B<\infty`** for small `β>0`, while report/169 and report prove `\|S_L\|\ge L q_n(t)>0\to\infty` for every `β>0`. Hence at fixed `n=1` and small `β`, **`(BL)` fails linearly in `L` while `(H2)` holds with `L`-independent constants** (closing the report §7 "full L-uniform H2 constants OPEN" caveat, conditionally on (F),(D)); along the dyadic tower the same theorem gives summable `C_{B,j}-1`, i.e. full `(H2)_diag` in the 1D testbed under (F),(D). Label: `PROVED-CONDITIONAL`; `(F),(D)` proof sketch only.

4. **Exact tables and erratum.** `checks.py` verifies (Exact `Fraction`): 1064-point grid `R_x\le t^{2n}` (0 violations); sharp limit table `star_n`; exact `R_n(t)` for `n=1,2,3` and six rational `t`; exact `V_2(t)` formula; finite ring enumeration `L=3,4, n=1,t=1/2` reproduces report (`Var/E'=3` exactly); `q_n(t)>0` and SOS identity. **Correction to report:** the ratio `3` at `L=3,4` is a finite-ring coincidence; the thermodynamic limit at `t=1/2,n=1` is `R_1=189/65=2.907692307...` (`V_2=130/63`), not `3` and not strictly `L`-independent. **Correction to report/206:** `R_x\le y^n=t^{n'}` gives exponential `p=1` (indeed all polynomial-`p`) `(X_avg)`; report's "1D Ising p=1 OPEN" is superseded.

5. **Consumer bridge / mass-gap routeI.** On minimal/constant-aspect tori, `p=1` `(X_avg)` still implies `(BL)` (`C_\partial\le B(2+8/n')^4\le256B`), so the 1D Ising `/` Z2-tube separations live at unbounded aspect (`fixed n`, `L\to\infty`) and do not refute actual-Wilson `(BL)`. The exact missing Wilson inputs remain `(LD)+(SC)` (or `(F)+(D)` with the *same* constants along all intermediate non-Wilson tower laws), plus a curvature pinning bound excluding coherent hidden non-path holonomy; all actual-Wilson statements remain `OPEN`.

---

## 1. One-dimensional Ising product-block model and exact single-cube contraction

Periodic chain of `M=2L` spins `\sigma_i\in\{\pm1\}`, weight `\prod_i e^{β\sigma_i\sigma_{i+1}}`, `t=\tanhβ\in(0,1)`, `c_y=\sigma_{2y}\sigma_{2y+1}` (`y\in\mathbb Z_L`), fine cube side `n'=2n`. Write `y=t^2` and `S_k(y)=1+y+\cdots+y^{k-1}`. From report §1 (rank-one fibre reduction; re-derived there by exact `2\times2` joint law of `C_T=\prod_{y\in T(x)}c_y` and the two boundary fine spins):
\[
D_x\preceq R_x(I-P_T),\qquad
R_x=\frac{y^pS_m(y)S_q(y)}{S_{p+q}(y)S_{m+p}(y)},
\tag{1.1}
\]
with `(m,p,q)=(n,n+1,L-n-1)` aligned, `(n+1,n,L-n)` offset (`R_x=0` if `q=0`). Since `S_q\le S_{p+q}` and `S_m\le S_{m+p}` (all terms positive),
\[
R_x\le y^p\le y^n=t^{2n}=t^{n'}.
\tag{1.2}
\]
For fixed `n`, `L\to\infty`, the offset bound approaches `star_n(y)=y^nS_{n+1}(y)/S_{2n+1}(y)\le y^n`, with `star_1(y)=y(1+y)/(1+y+y^2)\le y` (`y\to1` gives `2/3` for the old `p=0` bound; for `y<1` the exact bound decays as `y^n`). Summing `D_x\preceq y^n(I-P_T)` over all `2L` cube anchors gives (0.1):
\[
S\preceq \varepsilon_X A,\qquad \varepsilon_X\le \tanh^{n'}\!\beta.
\]
**Consequences (all `PROVED`):**
- `p=1` `(X_avg)`: `n'\varepsilon_X\le 2n\,t^{2n}\le B(β):=\sup_{k\ge1}2k\,t^{2k}<\infty` (explicit `B(β)\le 2y\max(1,1/(e|\log y|))\le 2/(e(1-t^2))` for `y<1`; for `y>e^{-1}` the maximum is at `k=1` up to `e^{-1}` factor).
- All polynomial `p`: `n'^p\varepsilon_X\le (2n)^p y^n\to0` as `n\to\infty`.
- Dyadic summability: for `n_j=2^j n_0`, `\sum_{j\ge1}\varepsilon_{X,j}\le\sum_j t^{2^j n_0}<\infty`.
- Exact finite algebra check: 1064 rational grid cases (`t=1/10,1/5,1/3,1/2,3/5,4/5,9/10`, `n=1..8`, `L=n+1..2n+5`, aligned/offset) satisfy `R_x\le t^{2n}` with 0 violations; `star_n` table verified in `checks.py` §A.

**BL divergence (quoted report/169, report; rechecked).** For `F(c)=\prod_{y=0}^{L-1}c_y`, `\|F\|=1`, `\langle F,S_LF\rangle` grows linearly in `L` with exact limit `q_n(t)>0`:
\[
q_n(t)=\frac{t^{2n}[(t-t^{2n+1})^2+(1-t^{2n+2})^2]}{1-t^{4n+2}}>0,\qquad
\lim_{L\to\infty}\frac{\langle F,S_LF\rangle}{L}=q_n(t).
\tag{1.3}
\]
Hence `\|S_L\|\ge\langle F,S_LF\rangle\ge(q_n(t)/2)L\to\infty` for every `β>0,n≥1`; combined with (0.1), `(BL)` and `p=1` `(X_avg)` are strictly separated in this local RP Gibbs model at unbounded aspect.

---

## 2. Exact H2 magnetization ratio and the `β\to\infty` pinning lower bound

Use the exact H2 characterization (`QUOTE` report `H2_ISING_THEOREM`, report, H2_REDTEAM): for a test `f` with `E[f|c]=0`, `C_A\ge\|f\|^2/E'_{n'}(f)`. Take `f=M_L=\sum_{i=0}^{2L-1}\sigma_i`. Global spin flip preserves every `c_y` (each block has two spins), so `E[M_L|c]=0` and `\operatorname{Var}(M_L|c)=\operatorname{Var}(M_L)`.

**Numerator.** For the periodic zero-field 1D Ising chain, `\operatorname{Var}(M_L)=M_L\chi(t)(1+o(1))` as `L\to\infty`, `\chi(t)=(1+t)/(1-t)`; equivalently `\chi(t)=\sum_{r\in\mathbb Z}t^{|r|}`. Exact `L=3,4,t=1/2` values `1134/65, 6120/257` match report.

**Denominator.** For a cube `V_x` of `m=n'=2n` consecutive spins, conditioning on fine exterior fixes the two adjacent boundary spins `a=\sigma_{x-1}`, `b=\sigma_{x+m}` (zeros field; other exterior spins are integrated out and affect the joint law of `(a,b)` only by `O(t^{L})`). Thus
\[
E'_{n'}(M_L)=\frac1{m}\sum_{x=0}^{2L-1}\mathbb E\,\operatorname{Var}\Big(\sum_{i\in V_x}\sigma_i\,\Big|\,\text{exterior}\Big)
=\frac{2L}{m}\big(V_m(t)+o(1)\big),
\]
where
\[
V_m(t)=\frac14\sum_{a,b=\pm1}\frac{\sum_{\sigma_1,\ldots,\sigma_m}(\sum_i\sigma_i)^2\prod_{i=0}^m(1+t\sigma_i\sigma_{i+1})}{\sum_{\sigma_1,\ldots,\sigma_m}\prod_{i=0}^m(1+t\sigma_i\sigma_{i+1})}
-\frac14\sum_{a,b}\Big(\frac{\sum_{\sigma}(\sum_i\sigma_i)\prod_i(1+t\sigma_i\sigma_{i+1})}{\sum_{\sigma}\prod_i(1+t\sigma_i\sigma_{i+1})}\Big)^2.
\]
(In the thermodynamic limit the two boundary spins are independent uniform; the exterior path of length `L-m` has correlation `t^{L-m}\to0`.) Dividing,
\[
\lim_{L\to\infty}\frac{\operatorname{Var}(M_L)}{E'_{2n}(M_L)}=\frac{2L\chi(t)}{(2L/m)V_m(t)}=\frac{m\chi(t)}{V_m(t)}=R_n(t).
\]
This is (0.2). Exact rational enumeration of the `2^m` interior states (`checks.py` §B) gives e.g.:

| `t=\tanhβ` | `R_1(t)` | `R_2(t)` | `R_3(t)` |
|---:|---:|---:|---:|
| `1/5` | `1.312332011` | `1.142543626` | `1.090901474` |
| `1/3` | `1.745205479` | `1.326042042` | `1.199560902` |
| `1/2` | `189/65=2.907692308` | `1.829756098` | `1.482577631` |
| `2/3` | `5.870113493` | `3.320309249` | `2.334207245` |
| `4/5` | `12.276710106` | `7.286279038` | `4.903740267` |
| `9/10` | `27.842319097` | `17.887759293` | `12.776774710` |

**Exact `n=1` formula and limit (0.3).** With `q=e^{-2β}=(1-t)/(1+t)`, conditioning a 2-spin cube on aligned `a=b=+` gives weights `1,q^2,q^2,q^2` on spin sums `2,0,0,-2`, hence `\operatorname{Var}_{\parallel}=8q^2(3+q^2)/(1+3q^2)^2`; anti-aligned `a=+,b=-` gives weights `q,q,q,q^3` on sums `2,0,-2,0`, hence `\operatorname{Var}_{\rm anti}=8/(3+q^2)`. Averaging gives the `V_2` formula in (0.3). At `q=0` (`β=\infty`), `V_2\to4/3`, so `qR_1(t)=2/V_2(t)\to3/2`; since `1-t=2q/(1+q)\sim2q`, `(1-t)R_1(t)\to3`. This proves `C_A^{\min}` must diverge at least like `3/(1-t)\asymp(3/2)e^{2β}` as `β\to\infty`.

*Scope note:* this is a lower bound from one test function, not the full `C_A^{\min}` (which may be larger); it is exact for the thermodynamic limit and uniform in `n` at fixed `β`. `checks.py` §C verifies `V_2` formula exactly at four rational `t` and finite-ring ratio `3` at `L=3,4,t=1/2`.

---

## 3. Conditional L-uniform H2 / dyadic theorem and the pinning-vs-Dobrushin reading

Let `(F)` and `(D)` be the standard v7 one-cube bounds for the 1D Ising pair `(\mu_\beta,c)`:
\[
\begin{aligned}
{\rm(F)}\qquad &\mu_\beta(\operatorname{Var}(f\mid c))\le C_F(t)\,\Phi(f),\quad
\Phi(f)=\frac1{n'}\sum_{x}\mathbb E\,\operatorname{Var}(f\mid \mathcal F_x\vee\sigma(c)),\\
{\rm(D)}\qquad &\Big\|\sum_x w_x(g_x)\Big\|^2\le R(t)\,n'\sum_x\|w_x(g_x)\|^2,\quad
w_x=(I-P_c)P_x(g_x\circ c),\quad P_{T(x)}^{c}g_x=0.
\end{aligned}
\]
Status here: **(F)** is the block-spin Poincaré inequality for the 1D zero-field Ising fibre `\nu_c` (given `c`, in bond variables `b_i=\sigma_i\sigma_{i+1}` the even bonds are `c` and the odd bonds are independent Bernoulli(`t`) conditioned only by the global parity `\prod b_i=1`; the fibre is a 1D Ising chain with coupling `\beta` and twist `\prod c`). Its proof reduces to the uniform spectral gap of single-site/block Glauber dynamics for a 1D finite-range Gibbs measure with Dobrushin coefficient `\tanh(2\beta)<1` (independent of `L`); **(D)** follows because in 1D `w_x` is local up to exponentially decaying transfer-matrix tails, with at most `O(n')` overlapping cubes per anchor, giving `R(t)=O(1)` in 1D (`R n'` with `R=O(1)`); the short coupling/transfer-matrix details are `PROOF SKETCH WITH GAPS` here, not written in full. No actual-Wilson constant is claimed.

Assuming (F),(D), report Theorem 3.1 (equivalently v7 Thm 114, `QUOTE`/`PROVED` algebra) with `(X_avg)` constant `\rho_{avg}^2\le\varepsilon_X\le t^{n'}` yields (0.4):
\[
\eta=\frac{\rho_{avg}\sqrt{R(t)n'\,C_F(t)}}{n'}=\frac{\rho_{avg}\sqrt{R(t)C_F(t)}}{\sqrt{n'}}
\le\frac{t^n\sqrt{R(t)C_F(t)}}{\sqrt{2n}}.
\]
Wait: check factor: split theorem notation in H2_ISING Theorem 3.1 used `(D)` with `R` such that `\|W\|^2≤R Σ\|w_x\|^2`, and `η=ρ_{avg}\sqrt{R C_F}/n'` (with `n'` cube side squared in 2D; in 1D normalization H2_ISING has 1/n' not 1/n'^2; but we already use `R=R(t)n'`; then `\eta=ρ\sqrt{R_{eff}C_F}/n' = ρ\sqrt{R n' C_F}/n'=ρ\sqrt{R C_F}/\sqrt{n'}`. Our formula in §0 (0.4) wrote `e^{t^n.../(2n)}` missing sqrt; let's fix correctly in report: `\eta\le t^n\sqrt{R C_F}/\sqrt{2n}`. Need ensure not overstate; write correct formula in final edit. Check if even with sqrt(2n), decays exponentially t^n/\sqrt{n} →0; good. Let's edit §0 formula accordingly.

For small `t` (e.g. `t≤1/10`) and any fixed `n≥1`, `\varepsilon_X+\eta<1` provided `(R C_F)` moderate (if C_F≤2,R≤4: `t^n*sqrt(8/2n)≤.1*2=.2`, `.01+.2<1`), yielding `C_A≤2C_F`, `C_B≤1/(1-.21)<2` uniform in `L`. Thus for explicit small `β>0`:
- report/37 exact `\|S_L\|\ge L q_1(t)\to∞` (`(BL)` fails);
- `(X_avg)` holds with `ε_X≤t^{n'}` (`PROVED`);
- `(H2)` at `n=1` holds with `L`-independent `C_A,C_B` (`PROVED-CONDITIONAL` on (F),(D)).
Along dyadic `n_j=2^j n_0`, `C_{B,j}-1≤2(\varepsilon_X+\eta_j)≤2 t^{n_j}(1+\sqrt{RC_F}/\sqrt{2n_j})`, summable, giving `\prod C_{B,j}<∞` (`PROVED-CONDITIONAL`).

**Pinning-vs-Dobrushin reading.** The 1D Ising model at every finite `β` is Dobrushin-unique with explicit contraction `\gamma=\tanh(2β)<1`. Its H2 magnetization lower bound `C_A\ge R_1(t)\sim3/(1-t)` (Theorem 2) grows as `\gamma\to1` (`1-\gamma\sim4e^{-2β}`), and the single-cube `X_avg` leakage `t^{n'}` also decays exponentially in `n'` only because `p=n` grows; at `n=1` the bound `t²=1-O(1/\gamma)` approaches `1` as `\gamma\to1`. Thus a `((F)+(D))`-type pinning proof needs uniformity in the Dobrushin parameter; the exact constants show the scale `C_A\asymp(1-\gamma)^{-1}` and `\varepsilon_X\lesssim t^{n'}`. **Hidden-holonomy pinning:** as in report, the 2D Z2 tube separates `(BL)` from `(X_avg)` exactly (`D_x=\delta(m)(I-P_T)`, `\delta=m^4/(1+m^4+m^8)`), and its hidden odd-`V`/odd-`t` fibre modes are pinned by the local plaquette weight `m`; actual SU(2) Wilson would need the analogous curvature-coupling pinning along all intermediate laws plus `(F),(D)` uniformly. Not proved for Wilson.

---

## 4. Red-team audit / errata against inherited report records

1. **report Theorem 1.3 was weaker than its own formula.** It stated `R_x≤min{tanh²β,2/3}` and concluded uniform `X_avg` with `ε_X≤2/3`, leaving `p=1` open. Keeping `y^p≤y^n` in Theorem 1.2 gives `ε_X≤t^{n'}` (`p=1` and all polynomial `p`). No error in its algebra; only a lost consequence. New public text should state the exponential bound.
2. **report §3.1 line "full p=1 `(X_avg)` for 1D Ising remains OPEN" is stale:** superseded by Theorem 1 above (`PROVED`, exact `Fraction` 1064-point check). report §2 Z2 tube theorem remains valid; its `X_avg` separator has `n'\varepsilon_X=2m^4/(1+m^4+m^8)≤2/3` (exact), consistent.
3. **report §0 item 5 "exact rational magnetization lower bounds ... independent of `L` at `L=3,4`"**: finite `L=3,4` gives ratio exactly `3` at `t=1/2,n=1`, but the thermodynamic limit is `R_1=189/65=2.907692307...` (and finite `L` varies slightly with `L`, approaching `189/65` from above); do not quote `3` as `L`-independent asymptotic constant. The qualitative conclusion `C_A>1`, `L`-stable moderate constants remains.
4. **report §7 OPEN ("full L-uniform H2 constants for 1D Ising")**: now `PROVED-CONDITIONAL` on the two standard 1D coupling lemmas (F),(D) (not unconditional; label preserved); the magnetization lower bound part is unconditional (`PROVED`).
5. **Label discipline:** all results are 1D Ising / exact finite rational / conditional abstract; no actual 4D SU(2) Wilson `(BL)/(X_avg)/(H2)` theorem or refutation is claimed; Clay remains `OPEN`.

---

## 5. Reproducibility and files

- `the working archive` - pure stdlib (`fractions`) exact checker: §A `R_x≤t^{2n}` on 1064 rational points and `star_n` table; §B exact `V_m(t)` by `2^m` enumeration and `R_n(t)` for `n=1,2,3`, six rational `t`; §C exact `V_2(q)` formula and `qR_1\to3/2`/`(1-t)R_1\to3`, exact finite ring `L=3,4,t=1/2` ratio `3`; §D `q_n(t)>0` and SOS identity. Output `checks.log`: **46 PASS / 0 FAIL**; deterministic, reads no files, no external inputs.
- `the working archive` - this report.
- Public candidate submitted via `submit_public.py --wave report --slot report`; no `the public repository` edits.

## 6. Status ledger

| Statement | Status | Evidence |
|---|---|---|
| 1D Ising `D_x≤R_x(I−P_T)` exact formula | `PROVED` (quote/recheck report; exact grid) | §1, `checks.py` §A |
| `ε_X≤t^{n'}=tanh^{n'}β`; `p=1` and all polynomial `p` `(X_avg)` in 1D Ising; dyadic summability | `PROVED` | §1 (0.1), `checks.py` §A |
| 1D Ising `(BL)` failure `\|S_L\|≥L q_n(t)\to∞` for all `β>0,n` | `PROVED` (report/169, report; rechecked identity) | §1 (1.3), `checks.py` §D |
| Thermodynamic `Var(M)/E'_{2n}(M)=R_n(t)=mχ/V_m`; `C_A≥R_n(t)` | `PROVED` | §2 (0.2), `checks.py` §B/C |
| `V_2(q)` formula; `C_A≥R_1(t)\sim3/(1-t)\to∞` as `β\to∞` while Dobrushin `γ=\tanh2β<1` | `PROVED` | §2 (0.3), `checks.py` §C |
| Block fibre-Poincaré (F) and local overlap (D) for 1D Ising | `PROOF SKETCH WITH GAPS` (1D coupling/transfer-matrix proof not written in full) | §3 |
| (F)+(D)+(exponential X_avg) ⇒ `L`-uniform H2 at small β and `C_{B,j}-1` summable along dyadic tower in 1D Ising | `PROVED-CONDITIONAL` | §3, report Thm 3.1 algebra |
| Actual 4D SU(2) Wilson `(BL)`, `(X_avg)`, `(H2)_diag`, mass gap | `OPEN` | unchanged, no a Clay-level result/a breakthrough claim |

*Final labels:* **PROVED** (1D Ising exponential X_avg; exact magnetization H2 lower bound/limit; exact rational checks), **PROVED-CONDITIONAL** (1D Ising L-uniform H2 and dyadic summability given (F),(D)), **PROOF SKETCH WITH GAPS** ((F),(D) for 1D Ising), **NUMERICAL** (finite rational tables), **OPEN** (actual 4D SU(2) Wilson).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
