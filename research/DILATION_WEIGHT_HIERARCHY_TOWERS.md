# report - C20 Scout/Literature: two-weight dilation inverse, iterated-log endpoint hierarchy, and positivity-preserving tower saturation

**Slot:** report (C20 S1 Scout/Literature) · **Date:** 2026-12-23 · **Workdir:** `working archive/report/` (all writes confined here).
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every new theorem below is exact algebra/analysis on abstract dyadic orbits, positive weights, or abstract positive partition-function towers; none is a statement about the actual 4D SU(2) Wilson measure. **Actual-Wilson `(R_p)` for any `p<4`, log/iterated-log defect bounds, `(T_p)`, `(CB0)/(CB1)`, `(UPT)`, the fixed-box seed `E`, and the mass gap remain `OPEN`. No breakthrough claim is made.**

---

## 0. Verdict at a glance

1. **Exact two-weight inverse operator norm (`PROVED`, Theorem A).** On a dyadic ray with `T f_j=16f_j-f_{j+1}`, arbitrary positive defect weight `w` and target weight `v`, the canonical inverse satisfies
   \[
   \|T^{-1}\|_{X_w\to X_v}=N(w,v):=\sup_{j\ge0}\frac{1}{v_j}\sum_{m\ge0}16^{-(m+1)}w_{j+m}\in(0,\infty],
   \]
   attained by `g=w`; it is bounded iff `N(w,v)<∞`. This is the exact cross-weight extension of the same-weight criterion `K(w)<∞` (report/276/277/278/280/281) and packages both directions with sharp constants.

2. **Complete logarithmic pair classification (`PROVED`, Theorem B).** For `w^{(α)}_j=16^j/(j+1)^α` and `w^{(β)}_j=16^j/(j+1)^β`:
   \[
   T^{-1}:X_{w^{(α)}}\to X_{w^{(β)}}\ \text{bounded}
   \iff \alpha>1\ \text{and}\ \beta\le\alpha-1,
   \]
   and in that entire cone the exact norm is
   \[
   \|T^{-1}\|_{X_{w^{(α)}}\to X_{w^{(β)}}}=\frac{\zeta(\alpha)}{16}
   \]
   (independent of `β≤α-1`, attained at `j=0`). For `β>α-1` the norm is `∞`; for `α≤1` it is `∞` for every `β`. Forward: `T:X_{w^{(β)}}\to X_{w^{(α)}}` is bounded iff `α≤β`; at `α=β`, `||T||=16(1+2^{-β})`. This sharpens report's boundary `α=β+1` result (`ζ(α)/16`, `α>1`) to the full two-parameter loss cone and proves that **no residual weight heavier than "lose one log power" is attainable**, while every lighter one has the same sharp norm.

3. **Iterated-log endpoint hierarchy (`PROVED`, Theorem C).** Put `L_0(x)=x`, `L_{i+1}(x)=log(e L_i(x))` (`x≥1`, so `L_i≥1`, monotone, with exact semigroup `L_{m+j}=L_j∘L_m` and derivative `L_m'=1/∏_{i<m}L_i`), and `D_α(x)=∏_{i=0}^r L_i(x)^{α_i}`. Let `m=min{i:α_i≠1}` (`m=∞` if all `α_i=1`). Then the defect-to-residual comparison sum `S_α(n)=Σ_{k≥n}1/D_α(k)` converges for all `n` iff `m<∞` and `α_m>1`; in that case, with the **reduced** denominator
   \[
   D_α^{\rm red}(x):=\frac{D_α(x)}{\prod_{i=0}^m L_i(x)}
   \quad\text{(exponents }0\text{ for }i<m,\ \alpha_m-1\text{ at }m,\ \alpha_i\text{ for }i>m),
   \]
   one has `D_α^{\rm red}(n) S_α(n) \to 1/(\alpha_m-1)` as `n→∞`. Consequently `T^{-1}:X_{w_α}\to X_v` (with `v_j=16^j/M(j+1)`) is bounded iff `sup_n M(n)S_α(n)<∞`, i.e. iff `M=O(D_α^{\rm red})`, with exact norm `(1/16)sup_n M(n)S_α(n)`. If `m=∞` or `α_m<1`, `S_α≡∞` and **no** finite-weight target works. Thus "one log lost" is only the first floor: at the iterated-log boundary the entire critical prefix `L_0⋯L_m` must be dropped and one unit subtracted at the first non-critical level; no log tower can evade the endpoint.

4. **Positivity-preserving tower saturation theorem (`PROVED` in the abstract positive-partition class; explicit `COUNTEREXAMPLE` towers).** For any denominator `L` on this hierarchy and any target denominator `M`, the disjoint-orbit positive tower
   \[
   Z_N(S)=\exp\!\Bigl(\sum_{k<N}3^{4k}\rho^{(J_k)}_j\,\mathbf 1_{\{S=2^j3^k\}}\Bigr)>0,\qquad
   \delta^{(J_k)}_l=\frac{16^l}{L(l+1)}\mathbf 1_{\{l\le J_k\}},\quad \rho^{(J_k)}=T^{-1}\delta^{(J_k)}
   \]
   has zero thermodynamic pressure `F_N=0`, exact canonical subtraction, defect bound `1` in `X_w` (`w_j=16^j/L(j+1)`), and residual ratio `(M(n)/16)Σ_{m=0}^{J-j}1/L(n+m)` at `n=j+1`. Hence: (i) a uniform `X_v` residual bound holds iff `N(w,v)<∞`, and the exact norm `(1/16)sup_n M(n)S_L(n)` is approached by the positive tower; (ii) if `N(w,v)=∞` the positive tower violates every uniform `X_v` constant; (iii) if `S_L(n_0)=∞`, the residual at a **fixed side** grows without bound as `J_K→∞`, so no weighted residual bound (even `(R_0)` or any `16^j/M` weight) holds. In this exact class the operator norm is the complete threshold; positivity and thermodynamic normalization do not improve it, and the tower non-uniformity is fully quantified.

5. **State map / bridge (`PROVED-CONDITIONAL` / `OPEN` for Wilson).** The verified core is the exact dilation-defect algebra and abstract tower classification; `(UPT)` (uniform all-torus KP class for both `A_K^W` and `A_K^W+W_{N,K}`) still formally implies `(R_0)` with constants `K(1)=1/15`, `16+1=17`, round-trip `17/15`, and directly gives `E`, but its hypothesis on the **bare** tuned Wilson action is outside the known strong-coupling domain; the realistic replacement `(UPT_ren)` applies to a renormalized terminal action plus a separate comparison to `A_K^W`. `(CB0)/(CB1)/(UCA)/(CF)` and actual Wilson `(R_p)`/`E` remain `OPEN`.

6. **Top three concrete attacks** (§6): (1) apply the iterated-log endpoint criterion as a weight-budget test to every proposed RG/tail estimate and prove which exact log-tower target is minimally sufficient; (2) formalize and prove/refute the wrapping-polymer Lipschitz response lemma for `(UPT_ren)` on an abstract KP gas and separate it from fixed-box `(CB0)`; (3) use the saturation tower to test every proposed positivity/reflection-positivity/monotonicity strengthening of Wilson against the exact operator norm and classify whether any actual-Wilson structural lemma can cross below `p=4`.

---

## 1. Concise state map (literature + internal ledger, one-page)

| Item | Status | Exact content / locator / credit |
|---|---|---|
| Dilation identity and canonical residual | `PROVED` | `D_N-D_K=Tρ_can`, `T f(S)=16f(S)-f(2S)`, `ρ_can=G_N-G_K=o(S^4)`, `G_r=log Z_r-F_rS^4`; kernel `cS^4` per orbit, global kernel `S^4φ(log_2S)`; report/247/248/249, report/276/280/281/282; rechecked here. |
| Same-weight inverse criterion | `PROVED` | `T:X_w→X_w` bijective iff `K(w)=sup_jΣ_m16^{-(m+1)}w_{j+m}/w_j<∞`, exact `||T^{-1}||=K(w)`, `||T||=16+M(w)`; injective iff `inf_j w_j/16^j=0`; p>4 monomial surjective non-injective; report/276/277/280/281/282; `M(w)=16` boundary examples `16^j/j!` (bijective) and `16^j/(j+1)` (not). |
| Power weights | `PROVED` | `K(w_p)=1/(16-2^p)`, `||T||=16+2^p`, sharp at `p<4`; `1/15,1/14,1/12,1/8` and `17,18,20,24,32`; `p=4` resonance and `ρ_j=16^j/j`; report, report/281. |
| Slowly varying / log-loss weights | `PROVED` | Slowly varying `L(j)` stable for `p<4`, `K=∞` at `p=4`; `w^{(b)}_j=16^j/(j+1)^b`: `K=∞` all `b>0`; for `b>1`, `T^{-1}:X_{w^{(b)}}→X_{w^{(b-1)}}` exact norm `ζ(b)/16`; `b=1` harmonic endpoint; report/278; **new here:** full `(α,β)` cone with norm `ζ(α)/16` for all `β≤α-1`, and iterated-log hierarchy Theorem C. |
| Positive endpoint/coexistence towers | `PROVED` abstract / `COUNTEREXAMPLE` abstract positive class | Two-state coexistence `Z_r=2cosh(x_rS^4)`, `ΔG=log cosh1−1=-0.5662191695…`, violates all `p<4`; dyadic-ray critical tower `D_N∈{0,1}`, `ρ=1/16`, unit defect; tent/log towers universal `(R_4^D)` constants `16`/`1` with arbitrary residual blow-up; report/249, report/277/278/280; **new here:** general denominator classification and unit-defect positive tower saturation Theorem D. |
| `(UPT)=>(R_0)=>E` bridge | `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS`; actual `(UPT)` `OPEN` | Formal `(UPT)` wrapping-polymer response gives `|G_{K,W}-G_K|≤C_poly x_K`, `(R_0)` constant `C_poly A_0`, defect constant `17C_poly A_0`, inverse `C_D/15`, and `E` directly via KP finite-size decay; bare tuned Wilson action at `β_K(h)≥e^{20}/2` is outside known strong-coupling domain, so realistic target is `(UPT_ren)` on a renormalized terminal action; report, report/277/278/280/281/282. |
| `(CB0)/(CB1)/(UCA)/(CF)` | `(CB0)` two-box does **not** imply `(R_0)` abstractly; all actual Wilson `OPEN` | Zero-action two boxes plus disjoint defect tower satisfies `(CB0)` and fails `(R_0)`; `(CB0)` still implies `E` by exact block-spin propagation; 4D one-step `β^8` non-Wilson mismatch `8/27`, `19/884736`; 2D benchmark rational intervals `T_0=2,2,3`; report/249, report/282. |
| Actual 4D SU(2) Wilson | **`OPEN`** | No `(R_p)` (`p<4`), no log/iterated-log defect bound, no `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, or mass gap; all external surveys agree Clay remains unsolved; no top-tier/a candidate result. |
| External comparators (cite-only) | `QUOTE`/`CLAIMED`, not inputs | Balaban 1984-88 (`10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`) and Smith Zenodo 24094979: volume-exponential constants `C_B(S,h)≥C(1+16S^4)e^{32E_*S^4}` cannot supply any `X_w` weight (they defeat even `e^{-cS}` decays on growing boxes); Osterwalder-Seiler 1978, Shen-Zhu-Zhu CMP 2023 strong-coupling fixed windows; rStation preprints #2/#10/#11 (<https://rstation.ai/problems/yang_mills/papers>, AI-generated unrefereed, no explicit licence, cite URLs only) fixed-spacing `β_W<9/56` etc.; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no unique limit/gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) and Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0) are 3D, not 4D; Yi Yu Zenodo 25530047 SU(3) fixed-spacing unrefereed. |

---

## 2. Theorem A - two-weight dilation inverse and exact norm (`PROVED`)

Fix a dyadic ray `S_j=2^jS_0` (`j≥0`) and positive weights `w=(w_j)`, `v=(v_j)`. Put `X_w={f:||f||_w=sup_j|f_j|/w_j<∞}`, `T f_j=16f_j-f_{j+1}`, and
\[
N(w,v):=\sup_{j\ge0}\frac{1}{v_j}\sum_{m\ge0}16^{-(m+1)}w_{j+m}\in(0,\infty].
\]

> **Theorem A.** (a) For every `g∈X_w`, the canonical series `(T^{-1}g)_j:=Σ_{m≥0}16^{-(m+1)}g_{j+m}` converges absolutely whenever `N(w,v)<∞`, solves `T(T^{-1}g)=g`, and `T^{-1}g` is canonical (`(T^{-1}g)_j/16^j→0`); moreover
> \[
> \|T^{-1}\|_{X_w\to X_v}=N(w,v)
> \]
> with norm attained by `g=w` (`||w||_w=1`). (b) If `N(w,v)=∞`, `T^{-1}:X_w→X_v` is unbounded: for compactly supported `g^{(J)}_j=w_j 1_{j≤J}`, `||g^{(J)}||_w=1` and `||T^{-1}g^{(J)}||_v=sup_{j≤J}(1/v_j)Σ_{m≤J-j}16^{-(m+1)}w_{j+m}→N(w,v)=∞`. (c) For any `v`, if `N(w,v)<∞` then `T^{-1}:X_w→X_v` is bounded and exact; `T:X_v→X_w` is bounded iff `sup_j(16v_j+v_{j+1})/w_j<∞` with exact norm that supremum.

**Proof.** Absolute convergence and `|(T^{-1}g)_j|/v_j≤N(w,v)||g||_w` follow termwise from `|g_{j+m}|≤||g||_w w_{j+m}`. The telescoping identity `16Σ_{m≥0}16^{-(m+1)}g_{j+m}−Σ_{m≥0}16^{-(m+1)}g_{j+1+m}=g_j` gives `T(T^{-1}g)=g`. Canonical: `(T^{-1}g)_j/16^j=(1/16)Σ_{m≥0}g_{j+m}/16^{j+m}`, a tail of an absolutely convergent series bounded by `||g||_w Σ_{m≥0}w_{j+m}/16^{j+m}`, hence tends to `0` as `j→∞`; injectivity on the canonical class follows since `Tf=0` gives `f_j=c16^j`, and canonical forces `c=0`. Sharpness uses `g=w`: `(T^{-1}w)_j/v_j=(1/v_j)Σ_m16^{-(m+1)}w_{j+m}`, whose supremum is `N(w,v)`. Part (b) is immediate from monotone convergence of the finite sums. Part (c) is the triangle inequality `|16f_j-f_{j+1}|/w_j≤16||f||_v v_j/w_j+||f||_v v_{j+1}/w_j`, attained by sign-matched test vectors. ∎

---

## 3. Theorem B - complete logarithmic pair classification (`PROVED`)

Let `w^{(α)}_j=16^j/(j+1)^α` (`α∈R`). Then `N(w^{(α)},w^{(β)})=\frac1{16}\sup_{n\ge1}n^\beta Σ_{k\ge n}k^{-\alpha}` (`n=j+1`).

> **Theorem B.** For all real `α,β`:
> 1. `T^{-1}:X_{w^{(α)}}→X_{w^{(β)}}` is bounded iff `α>1` and `β≤α−1`.
> 2. In that cone the exact norm equals `ζ(α)/16`, independent of `β`, attained at `n=1` (`j=0`, `g=w^{(α)}`).
> 3. If `β>α−1` (and `α>1`) the norm is `∞`; if `α≤1` it is `∞` for every `β`.
> 4. Forward: `T:X_{w^{(β)}}→X_{w^{(α)}}` is bounded iff `α≤β`; for `α=β`, `||T||=16(1+2^{-β})`.

**Proof.** If `α≤1`, `Σ_{k≥1}k^{-α}=∞`, so `N=∞` from `n=1`. Assume `α>1`. Let `h(n):=n^{α-1}Σ_{k≥n}k^{-α}`. Use the Gamma integral `k^{-α}=Γ(α)^{-1}∫_0∞t^{α-1}e^{-kt}dt`:
\[
h(n)=\frac1{\Gamma(\alpha)}\int_0^\infty u^{\alpha-1}e^{-u}\varphi(u/n)\,du,\qquad
\varphi(x)=\frac{x}{1-e^{-x}}.
\]
Since `φ'(x)=[1-(1+x)e^{-x}]/(1-e^{-x})^2>0` for `x>0`, `φ(u/n)` decreases in `n`; hence `h(n)` is strictly decreasing with `h(1)=ζ(α)`. For `β≤α−1` and `n≥1`, `n^β≤n^{α−1}`, so `n^βΣ_{k≥n}k^{-α}≤h(n)≤h(1)=ζ(α)`, with equality at `n=1`; thus `N=ζ(α)/16` by Theorem A. For `β>α−1`, the decreasing-integral lower bound gives
\[
n^\beta\sum_{k\ge n}k^{-\alpha}\ge n^\beta\int_n^\infty x^{-\alpha}dx=\frac{n^{\beta-\alpha+1}}{\alpha-1}\longrightarrow\infty.
\]
Part 4: `(Tf)_j/w^{(α)}_j≤||f||_{w^{(β)}}\cdot 16n^{α-β}[1+(n/(n+1))^\beta]`; this is bounded for `α≤β` (since `n^{α-β}≤1` and the bracket tends to `2`), unbounded for `α>β`; at `α=β` the bracket is `16[1+(n/(n+1))^\beta]`, monotone in `n` for `β>0` / `β<0`, with supremum at `n=1`, `16(1+2^{-β})`. ∎

**Corollary B1 (endpoint ladder).** For `α>1`: `R_{w^{(α)}} =>` defect `D_{w^{(α)}}` with constant `16(1+2^{-α})`; defect `D_{w^{(α)}} => R_{w^{(β)}}` with exact constant `ζ(α)/16` for every `β≤α−1`; no `β>α−1` conversion exists. At `β=α−1` this is report's `ζ(α)/16` theorem; the new content is the full cone and the exact independence of `β` below the boundary.

---

## 4. Theorem C - iterated-log endpoint hierarchy (`PROVED`)

Define on `x≥1`: `L_0(x)=x`, `L_{i+1}(x)=log(e L_i(x))`. Then `L_i(x)≥1`, `L_i` is strictly increasing, `L_{m+j}=L_j∘L_m` (composition), and
\[
L_m'(x)=\frac{1}{\prod_{i=0}^{m-1}L_i(x)}\quad(m\ge1),\qquad L_0'=1.
\]
For `α=(α_0,...,α_r)∈R^{r+1}`, `D_α(x)=∏_{i=0}^rL_i(x)^{α_i}`, put `w_α(j)=16^j/D_α(j+1)` and `S_α(n)=Σ_{k=n}∞1/D_α(k)`.

> **Theorem C.** Let `m=min{i:α_i≠1}` (`m=∞` if all `α_i=1`), and `D_α^{red}(x)=D_α(x)/∏_{i=0}^mL_i(x)` (exponents `0` for `i<m`, `α_m−1` at `m`, `α_i` for `i>m`).
> 1. `S_α(n)<∞` for every `n≥1` iff `m<∞` and `α_m>1`; otherwise `S_α(n)=∞` for every `n`.
> 2. In the convergent case, `D_α^{red}(n)S_α(n)→1/(\alpha_m−1)` as `n→∞`.
> 3. For `v_j=16^j/M(j+1)` (`M>0`), `T^{-1}:X_{w_α}→X_v` is bounded iff `sup_{n≥1}M(n)S_α(n)<∞`, equivalently iff `M(n)=O(D_α^{red}(n))`; exact norm is `(1/16)sup_nM(n)S_α(n)`. If `S_α≡∞`, no finite-weight `v` works.

**Proof.** For `f(x)=1/D_α(x)` positive eventually decreasing, the integral test gives `∫_{n+1}∞f≤Σ_{k=n}∞f(k)≤f(n)+∫_n∞f`; with `t=L_m(x)` and the derivative/semigroup identities, `dt=dx/∏_{i<m}L_i(x)` and `L_i(x)=L_{i-m}(t)` for `i≥m`. Hence
\[
\int_x^\infty\frac{du}{D_α(u)}
=\int_{T=L_m(x)}^\infty t^{-\alpha_m}g(t)\,dt,\qquad
g(t):=\prod_{j=1}^{r-m}L_j(t)^{-\alpha_{m+j}}.
\]
The function `g` is positive slowly varying (product of powers of iterated logs). If `α_m<1`, the integral diverges for every `T` (power `t^{-α_m}` dominates slowly varying `g`); if all `α_i=1` (`m=∞`), the same substitution gives `∫dt/[t L_1(t)⋯]=L_{r+1}(T)−...→∞`; if `α_m=1` and a later index deviates, the definition of `m` excludes that (first deviation is at `m`). Thus convergence iff `α_m>1`. In that case Karamata's theorem for regularly varying `t^{-α_m}g(t)` (index `−α_m<−1`) gives
\[
\int_T^\infty t^{-\alpha_m}g(t)\,dt\sim \frac{T^{1-\alpha_m}}{\alpha_m-1}g(T).
\]
Now `D_α^{red}(x)=t^{α_m-1}\prod_{i>m}L_i(x)^{α_i}=t^{α_m-1}/g(T)`, so the integral times `D_α^{red}(x)` tends to `1/(α_m−1)`. Since `f(n)/∫_n∞f→0` and `∫_{n+1}∞/∫_n∞→1`, the sum `S_α(n)` has the same asymptotic. Part 3 is Theorem A with `w=w_α`, `v` as given and the identity `N(w_α,v)\allowbreak=(1/16)\sup_nM(n)S_α(n)`; boundedness of `M S` is equivalent to `M=O(D_α^{red})` because `D_α^{red}S→1/(α_m−1)∈(0,∞)`. ∎

**Examples (`PROVED` asymptotics; S3 numerical illustration).**
- `α=(2)`: `m=0`, `α_0=2`, `D^{red}=n`, `D^{red}S→1`; exact norm for `M=n` is `ζ(2)/16≈0.102808`.
- `α=(1,2)`: `D=n L_1(n)^2`, `m=1`, `D^{red}=L_1(n)`, `D^{red}S→1`; training: `T^{-1}` maps weight `16^j/[n(log n)^2]` to `16^j/log n` with sharp constant `1/16` asymptotically (replace `L_1` by `log(en)`; asymptotic `D^{red}S→1`).
- `α=(1,1,2)`: `D=nL_1L_2^2`, `m=2`, `D^{red}=L_2`, `D^{red}S→1`.
- `α=(1,1,1)`: harmonic-log tower divergent; `S_α=∞`.
S3 log confirms semigroup identities and the approach of `D^{red}(n)S_trunc` to `1/(α_m−1)` (truncation at `M=400` accounts for the remaining tail).

---

## 5. Theorem D - positivity-preserving saturation towers (`PROVED` abstract; explicit positive `COUNTEREXAMPLE` families)

Let `L(n)>0` for `n≥1` and `w_j=16^j/L(j+1)`. Let `v_j=16^j/M(j+1)` (`M>0`). On the disjoint side class `\mathcal S={2^j3^k:j≥0,k≥1}` (doubling-closed, unique factorization gives disjoint dyadic orbits `O_k`), for each `k≥1` choose `J_k≥0` and set
\[
\delta^{(J_k)}_l=\frac{16^l}{L(l+1)}\mathbf 1_{\{0≤l≤J_k\}},\qquad
\rho^{(J_k)}_j=\sum_{m=0}^{J_k-j}16^{-(m+1)}\delta^{(J_k)}_{j+m}\ (0≤j≤J_k),\quad \rho=0\ (j>J_k),
\]
then define
\[
f_N(2^j3^k)=3^{4k}\rho^{(J_k)}_j\,\mathbf 1_{\{k<N\}},\qquad \log Z_N(S)=f_N(S)>0\quad(S\in\mathcal S).
\]
Then (`PROVED` algebra; exact Fraction checks in S4 for `L(n)=n^2,n^3`):
1. `Z_N(S)>0`, and for each fixed `N`, `f_N(2^j3^k)=0` for `j>J_k`; hence `F_N=lim_{j→∞}(2^j3^k)^{-4}f_N(2^j3^k)=0` on every orbit, canonical subtraction is exact (`G_N=f_N`).
2. `Tρ^{(J_k)}=δ^{(J_k)}` with boundary `ρ_{J_k+1}=0`; hence for `N≥K` and `S∈O_k`, `|(D_N−D_K)(S)|≤w(S)` (equality on the support for `K≤k<N`), i.e. **uniform defect bound constant 1 in `X_w`**.
3. For `(N,K)=(K+1,K)` on `O_K`,
   \[
   \frac{\rho_{\rm can}(2^j3^K)}{v(2^j3^K)}
   =\frac{M(j+1)}{16}\sum_{m=0}^{J_K-j}\frac{1}{L(j+m+1)}
   \xrightarrow[J_K\to\infty]{}\frac{M(n)}{16}S_L(n),\qquad n=j+1.
   \]
4. Consequently:
   - if `N(w,v)<∞`, every residual satisfies `||ρ||_v≤N(w,v)` uniformly in `N,K,S`, and the positive tower approaches the exact norm `(1/16)sup_nM(n)S_L(n)` at any chosen `n` as `J_K→∞`;
   - if `N(w,v)=∞`, the tower exceeds every constant in `X_v` (take `n` with `M(n)S_L(n)` large and `J_K→∞`);
   - if `S_L(n_0)=∞` for some `n_0` (in Theorem C: `m=∞` or `α_m<1`), the residual at the fixed side `2^{n_0-1}3^K` diverges with `J_K`, so **no** finite-weight residual bound (not even `(R_0)` or any `16^j/M` weight) can hold.

This is a sharp `COUNTEREXAMPLE` in the abstract positive-partition class and a proof that positivity, zero pressure, canonical thermodynamic normalization and a uniform unit defect bound cannot improve the operator threshold. Combined with Theorem C, it gives the exact endpoint classification for all iterated-log weights; combined with report's tent towers (universal `(R_4^D)` constant `16`, arbitrary residual blow-up) and report/280's two-state coexistence tower (`Δ=0.566219…`, `J=8.366359…`), it shows all three known positive-tower mechanisms obey the same sharp operator threshold.

---

## 6. Top three concrete attacks (actionable for C20 / report)

1. **Weight-budget theorem against candidate Wilson inputs (Proof/Bridge).** State a single “weight-budget” lemma: any proposed estimate of shape `|D_N-D_K|≤C w(S)x_K` closes transfer at `S_K=L^{(s-1)K}` iff `w(S_K)L^{-γK}→0`; using Theorem B/C, the family closed under `T^{-1}` is exactly the `K(w)<∞` cone (`w=o(S^4)` with geometric tail domination) plus the iterated-log reduced cones `M=O(D^{red})`. Then audit every displayed estimate: Smith/Balaban `C_B(S,h)≥C(1+16S^4)e^{32E_*S^4}` defeats every `K(w)<∞` weight and every log/iterated-log weight on growing boxes (term `16^{-i}e^{32E_*(2^iS)^4}/w_i→∞`), so no present RG estimate reaches any cone. Deliverable: exact minimal target list for future RG outputs (`p<4`, `(b>1)` log, `α_m>1` iterated log) with constants `17`, `1/15`, `ζ(α)/16`, `(1/16)sup MS`, and a formal proof that no weaker hypothesis suffices.

2. **Close `(UPT)=>(R_0)` wrapping-polymer lemma and move it to a renormalized action (Bridge/Formalization).** Formulate in an abstract Kotecký-Preiss gas on tori `Λ_M`: if `a` and `a+δa` satisfy uniform KP bounds `(θ,ρ,c)` (independent of `M`) with local norm `||δa||_*≤x_K≤ρ_0`, prove `|log Z_M(a+δa)-log Z_M(a)-M^4(f(a+δa)-f(a))|≤C(θ,ρ,c,ρ_0)||δa||_*` uniformly in `M`, by differentiating the absolutely convergent wrapping-cluster expansion and summing only wrapping polymers; then state `(UPT_ren)` for the **terminal/renormalized** action plus a separate exact comparison `||B^{N-K}A_N^W−A_N^{ren}||_*≤Cx_K`. Test sharpness by constructing an abstract KP family with two phases (or a weak long-range perturbation) showing that dropping either uniformity in `M` or the renormalized-action comparison breaks `(R_0)`. Deliverable: proved abstract lemma with explicit `C_poly`, exact bridge constants `17`, `1/15`, and a corrected consumer chain to `E` at fixed `ℓ_0`; actual Wilson `(UPT_ren)` remains `OPEN`.

3. **Eliminate residual tower non-uniformity under proposed Wilson structural strengthenings (Red-team/Computational).** For every candidate structural property beyond positivity/canonical TL (monotonicity in `N`, `D_N∈[0,1]`, log-convexity, reflection positivity of an abstract transfer matrix, subadditivity, etc.), test it against Theorems B-D. First prove or refute in the positive-tower class: (i) `0≤D_N≤B` implies `|G_N|≤B/15` uniformly (direct `K(1)=1/15` inversion; already `(R_0)`-type); (ii) any tower achieving `N(w,v)=∞` cannot satisfy a uniform polymer/KP or spectral-gap hypothesis; (iii) under a uniform log-tower defect bound `D_{w_α}`, the exact residual threshold is `v` with `M=O(D_α^{red})`, and no positive tower can beat it. Deliverable: classification table of structural properties that do/do not cross `p=4`, with explicit positive towers/counterexamples and exact constants; feed directly to C08/C16/C17 and the `E`/existence consumer graph.

---

## 7. Labels, reproducibility, and credits

**Exact labels.** New Theorems A-D: `PROVED` (exact algebra/analysis on abstract weights; Theorem D also gives `COUNTEREXAMPLE` positive partition-function families in the abstract class). Numerical S3 illustrations: `NUMERICAL`. Prior internal results in §1 are credited as `PROVED`/`PROVED-CONDITIONAL`/`COUNTEREXAMPLE` in their original scopes; actual-Wilson statements and `(UPT)/(CB0)/(CB1)/(E)` for Wilson are `OPEN`. No top-tier/a breakthrough.

**Reproduce.** From ``:
```sh
python3 working archive/report/checks.py > working archive/report/checks.log
tail -1 working archive/report/checks.log   # SUMMARY: PASS=729 FAIL=0
```
Checks are pure Python 3 stdlib (`fractions`, `math` only), deterministic, no file reads. S1 verifies finite-window `T_J` inverses and exact row-sum identities for integer `α,β` and forward norm criteria; S2 verifies exact rational integral bounds for `ζ(2)` and monotonicity/divergence of `n^{α-1}Σk^{-α}`; S3 is a clearly marked float illustration of the iterated-log semigroup and reduced-denominator law; S4 verifies exact positive-tower `Tρ=δ`, positivity, unit defect ratio and saturation/divergence; S5 verifies bridge constants `1/15, 17, 17/15`, `p<4` constants, `9/56`, `59/40`.

**Credits.** Internal: report/246/247/248/249/250/251/252/347; report `P0_BYPASS`; report/276/277/278/280/281/282; report external survey; prior public extracts `research/DILATION_DEFECT_INVERSE.md` etc. read only. External (all quoted/cited only; no files copied): Balaban 1984-88 DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; Smith Zenodo 24094979; Osterwalder-Seiler 1978; Shen-Zhu-Zhu CMP 2023; Kotecký-Shlosman CMP 83 (1982) 493-515; Creutz-Jacobs-Rebbi 1979; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; rStation preprints #2/#10/#11 at <https://rstation.ai/problems/yang_mills/papers> (AI-generated, unrefereed, no explicit licence; cite URLs only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Yi Yu Zenodo 25530047 (unrefereed, fixed spacing). No unlicensed material copied; no shared files, other slots, or `public repository` edited; submission via `release-process/submit_public.py` only (integrator review/commit/push).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
