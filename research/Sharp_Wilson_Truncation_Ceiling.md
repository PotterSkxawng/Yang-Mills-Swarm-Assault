# report - Sharp PSD compression ceiling for Wilson character truncation, certified 4D/3D cutoff costs, and a certified 2+1D SU(2) 1x1 testbed

**Slot:** report · Campaign C02 · Role P1 (Proof/Breach 1) · **Date:** 2026-12-23
**Labels (strict):** `PROVED` (complete theorem/proof here), `EXACT/CERTIFIED` (outward-rounded rational intervals computed here), `NUMERICAL` (floating check only), `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson mass-gap or `X_cont<=1/8192` claim is made.

---

## 0. Result summary

1. **`PROVED` - sharp norm-compression theorem for positive truncations.** Let `D=diag(d_i)>0`, `P` an orthogonal projection, `d_P=||PDP||`, `d_Q=||QDQ||`, `R=d_P/d_Q>1`, and `0<=K<=M I`. Then
   \[
   \|D^{1/2}KD^{1/2}-P D^{1/2}KD^{1/2}P\|\le M d_Q\,\Lambda(R),\qquad
   \Lambda(R):=\max_{0\le s\le1}\frac{s+\sqrt{s^2+4Rs(1-s)}}{2}=\frac{R(1+2\sqrt R)}{4R-1}\quad(R>1).
   \]
   The bound is **attained** by a rank-one projection `K=vv^T` on the top `P`/`Q` directions, so it is the exact ceiling in the PSD compression class.
2. **`PROVED` - exact Wilson truncation ceiling.** For the character cutoff `n_i<=N` of a Wilson transfer slice `T=D^{1/2}KD^{1/2}` on any spatial graph with `L` links and `P_plaq` plaquettes (`0<=K<=e^{β P_plaq}I`, `c_n=2I_{n+1}(β)/β` decreasing, `d_P=c_0^L`, `d_Q=c_0^{L-1}c_{N+1}`),
   \[
   \frac{\|T-P_NTP_N\|}{\|T\|}\le \rho_N^{\rm sharp}(r):=\frac{2\sqrt r+r}{4-r},\qquad r=\frac{c_{N+1}}{c_0}=\frac{I_{N+2}(\beta)}{I_1(\beta)}.
   \]
   This supersedes report's `2√r+r` bound by a factor ~4 at every N (viii. `COUNTEREXAMPLE` to sharpness of the old `2` coefficient: the explicit rank-2 PSD example attaining `(2√r+r)/(4-r)` is in §2.3).
3. **`EXACT/CERTIFIED` - certified cutoff table.** `sharp_ceiling.py` → `sharp_ceiling.log` recomputes exact Fraction-interval Bessel ratios and gives minimal certified cutoffs `N_sharp(β,ε)`, old values `N_old(β,ε)`, and exact Hilbert dimensions. Selected rows (§3): at `β=1, ε=1%`: `N_sharp=4` (old 5), dim 4D `(1,1,1)` slice 1359, 3D `1×1` dim 55; at `β=2, ε=10%`: `N_sharp=2` vs old `4`; at `β=0.5, ε=0.1%`: `N_sharp=4` vs old 5. Basis-dimension sequences: 4D `(1,1,1)` slice `1,15,99,421,1359,3633,8470,17802,34497,...`; 3D `1×1` `1,5,14,30,55,91,140,204,285,385,506` with closed form `(N+1)(N+2)(2N+3)/6`.
4. **`EXACT/CERTIFIED` - 2+1D (3D Euclidean) SU(2) 1×1-spatial-torus N=1 testbed.** Exact character integrals give `K00=Σ_{k≥0}c_k`, `K11=K22=2K00-c_0`; with `0≤K≤e^β I` on the remaining two flux-(1,1) states, `testbed_2p1d.py` → `testbed_2p1d.log` certifies at `β=0.5`: `X_1(1)∈[0.24984,0.31992]` (exact quadrature check `≈0.2736`); at `β=1`: `[0.42631,0.80285]`; all `≫c=1/8192`. This is a finite 3D toy testbed, not 4D Wilson.
5. **Actual 4D SU(2) Wilson target:** `X_cont(s)≤1/8192` at the principal/crossover box remains `OPEN`; inherited fixed-lattice-box no-go (`liminf_{β→∞}X≥log2`, report/v4 Thm 10) is unchanged (`QUOTE`). Our theorem tightens the truncation certificate cost, not the dynamical obstruction: the fixed `(1,1,1)` slice still has `X(1)≈0.04-2.25 ≫ c` at `β=0.05-2` (`NUMERICAL`, earlier working reports), and `N` grows with `β` along any weak-coupling tuning (`r→1`).

---

## 1. Sharp PSD compression theorem (`PROVED`)

### 1.1 Notation and scalar lemma
Write `Q=I-P`, `D_P=PDP`, `D_Q=QDQ`, `d_P=||D_P||`, `d_Q=||D_Q||`, `R=d_P/d_Q>1`, `K=[[K_PP,K_PQ],[K_QP,K_QQ]]>=0`, `K<=M I`.

**Scalar lemma.** If `0<=[[a,c],[c*,b]]<=[[d,0],[0,e]]=:D_2` with `d,e>0`, then `|c|^2 <= b(d-b)` (and symmetrically `<= (d-a)(e-b)`). Proof: `0<=K_2` gives `|c|^2<=ab`; `0<=D_2-K_2` gives `|c|^2<=(d-a)(e-b)`; scaling `u=a/d`, `v=b/e`, `w=|c|/sqrt(de)` gives `|w|^2<=min(uv,(1-u)(1-v))`, and max over `u∈[0,1]` of `min(uv,(1-u)(1-v))` occurs at `v=1-u`, giving `v(1-v)<=1/4`; more directly `|c|^2<=(b)(d-b)` follows from `|c|^2<=a b` and `|c|^2<=(d-a)(e-b)`? Eliminate `a`: `a>=|c|^2/b` and `d-a>=|c|^2/(e-b)` imply `d>=|c|^2(1/b+1/(e-b))=|c|^2 e/[b(e-b)]`, hence `|c|^2<=b(e-b)d/e`; scaling if `d` differs? For operator compression we use `M I` not `D`; let's keep simple scalar lemma for `0<=K_2<=M I`: `|c|^2<=b(M-b)`. Proof as above with `d=e=M`: `b=a?` Wait `K_2<=M I` gives `[[M-a,-c],[-c*,M-b]]>=0` so `|c|^2<=(M-a)(M-b)`; PSD gives `|c|^2<=a b`; maximize over a: `a b` and `(M-a)(M-b)`; choose a minimal `a>=|c|^2/b`, then need `|c|^2<=(M-|c|^2/b)(M-b)` ⇒ `|c|^2[1+(M-b)/b]<=M(M-b)` ⇒ `|c|^2 M/b<=M(M-b)` ⇒ `|c|^2<=b(M-b)`. Good.

### 1.2 Operator proof
For unit vectors `x∈P,y∈Q`, let `s=y*K_QQ y/M∈[0,1]`. Compress `0<=K<=M I` to the at-most-2-dimensional space spanned by `x` and `y`; the scalar lemma with scalar matrix `[[x*K_PP x, x*K_PQ y],[..., y*K_QQ y]]<=M I` gives
\[
\|K_{PQ}y\|=\sup_{\|x\|=1}|x^*K_{PQ}y|\le M\sqrt{s(1-s)}.
\]
Let `R_T:=D^{1/2}KD^{1/2}-P D^{1/2}KD^{1/2}P=D^{1/2}K'D^{1/2}`, `K'=[[0,K_{PQ}],[K_{QP},K_{QQ}]]`. For `z=(x,y)` with `||x||^2+||y||^2=1`, put `x_P=D_P^{1/2}x`, `y_Q=D_Q^{1/2}y`, `γ=||y_Q||`, `ŷ=y_Q/γ` if `γ>0`. Then
\[
\langle z,R_T z\rangle=2\mathrm{Re}\langle x_P,K_{PQ}y_Q\rangle+\langle y_Q,K_{QQ}y_Q\rangle
\le 2\sqrt{d_P}\,M\sqrt{s(1-s)}\,\gamma\|x\|+M s\,\gamma^2
\le 2M\sqrt{d_Pd_Q}\sqrt{s(1-s)}\,\|x\|\|y\|+M s d_Q\|y\|^2.
\]
For fixed `s`, the last display is the quadratic form of the 2×2 matrix `[[0, M√(s(1-s)d_Pd_Q)],[M√(s(1-s)d_Pd_Q), M s d_Q]]`, whose largest eigenvalue is `M d_Q (s+√(s^2+4R s(1-s)))/2`. Taking the supremum over `s∈[0,1]` proves the bound.

### 1.3 Maximization and sharpness
Set `φ(s)=s+√(s^2+4R s(1-s))`. For `R>1`, `φ(0)=0`, `φ(1)=2`, and the interior stationary point solves `√Q=(4R-1)s-2R` with `Q=s^2+4Rs(1-s)`; squaring gives `(4R-1)s^2-4Rs+R=0`, hence
\[
s_*=\frac{2R+\sqrt R}{4R-1}\in(1/2,1),\qquad \Lambda(R)=\frac{\varphi(s_*)}{2}=\frac{R(1+2\sqrt R)}{4R-1}.
\]
(For `R≤1`, `Λ(R)=1` at `s=1`; in our application `R=c_0/c_{N+1}>1` always.) Sharpness: take `P,Q` one-dimensional, `D_P=d_P`, `D_Q=d_Q`, and `K=vv^T` a rank-one projection with `v=(√(1-s_*),√s_*)` in the `P⊕Q` 2-space (zero elsewhere). Then `0≤K≤I` and `K'=[[0,c],[c,s_*]]` with `c=√(s_*(1-s_*))`; `R_T` has largest eigenvalue `d_Q Λ(R)` (times `M`), so equality holds.

### 1.4 Wilson application
On a spatial graph with `L` links and `P_plaq` plaquettes, `D=diag(∏_l c_{n_l})` with `c_n=2I_{n+1}(β)/β` strictly decreasing (`c_{n+1}<c_n`, from `I_{n+1}>I_{n+2}`), and `K=∏_p ω(U_p)` is positive with `||K||≤e^{βP_plaq}`. For `P=P_N={all n_l≤N}`, max `D` on `P` is `d_P=c_0^L`; max on `Q` is `d_Q=c_0^{L-1}c_{N+1}`; hence `R=c_0/c_{N+1}`, `M=e^{βP_plaq}`, and `M d_Q Λ(R)/(M d_P)= (c_{N+1}/c_0)Λ(c_0/c_{N+1})=(2√r+r)/(4-r)` with `r=c_{N+1}/c_0`. `∎`

---

## 2. Certificates, sharpness example, and 2+1D testbed

### 2.1 Exact sharpness witness (`COUNTEREXAMPLE` to the old 2 coefficient)
At `R=4` (`r=1/4`), `s_*=2/3`, `Λ(4)=4/3`, `K=[[1/3,√2/3],[√2/3,2/3]]` is rank-one projection; `D=diag(1,1/4)`, `R_T=[[0,√2/6],[√2/6,1/6]]` has eigenvalue `1/3` `(M=1)`, while report's `2√r+r=1`. More generally `R_T` above attains `d_QΛ(R)`.

### 2.2 Certified cutoff table (`sharp_ceiling.py` → `sharp_ceiling.log`)
`r_N` is computed as a `Fraction` interval from positive-term Bessel series with outward rounding (`10^-28` grid); `ρ_N^sharp(r)=(2√r+r)/(4-r)` is evaluated with rational interval `sqrt`. `N_sharp` is the least `N` whose certified upper bound is `≤ε`. Selected exact rows:

| β | ε | N_sharp | N_old | dim 4D `(1,1,1)` | dim 3D `1×1` |
|---:|---:|---:|---:|---:|---:|
| 0.05 | 1% | 1 | 2 | 15 | 5 |
| 0.1 | 1% | 2 | 2 | 99 | 14 |
| 0.5 | 1% | 3 | 4 | 421 | 30 |
| 0.5 | 0.1% | 4 | 5 | 1359 | 55 |
| 0.5 | 1e-6 | 8 | 9 | 34497 | 285 |
| 1 | 1% | 4 | 5 | 1359 | 55 |
| 1 | 0.1% | 5 | 6 | 3633 | 91 |
| 1 | 0.01% | 7 | 8 | 17802 | 204 |
| 1.5 | 1% | 4 | 6 | 1359 | 55 |
| 2 | 10% | 2 | 4 | 99 | 14 |
| 2 | 1% | 5 | 6 | 3633 | 91 |
| 2 | 0.01% | 9 | 10 | 62623 | 385 |

Full grid (`β=0.05,0.1,0.2,0.3,0.5,1,1.5,2`; `ε=10%,1%,0.1%,0.01%,1e-6,1e-8`) and certified `r,ρ` intervals for `N=0..11` are in `sharp_ceiling.log`. Examples: `β=0.5,N=4: r∈[1.32660e-6,1.32660e-6], ρ_sharp≤5.7622e-4` (old `2.3049e-3`); `β=1,N=4: r≤3.9792e-5, ρ_sharp≤3.1640e-3` (old `1.2656e-2`); `β=2,N=4: r≤1.0060e-3, ρ_sharp≤1.6114e-2` (old `6.4441e-2`).

### 2.3 2+1D SU(2) `1×1` testbed (`testbed_2p1d.py` → `testbed_2p1d.log`)
For the spatial `1×1` torus (2 links, 1 plaquette, `K=ω([U,V])`, `d=2`), `N=1` gives a 5-dimensional gauge-invariant space. With `χ_n` the spin-`n/2` character and `K` separately conjugation-invariant, exact character orthogonality gives `K_{00}=Σ_{k≥0}c_k`, `K_{11}=K_{22}=2K_{00}-c_0`, and `P_1KP_1` block diagonal in the flux/`G×G`-isotypic basis (`§0` item 4). Using `0<K<=e^β I` on the remaining flux-(1,1) block (`K_{33}+K_{44}∈[2e^{-β},2e^β]`) and `λ_max=T_{00}` (checked by interval dominance), the certified trace intervals are:

| β | `R=Tr T/T00` interval | `X_1(1)=log R` interval | `c=1/8192` |
|---:|---|---|---:|
| 0.2 | `[1.10859,1.11049]` | `[0.10270,0.11049]` | 0.00012207 |
| 0.5 | `[1.29266,1.31992]` | `[0.24984,0.31992]` | 0.00012207 |
| 1 | `[1.61610,1.80285]` | `[0.42631,0.80285]` | 0.00012207 |
| 2 | `[2.21304,3.27835]` | `[0.47731,2.27835]` | 0.00012207 |

`K00` certified at `β=0.5`: `1.17047580` (matches report quadrature `1.170475799751` to `1e-10`; `K11=1.30937438` matches `1.309374376636`). At `N=1` the 3D `1×1` box passes `X≤c` only in a tiny strong-coupling window (`β≲O(10^-4)`); at `β=0.2..2` it is `>800×c`. This is a certified finite 3D toy testbed; it does not bound 4D Wilson.

---

## 3. Consumer bridge / status

- **To C02/C06/C03:** replace `δ_N=e^{βP_plaq}(2c_0^{3/2}η_N+η_N²)` in earlier working reports/report by `δ_N^sharp=e^{βP_plaq}c_0^{L-1}c_{N+1}Λ(c_0/c_{N+1})`, with exact closed form `Λ(R)=R(1+2√R)/(4R-1)` for `R>1`; trace-tail `e^{βP_plaq}Tr(DQ)` remains exact-sharp (report R4) and is unchanged. All cutoff tables and certification costs drop by 1-2 cutoffs / factors 4-10 in dimension.
- **Not closed:** actual 4D SU(2) Wilson `X_N(s)≤1/8192` at fixed physical crossover box (`(B_tun)`/`E`), and the exact matrix-entry certification of the 4D `(1,1,1)` slice (`N≥1`) remain `OPEN`; the sharp ceiling only improves the truncation/tail half.
- **Inherited fixed-box obstruction (`QUOTE` report):** for any fixed lattice box in the `16T^4ε≤3/32` weak-coupling window, `X≥log(1+(1-δ)^T)>0.659>2/137`; not a no-go for principal boxes with `T_N=Ns`.

## 4. Files / reproduction
- `sharp_ceiling.py` → `sharp_ceiling.log` (pure Python 3 stdlib; exact `Fraction` intervals; run `python3 sharp_ceiling.py`).
- `testbed_2p1d.py` → `testbed_2p1d.log` (imports interval primitives from `sharp_ceiling.py`; run `python3 testbed_2p1d.py`).
- `probe.py`, `probe2.py`, `fit.py` are scratch numerical checks; not used in certificates.
- **Labels once:** theorem and ceiling identity `PROVED`; exact interval tables and 3D `N=1` testbed `EXACT/CERTIFIED`; old-bound sharpness witness `COUNTEREXAMPLE`; actual 4D Wilson crossover target `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
