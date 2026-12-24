# report - Campaign C20 Bridge/Consumer 1 (B1): Dilation-Defect Consumer Chains, Complete Weight Classification, and Quantitative mass-gap route/II Bridges

**Role:** Bridge/Consumer 1 for Campaign C20 (dilation defect, (UPT), (CB0)/(CB1), positive towers).
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` statement below is exact operator algebra, exact conditional consumer-chain algebra, or a positive-partition-function statement in the explicitly named abstract class. **No statement below proves an actual 4D SU(2) Wilson estimate; all actual-Wilson inputs remain `OPEN`.**

---

## 0. Verdict at a glance

1. **Complete weighted-ray classification of the dilation-defect operator (`PROVED`, Theorem 1).** For every bounded positive weight `w_j=16^j a_j` on a one-sided dyadic ray, with `K(w)=sup_j (1/16)Σ_{m>=0} a_{j+m}/a_j` and `P_j=Σ_{l<j}a_l`:
   - `T` is injective iff `inf_j a_j=0`;
   - `T` is surjective iff `K(w)<∞` or `sup_j P_j/a_j<∞`;
   - `T` is bijective iff `K(w)<∞`.
   This yields the exact four-way classification: bijective (`K<∞`); injective non-surjective (`K=∞, inf a=0`); surjective non-injective (`K=∞, inf a>0, sup P/a<∞`); neither. Power weights give `p<4` bijective, `p=4` neither (kernel `cS^4`, not onto), `p>4` surjective non-injective; log weights `a_j=(j+1)^{-b}` are injective non-surjective for every `b>0`. This completes the report weighted inverse theorem and resolves `p=4`/power-weight phrasing precisely.
2. **Absolute-log weights and a corrected sharp positive tower (`PROVED` / `COUNTEREXAMPLE` abstract; Theorem 3, §4).** On a full doubling-closed side class with absolute weight `w_abs^{(b)}(S)=S^4/[log_2(2S)]^b`, the defect-to-residual cross-weight norm is uniformly `≤ζ(b)/16` for `b>1` (sharp on the ray `S=2^j`), with one-log loss `b→b-1`. The report ray-relative log tower uses `S^4/(j+1)^b` with ray-dependent `S_0=3^k`; we record this scope qualification and construct a corrected absolute-log positive tower with defect bound constant `1` whose critical-box increments are `1/[1+(8/5)K]^b`. Hence the critical scale sum `Σ_K |D_{K+1}(S_K)-D_K(S_K)|` converges for `b>1` and diverges at `b=1` (harmonic) in a positive abstract tower. A residual-only consumer pays one additional log: residual exponent `c=b-1` yields scale summability only for `b>2`.
3. **All-box propagation theorem (`PROVED`, Theorem 2).** Under canonical pressure subtraction and `(R_p)` (or `(R_p^D)`, `p<4`) with rate `x_N→0`, every `G_N(S)` converges as `N→∞` **uniformly in the side `S` with weight `S^p`**, with sharp rate `|G_N(S)-G_∞(S)|≤C_p S^p x_N`; `D_N(S)→D_∞(S)` with `|D_N-D_∞|≤(16+2^p)C_p S^p x_N` (or `C_p^D S^p x_N` directly from `(R_p^D)`). If one scalar torus log-trace `log Z_N(S_0)` converges at a single side `S_0`, then the bulk pressure `F_N` converges and `log Z_N(S)` converges at **every** side `S` with explicit rate. Under `D_∞(ℓ_0)<2/137`, this yields an explicit cutoff `K_0` for Smith's seed `E` (`D_N(ℓ_0)≤2/137` for all `N≥K_0`), turning the qualitative `(FV-LIM)+D_∞<2/137 ⇒ E` statement into a certified quantitative bridge.
4. **Consumer-chain compilation for C01-C25 and exact mass-gap route/mass-gap routeI non-edge audit (`PROVED` graph / `PROVED-CONDITIONAL` edges, §5-§6).** C20 feeds the existence-side chain at four exact points: operator equivalence, fixed-box seed `E`, growing-box transfer, and critical-box summability/CB1. It has **no direct edge** to the block-averaging mass-gap routeI inputs `(H2)_diag, BP_loc, SDPI, coherence, fibre margin`; its only shared downstream node with existence is the fixed-box seed `E` feeding `E1_scalar`/`WIGHTMAN` conditionally. C20 has no edge to `O4c/c2/L10/SI+/I1/OPE/Ward`; those branches are orthogonal (report). Three named missing lemmas would be needed for any C20→mass-gap routeI bridge (WII-1..WII-3).
5. **Status for actual 4D SU(2) Wilson.** `(R_p)` (`p<4`), log defect bounds `b>1`, `(UPT)`, `(CB0)/(CB1)`, `D_∞<2/137`, `E`, `(H2)_diag`, `BP_loc`, and the mass gap all remain **`OPEN`**. No top-tier/a candidate result/Clay claim.

---

## 1. Setting and exact identities

Fix `L>=2`, `a>0`, `0<=υ<a`, and `γ:=a-υ>0`; set `x_K:=L^{-γK}`. For each cutoff depth `r` and each side `S` in a side class `𝒮⊂(0,∞)` closed under `S→2S`, let `Z_r(S)>0`, assume the thermodynamic pressure `F_r:=lim_{S→∞} S^{-4} log Z_r(S)` exists for each fixed `r`, and put
```
G_r(S) := log Z_r(S) - F_r S^4 = o(S^4),   ρ_{N,K}(S) := G_N(S) - G_K(S),
D_r(S) := 16 log Z_r(S) - log Z_r(2S).
```
Because `16 F_r S^4 - F_r(2S)^4=0`, the exact dilation identity (report/248/249) is
```
D_N(S) - D_K(S) = 16 ρ_{N,K}(S) - ρ_{N,K}(2S) =: (T ρ_{N,K})(S).        (1.1)
```
On a dyadic ray `O={2^j S_0}_{j>=0}`, write `f_j=f(2^j S_0)`, `w_j=16^j a_j>0`, `X_w={f: ||f||_w:=sup_j |f_j|/w_j<∞}`, and `(Tf)_j=16f_j-f_{j+1}`. Define
```
R(w):=sup_j w_{j+1}/w_j,   K(w):=sup_j K_j(w),   K_j(w):=(1/16)Σ_{m>=0} a_{j+m}/a_j,   P_j:=Σ_{l=0}^{j-1}a_l.  (1.2)
```
When `R(w)<∞`, `T∈B(X_w)` with `||T||=16+R(w)`; when `K(w)<∞`, `(T^{-1}g)_j=Σ_{m>=0}16^{-(m+1)}g_{j+m}`, `||T^{-1}||=K(w)`. These are report Theorems 1-2 (report/278). The hypotheses used by consumers are:
- `(R_p)`: `|ρ_{N,K}(S)|≤C_p S^p x_K` for all `N≥K≥1`, `S∈𝒮`;
- `(R_p^D)`: `|D_N(S)-D_K(S)|≤C_p^D S^p x_K` for the same quantifiers;
- absolute-log classes `(L_b)`: `|ρ_{N,K}(S)|≤C S^4/[log_2(2S)]^b x_K`, and `(L_b^D)` the same with `D_N-D_K`;
- `(UPT)`: uniform all-torus Kotecky-Preiss representation for both `A_K^W` and `A_K^W+W_{N,K}` with `||W_{N,K}||_*≤x_K` (report).

---

## 2. Theorem 1 - complete classification of `T` on weighted rays (`PROVED`)

> **Theorem 1.** Let `w_j=16^j a_j>0` and assume `R(w)<∞` (so `T` is bounded on `X_w`). With `K(w)` and `P_j` from (1.2):
> 1. `ker T = span{16^j}`; `T` is injective iff `inf_j a_j=0`.
> 2. `T` is surjective onto `X_w` iff `K(w)<∞` or `sup_j P_j/a_j<∞`.
> 3. `T` is bijective with bounded inverse iff `K(w)<∞`; then `||T^{-1}||=K(w)` and `||T||=16+R(w)`.
> 4. Consequently exactly one of four cases holds:
>    - bijective: `K(w)<∞` (and then `a_j→0`, so `inf a=0`);
>    - injective non-surjective: `K(w)=∞` and `inf_j a_j=0`;
>    - surjective non-injective: `K(w)=∞`, `inf_j a_j>0`, and `sup_j P_j/a_j<∞`;
>    - neither injective nor surjective: `K(w)=∞`, `inf_j a_j>0`, and `sup_j P_j/a_j=∞`.

**Proof.** Write `f_j=16^j u_j`, `g_j=16^j b_j`; then `f∈X_w ⇔ sup_j|u_j|/a_j<∞`, `g∈X_w ⇔ sup_j|b_j|/a_j<∞`, and `Tf=g` is equivalent to
```
u_j - u_{j+1} = b_j/16,   i.e.  u_j = c - S_j,  S_j:=(1/16)Σ_{l<j}b_l,                  (2.1)
```
with free constant `c=u_0`.

*Kernel.* `Tf=0⇔u_j≡c⇔f_j=c16^j`; `f∈X_w` iff `|c|sup_j a_j^{-1}<∞` iff `inf_j a_j>0`. This proves (1).

*Sufficiency in (2).* Let `||g||_w≤1`, so `|b_l|≤a_l`.
- If `K(w)<∞`: then `Σ_l a_l=a_0 Σ_m a_m/a_0=16a_0K_0<∞`, so `S_∞=(1/16)Σ_{l>=0}b_l` exists. Set `u_j=S_∞-S_j=(1/16)Σ_{l>=j}b_l`; then `|u_j|≤(1/16)Σ_{l>=j}a_l≤K(w)a_j`. Thus `f_j=16^j u_j∈X_w` and `Tf=g`.
- If `Σ_l a_l=∞` and `M:=sup_j P_j/a_j<∞`: set `u_j=-S_j`; then `|u_j|≤(1/16)Σ_{l<j}a_l≤(M/16)a_j`, so `f∈X_w` and `Tf=g`. (If `Σa_l<∞`, then `P_j→P_∞>0` and `a_j→0`, so `P_j/a_j→∞`; thus this case automatically has `Σa_l=∞`.)

*Necessity in (2).* Assume `T` is surjective; take `g=w` (`b_j:=a_j`), so `g∈X_w` has norm `1`. There is `f∈X_w` with `u_j=c-P_j/16` and `|u_j|≤M a_j`.
- If `Σa_l<∞`: `P_j→P_∞`; letting `j→∞` in `|c-P_j/16|≤M a_j` gives `c=P_∞/16`. Hence `Σ_{l>=j}a_l/16=|u_j|≤M a_j`, so `K(w)≤M<∞`.
- If `Σa_l=∞`: since `P_j→∞`, for all large `j` one has `P_j/16-c≥P_j/32`, hence `M a_j≥P_j/32`, so `sup_j P_j/a_j≤32M<∞`.

*Bijectivity (3).* `K<∞⇒Σa_l<∞⇒a_j→0⇒inf a=0`, so `T` is injective and by (2) surjective; the inverse norm formula is report Theorem 1. Conversely bijective implies both conditions; if `Σa<∞` then surjectivity gave `K<∞`; if `Σa=∞`, surjectivity plus bounded inverse would require? Actually bijective onto `X_w` plus `Σa=∞`: from (2), `sup P/a<∞`; then `P_j≤M a_j` and `P_j→∞` force `a_j→∞` eventually, so `inf a>0`, contradicting injectivity. Thus `Σa<∞` and `K<∞`. The four cases of (4) are the logical partition of (1) and (2). ∎

### Corollary 1.1 (power weights; `PROVED`)

For `w_j=2^{pj}`, `a_j=2^{(p-4)j}`, `R=2^p`:
```
p<4:  K=1/(16-2^p)<∞,  inf a=0,  bijective;  ||T||=16+2^p;
p=4:  a_j=1,  inf a=1>0,  K=∞,  P_j/a_j=j→∞,  neither; ker T=span{16^j};
p>4:  r:=2^{p-4}>1,  inf a=1>0,  K=∞,  P_j/a_j=(1-r^{-j})/(r-1)≤1/(r-1),
      surjective non-injective; ||T||=16+2^p.
```
Thus `p=4` is the unique power weight with non-surjectivity among `p>=0` (bijective `p<4`, surjective non-injective `p>4`), and it is neither injective nor surjective. The constants are
```
p       0     1     2     3     4
16+2^p  17    18    20    24    32
1/(16-2^p) 1/15 1/14 1/12 1/8  ∞
product 17/15 9/7  5/3   3     -
```
This reproduces earlier working reports and sharpens the classification wording.

### Corollary 1.2 (log weights and absolute-log weights; `PROVED`)

(a) For `a_j=(j+1)^{-b}`, `b>0`: `inf a=0` and `K(w)=∞` (for `b<=1` harmonic divergence; for `b>1`, `K_j≥(j+1)/(16(b-1))→∞`). Hence `T` is injective and non-surjective on `X_{w^{(b)}}`. For `b>1`, `T^{-1}:X_{w^{(b)}}→X_{w^{(b-1)}}` has exact norm `ζ(b)/16`, attained by `δ=w^{(b)}`; pointwise `h(n)/16` with `h(n)=n^{b-1}Σ_{m>=0}(n+m)^{-b}`, strictly decreasing from `h(1)=ζ(b)` to `1/(b-1)` (report). For `b<=1`, no residual bound of order `S^4` or better follows, and `D_b⇒R_0` fails (compact-support canonical examples).

(b) **Absolute-log version.** For `S>=1`, `w_abs^{(b)}(S):=S^4/[log_2(2S)]^b`. On a dyadic ray `S=2^j S_0` with `S_0∈[1,2)`, put `c:=1+log_2 S_0∈[1,2)`; then `w_abs^{(b)}(2^jS_0)=16^j S_0^4/(j+c)^b`, and
```
K_j(w_abs)= (1/16)Σ_{m>=0} ((j+c)/(j+c+m))^b = h(j+c)/16 <∞ per j only if b>1,
but sup_j K_j=∞ for every b>0 (since h(j+c)≥(j+c)/(b-1)→∞);
```
so `K=∞` and `T` is injective non-surjective for every `b>0`. For `b>1`, the exact cross-weight norm from `X_{w_abs^{(b)}}` to `X_{w_abs^{(b-1)}}` is `sup_{c>=1} h(c)/16 = ζ(b)/16`, attained on rays with `S_0=1`. Hence the one-log loss and constant `ζ(b)/16` are uniform over all dyadic rays in the full side class. The threshold `b>1` is exact.

### Examples table for Theorem 1 (`PROVED`; checks §S1)

| `a_j` | `inf a_j` | `K(w)` | `P_j/a_j` | classification |
|---|---:|---:|---|---|
| `2^{(p-4)j}`, `p<4` | 0 | `1/(16-2^p)` | ∞ (summable) | bijective |
| `1` (`p=4`) | 1 | ∞ | `j` | neither; `ker=span{16^j}` |
| `2^{(p-4)j}`, `p>4` | 1 | ∞ | `≤1/(2^{p-4}-1)` | surjective non-injective |
| `(j+1)^{-b}`, `b>0` | 0 | ∞ | - | injective non-surjective |
| `(j+1)^{-2}` | 0 | ∞ | - | injective non-surjective |
| `1/j!` | 0 | `e/16≈0.169893` | - | bijective; `||T||=32` |
| `1,2,1,2,...` | 1 | ∞ | `~j/2` med | neither |
| `(j+1)^2` | 1 | ∞ | `~j/3` | neither |

---

## 3. Theorem 2 - all-box propagation, pressure convergence, and quantitative E (`PROVED-CONDITIONAL` on the named hypothesis)

> **Theorem 2.** Assume `(R_p)` with `p<4` and constants `C_p`, `x_N=L^{-γN}→0`, on a doubling-closed side class `𝒮`, with canonical `G_r=o(S^4)`.
> (a) For every `S∈𝒮`, `G_N(S)` converges as `N→∞` to `G_∞(S)`, and
> ```
> |G_N(S)-G_∞(S)| <= C_p S^p x_N     for all N>=1, S∈𝒮.                (3.1)
> ```
> Moreover `D_N(S)→D_∞(S):=(T G_∞)(S)`, and
> `|D_N(S)-D_∞(S)| <= (16+2^p) C_p S^p x_N`; under `(R_p^D)` directly `|D_N(S)-D_∞(S)|<=C_p^D S^p x_N`, and the residual bound holds with `C_p=C_p^D/(16-2^p)`.
> (b) If in addition `log Z_N(S_0)` converges for one side `S_0∈𝒮`, then `F_N` converges to `F_∞`, and for every `S∈𝒮`,
> ```
> log Z_N(S) -> F_∞ S^4 + G_∞(S),
> |F_N-F_∞| <= S_0^{-4}[ |log Z_N(S_0)-log Z_∞(S_0)| + C_p S_0^p x_N ].     (3.2)
> ```
> (c) **Quantitative E.** Assume `(R_p^D)` with constant `C_p^D` on the four Smith torus-shape families, `D_∞(ℓ_0)<2/137` at a fixed box `ℓ_0`, and let `ε:=2/137-D_∞(ℓ_0)>0`. Then for every integer `K_0` with
> `C_p^D ℓ_0^p L^{-γK_0} <= ε` (e.g. `K_0=ceil((1/γ)log_L(C_p^D ℓ_0^p/ε))`), one has `D_N(ℓ_0)<=2/137` for all `N>=K_0`, i.e. Smith's fixed-box seed `E` holds at `ℓ_0`. Under `(R_p)`, replace `C_p^D` by `(16+2^p)C_p`.
> (d) For absolute-log defect bounds `(L_b^D)` (`b>1`), the residual bound `(L_{b-1})` with constant `ζ(b)/16 C` follows from Corollary 1.2, and (a)-(b) apply with weight `S^4/[log_2(2S)]^{b-1}`; at every fixed `S` this still gives convergence in `N` at rate `x_N`, but no `(R_0)` uniform-in-`S` rate follows when `b<=1`.

**Proof.** (a) Fix `S` and `N>=1`. For every `N' >= N`, `(R_p)` gives `|G_{N'}(S)-G_N(S)|≤C_p S^p x_N` (the RHS is independent of `N'`). Hence `G_{N'}(S)` is Cauchy, with limit `G_∞(S)`, and passing `N'→∞` gives (3.1). The identity `D_{N'}-D_N=T(G_{N'}-G_N)` gives
```
|D_{N'}(S)-D_N(S)| <= 16|G_{N'}-G_N|(S) + |G_{N'}-G_N|(2S)
                     <= (16+2^p) C_p S^p x_N.                  (3.3)
```
Take `N'→∞` (the bound is independent of `N'`) to get the `D` bound; under `(R_p^D)` the same argument gives `|D_{N'}-D_N|≤C_p^D S^p x_N`, hence the `D_∞` bound directly. Canonical inversion report Lemma 1 (or Theorem 1 with `K=1/(16-2^p)`) converts `(R_p^D)` to `(R_p)`. For `(d)`, apply Corollary 1.2 to `δ=D_N-D_K` and `ρ=G_N-G_K`, then (a) with weight `w_abs^{(b-1)}`.

(b) From `log Z_N(S_0)=F_N S_0^4+G_N(S_0)`, write `F_N-F_∞=[log Z_N(S_0)-log Z_∞(S_0)]/S_0^4 - [G_N(S_0)-G_∞(S_0)]/S_0^4` and use (3.1). Then `log Z_N(S)-F_∞S^4 = (G_N(S)-G_∞(S))+(F_N-F_∞)S^4+G_∞(S)`, giving (3.2).

(c) From (a) (or directly from `(R_p^D)` taking `N'→∞`), `|D_N(ℓ_0)-D_∞(ℓ_0)|≤C_p^D ℓ_0^p x_N` for all `N`. For `N≥K_0`, `D_N(ℓ_0)≤D_∞(ℓ_0)+ε=2/137`. ∎

**Sharpness and limits (`PROVED` abstract / inherited separations).** On the ray `S_j=2^j`, set `G_N(S_j):=(-1)^j S_j^p x_N`, `G_∞:=0`, `F_r:=0`. Then `|G_N-G_K|=|x_N-x_K|S^p≤x_K S^p` for `N≥K`, `G_N=o(S^4)` for `p<4`, and `D_N(S_j)=(-1)^j(16+2^p)S_j^p x_N`; thus the coefficient `1` in (3.1) and `16+2^p` in (3.3) are attained. The pressure input in (b) is necessary: the constant model `log Z_r(S)≡log2/15` has `(R_0)` with `C_0=0`, `G_N≡log2/15`, `D_r≡log2`, so `F_N≡0` converges but `D_∞=log2>2/137` and `E` fails. Conversely the disjoint-side profile on `S_K=3^K` (report §5.2) has `E` and `(R_3)` but fails `(R_0)`; thus no converse of (c) holds from `E` alone. The log threshold `b>1` in (d) is sharp in the abstract positive class (§4).

---

## 4. Theorem 3 - critical-box summability, absolute-log sharpness, and the residual-log penalty (`PROVED` / `COUNTEREXAMPLE` abstract)

Fix `γ>0`, `L>=2`, and put the critical box `S_K:=L^{γK/4}`, so `S_K^4 x_K=1`; assume `S_K∈𝒮` (otherwise restrict to the admissible subsequence of `K`, harmless for convergence/divergence).

> **Theorem 3.**
> (a) **Power weights.** If `(R_p^D)` holds with `p<4`, then at the critical box
> ```
> |D_{K+1}(S_K)-D_K(S_K)| <= C_p^D S_K^p x_K = C_p^D L^{(p/4-1)γK},            (4.1)
> ```
> and `Σ_{K>=K0}|D_{K+1}(S_K)-D_K(S_K)| <= C_p^D L^{(p/4-1)γK0}/(1-L^{(p/4-1)γ})<∞`. Under `(R_p)`, replace `C_p^D` by `(16+2^p)C_p`. At `L=3,γ=4` the exact geometric sums are `1/80, 1/26, 1/8, 1/2` for `p=0,1,2,3`.
> (b) **Absolute-log weights.** If the absolute-log defect bound `|D_N(S)-D_K(S)|<=C_D S^4/[log_2(2S)]^b x_K` holds for all `N>=K`, `S>=1`, with `b>0`, then at `S_K`
> ```
> |D_{K+1}(S_K)-D_K(S_K)| <= C_D/[log_2(2S_K)]^b <= C_D(4/(γ log_2 L))^b K^{-b},    (4.2)
> ```
> so `Σ_K |D_{K+1}(S_K)-D_K(S_K)| <= C_D(4/(γ log_2 L))^b ζ(b)<∞` **iff `b>1`**. For `b<=1` the bound does not imply summability.
> (c) **Sharpness at `b=1` (`COUNTEREXAMPLE` in the abstract positive-partition class).** Take `L=3, γ=4`, `S_K=3^K`, `x_K=3^{-4K}`, and side class `𝒮={2^j3^k: j>=0,k>=1}` (closed under doubling and containing all `3^k`). For each cutoff `r>=1` define the positive partition functions `Z_r(S)=exp(log Z_r(S))` with `F_r=0` and
> ```
> log Z_r(3^k) := h_k 1_{k<r},   log Z_r(2^j3^k) := 0 (j>=1),   h_k := 1/[16(1+8k/5)^b].    (4.3)
> ```
> Then `Z_r>0`, `F_r=0`, `G_r=log Z_r=o(S^4)` (bounded in `S` for fixed `r`), and for `N>K`,
> ```
> D_N(S)-D_K(S) = 16 h_k 1_{K<=k<N} if S=3^k (j=0), and 0 if j>=1.         (4.4)
> ```
> Using `log_2 3<8/5` (exact certificate `3^5=243<256=2^8`), `log_2(2·3^k)=1+k log_2 3 <= 1+(8/5)k`, so
> ```
> |D_N(S)-D_K(S)| <= w_abs^{(b)}(S) x_K  for all N>=K, S∈𝒮,          (4.5)
> ```
> i.e. the absolute-log defect bound holds with constant `C_D=1`. At the critical boxes `S_K=3^K`,
> `|D_{K+1}(S_K)-D_K(S_K)|=16h_K=1/[1+(8/5)K]^b`, which diverges harmonically at `b=1` and sums for `b>1`; the ratio to the bound `w_abs^{(b)}(3^K)x_K=1/[1+K log_2 3]^b` lies in `[(15/16)^b,1]`.
> (d) **Residual-only consumer penalty.** Suppose a consumer is handed only a residual-level absolute-log bound `|G_N(S)-G_K(S)|<=C S^4/[log_2(2S)]^c x_K` (and no defect-level bound). Applying `T` (norm `32`) gives only a defect bound with the same exponent `c`, so critical-box summation is licensed only for `c>1` (summable `c>1`, not at `c<=1`). Thus converting a defect bound `b>1` to residual `b-1` and then back to defect costs one full log exponent: direct defect-level summability needs `b>1`, while residual-only coarse data needs `b-1>1`, i.e. `b>2`.

**Proof.** (a) Substitute `S_K=L^{γK/4}`, `x_K=L^{-γK}` into `S_K^p x_K` and sum the geometric series. (b) `log_2(2S_K)=1+(γ log_2L/4)K >= (γ log_2L/4)K`, so `1/[log_2(2S_K)]^b <= (4/(γlog_2L))^b K^{-b}`; sum over `K>=1` gives `ζ(b)`. (c) Positivity and pressure are immediate from (4.3); for `N>K`, `ρ_{N,K}=G_N-G_K` equals `h_k` on `S=3^k` with `K<=k<N` and equals `0` on `S=2^j3^k` with `j>=1` (since both `N,K` logs are `0` there). Then `Tρ(S)=16ρ(S)-ρ(2S)`: at `S=3^k`, `ρ(2S)=ρ(2·3^k)=0` (j=1), giving `16h_k`; at `S=2^j3^k` with `j>=1`, both `ρ(S)` and `ρ(2S)` are `0`, giving `0`. Hence (4.4). For (4.5), on `S=3^k` with `K<=k<N`, `16h_k=(1+8k/5)^{-b} <= c_k^{-b}` because `c_k:=1+k log_2 3 <= 1+(8/5)k`; and `w_abs^{(b)}(3^k)x_K=3^{4(k-K)}/c_k^b >= c_k^{-b}` because `3^{4(k-K)}>=1`. Else both sides are `0`. At `S_K=3^K` the exact increment is `16h_K=1/(1+8K/5)^b`; harmonic divergence at `b=1` follows from `1+8K/5 <= 3(K+1)` giving lower bound `(1/3)(K+1)^{-1}`, and summability for `b>1` from `1+8K/5 >= (8/5)K`. (d) is the same geometric estimate with exponent `c=b-1`. ∎

**Remark 4.1 (ray-relative vs absolute logarithmic weight; scope qualification of report Proposition 4).** report defines `w^{(b)}_j=16^j/(j+1)^b` on the ray `S_j=2^j S_0` and lifts it to `S=2^j3^k` as `S^4/(j+1)^b`, which is ray-relative `\log_2(2S/S_0)` with `S_0=3^k`. For an absolute consumer weight `w_abs^{(b)}(S)=S^4/[\log_2(2S)]^b` (fixed `S_0=1`), the report tower's defect at `S=3^K` divided by `w_abs^{(b)}(3^K)x_K` grows like `(1+K\log_2 3)^b`, so it does **not** satisfy the uniform absolute-log defect bound. Our tower (4.3) is scaled by `[1+(8/5)k]^{-b}` and does; it preserves the same `b=1` threshold and supplies the missing sharpness certificate for absolute-log consumers. The single-ray operator theorems of report/278 are unaffected.

---

## 5. mass-gap route consumer-chain compilation and exact transfer constants

### 5.1 Typed consumer edges from Campaign C20

| Edge | Hypothesis consumed | Conclusion delivered | Exact constants / thresholds | Status | Missing input for actual Wilson |
|---|---|---|---|---|---|
| B1 | Weighted operator data on a ray | Complete classification of T: injective/surjective/bijective | K(w), 16+R(w), P_j/a_j criterion (Theorem 1) | PROVED | none (operator algebra) |
| B2 | (R_p^D), 0<=p<4, canonical G=o(S^4) | (R_p) residual bound | 1/(16-2^p): 1/15,1/14,1/12,1/8 | PROVED | (R_p^D) open |
| B3 | (R_p), 0<=p<4, canonical G | (R_p^D) defect bound | 16+2^p: 17,18,20,24 | PROVED | (R_p) open |
| B4 | Defect absolute-log b>1 | residual absolute-log bound exponent b-1 | ζ(b)/16; b=2 π²/96≈0.1028084, b=3 0.0751286, b=4 π⁴/1440≈0.0676452 | PROVED | log defect bound b>1 open |
| B5 | (R_p) or (R_p^D), rate x_N→0 | all-box G_N→G_inf, D_N→D_inf, sharp rates | |G_N-G_inf|<=C_p S^p x_N; |D_N-D_inf|<=C_p^D S^p x_N | PROVED (Theorem 2a) | (R_p) open |
| B6 | B5 + scalar log Z_N(S_0) convergence at one side | pressure F_N convergence + all-side log Z convergence | explicit error in (3.2) | PROVED-CONDITIONAL | scalar single-box trace limit / F_N convergence open; sector-resolved (P)/(FV-LIM) still open |
| B7 | (R_p^D) + D_inf(ℓ_0)<2/137 | quantitative Smith seed E: D_N(ℓ_0)<=2/137 for all N>=K_0 | K_0=ceil((1/γ)log_L(C_p^D ℓ_0^p/ε)), ε=2/137-D_inf(ℓ_0) | PROVED-CONDITIONAL | D_inf<2/137 or (FV-LIM)+D_inf margin open |
| B8 | (UPT) uniform all-torus KP class | |G_{K,W}-G_K|<=C_poly x_K; (R_0) with C_0=C_poly A_0; E directly | wrapping polymer constants C_poly, A_0; p=0 conversion 1/15, direct transfer 17, round trip 17/15 | PROVED-CONDITIONAL | (UPT) open; stronger than (CB0),(UCA) |
| B9 | (CB0) two-box terminal landing or (CB1) approximate-RG telescope | E / (B_tun) via Smith propagation | CB1 summed error <1/4097; scale summability threshold b>1 (Theorem 3) | PROVED-CONDITIONAL / PROOF SKETCH WITH GAPS on (CB1) reading | (CB0)/(CB1) open; exact (CB1) budget and reference-action membership open |
| B10 | (R_p) or (R_p^D) on all sides | growing-box transfer bound at S_K=L^{(s-1)K} | (16+2^p)C_p L^{-Γ_pK}, Γ_p=a-υ-p(s-1); s_max(p)=1+(a-υ)/p (p>0), ∞ (p=0); p=0 Γ_0=γ>0 all s | PROVED-CONDITIONAL | (R_p) open; independent seed needed unless UPT/CB0/CB1 supplies E |
| B11 | (L_b^D), b>1, absolute log | canonical residual L_{b-1}; critical box at s=1+γ/4 gives residual O(K^{-(b-1)}) | ζ(b)/16 in inversion; direct critical sum bound C_D(4/(γ log_2 L))^b ζ(b) | PROVED-CONDITIONAL | log defect bound b>1 open; b<=1 no R_0 and harmonic obstruction in positive class |
| B12 | (R_p^D) p<4 at but at critical box | summable critical defect increments | Σ <= C_p^D L^{(p/4-1)γK0}/(1-L^{(p/4-1)γ}); L=3,γ=4: sums 1/80,1/26,1/8,1/2 | PROVED | (R_p) open |
| B13 | Absolute-log defect b>1 | CB1-style summed critical error | C_D(4/(γlog_2L))^b ζ(b); b=1 sharp tower harmonic divergence; residual-only route needs b>2 | PROVED / COUNTEREXAMPLE abstract | log defect b>1 open; b=1 obstruction only abstract positive class |
| B14 | E (from B7/B8/B9) + I2 + Ward/F3 + OS | E1_scalar -> scalar Wightman on OS Hilbert space | E enters via F4/(AN) as in report Branch C | PROVED-CONDITIONAL | E, I1, I2, Ward/F3, OS all open; no sharp-time fields |
| B15 | C20 hypotheses/data | mass-gap routeI: (H2)_diag, BP_loc, SDPI, coherence, fibre margin | none | PROVED non-edge in typed DAG; missing bridge lemmas WII-1..3 | no direct C20 input; see §6 |
| B16 | C20 hypotheses/data | O4c/LOC2/c2/L10/(SI+)/I1/OPE/Ward | none direct | PROVED orthogonality (report M1/M2) | independent branches |

### 5.2 Growing-box transfer table and two parameter conventions (checked)

For S_K=L^{(s-1)K}, (R_p) gives |D_N(S_K)-D_K(S_K)| <= (16+2^p)C_p L^{-Γ_p K}, Γ_p=γ-p(s-1). The exact endpoint s_max(p)=1+γ/p (p>0), s_max(0)=∞. Two conventions appear in the corpus and must not be mixed:

| p | 16+2^p | 1/(16-2^p) | s_max(p), γ=19/10 (a=2,υ=1/10) | s_max(p), γ=1 (a=2,υ=1) |
|---:|---:|---:|---:|---:|
| 0 | 17 | 1/15 | ∞ | ∞ |
| 1 | 18 | 1/14 | 29/10 = 2.9 | 2 |
| 2 | 20 | 1/12 | 39/20 = 1.95 | 3/2 |
| 3 | 24 | 1/8 | 49/30 = 1.6333... | 4/3 |
| 4 | 32 | ∞ | 59/40 = 1.475 | 5/4 |

At s=s_max(p) the p<4 defect transfer bound is constant (Γ_p=0) and the report/249 positive threshold profile saturates it (defect =1 at Q_K=3^{K/p}); at s>s_max(p) the bound grows; at s<s_max(p) decay follows. For p=0, Γ_0=γ>0 for every finite s (no endpoint). The critical box of Theorem 3 is s=1+γ/4 (for p=4 this is s_max(4)); there p<4 gives geometric decay L^{(p/4-1)γK}, while absolute-log b>1 gives only polynomial K^{-b} at the endpoint (still summable iff b>1).

### 5.3 Exact CB1 / UPT / (CB0) comparison

- UPT => residual <= C_poly x_K (C_poly independent of K,N,S,h), hence (R_0) with C_0=C_poly A_0; via 1/15 canonical inversion |ρ_can|<=C_poly A_0 L^{-γK}/15; forward transfer <=17 C_poly A_0 L^{-γK}; UPT also gives E directly from the reference KP expansion at fixed physical box. Round-trip factor 17/15 is sharp in the abstract class (alternating residual).
- (CB0) as written constrains only two fixed coarse boxes; it does not imply (R_0) (disjoint 3^K profile, report §5.3), while it does give E directly through exact block-spin propagation (PROVED-CONDITIONAL).
- (CB1) approximate-RG telescoping sums one-box comparison errors over scales; the relevant C20 addendum is Theorem 3: at the critical box a p=4 absolute-log defect bound becomes summable exactly at b>1 (bound C_D(4/(γlog_2L))^b ζ(b)); at b=1 the positive tower has harmonic divergence even though the defect bound holds with constant 1. If a CB1 consumer only retains residual-level data, the threshold shifts to b>2 (Theorem 3d). For p<4 the critical sum is geometric with exact constants above. Missing for actual Wilson: any derivation of (UPT), (CB0)/(CB1), or a defect bound; no p=0 bypass exists (report/253).

---

## 6. mass-gap routeI non-edge audit and the three missing bridge lemmas

### 6.1 Typed graph audit (PROVED)

We audited the typed dependency graph between Campaign C20 nodes and the two walls. The machine-readable edge list and reachability checks are in checks.py §S5 (322 total PASS, 0 FAIL). Nodes used:
- C20 outputs: C20_OP_CLASS, C20_RP, C20_LOG, C20_TOWER, C20_UPT, C20_CB0, C20_CB1;
- existence-side nodes: ALLBOX_PROP, PRESSURE_CONV, R0, E_SEED, E1_SCALAR, CTL_SCALAR, FV_LIM, B_TUN, O4C, C2_INF, L10, SI_PLUS, I1, I2, WARD, WIGHTMAN;
- block-averaging mass-gap routeI nodes: H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP.

The graph is acyclic (Kahn check) and has the following path facts:
- C20 reaches E_SEED, CTL_SCALAR, E1_SCALAR, and (conditionally through E+I2+Ward/F3+OS) WIGHTMAN;
- C20 does **not** reach O4C, C2_INF, L10, SI_PLUS, I1, WARD, CONTINUUM_GAP, or YM_CLAY;
- C20 does **not** reach any mass-gap routeI input (H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP);
- mass-gap routeI does not reach E_SEED, and O4C/L10 do not reach E_SEED or C20_RP;
- WIGHTMAN and CONTINUUM_GAP are separate conjuncts toward the final Clay target: C20 can feed existence/Wightman scalar sector conditionally through E, but cannot supply the mass-gap routeI continuum gap.

Thus the only C20->existence-side consumer edges are B5-B14 above, and the only intersection with mass-gap routeI is at the final conjunction of an existence/Wightman theorem and a separate continuum-gap theorem; C20 alone has no mass-gap routeI edge. Label: PROVED for the typed graph/algebra; actual root nodes remain OPEN.

### 6.2 Why scalar defect data cannot determine mass-gap routeI inputs

mass-gap routeI inputs are Hilbert-space block-operator quantities at one coarse-graining step (report §1): T=[[A,C],[C*,D]] on H_c⊕H_v, S=A-CD^{-1}C*>0, alpha_SDPI=1/lambda_min(S), alpha_D=1/lambda_min(D), kappa=||A^{-1/2} C D^{-1/2}||², W, R_coh, Gram C_B, BP_loc. C20 outputs are scalar torus free-energy defects D_N(S) and canonical residuals G_N(S) (and Kotecky-Preiss global large-deviation controls in UPT/CB0/CB1). No algebraic identity expresses alpha_D, kappa, R_coh, C_B, or BP_loc in terms of D_N(S); the block operator T is a conditional-expectation covariance on local test functions, while D_N(S) is a single scalar per torus side. The positivity/reflection-positivity/rescaled-Gaussian examples of report already show that positivity-type hypotheses alone do not fix coherence or fibre constants (S1/S2, product-Gaussian 1/n' coherence, RP Gaussian kappa=675/3619), so no generic C20 hypothesis can imply mass-gap routeI constants. The graph audit records this as a non-edge, not an analytic inequality.

### 6.3 Missing bridge lemmas needed for any future C20->mass-gap routeI bridge

- **WII-1 (terminal KP class -> uniform coarse block SDPI/H2).** Prove that a uniform all-torus KP representation of the exact coarse action A_K^W and A_K^W+W_{N,K} (i.e. (UPT)) implies bounds on alpha_D, kappa, R_coh, and Gram constants on the coarse torus with constants independent of K,N,S. No such theorem exists; report quantifier #4 requires the same constants at every intermediate non-Wilson law, not only the terminal scale. Even a terminal-scale bound would not imply mass-gap routeI tower constants.
- **WII-2 (scalar dilation defect -> total-trace/FVC or trace-multiplicity budget).** Prove an inequality from D_N(S) (or a weighted defect bound) to the trace criteria/FVC budgets used in report N8-N11 and C22 (trace-multiplicity D_M(t)=30 ln(1+t)-15 ln(1+t²/M), SC-W/FT-W*). No scalar-to-operator-trace inequality exists; C20 supplies no such budget.
- **WII-3 (C20 defect bound -> BP_loc or coherence/fibre margin).** Prove BP_loc or (H2)_diag from (R_p)/(UPT)/(CB0)/(CB1). This fails in all known testbeds; product-Gaussian/RP-Gaussian persist bad coherence/fibre constants despite positivity/RP, and 1D Ising has all-L BL divergence while normalized X_avg holds. A proof would need a genuinely new Wilson-specific block estimate, not a C20 corollary.

Conversely, mass-gap routeI inputs (BP_loc/H2/coherence/fibre) do not imply (R_p), E, or UPT; N12 of report lists Smith E as an independent parallel input. Therefore C20 and mass-gap routeI remain orthogonal branches meeting only at the final Clay conjunction.

---

## 7. Campaign C01-C25 interface map

| Campaign | What C20 provides / exact edge | Missing lemma / kill test |
|---|---|---|
| C01 toron/principal-box effective potential | No direct edge; operator classification B1 is available for any scalar torus family; Theorem 2 can propagate any scalar finite-size defect once the toron/box family is defined | Need toron/spectral reduced-model proof; (R_p) supplies no holonomy potential |
| C02 fixed-box transfer spectrum/trace | E route (B7/B8/B9) and quantitative K_0 from Theorem 2c; B10 transfer at growing box | Need D_inf<2/137 or UPT/CB0/CB1; no spectrum/trace computation from C20 |
| C03 principal-box (CTL)_s/(P)/(FV-LIM) | Theorem 2b: (R_p) + scalar single-box log-trace convergence => scalar all-box convergence + F_N convergence with explicit rate | Sector-resolved spectral convergence, rank/tightness and escape dichotomy remain open; C20 gives scalar shadow only |
| C04 flux/twist sectors | No direct edge; operator theorem applies ray-by-ray; twisted D_N needs separate weights | Need twisted-sector uniform finite-size defect; twist sectors can switch/compete |
| C05 zero-free to B°/tuned box | E/B_tun route only through B7-B9; no direct transfer-ratio input | Tuned-box transfer ratios/effective multiplicity open; C20 cannot decide B° |
| C06 certified adaptive truncation | Exact constants table and negative tower non-uniformity examples (fixed truncation cannot imply uniform (R_p)) | Need volume-uniform additive truncation beyond current ceiling; N_pos grows with beta |
| C07 non-KP polymer frontier | UPT is a uniform KP terminal class; C20 formalizes its bridge output | Strong-coupling frontier beta<=0.36-0.60 far below tuned beta>=e20/2; no carry; need terminal landing |
| C08 constructive RG/(CF)_SN/(UCA*)/(CB0)/(CB1) | B8-B9/B13: UPT=>E and (R_0); CB0=>E; CB1 summability b>1 at critical box; constants 17,1/15,17/15,zeta(b)/16 | Need (CF)_SN/(UCA*) or terminal landing; no p=0 bypass; (CB1) reference action with non-Wilson terms open |
| C09 exact series/Borel | No direct edge; exact check tool reusable | Series coefficients do not bound D_N(S) uniformly in S |
| C10 coherence / C11 fibre margin / C12 SDPI / C13 X_avg/H2 / C14 chaos / C15 gauge compression | No edge; mass-gap routeI non-edge audit §6 | Need WII-1..3; product/RP counterexamples kill generic positivity/RP routes |
| C16 O4c/LOC2/c2 | Orthogonal; no edge either way (report M1/M2) | Need (O4c) ball uniformity, complex-B readings, c2=B_L; C20 supplies no flow estimate |
| C17 literal L10/(SI+)/E1 | Orthogonal; no edge either way | Need (SI+) or asymptotic O(1/u_k); C20 supplies no step-homogeneity |
| C18 UV-OS/Balaban/Smith print locks | Smith D_N identity and E target; Theorem 2c quantifies E once D_inf<2/137 | Smith displayed C_B is volume-exponential >=C(1+16S^4)e^{32E_*S^4}, beats p<4 weights; no finite-p bound from Balaban |
| C19 weighted (I1')/OPE/Ward/F3 | Only E feeds E1_scalar/Wightman conditional edge; no direct defect link | Need atom-mass density floor, R_nu OPE, d_C<=5 subtraction; independent of C20 |
| C20 dilation defect/UPT/CB0/CB1/towers | Internal: Theorems 1-3 and constants; sharpness; absolute-log correction | Actual Wilson (R_p), log b>1, UPT, CB0/CB1, E, D_inf<2/137 all open |
| C21 UV-wing GC*/CD-poly-W | No edge | Need fine/fibre witness or barrier; C20 scalar free-energy data gives no variance witness |
| C22 Wall bridges SC-W/FT-W*/finite groups | Potential only through WII-1 (terminal KP class -> block constants/trace budget); no SC-W/FT-W* edge | Need trace-multiplicity/FVC bridge and uniform level constants; WII-1 open |
| C23 Lean/statement fidelity | Rational/algebraic cores of Theorems 1-3 and constants table are formalizable; all-inequality parts need rational witnesses | Full real-analysis (limits, zeta, C_*) needs analytic library; no actual-Wilson theorem to formalize |
| C24 certified computation | checks.py (322 PASS/0 FAIL) exact Fraction certificates for constants, witness algebra, tower, DAG | Finite rational checks certify stated algebra only, not analytic estimates |
| C25 moonshot | C20 supplies a rigorous transfer/summability subroutine and exact obstructions | No standalone proof path; any moonshot must still close an independent actual-Wilson input |

---

## 8. Exact missing lemmas and kill tests

1. **(UPT)** uniform all-torus KP representation of A_K^W and A_K^W+W_{N,K} with constants independent of K,N,S,h: implies (R_0), E, and with Theorem 2 all-box scalar propagation; OPEN for Wilson. Kill test: any proof must exclude the coexistence/log towers; positivity + bulk factorization + exact-RG algebra alone cannot prove it (report, report §3.2).
2. **(CB0) two-box terminal landing** or strengthened all-torus version: CB0 gives E directly but as written does not imply (R_0) (disjoint 3^K profile); OPEN.
3. **(CB1) approximate-RG telescope** with summed one-box errors <1/4097 and non-Wilson reference action: OPEN; C20 Theorem 3 gives exact scale-summability threshold b>1 and residual-only penalty b>2.
4. **Independent fixed-box seed E**: D_N(h;ℓ0)<=2/137 for all N>=K0; OPEN. C20 supplies quantitative E from D_inf<2/137 (Theorem 2c) and exact separations E vs (R_p).
5. **Actual Wilson defect bound**: (R_p) for some p<4 or absolute-log (L_b^D) b>1; OPEN. Smith Prop. 4.32 displayed constant C_B>=C(A0+2)(1+16S^4)e^{32E_*S^4} beats every finite p<4 on growing boxes; kill test: any proof using Smith C_B directly on growing boxes fails.
6. **D_inf(ℓ0)<2/137 or (FV-LIM) at four Smith tori**: OPEN; under (FV-LIM), E is equivalent to D_inf<=2/137 (strict inequality gives E; borderline needs sign), and Theorem 2c gives the explicit finite-K threshold.
7. **WII-1..WII-3**: no C20->mass-gap routeI edge; OPEN bridge lemmas; kill test: any claim that (R_p)/UPT implies (H2)/BP_loc/coherence/fibre margin must fail on the graph audit and on known positivity/RP counterexamples.
8. **No p=0 bypass**: (R_0) does not imply E; E does not imply (R_0); coexistence tower satisfies (R_4) but fails (R_p) for p<4, (T_p), UPT; fixed-N truncation not uniform along tuning; actual Wilson (R_0) OPEN.

---

## 9. Status ledger and reproducibility

| Item | Status | Locator |
|---|---|---|
| Theorem 1 complete weighted-ray classification (injective/surjective/bijective four-way; K(w), P_j/a_j) | PROVED | §2; checks S1 |
| Power-weight trichotomy p<4 bijective (16+2^p,1/(16-2^p)), p=4 neither, p>4 surjective non-injective | PROVED | Cor 1.1; checks S1 |
| Log weights a=(j+1)^{-b}: K=∞, injective non-surjective all b>0; cross-weight norm ζ(b)/16 for b>1 | PROVED | Cor 1.2; checks S1/S3/S4 |
| Absolute-log weights: uniform K=∞ all b>0; cross-weight norm <=ζ(b)/16 sharp on S=2^j ray | PROVED | Cor 1.2(b) |
| Theorem 2 all-box propagation G_N→G_inf, D_N→D_inf with sharp rates; pressure/all-side convergence from single-side scalar trace limit | PROVED (conditional on (R_p)/(R_p^D)) | §3; checks S2 |
| Quantitative E cutoff K_0 under (R_p^D)+D_inf<2/137 | PROVED-CONDITIONAL | Theorem 2c; checks S2 |
| Theorem 3 critical-box summability p<4 geometric; absolute-log b>1 summable with C_D(4/(γlog_2L))^b ζ(b) | PROVED | §4; checks S3 |
| Corrected absolute-log positive tower with defect constant 1, increments 1/[1+(8/5)K]^b, harmonic divergence b=1 | PROVED algebra / COUNTEREXAMPLE abstract positive class | §4 Theorem 3c; checks S3 |
| Ray-relative vs absolute-log scope qualification of report Prop 4; residual-only penalty b>2 | PROVED | Remark 4.1; Theorem 3d |
| Typed C20->mass-gap route edges B1-B14 and C20->mass-gap routeI non-edge; DAG acyclic; O4c/L10/I1/Ward/Continuum gap unreachable from C20 | PROVED algebra / PROVED-CONDITIONAL edges | §5-§6; checks S5 |
| Missing bridge lemmas WII-1..WII-3; actual Wilson open roots M1-M8 | OPEN | §6-§8 |
| Actual 4D SU(2) Wilson (R_p), (L_b), (UPT), (CB0)/(CB1), E, D_inf<2/137, mass-gap routeI inputs, mass gap | **OPEN** | throughout; no Wilson claim |

**Reproducibility.** All files are in the working archive Run:
```
python3 the working archive > the working archive
```
Pure Python 3 stdlib (`fractions`, `math`), deterministic, reads no files, writes checks.log with **322 PASS / 0 FAIL** (exit 0): S0 rational log2(3) bracket; S1 operator classification/finite-window K/weights; S2 all-box propagation extrema and quantitative E arithmetic; S3 critical-box geometric sums, absolute-log tower exact inequalities and harmonic/ζ thresholds; S4 constants tables, π/ζ brackets, coexistence Δ(1) numerical bracket; S5 30-node/34-edge consumer DAG acyclicity and non-edge path audit; S6 route/roundtrip constants. The finite rational checks certify stated algebra and bounded inequalities; they do not prove any analytic actual-Wilson estimate.

**Inherited constants and errata/qualifications checked.** (i) Power constants 16+2^p and 1/(16-2^p), products 17/15,9/7,5/3,3 match report and report/278. (ii) Thresholds s_max(p) at γ=19/10 and γ=1 both verified; do not mix conventions. (iii) report Proposition 4 log tower is ray-relative (weight S^4/(j+1)^b on S=2^j3^k, i.e. S_0=3^k); for the absolute-log consumer weight S^4/[log_2(2S)]^b its ratio grows like (1+Klog_2 3)^b at S=3^K, so the corrected tower (4.3) is used here; this is a scope clarification, not a refutation of the single-ray theorem. (iv) report monotonicity h(n) gives sharp ζ(b)/16 for all b>1, upgrading report's numerical monotonicity for γ=2. (v) report ledger wording 'p>4 surjective non-injective, p=4 unique non-surjective' is sharpened by Theorem 1: p=4 is neither injective nor surjective; general weights can be injective non-surjective or neither.

**Credits and lineage.** Internal: report/248/249/250/253 (dilation identity, inverse-T, UPT/CB0/CB1, separations, saturation), report/278/282 (weighted inverse theorem, log loss, coexistence/log towers, UPT bridge constants), report/399 (mass-gap routeI and existence consumer DAGs and constants), report (report ledger). External: no new external source was fetched or used as a mathematical input; external status from report remains context only (Clay unsolved; an external public claim existence-only package Apache-2.0; Alpoge-Sussman cite-only no licence; rStation unrefereed cite-only; Goldstein-Guevara 3D abelian Higgs Apache-2.0 not 4D pure YM; fixed-spacing CC-BY-4.0 strong-coupling leads cannot reach tuned coupling). No unlicensed material was copied.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
