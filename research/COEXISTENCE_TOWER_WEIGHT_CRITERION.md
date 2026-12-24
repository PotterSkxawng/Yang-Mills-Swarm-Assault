# Coexistence towers and admissible weights: refutation of the all-weight defeat claim, exact weighted constants, and a weight-adapted positive-tower criterion

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | (1) `COUNTEREXAMPLE` (exact, abstract positive-partition class): the "single coexistence tower defeats every admissible `K(w)<∞` weight" claim is false. The orbit-constant weight `w0(2^j3^k)=3^{4k}` has `K(w0)=1/15<∞`, `M(w0)=1`, and the `L=9,a=2,υ=1/10,s=3/2` coexistence tower satisfies `|ρ_{N,K}(S)|≤w0(S)x_K` with sharp constant `1` and `|D_N−D_K|≤16 w0(S)x_K` with sharp constant `16`. (2) `PROVED`: exact uniformization criterion `A_−(w):=sup_{k≥1,j≤0}(2^j3^k)^4/w(2^j3^k)<∞`; for `K(w)<∞` this is equivalent to the anchor condition `A_anc(w):=sup_k3^{4k}/w(3^k)<∞`, with `A_anc≤A_−≤16K(w)A_anc`, sharp weighted residual constant `A_−(w)` and sharp defect constant `16A_anc(w)`. (3) `PROVED`: weight-adapted positive-tower criterion generalizing the seed `(0.2)` to arbitrary positive weights. (4) Scope correction: among `K(w)<∞` weights the tower is defeated exactly by those with `liminf_k w(3^k)/3^{4k}=0` (all global power weights `S^p`, `p<4`, and all weights with `w(S)/S^4→0` at basepoints); power-weight `(R_p)` failures and the two-state endpoint constants `C_4=1`, `C_D^*=11.324910344…` are unchanged. |
| **Scope** | Exact operator/sequence algebra and abstract positive-partition families on the union of dyadic orbits `O_k={2^j3^k:j∈Z}`. No claim about the actual 4D SU(2) Wilson measure. Actual-Wilson `(R_p)` (`p<4`), absolute-log defect bounds `b>1`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, and the mass gap remain **`OPEN`**. |
| **Constants** | `K(w0)=1/15`, `M(w0)=1`, `‖T‖=17`; weighted residual `1`, defect `16`; `w_{p,q}(2^j3^k)=2^{pj}3^{qk}` (`p<4`): `K=1/(16−2^p)`, finite weighted bounds iff `q≥4`, constants `3^{min(0,4−q)}` and `16·3^{min(0,4−q)}` (`q=4: 1, 16`; `q=5: 1/3, 16/3`); `R=1−log cosh1∈[0.5662191695093701,0.5662191695729925]`; `C_D^*=11.3249103441480587…`, `C_4=1`, `Δ=0.5662191695…`, `15log2=10.3972…>2/137`. |
| **Files** | `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (`SUMMARY: PASS=2601 FAIL=0`, exit 0). |
| **One-line public summary** | An orbit-constant admissible weight uniformizes the positive coexistence tower that was claimed to defeat every admissible weight; the exact weight criterion and sharp constants are given for endpoint coexistence and positive towers. |
| **Opening exploited** | Seed coexistence tower (`L=9,a=2,υ=1/10,s=3/2`, `S_K=3^K`, `x_K=R3^{-4K}`, `u_k(2^j3^k)=R16^j` for `j≤0`) and its equation `(0.3)` claiming no fixed admissible weight can uniformize it; the positive-tower criterion `(0.2)`; the weighted-ray operator class and the two-state endpoint constants. |
| **Ledger item moved** | Positive canonical towers / endpoint coexistence / tower non-uniformity lane: the seeds' "all-weight defeat / no fixed admissible weight uniformizes the coexistence tower" is `REFUTED/CORRECTED`; exact admissibility criterion and weight-adapted tower criterion `PROVED`; actual-Wilson analog remains `OPEN` with the isolated missing lemma. |

---

## 1. Opening and what was tested

In the seed corpus, the exact coexistence tower on `𝒮=∪_{k≥1}O_k`, `O_k={2^j3^k:j∈Z}`, is
`u_k(2^j3^k)=R\,2^{4j}` for `j≤0` and `0` for `j≥1`, with `R=1−\log\cosh1`, `x_K:=R\,3^{-4K}`, `ρ_{N,K}=Σ_{K≤k<N}u_k`, `D_N−D_K=Tρ_{N,K}` where `(Tf)(2^j3^k)=16f(2^j3^k)−f(2^{j+1}3^k)`. It satisfies `(R_4)` with constant `1`, `(R_4^D)` with `16`, and fails every `(R_p)`, `p<4`, with `C_p^{min}(K)=3^{(4−p)K}→∞`.

The seed also claimed:

> **(seed claim)** "this single positive tower defeats every weight `w` with `K(w)<∞` … no fixed admissible weight (not merely no power/log weight) can uniformize this one coexistence tower" - because `K(w)<∞` allegedly implies `w(S)/S^4→0` along every orbit, applied at the anchors `S_K=3^K`.

**Diagnosis.** The operator theorem says `K(w)<∞` forces `w(2^iS)/2^{4i}→0` as `i→∞` **along each fixed ray**; it does not control the basepoint amplitude `w(S_0)/S_0^4` when `S_0` varies over infinitely many orbits. The seed conflated "tail ratio tends to 0 on each ray" with "anchor ratio tends to 0 across rays". The next section gives an explicit admissible weight refuting the claim.

## 2. Counterexample: an orbit-constant admissible weight

For `S=2^j3^k` define
\[
w_0(S):=3^{4k}.
\]
Then `w_0>0` on `𝒮`, is constant on each orbit `O_k`, and along every orbit
`w_0(2^mS)/(16^m w_0(S))=16^{-m}`, so
\[
K(w_0)=\sup_{S∈𝒮}\frac1{16}\sum_{m\ge0}16^{-m}=\frac1{15}<\infty,\qquad M(w_0)=\sup_S\frac{w_0(2S)}{w_0(S)}=1,\qquad \|T\|_{X_{w_0}}=17.
\]
Thus `X_{w_0}` is an admissible weighted space in the exact sense of the weighted-ray theorem. At the anchors `w_0(3^K)/3^{4K}=1` does **not** tend to `0`; along each forward orbit `w_0(2^j3^k)/(2^j3^k)^4=16^{-j}→0` as `j→∞`, showing the precise quantifier slip.

**Weighted bound of the tower.**
1. For `K≤k<N` and `j≤0`, `|ρ_{N,K}(2^j3^k)|=R16^j`; otherwise `ρ_{N,K}=0`. Hence
\[
\frac{|\rho_{N,K}(2^j3^k)|}{w_0(2^j3^k)x_K}
=\frac{R16^j}{3^{4k}\cdot R3^{-4K}}=2^{4j}3^{4(K-k)}\le1,
\]
with equality at `j=0,k=K` (`S=S_K`). Therefore `(R_{w_0})` holds globally with sharp constant `1`.
2. `(Tu_k)(2^j3^k)=16R` for `j=0` and `0` for `j≠0`. Thus at `S=3^k`, `K≤k<N`,
\[
\frac{|(D_N−D_K)(3^k)|}{w_0(3^k)x_K}=\frac{16R}{3^{4k}R3^{-4K}}=16\cdot3^{4(K-k)}\le16,
\]
with equality at `k=K`; `(R_{w_0}^D)` holds globally with sharp constant `16`.

**Conclusion.** The tower is uniformized by an admissible `K(w)<∞` weight. The seed's all-weight defeat claim is **false as stated**.

## 3. Exact uniformization criterion for the coexistence tower (`PROVED`)

For any positive weight `w` on `𝒮` put
\[
A_-(w):=\sup_{k\ge1,\;j\le0}\frac{(2^j3^k)^4}{w(2^j3^k)},\qquad
A_{\rm anc}(w):=\sup_{k\ge1}\frac{3^{4k}}{w(3^k)},\qquad
D_{\rm anc}(w):=A_{\rm anc}(w).
\]

> **Theorem 1.** For the coexistence tower and arbitrary positive `w`:
> 1. `(R_w)`: `sup_{N≥K≥1,S∈𝒮}|ρ_{N,K}(S)|/(w(S)x_K)<∞` **iff** `A_−(w)<∞`; when finite the sharp constant is `A_−(w)`.
> 2. `(R_w^D)`: `sup|(D_N−D_K)(S)|/(w(S)x_K)<∞` **iff** `A_{\rm anc}(w)<∞`; when finite the sharp constant is `16\,A_{\rm anc}(w)`.
> 3. If `K(w)<∞`, then `A_{\rm anc}(w)≤A_−(w)≤16K(w)A_{\rm anc}(w)`; hence `(R_w)⇔(R_w^D)⇔A_{\rm anc}(w)<∞`.

**Proof.** (1) On the support of `ρ`, `S=2^j3^k` with `K≤k<N`, `j≤0`, and `|ρ|=R2^{4j}`. Dividing by `w(S)x_K=w(S)R3^{-4K}` gives `2^{4j}3^{4K}/w(S)=3^{4(K-k)}(2^j3^k)^4/w(S)`. Since `K≤k`, the factor `3^{4(K-k)}≤1`, so the supremum over `N,K,S` is at most `A_−(w)`; taking `N=k+1,K=k` and `j` attaining (or approaching) the supremum of `(2^j3^k)^4/w` gives at least `A_−(w)`. (2) `T u_k` is supported at `S=3^k` with value `16R`; dividing by `w(3^k)R3^{-4K}` gives `16·3^{4K}/w(3^k)`, maximized over `K≤k` at `K=k`, so the sharp constant is `sup_k16·3^{4k}/w(3^k)`. (3) Fix `k` and write `a_j:=w(2^j3^k)/16^j` for `j∈Z`. `K(w)<∞` means `Σ_{m≥0}a_{j+m}≤16K(w)a_j` for every `j`. For `j≤0`, `Σ_{m≥0}a_{j+m}=Σ_{n≥j}a_n≥Σ_{n≥0}a_n=:T_0≥a_0`, hence `a_j≥T_0/(16K(w))≥a_0/(16K(w))=w(3^k)/(16K(w))`. Therefore
\[
\frac{(2^j3^k)^4}{w(2^j3^k)}=\frac{16^j3^{4k}}{16^ja_j}=\frac{3^{4k}}{a_j}
\le 16K(w)\frac{3^{4k}}{w(3^k)},
\]
while `j=0` gives the reverse lower bound `A_−≥A_{\rm anc}`. Sup over `k,j` proves (3). ∎

**Corollary 2 (corrected universal statement).** Among weights with `K(w)<∞`, the coexistence tower satisfies `(R_w)` iff `A_{\rm anc}(w)<∞`, i.e. iff `\liminf_{k\to\infty}w(3^k)/3^{4k}>0`; equivalently it is defeated by exactly those admissible weights with `\liminf_k w(3^k)/3^{4k}=0`. In particular it remains defeated by:
- every global power weight `w(S)=S^p`, `p<4`: `w(3^k)/3^{4k}=3^{(p−4)k}→0`, `C_p^{min}(K)=3^{(4−p)K}→∞`;
- every weight satisfying `w(S)/S^4→0` along the basepoints `3^k` (e.g. any weight bounded by `C S^q` at basepoints with `q<4`, or any globally subquartic weight with monotone anchor ratio).

The seed claim is therefore valid only for the anchor-decaying subclass above, not for all `K(w)<∞` weights.

**Orbit-homogeneous family.** Let `w_{p,q}(2^j3^k):=2^{pj}3^{qk}` (`p,q∈R`). Then `K(w_{p,q})=1/(16−2^p)` for `p<4` (`M=2^p`, `\|T\|=16+2^p`), and
`A_−(w_{p,q})=A_{\rm anc}(w_{p,q})=\sup_{k≥1}3^{(4−q)k}`, which equals `∞` for `q<4`, `1` for `q=4`, and `3^{4−q}` for `q>4`. Hence:
- `q<4`: weighted residual and defect bounds fail;
- `q=4`: both hold with constants `1` and `16` (here `w_{0,4}=w_0`);
- `q>4`: both hold with constants `3^{4−q}` and `16·3^{4−q}` (e.g. `q=5`: `1/3` and `16/3`).
Every `w_{p,q}` with `p<4` is admissible (`K<∞`), so this is a full one-parameter family of counterexamples to the all-weight claim.

## 4. Weight-adapted positive-tower criterion (`PROVED`)

The seed's positive-tower criterion `(0.2)` treats weights `S^p`. The correct weight-adapted version is:

> **Theorem 3.** Let `S_k→∞` be anchors with pairwise disjoint dyadic orbits `O_k`, `x_1≥x_2≥…>0`, and let `ρ_{N,K}=Σ_{K≤k<N}u_k` with `u_k` supported on `{2^jS_k:j≤0}`.
> (a) **(anchor-bump towers)** If `u_k(S_k)=A_k` and `u_k(2^jS_k)=0` for `j<0`, then for every positive weight `w`,
> `(R_w)` holds iff `sup_k A_k/(w(S_k)x_k)<∞`, and the sharp constant is that supremum.
> (b) **(full backward-ray towers)** If `|u_k(2^jS_k)|≤A_k2^{4j}` with equality at `j=0`, and the envelope is attained for all `j≤0` (or one restricts to the extremal envelope), put
> `B_k(w):=sup_{j≤0}2^{4j}w(S_k)/w(2^jS_k)∈[1,∞]`.
> Then `(R_w)` holds iff `sup_k A_kB_k(w)/(w(S_k)x_k)<∞`, with sharp constant equal to that supremum.

**Proof.** (a) At `S=2^jS_k` the residual equals `u_k(2^jS_k)`, nonzero only at `j=0`; the ratio is `A_k/(w(S_k)x_K)` with `x_K≥x_k` for `K≤k`, so the supremum over `N>K,S` is `sup_k A_k/(w(S_k)x_k)`, attained at `N=k+1,K=k`. (b) For `K≤k<N` and `j≤0`,
\[
\frac{|u_k(2^jS_k)|}{w(2^jS_k)x_K}\le\frac{A_k2^{4j}}{w(2^jS_k)x_K}
=\frac{A_k}{w(S_k)x_k}\cdot\frac{x_k}{x_K}\cdot\frac{2^{4j}w(S_k)}{w(2^jS_k)}
\le\frac{A_kB_k(w)}{w(S_k)x_k},
\]
since `x_k≤x_K`; taking the supremum over `k,j,K` gives the upper bound and the sharpness follows when the envelope is attained and `K=k`, choosing `j` near the supremum defining `B_k(w)`. For power weights `w=S^p` (`p≤4`), `B_k(w)=sup_{j≤0}2^{(4−p)j}=1`, so (b) reduces to the seed criterion `(0.2)`. ∎

The coexistence tower is the full backward-ray tower with `A_k=R`, `x_k=R3^{-4k}`, `S_k=3^k`; Theorem 1 is the specialization of Theorem 3(b) to `w_{p,q}` plus the exact evaluation of `B_k`.

## 5. Endpoint coexistence status and `E`

Unchanged and recertified in scope:
- **Two-state endpoint constants:** for `Z_r(S)=e^{(F_0+x_r)S^4}2\cosh(x_rS^4)` with `x_r↓0`, `G_r(S)=\log(1+e^{-2x_rS^4})`, one has `(R_4)` with sharp constant `C_4=1`, `(R_p)` failing for every `p<4` with sharp growth `x_K^{-(1−p/4)}`, and sharp `(R_4^D)` constant `C_D^*=\max_{y>0}[15\log2−16\log(1+e^{-2y})+\log(1+e^{-32y})]/y=11.3249103441480587…` (numerical bracket; monotonicity in `c` exact). None of these constants depends on the weight correction.
- **`E` fails for the endpoint coexistence tower:** for every fixed box `S`, `G_N(S)→\log2` as `N→∞`, so `D_N(S)→15\log2=10.3972…>2/137=0.0145985…`; thus `E` fails at every fixed box. This is a second, weight-independent obstruction alongside failure of `(R_0)`/`(UPT)`.
- **What survives of the no-go:** the coexistence tower still fails every global power weight `S^p` (`p<4`), every weight with anchor ratio tending to `0`, and the `(UPT)` weight class `w=1`; it still violates `(UPT)` (`|ρ(S_K)|/x_K=3^{4K}→∞`) and `E`. What fails is only the assertion that **all** admissible `K(w)<∞` weights are defeated: weight space `∪_{K(w)<∞}X_w` is strictly larger than `∪_{p<4}X_{S^p}` in the multi-orbit setting (the orbit-constant weight `w0` is not comparable to any global `S^p` at the anchors), and this larger class can uniformize the tower.

## 6. Minimal missing lemma for actual Wilson

All statements above are exact in the abstract positive-partition class and say nothing about actual 4D SU(2) Wilson. The correction removes one false obstruction but leaves the actual-Wilson bottleneck unchanged:

> **Minimal missing lemma (actual-Wilson tower analog).** An actual-Wilson uniform all-torus defect estimate - either `(UPT)` (uniform Kotecky-Preiss class for `A_K^W` and `A_K^W+W_{N,K}`), or the adjacent-step pair `(REF)+(AR_0)` / two-box `(TRS_2)`, or a direct absolute-log defect bound `|D_N(S)−D_K(S)|≤C S^4[\log_2(2S)]^{-b}x_K` with `b>1` - or a genuinely Wilson-specific exclusion of two-phase coexistence at the tuned coupling. None follows from positivity, canonical subtraction, exact RG algebra, thermodynamic limits, or weight engineering (including the corrected admissible weight `w0`, which is not the Wilson `(UPT)` weight `w=1` and grows orbitwise).

Actual-Wilson `(R_p)` (`p<4`), log-defect `b>1`, `(UPT)`, `(CB0)/(CB1)`, `E`, and the mass gap remain **`OPEN`**.

## 7. Certificates and reproducibility

`checks.py` is pure Python 3 stdlib (`fractions` only), deterministic, reads no files. Sections:
- `S0`: certified rational bracket `R∈[0.5662191695093701,0.5662191695729925]` via Taylor/atanh series with exact error terms.
- `S1`: `K(w0)=1/15`, `M(w0)=1`, `\|T\|=17`, orbit constancy, `w0(3^K)=3^{4K}`, forward ratio `16^{-j}`, `A_−(w0)=1`, exact weighted residual `≤1` (equality at `S_K,j=0,k=K`) and exact weighted defect `≤16` (equality), `Tu_k` supported at `j=0`.
- `S2`: global power weights `S^p`, `p=0..3`: `C_p^{min}(K)=3^{(4−p)K}` grows beyond `10^6` at `K=40`; anchor ratio decays.
- `S3`: `w_{p,q}` family: exact `K=1/(16−2^p)`, `A_-=3^{min(0,4−q)}`, weighted grid constants equal `A_-` and `16A_-`, `q=3` failure.
- `S4`: weight-adapted tower criterion (Theorem 3(a),(b)) checked on finite grids, including `B_k(w_{p,q})=1`.
- `S5`: anchor-decaying corrected criterion and `A_anc≤A_−≤16K A_anc`; `S6`: summary arithmetic.

Run from the report directory:
```
python3 checks.py > checks.log
# EXIT=0; SUMMARY: PASS=2601 FAIL=0
```
No external sources were used; all inputs are inherited internal reports and exact algebra. No unlicensed material was copied.

## 8. Ledger status change

| Item | Before | After |
|---|---|---|
| All-weight defeat / no fixed admissible weight uniformizes the coexistence tower | asserted `PROVED` in seed | **`COUNTEREXAMPLE` / corrected** (`w0=3^{4k}`, `K=1/15`, constants `1,16`); corrected criterion `PROVED` |
| Weight-adapted positive-tower classification | power weights only | **`PROVED`** for arbitrary positive weights (Theorem 3) |
| Endpoint coexistence `(R_4)`, `C_D^*`, E failure | two-state constants inherited | unchanged scope; `E` failure recorded; actual-Wilson analog **`OPEN`** |
| Actual Wilson analog | `OPEN` | **`OPEN`**; minimal missing lemma isolated |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
