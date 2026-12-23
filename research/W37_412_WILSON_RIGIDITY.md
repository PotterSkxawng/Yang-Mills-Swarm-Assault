# report REPORT - Cavalry: Wilson Rigidity, Bessel Recurrence, and Intermediate-Law Comparisons

**Slot:** report (Cavalry rapid exploitation, support role) · **Wave:** report · **Status:** substantive; checks in `checks.py`/`checks.log`
**Read inputs (read-only):** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md` (Opening 27 and R11), `research/HOW_THEY_SOLVED_IT.md`, `the working archive`, `external_research/HANDOFF.md`, `the working archive`, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, `research/report.md`, `research/report/...` references as cited.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**No overclaim:** every `PROVED` item below is a theorem about single-plaquette/positive central measures, formal β-series, or elementary algebra. Nothing here proves or refutes the actual 4D SU(2) Wilson mass gap, `E`, `(H1)`, `(H2)` or any continuum claim.

---

## 0. Verdict at a glance

1. **Exact algebraic rigidity dichotomy (`PROVED`).** For SU(2) character ratios `r_n` with `r_0=1`, `W_n(r)=0` for all `n≥1` and `r_n≠0` for all `n≥1` is equivalent to the existence of `t∈R` with `r_{n-1}-r_{n+1}=(n+1)t r_n` for every `n≥1` (`t=(1-r_2)/(2r_1)`). For a **positive central measure on SU(2)** (`|r_n|≤1`) with all `r_n≠0`, the only solutions are:
   - **(Wilson curve)** `r_n=I_{n+1}(β)/I_1(β)` for some `β∈R\{0}` (SU(2) single-plaquette Wilson law, including β<0); or
   - **(center atoms)** `t=0`, `r_even=1`, `r_odd=s` with `|s|≤1`, realized by `μ=((1+s)/2)δ_I+((1-s)/2)δ_{-I}`.
2. **COUNTEREXAMPLE to unconditional rigidity.** Center mixtures `r_even=1, r_odd=s` are positive central single-plaquette laws (singular, supported on `{±I}`) that satisfy `W_n=0` for **all** `n≥1` but are not Wilson laws. Thus `W_n=0` all `n` alone does **not** force the Wilson curve; an absolute-continuity/`r_n→0` (no center atom) hypothesis is necessary. The exact parity sequence `r_odd=s, r_even=0` also satisfies all `W_n=0` algebraically but is not a positive measure with `r_n→0`. Degenerate branches with a first zero `r_m=0` at arbitrary `m` remain `OPEN`.
3. **Finite truncation is strongly non-rigid (`PROVED`).** For every `K≥1`, the positive density `w_K(θ)=1+a χ_{K+2}(θ)` on SU(2), with `0<|a|<1/(K+3)` (e.g. `a=1/16` for `K≤6`, `a=1/(2(K+3))` in general), is a non-Wilson positive law satisfying `W_1=...=W_K=0` **exactly** and failing only at `W_{K+1}=(K+3)r_{K+2}²≠0`. Explicit values for `a=1/16`: `W_{K+1}=1/(256(K+3))` at `K=1..6` (`1/1024, 1/1280, 1/1536, 1/1792, 1/2048, 1/2304`). No finitely supported nonzero sequence satisfies all `W_n`.
4. **Exact intermediate-law series (`PROVED` formal germs).** For the 2D character-RG rung-1 law `r_n^(1)=r_n(β)^4`,
   `W_1(r^(1))=19β^8/1769472 − 7β^10/1769472 + 373β^12/424673280 − 155β^14/1019215872 + …` (matches report).
   For the exact 4D one-step blocked law (`a_1=E[χ_1]`, `a_2=E[χ_2]` known through β¹²),
   `W_1^{4D,blocked}=19β^8/1769472 − 7β^10/1769472 + 1183β^12/424673280 + O(β^14)`.
   The 2D rung-1 and 4D blocked `W_1` germs agree through β¹⁰ and **first differ at β¹²** (`373` vs `1183` over `424673280`); both leave the Wilson locus at β⁸.
5. **Separation of adjacent laws (`PROVED` identities + `NUMERICAL` tables).** U(1) Wilson satisfies the exact U(1) Bessel invariant `r_1(r_1-r_3)=2r_2(1-r_2)` through β¹⁶ (and at all orders by the Bessel recurrence). U(1) Villain `r_n=e^{-n²/(2κ)}`, cyclic `Z_3/Z_2` heat kernels, SU(2) rung-1, 4D blocked, and convolution/anisotropy- laws `r_n(β_1)r_n(β_2)` violate `W_1` (nonzero numerically; table below).
6. **Anisotropic / 3D / twist / large-N comparison.** The bare single-plaquette SU(2) weight is the same Wilson curve in 2D, 3D, 4D and on anisotropic lattices (coupling `β_{μν}` per plane); `W_n=0` is dimension-, anisotropy- and twist-blind. It therefore cannot by itself separate 3D SU(2) results (Francescato), `R²×T²` 't Hooft-flux weak-coupling results (Misumi), anisotropic semi-strong coupling results (Shen), or U(N) large-N results (Nissim) from 4D R⁴ Wilson. Only **coarse/intermediate** laws leave the curve (through blocking/convolution).
7. **Actual 4D SU(2) `(H2)`/mass gap:** unaffected, **`OPEN`**. `W_n=0` is an algebraic Wilson-curve diagnostic, not a proof schema for intermediate-law `(H2)`.

---

## 1. Setup, definitions, exact identities

Let `μ` be a central probability measure on `SU(2)` (equivalently a class-function single-plaquette law, possibly singular). Let `χ_n` be the character of spin `n/2`, normalized `χ_n(I)=n+1`, so `χ_n(θ)=sin((n+1)θ)/sinθ` (`θ∈[0,π]`, `cosθ` half-angle parameter). Define

```
a_n := E_μ[χ_n],   a_0 = 1,   r_n := a_n/(n+1)   (n≥0, r_0=1).
```

For the Wilson weight `w_β(U)=e^{β cosθ}=Σ_{n≥0}(n+1)c_n(β)χ_n(U)` with `c_n=2I_{n+1}(β)/β`, `r_n=I_{n+1}(β)/I_1(β)` (`QUOTE` report §2.1). Positivity gives `|a_n|≤n+1`, hence **`|r_n|≤1`** for every positive central law. This boundedness is the key rigidity input.

Bessel recurrence `I_{n-1}-I_{n+1}=(2n/β)I_n` divided by `I_1` gives
`r_{n-1}-r_{n+1}=(2(n+1)/β)r_n`. Eliminating `β` gives (report eq. (2.2)):

```
W_n(r) := (n+1) r_n (r_n - r_{n+2}) - (n+2) r_{n+1} (r_{n-1} - r_{n+1}) = 0,   n≥1,
```
with the n=1 normalization used in report: `W_1 = r_1(r_1-r_3) - (3/2) r_2(1-r_2)` (zero set unchanged by the factor 2).

**Algebraic lemma (`PROVED`).** Suppose `r_0=1` and `r_n≠0` for all `n≥1`. Then `W_n(r)=0` for all `n≥1` if and only if there exists `t∈R` with
```
r_{n-1} - r_{n+1} = (n+1) t r_n    for all n≥1,    t = (1-r_2)/(2r_1).
```
*Proof.* At `n=1`, `W_1=0` reads `r_1(r_1-r_3)=(3/2)r_2(1-r_2)=(3/2)r_2(2t r_1)=3t r_1r_2`; since `r_1≠0`, `r_1-r_3=3t r_2`, i.e. the recurrence at n=1; also `r_0-r_2=2t r_1` by definition of `t`. Inductively, if the recurrence holds at n, then `W_n=0` gives `(n+1)r_n(r_n-r_{n+2})=(n+2)r_{n+1}(n+1)t r_n`; dividing by `(n+1)r_n≠0` yields `r_n-r_{n+2}=(n+2)t r_{n+1}`, the recurrence at n+1. Conversely, the recurrence immediately gives both sides of `W_n=0` equal to `(n+1)(n+2)t r_n r_{n+1}`. ∎ (`checks.py` §2 exact Fraction sample.)

**Center mixtures and point masses (`PROVED`, exact).** For `s∈[-1,1]`, set `r_even=1` (`n≥0`), `r_odd=s`. Direct substitution gives `W_n=0` for all `n≥1` (`checks.py` §2 exact `n≤50` for `s=1/3,-1/2,3/4`). These are the character ratios of `μ_p=pδ_I+(1-p)δ_{-I}` with `s=2p-1` (`χ_n(I)=n+1`, `χ_n(-I)=(-1)^n(n+1)`). In particular `δ_I` (`r_n≡1`) and `δ_{-I}` (`r_n=(-1)^n`) solve all `W_n=0`.

**Parity algebraic sequence (`PROVED`, algebraic only).** `r_0=1`, `r_odd=s`, `r_even=0` (`n≥2`) satisfies `W_n=0` for all `n≥1` (each term has a zero factor; exact `n≤50` check). It is not a positive a.c. law with `r_n→0`: if `r_{2k}=0` for all `k≥1`, the `θ→π-θ` symmetrization of `μ` has all even character expectations zero, hence equals Haar; positivity then forces `μ=w\,dU` with `w≥0∈L¹`, and Riemann-Lebesgue gives `r_n→0`, forcing `s=0`.

---

## 2. Main rigidity theorem (`PROVED`)

**Theorem (Wilson-curve rigidity on `SU(2)` with nonzero ratios).** Let `μ` be a positive central probability measure on `SU(2)`, `r_n=a_n/(n+1)`, `r_0=1`. Suppose `r_n≠0` for all `n≥1` and `W_n(r)=0` for all `n≥1`. Then exactly one of the following holds:

1. **Wilson law:** there is `β∈R\{0}` with `r_n=I_{n+1}(β)/I_1(β)` for all `n≥1` (with `β→0` giving Haar `r_n=0` only in the degenerate limit).
2. **Center law:** `t=0`, `r_{2k}=1` for all `k≥0`, `r_{2k+1}=s` for a constant `s∈[-1,1]` with `s≠0`, and `μ=((1+s)/2)δ_I+((1-s)/2)δ_{-I}`.

*Proof.* By the algebraic lemma, `r_{n-1}-r_{n+1}=(n+1)t r_n` for all `n≥1`.
- If `t≠0`: For `t>0` put `z=2/t>0`. The recurrence is the three-term modified Bessel recurrence for `I_{n+1}(z)` and `K_{n+1}(z)`; the solution space is 2-dimensional (two initial values `r_0,r_1`), and every solution is `A I_{n+1}(z)+B K_{n+1}(z)`. As `n→∞` for fixed `z>0`, `I_{n+1}(z)→0` super-exponentially while `K_{n+1}(z) ~ ½ Γ(n+1)(z/2)^{-(n+1)}` grows factorially. Since positivity gives `|r_n|≤1`, boundedness forces `B=0`; `r_0=1` fixes `A=1/I_1(z)`, so `r_n=I_{n+1}(z)/I_1(z)` = Wilson at `β=2/t`. For `t<0`, set `u_n=(-1)^n r_n`; then `u_{n-1}-u_{n+1}=(n+1)|t|u_n`, `|u_n|≤1`, so `u_n=I_{n+1}(2/|t|)/I_1(2/|t|)` and `r_n=(-1)^n I_{n+1}(2/|t|)/I_1(2/|t|)=I_{n+1}(β)/I_1(β)` with `β=2/t=-2/|t|` (using `I_{n+1}(-x)=(-1)^{n+1}I_{n+1}(x)` and `I_1(-x)=-I_1(x)`). Both signs are positive measures `e^{β cosθ}dU/Z_β`.
- If `t=0`: `r_{n-1}=r_{n+1}` for all `n≥1`; with `r_0=1`, `r_{2k}=1` for all `k≥0`, `r_{2k+1}=s=r_1`. Then `a_2=3r_2=3`. Since `|χ_2(U)|≤χ_2(I)=3` with equality only at `U=±I`, `E[χ_2]=3` forces `μ({±I})=1`. Writing `p=μ({I})` gives `a_1=2p-2(1-p)=4p-2`, `s=r_1=a_1/2=2p-1∈[-1,1]`. Conversely these center mixtures satisfy `W_n=0` (verified). Excluding `s=0` (which violates `r_1≠0`) gives case 2. ∎

**Corollary (`PROVED`).** Among positive central laws with `r_n→0` (equivalently no atom at `±I`) and `r_n≠0` for all `n≥1`, `W_n=0` for all `n≥1` characterizes the SU(2) Wilson curve `β∈R` (plus `β=0` Haar as limit). In particular `W_n=0` is a **strictly Wilson-specific invariant** on this class: U(1) Villain, cyclic heat-kernel, 2D character-RG rung-1, 4D blocked, and convolution laws fail it.

**Counterexample / caveat (`COUNTEREXAMPLE` + `OPEN`).** Without the nonzero-ratio hypothesis, the center mixtures above are positive non-Wilson solutions of all `W_n=0`; the parity sequence is an algebraic non-positive solution. The classification of positive solutions with a zero `r_m=0` for some finite `m` (e.g. the first-zero branch `m=2`, `r_1≠0`, `r_2=0`, `r_3=r_1`, with `r_4≠0` free at leading order) is **OPEN**; no such positive a.c. law satisfying all `W_n` is known. We do not claim the full degenerate-zero classification.

---

## 3. Finite-truncation non-rigidity (`PROVED`)

**Theorem.** For every integer `K≥1`, every `0<|a|<1/(K+3)` and `N=K+2`, the class-function density on `SU(2)`
```
w_{N,a}(θ) = 1 + a χ_N(U(θ)),   χ_N(θ)=sin((N+1)θ)/sinθ,
```
is strictly positive (`|χ_N|≤N+1`, so `|a χ_N|≤|a|(K+3)<1`) and defines a positive central single-plaquette law with `c_0=1`, `r_N=a/(N+1)`, `r_n=0` for all other `n≥1`. It satisfies
```
W_1 = ... = W_K = 0   exactly,     W_{K+1} = (K+3) r_N^2 = a^2/(K+3) > 0.
```
*Proof.* For `n≤K`, `W_n` involves only `r_{n-1},r_n,r_{n+1},r_{n+2}` with `n+2≤K+2=N`; at most one of these indices equals `N`, and all others are `0` except `r_0=1` (only at `n=1`, where `r_2=0` for `K≥1`; if `K=1`, only `r_3=r_N` appears in `r_1(r_1-r_3)` and `r_2=0`). Checking each term: for `n≤K-1`, `r_{n-1},r_n,r_{n+1},r_{n+2}` include `r_N` with `n+2=N` only when `n=K`, so for `n<K` all four except possibly `r_0=1` at `n=1` are zero; `W_1=0` requires `r_1=r_2=r_3=0` unless `N=3=K+1`? For `K=1,N=3`: `r_1=r_2=0,r_3=a/4`; `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)=0`. For `K≥2`, `N=K+2≥4`, so `r_1=r_2=r_3=0` and `W_1=0`. For `2≤n<K`: all four indices `≤n+2≤K+1<N`, zero, so `W_n=0`. At `n=K`: `r_{K-1}=r_K=r_{K+1}=0`, `r_{K+2}=r_N`; `W_K` has factor `r_K` in first term and `r_{K+1}` in second, so `0`. At `n=K+1`: `r_{K+1}=r_K=0`, `r_{K+2}=r_N`, `r_{K+3}=0`; `W_{K+1}=0-(K+3)r_N(0-r_N)=(K+3)r_N^2>0` (for `K+1=1` never since K≥1; `K+1≥2` so no `W_1` normalization). With `a=1/16`, `K=1..6`: `r_N=1/(16(K+3))`, `W_{K+1}=1/(256(K+3)) = 1/1024,1/1280,1/1536,1/1792,1/2048,1/2304`, exactly as printed by `checks.py` §3. ∎

**Degree-2 example (`PROVED` / numeric check).** `w=1+2r_1χ_1+3r_2χ_2` with `r_2=10^{-4}`, `r_1=√(3r_2(1-r_2)/2)=0.01224684…` is positive (`min w=0.9519` on a fine grid) and solves `W_1=0` but is non-Wilson (`r_3=0`, `W_2≠0`).

**No finite-support sequence (`PROVED`).** If `(r_n)` has finite nonzero support with last nonzero index `M≥1`, then `W_M=(M+1)r_M²≠0` (or `W_1=r_1²≠0` for `M=1`). Hence all-order rigidity fails only through moving high-character tails (`N=K+2→∞` here), consistent with "infinite order needed" in R11.

---

## 4. Blocking action on `W_n` and exact intermediate-law germs (`PROVED` series; `NUMERICAL` tables)

### 4.1 2D character-RG and 4D one-step blocked laws

- 2D planar character RG (`r_n→r_n^4`, positivity preserving, report §3) gives `W_1(r^(1))` exactly:
  `19β^8/1769472 − 7β^10/1769472 + 373β^12/424673280 − 155β^14/1019215872 + 37161251β^16/1643791358361600 − 995339β^18/328758271672320 + 98791981β^20/263006617337856000 + …` (exact `Fraction`, `checks.py` §1). Leading term `(19/27) q²` with `q=r_1^4~β^4/256` because `r_2^4=(κ_W r_1²)^4` and `κ_W(0)=2/3`; in general
  `W_1(r^4)=q²[1-(3/2)(r_2/r_1²)^4]+O(q^4)` at leading order, which is **not invariant** under `r→r^4`: `κ_W(β)^4∈(16/81,1)` varies with `β` (report: `κ_W∈(2/3,1)`).
- 4D exact one-step blocked law (`a_1=E[χ_1]`, `a_2=E[χ_2]` from earlier working reports): `r_1=a_1/2`, `r_2=a_2/3`; using `a_1=β⁴/128−β⁶/768+β⁸/1536+509β¹⁰/1105920−165277β¹²/849346560+…`, `a_2=β⁸/110592−β¹⁰/442368+77β¹²/212336640+…` (r_3 contributes only at order β¹⁶ to `r_1r_3`),
  `W_1^{4D,blocked}=19β^8/1769472 − 7β^10/1769472 + 1183β^12/424673280 + O(β^14)`.
  **First difference from the 2D rung-1 `W_1` is at β¹²** (`373` vs `1183` over `424673280`), although both have the same leading `κ^4`-type mismatch and both leave the Wilson curve at β⁸. (report noted matched `β_eff` series agree through β⁶ and differ at β⁸; the `W_1` invariant is a cleaner comparison and agrees through β¹⁰, differs at β¹².)
- report's numeric statement `W_1(r^4)>0` for `0.05≤β≤20` is reproduced (`checks.py` §4: `W_1(r^4)=3.83e−8, 7.53e−6, 7.59e−4, 2.40e−2, 3.09e−2, 1.22e−2` at β=0.5,1,2,5,10,20); `W_1(r^4)` is not identically zero for any finite β.

### 4.2 Numeric separation table (`NUMERICAL`, `checks.py` §4-5)

`W_1` (normalized as in report) for SU(2) Wilson, rung-1 `r^4`, U(1) Wilson invariant `W_1^{U1}=r_1(r_1-r_3)-2r_2(1-r_2)`, U(1) Villain `r_n=e^{-n²/(2β)}`, Z_3 heat kernel `r_n=(1+2e^{-3β/2}\cos(2π n/3))/(1+2e^{-3β/2})`:

| β | `W_1`(SU(2) Wilson) | `W_2`(Wilson) | `W_1(r^4)` | `W_1^{U1}(U1 Wilson)` | `W_1^{U1}(Villain)` | `W_1^{U1}(Z3)` |
|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 0.0 | 5.4e−20 | 3.83e−8 | −2.1e−17 | 9.93e−2 | −5.93e−1 |
| 1 | 2.1e−17 | −1.7e−18 | 7.53e−6 | 0.0 | 1.27e−1 | −7.46e−1 |
| 2 | 5.6e−17 | −1.4e−17 | 7.59e−4 | 5.6e−17 | 5.94e−2 | −3.52e−1 |
| 5 | −2.2e−16 | −2.8e−16 | 2.40e−2 | 3.3e−16 | 8.87e−3 | −4.96e−3 |
| 10 | −3.9e−16 | −8.9e−16 | 3.09e−2 | 2.2e−16 | 1.49e−3 | −2.75e−6 |
| −2 | 5.6e−17 | −1.4e−17 | 7.59e−4 | 5.6e−17 | n/a | n/a |

U(1) Wilson `W_1^{U1}=0` is also certified as an exact `Fraction` power series through β¹⁶ (`checks.py` §5). U(1) Villain nonzero is analytic: `W_1^{U1}(Villain)=1-e^{-2/κ}-2(1-e^{-1/(2κ)})?` direct substituting `r_1=e^{-1/(2κ)},r_2=e^{-2/κ},r_3=e^{-9/(2κ)}`: `r_1(r_1-r_3)-2r_2(1-r_2)=e^{-1/κ}-e^{-5/κ}-2e^{-2/κ}+2e^{-4/κ}`, nonzero e.g. `0.0993` at κ=0.5.

### 4.3 Convolution / anisotropy- (`NUMERICAL`)

Convolution of two central Wilson laws has ratios `r_n(β_1)r_n(β_2)` (product of Fourier coefficients). Values (`checks.py` §4):

| (β1,β2) | `r_1` | `r_2` | `r_3` | `W_1` |
|---|---:|---:|---:|---:|
| (1,1) | 5.7693e−2 | 1.5386e−3 | 2.3456e−5 | 1.023e−3 |
| (1,2) | 1.0403e−1 | 5.2462e−3 | 1.5446e−4 | 2.979e−3 |
| (0.5,5) | 8.8995e−2 | 4.3542e−3 | 1.3414e−4 | 1.405e−3 |
| (2,−1) | −1.0403e−1 | 5.2462e−3 | −1.5446e−4 | 2.979e−3 |

Thus convolution-like anisotropic/blocked/coarse laws-is immediately off the Wilson curve (`W_1≠0`), while a product of separate Wilson plaquette weights with couplings adding on the same plaquette remains Wilson with summed coupling.

---

## 5. Anisotropic and 3D/2D/large-N comparisons (from report survey; no overclaim)

All external items below are `CLAIMED`/unrefereed as noted in report and are **not** 4D pure-YM proofs; we only compare their single-plaquette/structural status.

1. **Bare Wilson single-plaquette weight is dimension-, anisotropy- and twist-blind (`PROVED` trivial).** `w_β(U)=e^{β cosθ}` uses only `β`; `W_n=0` holds for every `β∈R`, every orientation/plane coupling `β_{μν}`, every dimension `d≥2`, and every twist/topological sector, because it is a local one-plaquette identity. Hence `W_n=0` **cannot** distinguish:
   - **Francescato 3D SU(2) Wilson** (Hexagon `2612.00919v3`, `2612.03348v2`, Dec 2026, CC-BY-4.0, AI-generated/unrefereed): 3D SU(2) transfer gap/uniform volume/area law for `0<β≤1.80` via computer-certified seeds and purity bootstrap. Its bare plaquette laws lie on the same Wilson curve as 4D; its certified seeds concern 3D transfer/blocking geometry, not a `W_n` inequality, so it neither contradicts nor transfers to 4D R⁴. Any 3D blocked intermediate law is non-Wilson (`W_1(r^4)`-type test applies formally) and is not covered by Wilson `β`-germ estimates.
   - **Misumi arXiv:2612.00849** (Dec 1, 2026): SU(2) Wilson on `R²×T²` with unit 't Hooft flux, fixed compact `N`, weak coupling `g_0→0`: vacuum, clustering, area-law upper bound, gap→`ω0`, glueball bound state. Twist/flux modifies global boundary conditions/sectors; the local single-plaquette law remains Wilson (`W_n=0`), so our rigidity invariant has no bearing on the tube construction and does not extend it to R⁴.
   - **Shen arXiv:2611.39042** (Nov 28, 2026): anisotropic lattice YM at semi-strong couplings (3D+ arbitrary `β12`, small `β13,β23`), uniqueness, not crossover. Per-plane single-plaquette weights are Wilson with different `β_{plane}`; `W_n=0` holds for each plane, while an effective averaged/convolution law `r_n(β_1)r_n(β_2)` violates `W_1` (table above). Shen's anisotropic window is not a Wilson-curve theorem and is far from 4D weak coupling.
   - **Nissim arXiv:2510.22788** (Oct 2025): U(N) lattice YM in the 't Hooft regime: mass gap, unique infinite-volume limit, large-N via U(1)×SU(N) random environment. Our `W_n` is rank-1 SU(2)-character-specific; U(1) has its own exact Bessel invariant `W_1^{U1}=0` (checked), and for `U(N)` `N≥2` character coefficients obey multivariate Schur/Casimir recurrences, not the scalar `W_n`. The U(N) large-N gap is not a single-plaquette Wilson-rigidity statement and does not give 4D SU(2) R⁴ control.
   - **Piazza-Shen arXiv:2610.35286** (Oct 26, 2026): volume-uniform LSI for 2D SU(N) Wilson at all couplings via two-scale disintegration. 2D all-coupling positive result; not 4D; single-plaquette Wilson curve is dimension-blind, so `W_n=0` does not explain the 2D/4D gap-the difference is in the block-averaging/two-scale inequality, not the local Bessel law.
   - Context baseline (report): an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) constructs Wightman QFT from 4D Wilson lattice for every simple compact G but proves **no unique infinite-volume limit and no mass gap**; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) confirm verification/replay status (Alpöge-Sussman cite-only, no licence; 12,589 Lean modules build, SU(2), subsequential, one observable, no gap). These do not bear on `W_n` rigidity.

**Bottom line comparison.** `W_n=0` is a clean **single-plaquette algebraic Wilson-curve separator**; it is not a dimension/anisotropy/twist separator and cannot be the missing analytic input for 4D weak-coupling `(H2)`. Its value for intermediate-law classification is negative/diagnostic: every exact blocked/convolution/rung-1 law leaves the Wilson curve, so Wilson single-plaquette estimates (v7 Thm 118-120; report §6) do not apply to intermediate laws, and an all-`f` intermediate-law `(H2)` theorem must handle general non-Wilson positive laws. Actual 4D SU(2) `(H2)_diag` remains **`OPEN`**; no a breakthrough claim.

---

## 6. Files, reproducibility, and verification status

| File | Content |
|---|---|
| `REPORT.md` | this report |
| `checks.py` | pure-stdlib deterministic checks: exact Fraction SU(2) Bessel series and `W_1,W_2,W_3` through β²⁰; exact 2D rung-1 and 4D blocked `W_1` coefficients; exact algebra (`W_n=0 ⇔ recurrence`, center mixtures, parity sequence, finite-truncation `w=1+aχ_{K+2}`, last-nonzero formula); float Bessel separation tables (Wilson, r^4, U(1) Wilson/Villain, Z3, convolutions); exact U(1) Wilson Bessel invariant through β¹⁶ |
| `checks.log` | captured output of `python3 checks.py` (see end of file; all assertions PASS) |

Run from this directory: `python3 checks.py` (Python 3.9.6 stdlib only; <2 s).
All external citations above are credited from `the working archive` and its raw manifest; no external files copied. `the public repository` untouched; public submission via `the release process/submit_public.py --wave report --slot report` only.

---

## 7. OPEN blockers / follow-ups

1. **Degenerate-zero rigidity (`OPEN`).** Classify positive central measures with `W_n=0` all `n` when some `r_m=0` (first-zero branches beyond parity/center). Current theorem requires `r_n≠0` for all `n≥1`.
2. **Blocking transformation of `W_n` (`OPEN`).** `W_1(r^4)` is explicit, but no general quantitative law for how `(W_n)` transforms under exact 4D blocking beyond formal germs; no control of `W_n` along the dyadic tower at `β_eff=O(1)` (4D linked-cluster series loses control ~`β_W≈1.4-1.5`).
3. **Intermediate-law classification (`OPEN`).** `W_n=0` kills Wilson-membership; it does not prove `(H2)` for any intermediate law. The missing uniform fibre Poincaré/Schur gap, summable `C_B,j−1≤K/n_{j-1}`, pinning/curvature coupling excluding hidden holonomy (report/150/154) are untouched.
4. **Actual 4D SU(2) mass gap (`OPEN`):** unchanged; no claim of 4D proof or refutation.
5. **External checks:** Francescato/Misumi/Shen/Nissim are self-described/unrefereed claims per report; we did not replay any external artifact. To integrate into public docs, verify citations/licences and avoid presenting 3D/2D/large-N results as 4D Wilson theorems.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
