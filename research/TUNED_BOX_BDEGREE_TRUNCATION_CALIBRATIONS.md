# Tuned-box B-degree: entropy-gap frontier, truncation stability, and certified calibrations

**Public report (report, Campaign C05, Proof/Breach P2).** All statements below are labelled `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, or `OPEN`. Finite-spectrum/model-class theorems are not actual 4D SU(2) Wilson theorems. Actual 4D SU(2) Wilson `B°`/`(B_tun)`/mass gap remains `OPEN`; no Clay or top-tier/a breakthrough claim is made.

## 0. Verdict at a glance

1. **Exact tuned-box identity (`PROVED`).** At a pinned principal box (spatial side `2Ns`, time `T=Ns`, tuned coupling, normalized positive self-adjoint transfer spectrum `1=r_0>r_1≥r_2≥…≥0`), put `S_T:=Σ_{j≥1}r_j^T`, `q_T:=-T log r_1`, and `M_eff(T):=Σ_{j≥1}(r_j/r_1)^T`. Then
   \[
   S_T=e^{-q_T}M_{\rm eff}(T),\qquad d_B(T):=-\log S_T=q_T-\log M_{\rm eff}(T),
   \]
   and with `δ=e^{1/8192}-1`, `a_*=\log(1/\delta)=9.010852311502157306…`,
   \[
   B^\circ(T)\iff X_T:=\log(1+S_T)\le 1/8192\iff S_T\le\delta\iff q_T\ge a_*+\log M_{\rm eff}(T).
   \]
   If the lightest excitation is a rest particle of mass `m_phys`, then `q_T=τm_phys` (`τ=s` physical time), so the exact tuned-box threshold is `τm_phys ≥ a_*+\log M_eff`; the single-gap margin `a_*` is exact only when `M_eff=1`. A finite-window bipartition gives an exact necessary test (`m_K>e^{q_T-a_*}` fails) and sufficient test (`m_K+tail≤e^{q_T-a_*}` passes).

2. **New truncation-stability theorem (`PROVED`, sharp).** For two normalized positive self-adjoint trace-class operators with `‖R−R̃‖_1≤ε`, `|Tr R^T−Tr R̃^T|≤Tε` (sharp for every `T`). For a positive spectral tail with `ρ:=r_{K+1}`, `p≥1`, `T≥p`, `Σ_{j>K}r_j^T≤ρ^{T−p}Σ_{j>K}r_j^p` (sharp, attained by a flat tail). Consequently a certified B° decision at the tuned box needs a trace-norm error `ε=o(1/T_N)=o(1/N)` for a general perturbation, while a positive `ℓ^p`/energy tail improves the requirement by the factor `ρ^{T−p}≈e^{-sE_*}`. Explicit spectral truncations with `ε=O(1/T)` flip the B° verdict (`COUNTEREXAMPLE`, §2.3). This is the transfer-operator counterpart of additive single-plaquette truncation (Lemma T, report) and is directly usable by adaptive-certification engines.

3. **Exact composition law and bounded-margin obstruction (`PROVED` / `COUNTEREXAMPLE`).** For a tensor product of `D` two-state transfer factors with edge gap `q`, `X_T=D\log(1+e^{-q})`, so B° holds iff `q≥q_D:=-\log((1+\delta)^{1/D}-1)`, with exact expansion
   \[
   q_D=a_*+\log D+\frac c2-\frac{c}{2D}+O(D^{-2}),\qquad c=1/8192.
   \]
   (The `O(1)` constant is `c/2`; the printed `δ/2` in report differs by `δ/2−c/2=3.7×10^{-9}`.) For every integer `d≥2` there is an entire positive self-adjoint PF analytic family (eigenvalues `1` and `r(β)` with multiplicity `d−1`, physical gap `m`, zero-free strip half-width `arctan(π/\log(d−1))`) with B° iff `τm≥a_*+\log(d−1)`. Thus for any fixed edge margin `τm>a_*`, choosing `d>1+e^{τm-a_*}` gives failure; with volume-growing `d_N=N^3+1`, B° fails at every fixed tuned box for all large `N` despite a uniform positive physical gap. This is an abstract analytic PF obstruction, not a local lattice gauge theory or 4D Wilson counterexample.

4. **Certified 2D SU(2) calibration (`PROVED` formula, `NUMERICAL` high-precision/table).** In the exact 2D SU(2) principal limit, `X_2D(q)=\log\sum_{m\ge0}\exp(-q\,m(m+2)/3)` with `q=2κs^2`. The B° root is `q_*=9.0108526119211074515…`, `q_*−a_*=3.0041895014543255×10^{-7}`, and `M_eff(q_*)=1.000000300418995…`, verifying `q_*−a_*=\log M_eff(q_*)` to 60 digits. Finite-`N` lattice transfer ratios `r_m(β_N)=b_m(β_N)^{2Ns}`, `b_m=I_{m+1}/I_1`, with `β_N=(3/(2κ))N^2`, converge to this limit (`q_T−q_*∼3.006/N^2`; `X_N<c` at `s=s_*` for `N=2,4,8,16`).

5. **Certified free-gas calibrations (`NUMERICAL`, 12-digit accuracy with truncation control).** For `N_s` free massive scalar species on `(2s)^3×s` including the zero mode, the exact thresholds `μ_*=s m_*` solving `N_s X_1(μ)=1/8192` are
   `12.237453098657` (`N_s=1`), `13.014485092028` (`2`), `13.466696112925` (`3`), `14.236188856477` (`6`); in each case `q_*=μ_*=a_*+\log M_eff` with `\log M_eff=3.226600787155, 4.003632780525, 4.455843801423, 5.225336544975`. The no-zero-mode cases (e.g. six polarizations, `μ_*=14.199734783108`) have actual edge `q_T=√(μ_*^2+π^2)=14.5446…`, not `μ_*`. Free Maxwell has `q=π<a_*`, `X=0.9847026>c`, `M_eff=38.81`; both criterion and B° fail.

6. **Free/actual-Wilson scope.** No actual 4D SU(2) Wilson transfer ratio, `M_eff`, or `τm_phys` bound at a weak-coupling tuned box is proved or refuted here. The exact missing inputs remain `(U1)` (uniform finite-cutoff profile) or `(U2a)/(U2b)` (renormalized fixed-box/large-box spectral profile); `(B_tun)⇒E` is `PROVED-CONDITIONAL` on those, as in cited prior work.

## 1. Exact tuned-box B-degree identity and finite-window test

Let `R` be a positive self-adjoint trace-class operator with simple top eigenvalue `1` and sorted eigenvalues `1=r_0>r_1≥r_2≥…≥0`. For an integer transfer power `T≥1` (at a pinned principal box `T=T_N=Ns`), define
\[
S_T:=\sum_{j\ge1}r_j^T,\quad X_T:=\log\operatorname{Tr}R^T=\log(1+S_T),\quad q_T:=-T\log r_1,\quad M_{\rm eff}(T):=\sum_{j\ge1}(r_j/r_1)^T.
\]
At the pinned box `r_j^T=e^{-sE_j}` with `E_j=-N\log r_j`, so `q_T=sE_1`, and `M_eff(T)=Σ_j e^{-s(E_j-E_1)}≥1`.

**Theorem 1.1 (exact identity; `PROVED`).** With `c=1/8192`, `δ=e^c−1`, `a_*=−\log δ`,
\[
S_T=e^{-q_T}M_{\rm eff}(T),\qquad d_B(T):=-\log S_T=q_T-\log M_{\rm eff}(T),\qquad
B^\circ(T)\iff S_T\le\delta\iff q_T\ge a_*+\log M_{\rm eff}(T).
\]
Moreover `B°⇒q_T≥a_*`; if the excited spectrum has at most `d−1` states then `q_T≥a_*+\log(d−1)` is sufficient (with strict margin if `q_T≥a_*+\log(d−1)+ε`); both follow from `1≤M_eff≤d−1`. For fixed `q_T`, B° holds iff `M_eff≤e^{q_T−a_*}`; the critical multiplicity is `M_crit(q)=e^{q-a_*}`.

*Proof.* `Tr R^T=1+\sum_{j≥1}r_j^T`; `X_T≤c⇔S_T≤e^c−1=δ⇔−\log S_T≥\log(1/δ)=a_*`. Since `S_T=r_1^T Σ_{j≥1}(r_j/r_1)^T=e^{-q_T}M_eff`, the identity and equivalence follow. `1≤M_eff≤\sum_{j=1}^{d-1}1=d-1`. ∎

**Corollary 1.2 (finite-window bipartition; `PROVED`).** For `K≥1`, put `m_K:=Σ_{j=1}^K(r_j/r_1)^T` (with `m_K≥1`) and `t_K:=M_eff−m_K≥0`. Then:
- if `m_K>e^{q_T−a_*}`, then B° fails (using only the first `K` excited levels);
- if `m_K+t_K≤e^{q_T−a_*}`, then B° holds.
For `K=1` (`m_1=1`) this recovers `q_T≥a_*+\log(1+t_1)`; for `K=d−1` exact rank it is the full criterion.

**Physical reading (`τm_phys`).** If the lowest excited state is a rest particle of mass `m_phys` at a box with physical time extent `τ=s` (lattice spacing `1/N`, `T_N=Ns`), then `E_1=m_phys` and `q_T=τm_phys`. Theorem 1.1 then reads `τm_phys≥a_*+\log M_eff`. At a general free-gas or interacting box the edge variable is `q_T=τE_1` (lowest excitation energy), which is `τm_phys` only when `E_1=m_phys`.

## 2. Truncation stability and the tuned-box budget

### 2.1 General trace-norm perturbation (`PROVED`, sharp)

**Theorem 2.1.** Let `R,R̃` be positive self-adjoint trace-class operators with top eigenvalue `1`, spectra `1=r_0>r_1≥…` and `1=r̃_0>r̃_1≥…`. Then for every integer `T≥1`,
\[
\big|\operatorname{Tr}R^T-\operatorname{Tr}\widetilde R^T\big|
\le \sum_{j\ge0}|r_j^T-\widetilde r_j^T|
\le T\sum_{j\ge0}|r_j-\widetilde r_j|=T\,\|R-\widetilde R\|_1.
\]
The factor `T` is sharp: for rank-two spectra `r_1=1−η`, `r̃_1=1−η−ε`, the ratio `|r_1^T−r̃_1^T|/ε→T` as `η↓0`.

*Proof.* Mirsky's theorem for compact self-adjoint operators gives `Σ_j|r_j−r̃_j|=‖R−R̃‖_1`; `x↦x^T` has derivative `Tx^{T−1}≤T` on `[0,1]`. ∎

**Certified B° criterion.** If a truncation/approximation yields `S̃_T:=Σ_{j≥1}\tilde r_j^T` and a certified trace-norm error `ε`, then `S_T∈[S̃_T−Tε,S̃_T+Tε]`; hence B° is certified if `S̃_T+Tε≤δ`, refuted if `S̃_T−Tε>δ`. In B-degree form, if `|S_T−S̃_T|≤ζ<S̃_T`, then
\[
-\log\widetilde S_T-\log\!\Big(1+\frac{\zeta}{\widetilde S_T}\Big)\le d_B(T)\le-\log\widetilde S_T+\log\frac{\widetilde S_T}{\widetilde S_T-\zeta}.
\]

### 2.2 Positive tail and `ℓ^p` majorants (`PROVED`, sharp)

**Theorem 2.2.** Fix `K≥0`, let `ρ:=r_{K+1}∈[0,1)` (take `ρ=1` if `K=0`), `p≥1`, and `ε_p:=Σ_{j>K}r_j^p`. Then:
- for `T≥p`:
\[
\sum_{j>K}r_j^T\le \rho^{T-p}\varepsilon_p;
\]
- for `0<T<p`: `Σ_{j>K}r_j^T≤ε_p`.
The first inequality is sharp: for every integer `L≥1` and `ρ∈(0,1)`, the flat tail `r_{K+1}=…=r_{K+L}=ρ` gives equality `Σ_{j>K}r_j^T=ρ^T L=ρ^{T-p}ε_p` with `ε_p=Lρ^p`.

*Proof.* For `j>K`, `r_j≤ρ`; hence `r_j^T=r_j^p r_j^{T-p}≤ρ^{T-p}r_j^p` when `T≥p`. For `T<p`, `r_j≤1` gives `r_j^T≤r_j^p`. ∎

**Combined certified interval.** Suppose a finite computation certifies `K` eigenvalues with lower/upper brackets `r_j^-≤r_j≤r_j^+` (`j≤K`), a tail edge bound `ρ≥r_{K+1}`, and an `ℓ^p` tail bound `ε_p`. Then for `T≥p`,
\[
S_-:=\sum_{j=1}^K(r_j^-)^T\ \le\ S_T\ \le\ S_+:=\sum_{j=1}^K(r_j^+)^T+\rho^{T-p}\varepsilon_p.
\]
B° holds if `S_+≤δ`, fails if `S_->δ`. (If operator-norm error `η` is known instead of brackets, replace `r_j^±` by `r̃_j±η` and take `Kη` contributions.)

**Tuned-box consequence.** At `T=T_N=Ns`, a general one-step trace-norm error `ε` must satisfy `ε≤(δ−S̃_T)/T` to certify B° with margin; since `T∼N`, any scheme with `ε=Θ(1/T)` can move `S_T` by `Θ(1)`. In contrast, if the unresolved tail starts at physical energy `E_*` so `ρ≈e^{-E_*/N}`, then `ρ^{T-p}ε_p≈e^{-sE_*}\varepsilon_p`; the permissible `ℓ^p` tail is `ε_p≤e^{sE_*}(δ−S̃_T)`, an exponential improvement over the general `ε_1` bound. This is the precise sense in which a positive spectral/tail majorant replaces worst-case Lipschitz perturbation.

**Remark 2.2a (relation to additive Lemma T).** report's single-plaquette Lemma A proves the additive `L²` dual-norm error `η_N=(Σ_{n>N}(n+1)^2r_n^2)^{1/2}` for expectation of class functions. The present Theorem 2.2 is complementary: it acts on a transfer spectrum and on powers `T` with a `ρ^{T-p}` energy gain. A certification pipeline that outputs `(K, r_j^±, ρ, ε_p)` can feed directly into `S_±` above.

### 2.3 Sharp truncation-flip counterexample (`COUNTEREXAMPLE`)

Fix `T=1000` and take two-state spectra `R=diag(1,r)`, `R̃=diag(1,r̃)` with
\[
r^T=\tfrac32\delta,\qquad \widetilde r^T=\tfrac12\delta.
\]
Then `R` fails B° (`S_T=1.5δ>δ`) while `R̃` passes (`S̃_T=0.5δ<δ`), yet
\[
|r-\widetilde r|=\exp(\tfrac1T\log(\tfrac32\delta))-\exp(\tfrac1T\log(\tfrac12\delta))\approx\frac{\log3}{T}\quad(0.0011\ \text{at }T=1000),
\]
so `‖R−R̃‖_1=O(1/T)` and `Tε≈\log3`. This shows the `O(1/T)` scale in Theorem 2.1 cannot be improved for general perturbations; near-threshold margins `~δ/T` are exactly where truncation error must be controlled. For a positive tail `ℓ^p` majorant, Theorem 2.2 instead gives the exact margin stated above.

## 3. Composition law and the multiplicity obstruction

### 3.1 Tensor-product law (`PROVED`)

Let `R=R_1⊗R_2` be the normalized transfer operator of two independent subsystems. Then `Tr R^T=Tr R_1^T·Tr R_2^T`, so `1+S_T=(1+S_{1,T})(1+S_{2,T})`, `S_T=S_{1,T}+S_{2,T}+S_{1,T}S_{2,T}`. For `D` identical two-state factors with eigenvalues `(1,e^{-q/T})` per factor (edge gap `q`, `S_{1,T}=e^{-q}`),
\[
S_T=(1+e^{-q})^D-1,\qquad M_{\rm eff}(T)=e^q[(1+e^{-q})^D-1].
\]
Hence B° is equivalent to `(1+e^{-q})^D-1≤δ`, i.e.
\[
q\ge q_D:=-\log\big((1+\delta)^{1/D}-1\big)
=a_*+\log D+\frac c2-\frac{c}{2D}+O(D^{-2}).
\]
*Proof of expansion.* `e^c−1=c e^{c/2}(1+c²/24+O(c^4))`, `e^{c/D}−1=(c/D)(1+c/(2D)+O(D^{-2}))`; take logarithms. ∎

The law makes the entropy cost exact: a fixed per-factor gap margin `q−a_*` supports at most `D≤e^{q−a_*}` factors if `q` is not increased by `\log D`. For `D=1`, `q_1=a_*` exactly; for `D=2,10,100,1000`, `q_D−a_*−\log D` equals `3.051804e-5, 5.493226e-5, 6.042543e-5, 6.097474e-5`, converging to `c/2=6.103515625e-5`. (report's displayed `δ/2` is the same to leading order but differs at `O(1)` from the exact `c/2` by `3.725×10^{-9}`; no numerical conclusion changes.)

### 3.2 Analytic PF family with fixed physical gap and arbitrary multiplicity (`PROVED` / `COUNTEREXAMPLE`)

For `d≥2`, integer `N≥1`, `m>0`, and a tuning `β_N→∞`, define
\[
r_{d,N}(\beta):=\exp\!\Big(-\frac mN e^{\beta_N-\beta}\Big),\qquad
T_{d,N}(\beta):=r_{d,N}(\beta)I_d+\big(1-r_{d,N}(\beta)\big)\Pi_d,\quad \Pi_d=\frac{J_d}{d}.
\]
Then:
1. `T_{d,N}` is entire in `β`, symmetric positive semidefinite, and entrywise strictly positive for real `β` (since `0<r_{d,N}<1`). Its spectrum is `{1, r_{d,N},…,r_{d,N}}` (`1` simple, `r_{d,N}` multiplicity `d−1`), hence positive PF/PSD/reflection-positive and analytic.
2. At the tuned box `β=β_N`, transfer time `T_N=Ns`, `r_{d,N}(β_N)^{T_N}=e^{-sm}`, so `q_T=sm`, `M_eff=d−1`, and `S_T=(d−1)e^{-sm}`. By Theorem 1.1,
   \[
   B^\circ\iff sm\ge a_*+\log(d-1).
   \]
3. Zeros of `Z_T(β)=1+(d−1)\exp(-sm e^{\beta_N-\beta})` satisfy `sm e^{\beta_N-\beta}=\log(d-1)+i(2k+1)\pi`; the maximal uniform zero-free horizontal strip has half-width `\arctan(\pi/\log(d-1))` for `d≥3` (`d=2`: `π/2`). Thus every fixed `d` has a fixed positive strip width and compact-substrip spectral gap, yet the threshold shifts by `\log(d-1)`.
4. **Fixed-margin refutation.** For any `s,m` with `sm>a_*` (positive edge margin), choose `d=⌊e^{sm-a_*}\rfloor+2`; then `sm<a_*+\log(d-1)` and B° fails at every tuned box, despite `q_T=sm>a_*`.
5. **Volume-growing obstruction.** Taking `d_N=N^3+1` (mimicking a spatial Hilbert-space growth `~N^3`), `\log(d_N-1)~3\log N→∞`; for any fixed `s,m>0`, `B°` fails for all sufficiently large `N` even though the physical gap `m` is fixed and the tuning is entire/PF/PSD with positive zero-free strip at each `N`.

**Scope warning.** Item 5 is an abstract analytic PF family whose Hilbert-space dimension grows with `N`; it is not a local 4D lattice gauge model and not a counterexample to actual 4D SU(2) Wilson `(B_tun)`. It proves that no proof using only the edge gap `τm_phys`, zero-free strips, PF/PSD positivity and compact-strip gaps can bound `M_eff` uniformly without an independent multiplicity/volume control.

## 4. Certified 2D SU(2) calibration

### 4.1 Exact principal-limit formula (`PROVED`)

In 2D SU(2) lattice gauge theory on an `n×T` torus (`n` spatial links, `T` temporal steps), the exact character expansion (adjudicated in prior work; `Z_n=Σ_m(a_m/(m+1))^{n^2}` at `n×n`) gives
\[
Z_{n,T}(\beta)=a_0(\beta)^{nT}\sum_{m\ge0}b_m(\beta)^{nT},\qquad
b_m(\beta)=\frac{I_{m+1}(\beta)}{I_1(\beta)},\quad b_0=1,
\]
with one gauge-invariant state per representation `m` (class functions). Thus the normalized one-step transfer eigenvalues are `r_m(\beta)=b_m(\beta)^n`, and `Tr R^T=Σ_{m≥0}b_m^{nT}`. `PROVED`.

Take the principal tuning `n=2Ns`, `T=Ns`, and `β_N=(3/(2κ))N^2`. Using `I_\nu(\beta)\sim e^\beta/\sqrt{2\pi\beta}(1-(4\nu^2-1)/(8\beta)+\cdots)`,
\[
\log\frac{I_{m+1}(\beta)}{I_1(\beta)}
=-\frac{4((m+1)^2-1)}{8\beta}+O(\beta^{-3})
=-\frac{m(m+2)}{2\beta}+O(\beta^{-3}),
\]
so `b_m(β_N)^{2N^2s^2}→\exp(-(2κs^2/3)m(m+2))`. Hence
\[
X_{\rm 2D}(q)=\log\!\Big(1+\sum_{m\ge1}e^{-q\,m(m+2)/3}\Big),\qquad q:=2κs^2=τm_{\rm phys},
\]
with the lightest (`m=1`, half-integer spin/flux) excitation at `q`.

### 4.2 Certified root, effective multiplicity, and finite-`N` table (`NUMERICAL`)

Solving `Σ_{m≥1}e^{-q_*m(m+2)/3}=δ` (tail bounded by `e^{-q_*M(M+2)/3}/(1-e^{-q_*(2M+3)/3})<10^{-200}` at `M=12`) gives
\[
q_*=9.0108526119211074515233484911863370035562788525077002191973\ldots,
\]
\[
q_*-a_*=3.00418950145432551101510419429641520411096172672923036\times10^{-7},
\]
\[
M_{\rm eff}(q_*)=1+e^{-(5/3)q_*}+e^{-4q_*}+e^{-7q_*}+\cdots
=1.000000300418995271209873222890800743553448131580368925\ldots
\]
and exactly `q_*−a_*=\log M_eff(q_*)`; `s_*=√(q_*/(2κ))=2.122598950805486…/√κ`. At threshold only `m=1` is leading; the `m=2` multiplicity shifts `q_*` above `a_*` by `3.004×10^{-7}`.

Finite-`N` at `κ=1`, `s=s_*` (float Bessel ratios, scaled series; `spatial=2Ns_*`, `T=Ns_*`, `q_T=-T\log r_1`):

| `N` | `β_N=1.5N^2` | `q_T` | `X_N` | `M_eff(N)` |
|---:|---:|---:|---:|---:|
| 2 | 6 | 9.762585574 | 5.756394×10⁻⁵ | 1.000000132 |
| 4 | 24 | 9.200253109 | 1.010088×10⁻⁴ | 1.000000223 |
| 8 | 96 | 9.057902402 | 1.164603×10⁻⁴ | 1.000000278 |
| 16 | 384 | 9.022593071 | 1.206456×10⁻⁴ | 1.000000295 |
| ∞ | - | 9.010852612 | 1.220703125×10⁻⁴ | 1.000000300 |

All finite `N` satisfy `X_N<c` at `s=s_*`; `q_T−q_*` decays as `≈3.006/N^2` (values `0.7517, 0.1894, 0.04705, 0.01174`), confirming the principal-limit normalization and the calibration `q_*−a_*=\log M_eff`. The formula and limit are `PROVED` analytic; the table and root are `NUMERICAL` (coherent with the `PROVED` tail bracket).

## 5. Certified free-gas calibration

For `N_s` free real massive bosonic species on `(2s)^3×s` (periodic spatial torus, including the zero mode), the normalized trace is
\[
X(\mu;N_s)=N_s\sum_{n\in\mathbb Z^3}-\log\big(1-e^{-\sqrt{\mu^2+\pi^2|n|^2}}\big),\qquad \mu:=sm.
\]
The lowest excited state is a rest particle (`n=0`, energy `m`), so `q_T=sm=\mu`. Solving `X(\mu;N_s)=1/8192` (truncated cube `|n_i|≤12`, Newton at 65 digits; quoted to 12 digits; momentum tail controlled) gives:

| `N_s` | zero mode | `\mu_*=q_*` | `q_*-a_*` | `\log M_eff` |
|---:|:---:|---:|---:|---:|
| 1 | yes | 12.237453098657 | 3.226600787155 | 3.226600787155 |
| 2 | yes | 13.014485092028 | 4.003632780525 | 4.003632780525 |
| 3 | yes | 13.466696112925 | 4.455843801423 | 4.455843801423 |
| 6 | yes | 14.236188856477 | 5.225336544975 | 5.225336544975 |

Each row satisfies the identity `q_*−a_*=\log M_eff(q_*)` (checked to `<10^{-45}` in the truncated sum). With the zero mode removed (relevant to transverse polarizations), the thresholds `μ_*` are `12.191643200539` (`N_s=1`), `12.972746030915` (`2`), `13.427055025612` (`3`), `14.199734783108` (`6`); there the actual lowest excitation is at `|n|=1`, so `q_T=√(μ_*^2+π^2)=12.32…, 13.11…, 13.56…, 14.54…` and `M_eff` must be computed with this `q_T`, not `μ_*`. The six-polarization, no-zero-mode value `14.199734783` matches the quoted `14.199735` of report/BTUN to six decimals.

**Free massless Maxwell (`N_s=2`, no `n=0`):** `X_{\rm ph}=2Σ_{n≠0}-\log(1-e^{-π|n|})=0.9847026005`, `q_T=π=3.14159<a_*`, `M_eff=(e^{X_{\rm ph}}-1)e^π=38.81`. Both the single-gap criterion and B° fail by factors `2.87` in `q` and `~8067` in `X/c`.

## 6. Red-team audit and agreement with inherited results

- **Agreement with P1/inherited report classification.** The exact identity `B°⇔S_T≤δ`, the sharp fixed-`d` shift `log(d−1)`, the naive `a_*+ε` refutation for unbounded `d`, and the zero-free-strip non-sufficiency (report/050/051) are all recovered independently and agree with the present analysis. The finite-window form (Corollary 1.2) and truncation-stability theorem (§2) are new refinements aimed at certified computation.
- **Constants verified to 60 digits:** `c=1/8192`, `δ=e^c−1=1.220777633837710765035…×10^{-4}`, `a_*=9.0108523115021573060907973896759…`, `log(1+δ)=c`, `log(2/δ)=9.7039994920621026155…`, `a_*/π=2.8682433736931987783…`.
- **Minor display errata flagged (no mathematical change):** report prints `a_*=9.010852311502157264` (true `…157306090…`; difference `<10^{-12}`), and report prints `δ=1.220777633836878×10^{-4}` (true `…8377108×10^{-4}`). report's tensor-law expansion `q_D=a_*+\log D+\delta/2+O(1/D)` should read `+c/2` at `O(1)` (`δ/2−c/2=3.725×10^{-9}`); this is a precision/constant audit item only.
- **Threshold audit:** `12.237453`, `13.466696`, `14.199735` quoted in report/BTUN are confirmed to six decimals; `14.199735` belongs to six species **without** zero mode (`14.199734783`), while with zero mode the threshold is `14.236188856`. Conflating these labels would shift `τm_phys` by `0.03645`; both obey the exact identity with the correct `q_T`.
- **Truncation scope:** report's `η_N` is an `L²` dual norm for class-function expectations, not a trace-norm error on a transfer operator; do not substitute `η_N` directly into Theorem 2.1 without converting it to a `‖·‖_1` or `ℓ^p` spectral tail bound. The tuned-box budget `ε=o(1/T_N)` is the relevant conversion target for C06.
- **No actual-Wilson counterexample or proof:** all explicit counterexamples here are abstract analytic PF families or two-state truncation pairs; the 2D SU(2) and free-gas tables are adjacent-dimension/comparator calculations, explicitly not actual 4D SU(2) Wilson statements. External claims: none used as proof input; no external files copied.

## 7. Consumer bridges

- **To adaptive truncation (C06):** require certification output in the form `(K, r_j^-≤r_j≤r_j^+ for j≤K, ρ≥r_{K+1}, p≥1, ε_p=Σ_{j>K}r_j^p)` in addition to any single-plaquette `η_N`. Then Theorem 2.2 gives a rigorous B-degree interval `[-\log S_+,-\log S_-]`; B° margin is `δ−S_+`. If only a trace-norm error `ε_1` is available, use Theorem 2.1; at a tuned box `T_N=Ns`, require `ε_1≤(δ−S̃_T)/T_N`, otherwise the verdict is undecidable (explicit flip example §2.3).
- **To fixed-box transfer computation (C02/C04):** use `S_T≤δ` (equivalently `q_T≥a_*+\log M_eff`), not `q_T≥a_*+\log(d−1)` unless a uniform rank `d` is proved, and never `q_T≥a_*+ε` alone. Certified `X_T` intervals convert to `S_T` intervals by `S=e^X−1`.
- **To mass-gap route / `(B_tun)`:** nothing here closes actual Wilson. The exact missing finite-volume input is a uniform-in-cutoff profile `(U1)` or renormalized fixed-box/large-box profile `(U2)` at one box; once available, Theorem 1.1 reduces the target to a single `M_eff`/`S_T` bound `S_T≤δ`. The 2D SU(2) calibration verifies the framework in an exactly solvable asymptotically free gauge model; the free-gas calibration quantifies the multiplicity penalty `τm_phys=a_*+\log M_eff` in a gapped thermal box.

## 8. Reproducibility and labels

- `checks.py` (pure Python 3 stdlib, deterministic, reads no files) → `checks.log`: **111 PASS / 0 FAIL** (`python3 checks.py > checks.log`). It covers 70-digit constants; exact Fraction/Decimal identity tests; trace-norm and `ℓ^p` tail bounds with flat-tail saturation; truncation flip; tensor-law and `q_D` expansion; analytic PF zero-strip check; 2D SU(2) root/tail/finite-`N` Bessel table; free-gas roots and `q_*−a_*=\log M_eff`; free Maxwell; multiplicity frontier and volume-growing obstruction; and errata comparisons.
- **Labels.** `PROVED`: Theorem 1.1, Corollary 1.2, Theorems 2.1-2.2 (including sharpness statements), tensor/product law and expansion, analytic PF family algebra and zero locations, exact 2D SU(2) character/principal-limit formula, free-gas spectral formula. `PROVED-CONDITIONAL`: `(B_tun)⇒E` chain under named Wall-I inputs (quoted, not reproved). `NUMERICAL`: high-precision 2D SU(2) root and finite-`N` table; free-gas thresholds and Maxwell values; Decimal checks. `COUNTEREXAMPLE`: truncation flip (`O(1/T)`), fixed-margin multi-state failure, volume-growing `d_N=N^3+1` abstract analytic PF obstruction; none is claimed against actual 4D SU(2) Wilson. `OPEN`: actual 4D SU(2) Wilson transfer ratios/`M_eff`/`τm_phys` and `B°`/`(B_tun)` at weak-coupling tuned boxes.
- **One-line status:** the tuned-box criterion is exactly `τm_phys ≥ a_*+\log M_eff` (equivalently `S_T≤δ`); truncation stability requires `o(1/N)` worst-case trace-norm accuracy or a much weaker positive `ℓ^p`/energy tail; exact 2D SU(2) and free-gas calibrations verify the entropy shift; actual 4D Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
