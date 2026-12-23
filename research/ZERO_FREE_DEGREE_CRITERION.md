# Zero-free to B-degree criterion: exact spectral classification and counterexamples

**Slot:** report · **Opening 6** · **Role:** B2 Breach-Independent (independent second method)
**Date:** 2026-12-23 · **Work directory (all writes):** `[internal archive]`

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` only where a source text is restated. Every positive theorem below is exact finite-dimensional/spectral/analytic algebra or an explicit toy family; every counterexample is an abstract transfer/PF family, **never** a counterexample to actual 4D SU(2) Wilson theory. No actual-Wilson weak-coupling estimate, `(B°)`, `(B_tun)`, `E`, or mass gap is proved or refuted. **No breakthrough claim is made.**

**Independence from B1 (report).** Nothing below uses any report result. The method is: (i) exact spectral classification of the trace defect in terms of the excited ℓ_N-spectral radius (the "B-degree" quantity), (ii) exact zero-free-strip/zero-location analysis of explicit analytic positive families, (iii) product/entropy counterexamples and (iv) numerical evaluation on the known solvable Wilson-tuning comparators.

---

## 0. Verdict at a glance

1. **Exact criterion (`PROVED`, finite positive transfer matrices and trace-class positive operators).** Let `R` have eigenvalues `1=r_0 ≥ r_1 ≥ r_2 ≥ … ≥ 0`, `X_M := log Tr R^M = log(1+S_M)` with `S_M := Σ_{i≥1} r_i^M`, `c := 1/8192`, `δ := e^c−1 = 1.2207776338377×10^{-4}`, `a_* := log(1/δ) = 9.010852311502157…`, and `q_M := −M log r_1`. Define the **effective excited trace eigenvalue**
   `λ_tr := S_M^{1/M} = (Σ_{i≥1} r_i^M)^{1/M}` and the effective multiplicity `M_eff := S_M / r_1^M = Σ_{i≥1}(r_i/r_1)^M ∈ [1, d−1]` (for rank `d`). Then
   `X_M ≤ c ⇔ S_M ≤ δ ⇔ q_M − log M_eff ≥ a_* ⇔ −M log λ_tr ≥ a_*`.
   Exact identity: `q_M − log M_eff = −log S_M`. Thus the exact B-degree criterion replaces the second eigenvalue `r_1` by the ℓ_M spectral radius `λ_tr`, equivalently adds the entropy term `log M_eff`.
2. **Two-state family: the candidate is exact (`PROVED`).** If `R` has rank 2 (spectrum `{1,r}`, `0≤r<1`), then `X_M = log(1+r^M)` and
   `X_M ≤ c ⇔ q_M ≥ a_*`; `q_M = a_*` gives `X_M = c` exactly; `q_M = a_*+ε` gives `X_M = log(1+δe^{-ε}) < c`. The candidate criterion `∃ε>0: q_M ≥ a_*+ε` is therefore true and sharp for two-state families. This is exactly the report β-dependent zero-free toy (`a = q_M`, `a_*` the exact phase boundary).
3. **Finite multi-state families: naive criterion refuted (`PROVED` + `COUNTEREXAMPLE`).** For rank `d`, `q_M ≥ a_*+log(d−1)+ε` implies `X_M ≤ log(1+δe^{-ε}) < c` (sufficient), and the threshold is sharp (`a_*+log(d−1)`) when all `d−1` excited eigenvalues coincide. The naive criterion `q_M ≥ a_*+ε` is **necessary but not sufficient**: for every `d≥3` and every `0<ε<log(d−1)` there is an analytic, entire-in-β, positive diagonal (hence PF, self-adjoint, reflection-positive) family with compact-substrip spectral gap and `q_M = a_*+ε` but `X_M > c`. Explicitly for `d=3`, two equal excited eigenvalues at `q_M=a_*+0.3` give `X_M−c = 5.88×10^{-5} > 0`. `d=5`, four equal excited states at `q_M=a_*+1<log4` gives `X_M−c=5.76×10^{-5} >0`. For any fixed `ε>0`, choosing `d−1>e^ε` gives failure with a fixed positive zero-free strip width `atan(π/log(d−1))>0`.
4. **Even maximal zero-free strip `|Im β|<π/2` does not rescue the naive criterion (`PROVED` toy + `COUNTEREXAMPLE`).** The explicit analytic diagonal family with eigenvalues `1, r_1(β),…, r_{M−1}(β)`, `r_k(β)=exp(−k q e^{-(β−β_T)}/T)`, has `Z_T(β)=1+w+…+w^{M−1}` (`w=e^{-q e^{-(β−β_T)}}`), zeros exactly on `Im(β−β_T)=±π/2`, and is zero-free in the **maximal uniform strip `|Im β|<π/2`**. For `M=3` and `q=a_*+δ/2` (so `q>a_*` strictly), `q_M=q` but `X_T−c = 7.45×10^{-9} >0`. The infinite-rank version `eigenvalues {1,r,r²,r³,…}` has simple spectrum, `Z_T=1/(1−w)`, is zero-free in the maximal strip `|Im β|<π/2`, and its exact threshold is `a_∞ = a_*+log(1+δ)=9.010974381815…`; it fails B° for every `0<ε<log(1+δ)=1.220703×10^{-4}` despite `q_T=a_*+ε`. **So no criterion using only `q_M ≥ a_*+ε` can be valid even with maximal zero-free strip and simple spectrum for all sufficiently small `ε>0`; exactness requires `M_eff`/`λ_tr`.**
5. **Product/entropy counterexample (`PROVED` toy).** For the tensor-product transfer operator over `D` sites with single-site gap `m/N` (report), `q_T=mt` and `S=(1+e^{-mt})^D−1`; hence `q_T=a_*+0.5>a_*` passes the naive criterion while `X_T>c` once `D≥2`, and the exact threshold is `q_T ≥ log((1+δ)^{1/D}−1) = a_*+log D+δ/2+O(1/D)`. This is the sharp multi-state/entropy mechanism (numbers: `D=10: X=7.40×10^{-4}>c`; `D=8000: X=0.592`).
6. **Wilson-tuning evaluation (`NUMERICAL`/`QUOTE`; actual Wilson `OPEN`).**
   - Free massless Maxwell / free SU(2) gluons: `q_T=π=3.14159<a_*` and `X_ph=0.9847>c`, `3X_ph=2.9541>c`; both naive criterion and B° fail.
   - Massive free field at the v4 MAC box (`mT=13.5480`, `3X=2.19106×10^{-4}>c`, quoted report): `q_T=Tω_min=√((mT)^2+π^2)=13.9075>a_*=9.0109` **passes the naive criterion but B° fails** (`X_T/c=1.795`); the effective multiplicity is `M_eff=240.24` (momentum-shell entropy), and the exact required quantity is `q_T ≥ a_*+log M_eff=14.4925`. The actual free-gas B° roots are `mT=12.9728` (one photon) and `mT=14.1997` (three gluons), where `M_eff=76.47` and `252.71` respectively and `q_T` matches `a_*+log M_eff` to the quoted precision.
   - Actual Wilson: no rigorous value of `r_1/λ_0` (or `M_eff`) along the tuning is known. Fixed boxes fail B° (`v4 Prop. 108: liminf X≥log2`), but that does not logically decide the naive criterion (a cloud of ≥1/δ≈8191.5 states can satisfy it); along tuning the criterion is **OPEN** and, even if proved, is **insufficient** for B° without the entropy/excited-trace bound. The exact target is `S_M≤δ` (equivalently `q_M−log M_eff≥a_*`), i.e. trace-norm vacuum dominance of ONEBOX_TRACE_ATTACK/BTUN_SPECTRAL, not a second-eigenvalue gap.
7. **report survey integration.** The verified external survey finds no 4D weak-coupling input closing `(B°)`, `(B_tun)`, `E`, or a second-eigenvalue/entropy bound (see §7). All relevant external one-box/purity/LSI results are lower-dimensional, fixed-spacing, conditional, or `CLAIMED`/unrefereed; none changes the classification or the `OPEN` status here.

---

## 1. Setting, conventions, and provenance

`QUOTE`/conventions from `B_ALONG_TUNING` (report), `ONEBOX_TRACE_ATTACK` (report), `BTUN_SPECTRAL` (report), `X_PINNED_BOX` (report): for a spatial torus `s`, `T_s(β) ≥ 0` is the Wilson transfer operator, `R_s:=T_s/‖T_s‖` (positive self-adjoint, trace class for `T≥3`), eigenvalues `1=r_0≥r_1≥…≥0` (strictly positive top at `β>0`). With transfer power `M` (called `T` in B_ALONG_TUNING/ONEBOX_TRACE and `N` in the candidate of report R5),
```
X_M := log Tr R_s^M = log(1 + S_M),  S_M := Σ_{i≥1} r_i^M ≥ 0,
q_M := -M log r_1 = -M log(λ_1/λ_0) = t E_1   (at a tuned box t = T/N, E_1=-N log r_1).
```
**Reading of the report R5 candidate.** report R5 writes `−N log(λ_1(β_N)/λ_0(β_N)) ≥ a_*+ε`; this is the quantity `q_M` at the witnessing transfer length `M` (in the report toy `Z_N=Tr R^N` at `β_N=log N`, `q_N=a N e^{-β_N}=a`). We use `M` below to avoid collision with the cutoff `N`; all results are statements about `q_M` at the tuned box.

Constants (90-digit `Decimal`, checks A1-A9):
```
c        = 1/8192                      = 0.0001220703125
δ        = e^c - 1                     = 1.2207776338377107628e-4
a_*      = -log δ = log(1/(e^c-1))     = 9.010852311502157264
a_∞      = a_* + log(1+δ)              = 9.010974381814657264
a_M      = (M°) two-state threshold     = 9.011035400209525648  (a_M-a_*=1.830887e-4)
log 8192 - a_* = 1/16384 + 1/(24·8192²)+O(8192^{-3}) = 6.10358e-5.
```
`(B°)` is `X_M ≤ c` (`QUOTE B_ALONG_TUNING (1.1)`); the exact trace form is `S_M≤δ` (`QUOTE ONEBOX_TRACE_ATTACK (0.3)`), with `D_{N,T}=S_M`.

---

## 2. Exact spectral criterion ("B-degree" theorem) - `PROVED`

**Theorem 1 (exact trace criterion).** Let `R` be a positive self-adjoint trace-class operator with eigenvalues `1=r_0≥r_1≥…≥0` (finite rank `d` or trace class; `S_M<∞`). For every integer `M≥1`:
```
X_M ≤ c  ⇔  S_M ≤ δ  ⇔  -M log S_M^{1/M} ≥ a_*  ⇔  q_M - log M_eff ≥ a_*,
```
where `λ_tr:=S_M^{1/M}` and `M_eff:=S_M/r_1^M∈[1,∞)` (`M_eff∈[1,d−1]` in finite rank `d`); moreover `q_M−log M_eff = −log S_M`.

*Proof.* `e^{X_M}=1+S_M`, so `X_M≤log(1+δ)=c ⇔ S_M≤δ`. `S_M≤δ ⇔ S_M^{1/M}≤δ^{1/M}=e^{-a_*/M} ⇔ −M log S_M^{1/M}≥a_*`. Since `M_eff=S_M e^{q_M}` (because `e^{q_M}=r_1^{-M}`), `q_M−log M_eff=−log S_M`. ∎

**Corollary 1 (sandwich/entropy).** `r_1 ≤ λ_tr ≤ (d−1)^{1/M} r_1`; hence `q_M−log(d−1) ≤ −M log λ_tr ≤ q_M`. The exact criterion is the lower end `−M log λ_tr≥a_*`; the candidate criterion is the upper end `q_M≥a_*+ε`. They coincide only when `M_eff=1`, i.e. a single excited state (two-state spectrum), or more generally when `log M_eff≤ε`.

**Corollary 2 (general necessary/sufficient bounds).**
- Necessary (all ranks, including infinite): `X_M≤c ⇒ q_M≥a_*`. Equivalently `q_M<a_* ⇒ X_M>c`.
- Sufficient: `q_M≥a_*+log(d−1)+ε ⇒ X_M≤log(1+δe^{-ε})<c`.
- Exact finite-`d` criterion: `S_M≤δ`, or `q_M−log M_eff≥a_*`. For `d=2`: `X_M≤c ⇔ q_M≥a_*` exactly.

**Corollary 3 (`(M°)` threshold, two-state).** With `ψ_M=2X_M−X_{2M}=log((1+u)^2/(1+u^2))`, `u=r^M`, `ψ_M≤1/4097 ⇔ u≤u_M:=(1−√(1−η²))/η`, `η=e^{1/4097}−1`, i.e. `q_M≥a_M=9.0110354002…` (`a_M>a_*`, checks A9). The general multi-state `(M°)` has the same entropy dependence through `S_M` and `S_{2M}`.

---

## 3. Two-state analytic PF families - `PROVED`

**Proposition 2.** Let `R(β)` be a holomorphic `2×2` positive self-adjoint (or entrywise-positive primitive) family on a strip, eigenvalues `λ_0(β)>λ_1(β)≥0` for real `β`; at any real `β` with `r:=λ_1/λ_0∈[0,1)` and transfer power `M`:
```
X_M = log(1+r^M),   q_M = -M log r.
X_M≤c ⇔ q_M≥a_*;   q_M=a_*+ε ⇒ X_M=log(1+δe^{-ε})<c;   q_M=a_*-ε ⇒ X_M>c.
```
*Proof.* `Tr R^M=λ_0^M(1+r^M)`; monotonicity of `x↦1+x`. ∎

**Consistency with the report zero-free toy (`PROVED`/`QUOTE`).** earlier working reports/report use `R(β)=diag(1,exp(−a e^{-β}))` (or its symmetric `2×2` realization with the same eigenvalues), `Z_N=Tr R(β)^N=1+exp(−aN e^{-β})`; at `β_N=log N`, `X_N=log(1+e^{-a})` and `q_N=a`. Hence `q_N≥a_* ⇔ a≥a_* ⇔ X_N≤c`: the report toy saturates the exact two-state criterion, and `a_*` is precisely the edge/gap constant (not a zero-free-strip constant). In report's critical tuning `β_T=c_G log T` (`c_G=11/(3π²)=0.3715110067`, `δ_*trip=11/(6π)=0.5835681247`), at `T_0=t_0T`, `q_{T_0}=t_0`, so `X_{T_0}≤c ⇔ t_0≥a_*` - the same `a_*` appears (checks F1-F3).

---

## 4. Multi-state classification and counterexamples

### 4.1 Finite rank `d` - `PROVED`

**Theorem 3.** Let `R` be positive self-adjoint of rank `d` with eigenvalues `1=r_0≥r_1≥…≥r_{d−1}≥0` and `S_M=Σ_{i=1}^{d−1}r_i^M`.
1. `log(1+r_1^M) ≤ X_M ≤ log(1+(d−1)r_1^M)`.
2. `q_M≥a_*+log(d−1)+ε ⇒ S_M≤δe^{-ε}` ⇒ `X_M≤log(1+δe^{-ε})<c`.
3. Exact threshold when all excited eigenvalues equal `r_1=…=r_{d−1}`: `X_M=log(1+(d−1)e^{-q_M})`, so `X_M≤c ⇔ q_M≥a_*+log(d−1)`.
4. For every `d≥3` and every `0<ε<log(d−1)`, the choice `r_1=…=r_{d−1}=e^{-(a_*+ε)/M}` has `q_M=a_*+ε` and `S_M=(d−1)δe^{-ε}>δ`, hence `X_M>c`. **Naive criterion refuted for every `d≥3`.**

*Proof.* `S_M≥r_1^M` and `S_M≤(d−1)r_1^M`; `log(1+x)` increasing; for (4) `(d−1)e^{-ε}>1`. ∎

**Analytic realization with compact-strip gap (`PROVED` toy/PF).** For `q_M:=q` fixed, let `R_T(β)=diag(1, r(β),…,r(β))` (`d−1` copies), `r(β):=exp(−q e^{-(β−β_T)}/T)`, `T=M`. `R_T` is diagonal positive, entire in `β`, PF/reflection-positive for real `β`; on every compact substrip `|Re β|≤B, |Im β|<π/2` its spectral gap is uniform (for fixed `T`), and at `β=β_T`, `r^T=e^{-q}`, `q_T=q`, `X_T=log(1+(d−1)e^{-q})`. Zeros of `Z_T=1+(d−1)e^{-q e^{-(β−β_T)}}` lie at `Im(β−β_T)=±atan(π/log(d−1))` (`d=3`: `1.353639845<π/2`; exact check D6-D7). Thus with `d=3`, `q=a_*+0.3`, `X_T−c=5.88×10^{-5}>0` (check C1); for any fixed `ε>0` take `d−1>e^ε`, strip half-width `atan(π/log(d−1))>0`.

### 4.2 Maximal zero-free strip `|Im β|<π/2` - still refuted (`PROVED` + `COUNTEREXAMPLE`)

**Proposition 4 (geometric-tower family).** Let `M∈{2,3,…}` (number of excited levels `k=1,…,M−1`) and define diagonal positive `R_{M,T}(β)=diag(1,r_1(β),…,r_{M−1}(β))` with
```
r_k(β) := exp( − k q e^{-(β−β_T)} / T ),   q>0 fixed.
```
Then `R_{M,T}` is entire in `β`, diagonal positive (PF, reflection-positive), with simple spectrum for real `β`; `Z_{M,T}(β)=Tr R^T=1+w+…+w^{M−1}=(1−w^M)/(1−w)` where `w=e^{-q e^{-(β−β_T)}}`. Its zeros solve `w^M=1`, `w≠1`, equivalently `e^{-(β−β_T)}=−2πij/(Mq)` (`j=1,…,M−1`), i.e. `Im(β−β_T)=±π/2` exactly; hence `Z_{M,T}` is **zero-free in the maximal uniform strip `|Im(β−β_T)|<π/2`**. At `β=β_T`: `q_T=q` and `X_T=log(1+Σ_{k=1}^{M−1}e^{-kq})`.
- For `M=3`: `S=e^{-q}+e^{-2q}`; at `q=a_*+δ/2`, `X_T−c=7.44899×10^{-9}>0` (check D3). The exact threshold solves `w+w²=δ`: `a_3=9.010974367…`, `a_3−a_*=1.220554×10^{-4}<log(1+δ)` (checks D4-D5).
- Infinite geometric tower `R_T(β)=diag(1,r(β),r(β)^2,…)` (simple spectrum `r^k`, `r(β)=exp(−q e^{-(β−β_T)}/T)`), `Z_T=1/(1−w)` analytic and zero-free in `|Im(β−β_T)|<π/2` (poles on the boundary `Im=±π/2`), trace-class on compacts; `q_T=q`, `S=e^{-q}/(1−e^{-q})`; exact threshold `q≥a_∞=a_*+log(1+δ)=9.010974381815…`. For every `0<ε<log(1+δ)=1.220703×10^{-4}`, `q_T=a_*+ε` satisfies the naive criterion but `X_T>c` (checks A7-A8, D9-D10).

**Consequence (`PROVED`).** Even restricting to analytic entire PF families with maximal zero-free strip `π/2`, compact-substrip gap, simple spectrum, and `q_M≥a_*+ε` for a fixed `0<ε<1.22×10^{-4}`, B° fails. No purely second-eigenvalue criterion with `a_*+ε` can hold as stated for all `ε>0`; the exact threshold is shifted by `log M_eff` and can exceed `a_*` by up to `log(1+δ)` even in the maximal-strip simple-spectrum class (arbitrarily larger with multiplicity).

**Zero-free-width trade-off (`PROVED` for the equal-multiplet family).** For `d−1=M` equal excited eigenvalues `r(β)=exp(−q e^{-(β−β_T)}/T)`, zeros are at `Im(β−β_T)=±w_*(M)`, `w_*(M)=atan(π/log M)` (`M=2: 1.353640`, `M=10: 0.938306`, `M=10^6: 2.236×10^{-1}`; checks D6, D8). Hence a fixed zero-free strip width `w∈(0,π/2)` in this family forces `M≤exp(π/tan w)`, but for every fixed `w<π/2` this still allows `M≥2` and hence naive-criterion failure for `0<ε<log M`; only `w=π/2` forces the two-state case in this family. General multi-state strip-entropy trade-off beyond this explicit family is `OPEN` (cf. Herglotz transport constants, report §3 / Opening 7).

### 4.3 Infinite spectra / spectral clouds - `PROVED` formula + explicit product counterexample

**Counting-function representation (`PROVED`, standard Stieltjes).** For compact positive `R` with eigenvalues `r_i↓0` (finite `S_M`) and `ν(t):=#{i≥1: r_i>t}`,
```
S_M = Σ_i r_i^M = M ∫_0^1 t^{M-1} ν(t) dt,    q_M = -M log r_1.
```
The candidate `q_M≥a_*+ε` says only `ν(t)=0` for `t>e^{-(a_*+ε)/M}`; it gives no bound on `ν(e^{-a_*/M})`. Exact condition remains `S_M≤δ`; a simple sufficient condition is `q_M−log ν(r_1)≥a_*+ε` (since `S_M≤ν(r_1)r_1^M≤δe^{-ε}`), and the exact entropy-corrected quantity is `M_eff=S_M/r_1^M`.

**Product/tensor-power family (`PROVED` toy; report structure).** Take `D` sites with single-site transfer matrix eigenvalues `1, e^{-m/N}`, transfer power `T=Nt` (cutoff `N`, physical time `t`). Then `R=diag(1,e^{-m/N})^{⊗D}` has `q_T=mt`, and exactly
```
S_T=(1+e^{-mt})^D - 1,   X_T = D log(1+e^{-mt}),   M_eff = e^{mt}[(1+e^{-mt})^D-1].
```
For `q_T=mt=a_*+0.5`, `D=2` gives `X=1.4808×10^{-4}>c`; `D=10`: `7.404×10^{-4}`; `D=8000`: `0.5923` (check E). Exact B° threshold:
`q_T ≥ q_D := −log((1+δ)^{1/D}−1) = a_*+log D + δ/2 + O(1/D)`
(check E: `D=10,100,1000` give `q_D−a_*=2.302640, 4.605231, 6.907816` vs `log D=2.302585, 4.605170, 6.907755`). This is the exact entropy/free-energy shift `log D`; it matches report eq. (0.10) (`X=(2Nt)^3 log(1+e^{-mt})→∞`) and ONEBOX_TRACE_ATTACK (3.1) `E_k≥t^{-1}log(k/δ)`.

---

## 5. Evaluation along the actual Wilson tuning

### 5.1 What the criterion tests at a tuned box (`PROVED` translation; actual values `OPEN`)

At a tuned box of physical time `t=T/N≤t0`, `q_T=-T log r_1=t E_1` where `E_1=-N log r_1` is the physical gap (`QUOTE ONEBOX_TRACE_ATTACK §2`). The candidate `q_T≥a_*+ε` is therefore the single-state gap condition `t E_1≥a_*+ε` (equivalently `E_1≥(a_*+ε)/t`). The exact B° condition is `t∫e^{-tE}dν(E)≤δ` (`QUOTE ONEBOX_TRACE_ATTACK (0.5)`), whose necessary consequences are `t E_k≥log(k/δ)` for all `k≥1` and `ν(E)≤δe^{tE}` (`QUOTE`; e.g. `log(2/δ)=9.70400`, `log(6/δ)=10.80261`). The single-state gap `q_T≥a_*+ε` is strictly weaker: it says nothing about `k≥2` or the density. Our exact criterion says the minimal repair is `q_T−log M_eff≥a_*`, i.e. `tE_1≥a_*+log M_eff`, equivalently the excited trace `S_T≤δ`.

### 5.2 Solvable comparators (`NUMERICAL`; quoted inputs from report X_PINNED_BOX)

- **Free massless Maxwell / free SU(2) gluons** on `(2T)^3×T`: lowest spatial momentum `|k|=π/T`, so `q_T=T·ω_min=π=3.14159<a_*`; `X_ph=0.9847026005>c`, `3X_ph=2.9541078015>c`; the lowest shell alone contributes `12[−log(1−e^{-π})]=0.530105>c`. `M_eff=S_ph e^π=38.81`, exact required `q≥a_*+log M_eff=12.6695≫π`. Both the criterion and B° fail, consistently.
- **Massive free fields** on `(2T)^3×T` (no zero mode, spatial momentum `|k|≥π/T`): `q_T=Tω_min=√((mT)^2+π^2)` (`NUMERICAL`, checks G4-G5 using quoted `mT` roots from report). Table:

| box / gas | `mT` | `q_T=√(mT²+π²)` | `X_T` | `M_eff` | `a_*+log M_eff` | verdict |
|---|---:|---:|---:|---:|---:|---|
| 1 photon, `X=c` root | 12.9728 | 13.3478 | `1.22078×10^{-4}=c` | 76.47 | 13.3478 | exact equality (consistency) |
| 3 gluons, `3X=c` root | 14.1997 | 14.5431 | `1.22078×10^{-4}=c` | 252.71 | 14.5431 | exact equality (consistency) |
| v4 MAC box `m=Δ, t1=20t0` | 13.5480 | 13.9075 | `2.19106×10^{-4}` | 240.24 | 14.4925 | **naive criterion passes (`q>a_*` by 4.90), B° fails (`X/c=1.795`)** |

This v4-box row is a concrete, physically motivated **false positive** of the naive criterion: the momentum-shell entropy (`M_eff=240`) shifts the required threshold from `a_*=9.01` to `14.49`, and the exact single-state gap `13.91` lies between. For actual tuned Wilson, `mT≈13.55` is only a massive-free illustration (not a Wilson theorem); the point is structural: a single-state gap at `a_*` does not control the thermal trace once density of states/multiplicity is present.
- **Fixed box, weak coupling (`QUOTE` v4 Prop. 108):** `liminf_{β_W→∞} X_{(2T)^3}(T;β_W)≥log2>c` for every fixed `T≥3`, so no fixed box can witness B°. This does **not** logically refute the naive criterion at fixed box: `X≥log2` and `q_T≥a_*+ε` coexist whenever the finite spatial-lattice transfer dimension `d_T ≥ S_T e^{q_T} ≥ e^{a_*}≈8191.5` (check G6); the criterion is simply blind to the spectral cloud.
- **Actual tuned Wilson transfer spectrum:** `r_1(T0;β_N)`, `M_eff`, and `S_{T0}` are unproved at every tuned box. `AF_UNIFORM` (report) shows scalar running/asymptotic-freedom bounds do not determine the thermal trace (two positive completions with identical running have opposite `X`); the same freedom changes spectral multiplicity. Thus the criterion's LHS is **not evaluable from known Wilson inputs**, and the exact target remains the open one-box trace bound `X_{(2T0)^3}(T0;β_N)≤c` (`QUOTE B_ALONG_TUNING`, `ONEBOX_TRACE_ATTACK`, `BTUN_SPECTRAL`). **Verdict: `OPEN` for actual Wilson; no breakthrough claim is made.**

### 5.3 Consequence for proof strategies (`PROVED` logic)

1. Proving the naive criterion `q_T≥a_*+ε` along the tuning **would not imply** `(B_tun)`/B°: the counterexamples of §4 (including maximal-strip, simple-spectrum, and product families) show an additional entropy/excited-trace hypothesis is logically necessary.
2. Conversely `(B_tun)` does imply `q_T≥a_*` at every witnessing box (Corollary 2), so the naive quantity is a valid *necessary* test; failure would refute B°, but passing is not sufficient.
3. The correct scalar spectral target replacing the candidate is `q_T−log M_eff≥a_*`, equivalently `−T log λ_tr≥a_*`, equivalently `Σ_{j≥1}e^{-tE_j}≤δ` (`S_T≤δ`), or the gap+density/gap+short-time-trace criteria of ONEBOX_TRACE_ATTACK §4 and BTUN_SPECTRAL §2-3 (which remain `OPEN` for Wilson).

---

## 6. Reproducible checks (`checks.py` → `checks.log`, 63 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, 90-digit `Decimal` for constants/algebra and float complex arithmetic for zero locations. Sections:
- **A:** `δ, a_*, a_∞, a_M`, 80-digit identities, quoted-value agreement, `log8192−a_*` expansion.
- **B:** two-state exact threshold around `a_*` for `M=1,2,3,5,10,20,50,100`, and `X=log(1+δe^{-ε})`.
- **C:** finite multi-state equal-multiplet failures (`d=3,5`), thresholds `a_*+log(d−1)`, 60 random spectra verifying `(q−log M_eff≥a_*)⇔(X≤c)`, sandwich bounds, sufficient bound.
- **D:** geometric family zeros on `Im β=±π/2`; maximal-strip counterexamples (`M=3`, infinite tower), non-maximal equal-doublet width `atan(π/log2)`, exact zero residual `3.9×10^{-16}`, `w_*(M)` table.
- **E:** product family `S=(1+e^{-q})^D−1` failures and exact threshold `q_D`.
- **F:** consistency with report zero-free toys, `c_G=11/(3π²)`, `δ_*trip=11/(6π)`.
- **G:** Wilson comparators: free Maxwell `q=π`, `X_ph`, lowest shell, massive-free thresholds and v4 false positive, `1/δ=8191.5`.

Run: `cd [internal archive] && python3 checks.py`.

---

## 7. Integration of report verified external survey (no new input)

From `[internal archive]` (verified 2026-12-23 snapshot, 97 PASS checks):
- **No external 4D weak-coupling estimate closes `(B°)`, `(B_tun)`, `E`, `(H1)`, `(H2)`, `(WL)`, or a second-eigenvalue/entropy bound.** One-box/purity reductions (Smith Zenodo 24094979, One Cube `hexagon:2610.00341v7`, v4 six-author `10.20944/preprints202611.1282.v4`, da Silva Jr Zenodo 25508176, Rémondière Zenodo 24287758, Maloney Zenodo 24628312, George Zenodo 23227070, Agience/Sessford, arhancanli) all leave the weak-coupling seed/open inequality as input; arhancanli is WIP with internal AI referees only and no licence (`CLAIMED`, cite only).
- **Purity bootstrap lineage** (OpenAI Haldane Sept 24 2026; Grover arXiv:2611.07400; rStation papers #2/#4/#10/#11/#20, AI-generated, no explicit licence, `CLAIMED`/unrefereed; Francescato 3D SU(2) `hexagon:2612.00919v3`,`2612.03348v2`) gives finite-size purity/density criteria in lower dimensions/fixed spacing, not 4D weak-coupling `q_T` or `M_eff` bounds.
- **Strong coupling / LSI / constructivity**: Osterwalder-Seiler, Shen-Zhu-Zhu, Piazza-Shen arXiv:2610.35286, Shen arXiv:2611.39042, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849 (twisted `R²×T²`), Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2, 2611.00369v2, CC-BY-4.0), `balaban-lean` (S. Armstrong, Apache-2.0), bharathsrivats strong-coupling area-law Lean (Apache-2.0), ColinBundschu/mass-gap (Apache-2.0), Aronow-Lopatto 3D SU(2) (`hexagon:2610.00512v1`, CC-BY-4.0): none gives a 4D weak-coupling one-box or multiplicity/density bound.
- **Existence/statement-fidelity context only**: OpenAI Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique infinite-volume limit, no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, **cite only; no files copied**; SU(2), subsequential, one observable); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) (no mass-gap proof; full build axioms standard); KITP Yang-Mills Working Group statements 3-4 (Nov 9/Nov 25 2026); humanise PR #339 and Armstrong `yang-mills-informalization` (Apache-2.0), Hairer `humanise-yang-mills` (CC-BY-4.0), AIdevsmartdata `yang-mills-lean-statement` (Apache-2.0), Cohen "One phase or many?" - statement/review architecture only, no gap input.
- **No usable external shortcut** for Opening 6; our exact classification and counterexamples are self-contained and do not rely on any unverified external claim.

---

## 8. OPEN items and blockers

1. **Actual Wilson `q_T`, `T E_1`, `M_eff`, `S_T` along the tuning:** `OPEN`; no rigorous second-eigenvalue, density, or excited-trace estimate at any witnessing tuned box. Proving `(B_tun)`/`E` remains the one-box thermal-trace problem (`OPEN`).
2. **Exact criterion for actual Wilson:** `OPEN`; even if `q_T≥a_*+ε` were proved along tuning, B° would still require `q_T−log M_eff≥a_*` or an independent `S_T≤δ` bound. Proving such an excited-trace/spectral-density bound is `OPEN`.
3. **General strip-width/entropy trade-off for arbitrary analytic PF families:** `OPEN` beyond the explicit `w_*(M)=atan(π/log M)` equal-multiplet family; comparing with Opening 7 Herglotz/transport constants could give a quantitative strip-width→`M_eff` bound, not attempted here.
4. **Higher-rank/complex-zero configurations:** our counterexamples cover self-adjoint positive (reflection-positive) spectra; non-self-adjoint PF matrices with complex subleading eigenvalues and cancellations are left `OPEN` (not needed for Wilson transfer positivity, where the operator is positive self-adjoint).
5. **No breakthrough breakthrough; Clay status unchanged** (report: Clay Unsolved snapshot 2026-12-23).

---

## 9. Credits and licences (as required)

Internal sources used read-only: `research/B_ALONG_TUNING.md` (report), `research/ONEBOX_TRACE_ATTACK.md` (report, exact spectral form and product counterexample), `research/BTUN_SPECTRAL.md` (report), `research/X_PINNED_BOX.md` (report, free-gas thresholds), `research/AF_UNIFORM.md` (report), `research/ZERO_FREE_GAP_LEMMA.md` (report), `[internal archive]` (report, β-dependent zero-free toy and `a_*`), `[internal archive]` (report, critical-strip toy), `[internal archive]` (R5 card), `[internal archive]` (synthesis note), `[internal archive]`, `[internal archive]`, `[internal archive]`.

External credits (via report verified survey; no external file copied): Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11; OpenAI, `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file); KITP Yang-Mills Working Group statements 3 and 4 (Nov 9 and Nov 25, 2026); M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` and Hexagon `2611.00321v2`, `2611.00369v2` (Apache-2.0/CC-BY-4.0); A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); P. M. Aronow and P. Lopatto, Hexagon `2610.00512v1` (CC-BY-4.0); T. Grover arXiv:2611.07400; OpenAI Haldane gap preprint (Sept 24, 2026); rStation papers #2/#4/#10/#11/#20 (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, no explicit licence, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only, WIP); Smith Zenodo 24094979; One Cube/Hexagon `2610.00341v7` (CC-BY-4.0); v4 six-author `10.20944/preprints202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); J. G. George Zenodo 23227070 (CC-BY-4.0); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; `scottnarmstrong/balaban-lean` and `yang-mills-informalization` (Apache-2.0); Hairer `humanise-yang-mills` (CC-BY-4.0); bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0); Cohen "One phase or many?". All external claims are `CLAIMED`/unrefereed as recorded in report; none is used as a proof input here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
