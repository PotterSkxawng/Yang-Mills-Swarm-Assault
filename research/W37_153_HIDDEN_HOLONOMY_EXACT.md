# Hidden-holonomy pinning: exact cyclic-Ising certificates, Dobrushin audit

**Slot:** report · **Opening 17** · **Role:** E3 Exploit-Computation
**Work dir (all writes):** `[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`CLAIMED` for external assertions.

---

## 0. Verdict at a glance

| # | Claim | Label |
|---|---|---|
| 1 | **Actual 4D SU(2) Wilson pinning / `(H2)_diag` / NC3 remains OPEN.** Nothing here proves a scale-uniform fibre-gap bound or a Wilson counterexample. All new computations concern the cyclic-Ising row-holonomy ladder toy. | **OPEN** |
| 2 | **Exact ladder identities:** summing over visible `e` gives an exact h-marginal cyclic Ising with `p_eff = e^{2Jh} cosh(2Jc)`, and for `m=M/2` hidden sites the two-wall sector fraction is exactly `Z_2/Z_0 = [m(m-1)/2] e^{-4Jh} sech²(2Jc) = 2m(m-1) e^{-4Jh}/(q_c+q_c^{-1})²`, `q_c=e^{2Jc}`. Verified by exact `Fraction` enumeration at `M=4,6` (`logs/algebra_check.log`). | **PROVED** (elementary algebra + exact finite arithmetic) |
| 3 | **Refinement of the report “rare sector” phrase (`ERRATUM`-level clarification):** `Z_2/Z_0 ∝ m(m-1)`, so at fixed `Jh` the two-wall sector is *not* rare at large `M` (e.g. `Jc=0.5, Jh=1`: `R=0.046` at `M=8` → `1.461` at `M=40`; `Jh=2`: `8.45e-4` → `2.68e-2`). The asymptotic reduction `C_A^{(2)}` is valid for fixed `M` as `Jh→∞`; keeping the sector rare as `M` grows requires `Jh ≥ (1/4)log(2m(m-1)) - (1/2)log(2cosh 2Jc) + O(1)` (log-growing coupling, not a fixed `Jh`). | **PROVED** arithmetic identity; **PROOF SKETCH WITH GAPS** for a sharp finite-`Jh` leakage threshold |
| 4 | **Independent audit of report Fourier numbers:** my sector-2 expectation code reproduces the report Fourier table at `n'=4, Jc=0.5` (`M=20`: Var `11.635707`, `E'=18.953440`, ratio `0.613910`) and `Jc=2.0` (`M=20`: ratio `0.703180`). | **NUMERICAL** (exact finite-state sums; inherited numbers verified) |
| 5 | **Exact rational certificates for scale-uniform failure:** for rational `q_c=2` (`Jc=0.346574`) and `q_c=3` (`Jc=0.549306`), at `n'=4`, the rational linear test `f(h)=Σ_j (2j-(m-1)) h_j` gives exact `Fraction` ratios `Var/E'` at `M=8..16`; after a small-size transient they increase (`q_c=2`: `0.368780` at `M=10` → `0.377232` at `M=12` → `0.395294` at `M=14` → `0.418697` at `M=16`; `q_c=3`: `0.378824 → 0.390800 → 0.412160 → 0.438772`). Combined with the report analytic Fourier bound `C_A^{(2)} ≥ M/(16π²)` (elementary `Var≥M²/(4π²)`, `E'≤3M+O(1)`), this certifies unbounded `C_A^{(2)}` at fixed `Jc>0` as `M→∞`, and hence `sup_{M,Jh} C_A^{min,line}=∞` with `Jh=Jh(M)`. | **PROVED** finite rational values; **PROVED** (inherited/audited report analytic bound) for all `M` |
| 6 | **Conditional-independence pinning bound:** at `Jh=0`, `C_A^{min,line} ≤ n'/M` (report Prop. 1); exact rational checks at `M=4,n'=2` give `0.455000 ≤ 0.5`, `M=6,n'=4` give `0.634925 ≤ 0.666667`; at `ph=2` (`Jh=0.3466`, `qc=2`) the same trial gives `0.519682 > 0.5` and `0.652999 > 0.6667?` (for `n'=2`: `0.519682>0.5`), confirming the bound is not uniform in `Jh`. | **PROVED** (proof audited) + **NUMERICAL** exact rational |
| 7 | **Dobrushin is far from necessary and cannot deliver scale-uniform pinning in this toy:** a binary bond of coupling `J` has maximal single-neighbour TV influence `tanh(2|J|)` (proof: max of `(1/2)|tanh(x+2J)-tanh(x-2J)|` at `x=0`). Hence single-site row sums are `R_h = 2tanh(2|Jh|)+2tanh(2|Jc|)` on hidden sites and `R_e = 2tanh(2|Jc|)` on visible sites; the conditional hidden chain (`given e`) has row sum `2tanh(2|Jh|)`. Thresholds `|J|<ln(3)/4=0.274653...`; exact check `2tanh(2 ln3/4)=1`. At report's pinned equal-coupling toy `J=1`, the row sum is `2tanh(2)=1.928055>1` although exact `C_A` is bounded (`~0.426`); at `Jh=0` the joint criterion fails for all `Jc>0.274653` although the exact bound `C_A≤n'/M` holds for every `Jc`. | **PROVED** |
| 8 | **Low-temperature / staggered-mode exact diagnostic (`M=8, n'=4`, exact `Fraction` values in `V=ker E[·|e]`):** ferromagnetic or zero hidden coupling stays bounded (`ph=4,qc=2,Jh=0.693,Jc=0.347`: staggered ratio `0.385305`; `ph=1,qc=2`: `0.476194 ≤ 0.5`). Antiferromagnetic hidden coupling with `|Jh|>Jc` blows up strongly (`ph=1/4,qc=2, Jh=-0.693,Jc=0.347`: `1.725921`; `ph=1/8,qc=2`: `5.634641`; `ph=1/16,qc=2`: `21.240882`), while at/near balance `|Jh|≤Jc` it is suppressed (`ph=1/4,qc=4, Jh=Jc=0.693`: `0.930959`). Thus positive path coupling alone does not pin all fibre modes (staggered hidden order escapes); the apparent boundary `|Jh|≈Jc` is finite-`M` numerical evidence, asymptotic threshold `OPEN`. | **PROVED** finite rational values; **NUMERICAL/PROOF SKETCH** boundary; matches report independently (their model differs) |
| 9 | **rStation #10 Dobrushin audit (`CLAIMED`, unrefereed AI preprint, cite only):** for 4D SU(2) pure Wilson its Cor. 5.2 counts `2(d-1)=6` plaquettes per link, 3 co-links per plaquette, factor `1/2`, giving row sum `≤(1/2)·6·3·β = 9β` and threshold `β<1/9`. The incidence arithmetic is correct, but the result is fixed-spacing strong-coupling uniqueness/clustering (`β<1/9≈0.111`, far below the `β≈2.2` crossover and tuned `β_k≥k+2≥14`), applies to the raw Wilson law only, and gives no uniform fibre constant `C_A^{min}` or intermediate non-Wilson law estimate. Not usable as a Wall-II pinning input. | External **CLAIMED**; arithmetic **PROVED**; applicability assessment |
| 10 | **Cohen exact TV Dobrushin threshold audit (`CLAIMED`, unrefereed computer-assisted, CC-BY-4.0):** abstract gives row sum `6(d−1)L_1(β)/I_1(β)` for `0≤β≤2/(5(d−1))` and root `β_0(4)` in `(π/24, 2/15)`. Independent 60-digit stdlib series gives `β_0(4)=0.131030771115333387029405...` (bracket width `1.7e-51` at working precision; `row sum=1`), matching the quoted `0.13103077...`; `row sum(1/9)=0.848216`, `row sum(1/8)=0.954060`, `row sum(0.14)=1.067503`. At fixed lattice spacing strong coupling only; no fibre pinning/scale uniformity, no actual-Wilson `(H2)` input. | External **CLAIMED** (root independently verified **NUMERICAL**) |

---

## 1. Model, conventions and exact identities

Use the report path-coupled cyclic-Ising ladder on `M=2m` rows: visible `e_k∈{±1}` (even rows), hidden `h_k∈{±1}` (odd rows), `k∈Z_m`, with unnormalised weight

\[
w(e,h)=\exp\!\Big(J_h\sum_k h_k h_{k+1}+J_c\sum_k h_k(e_k+e_{k+1})\Big).
\tag{1.1}
\]

Equivalently with `p_h=e^{2J_h}` and `q_c=e^{2J_c}`, `w ∝ p_h^{A_h} q_c^{A_c}`, where `A_h=#\{k:h_k=h_{k+1}\}`, `A_c=(2m+\sum_k e_k(h_{k-1}+h_k))/2`; all ratios below are rational for rational `p_h,q_c`.

**Exact marginal (`PROVED`).** Rewrite the cross term as `Σ_k e_k(h_{k-1}+h_k)` and sum each `e_k`. At site `k`, `h_{k-1}+h_k` is `±2` if bond `(k-1,k)` is satisfied and `0` at a domain wall. Hence summing `e` gives

\[
\sum_e e^{J_c\sum_k e_k(h_{k-1}+h_k)}
 = (2\cosh 2J_c)^{A_h}\,2^{m-A_h},
\qquad
\frac{w_h(h'{\rm\ agree})}{w_h(h'{\rm disagree})}
 = e^{2J_h}\cosh(2J_c)=:p_{\rm eff}.
\tag{1.2}
\]

So the `h`-marginal is a cyclic Ising chain with bond weight ratio `p_eff=e^{2Jh}\cosh(2Jc)` (not `e^{2Jh}` alone). In the two-wall sector `S_2` (exactly `m(m-1)` configurations), `A_h=m-2` is constant, so the `h`-marginal is exactly uniform on `S_2`, independent of `J_c` (as used in report and verified here).

**Exact sector fraction (`PROVED`).** For `r` domain walls (`r` even), summing `e` gives `q_c^m 2^r (q_c+q_c^{-1})^{m-r}` per `h` (`q_c^m` common to all sectors). With `2\binom{m}{r}` configurations at `r` walls:

\[
Z_0=2\,p_h^m 2^m(q_c+q_c^{-1})^m,\qquad
Z_2=m(m-1)\,p_h^{m-2}\,2^2(q_c+q_c^{-1})^{m-2},
\]
\[
\frac{Z_2}{Z_0}
 = \frac{2m(m-1)}{p_h^2(q_c+q_c^{-1})^2}
 = \frac{m(m-1)}{2}\,e^{-4J_h}\operatorname{sech}^2(2J_c).
\tag{1.3}
\]

Exact `Fraction` brute-force enumeration for `(M,p_h,q_c)=(4,2,3),(4,3/2,2/5),(4,1/4,3),(6,\ldots)` matches (1.2)-(1.3) and the per-`h` weight formula (`logs/algebra_check.log`, all `True`; e.g. `M=4,p_h=2,q_c=3`: `Z_2/Z_0=9/100`). This corrects the unqualified scaling “`δ ∝ e^{-4J_h}`” in report §4.1: the prefactor is sector-size dependent, `R=2m(m-1)e^{-4J_h}(2\cosh 2J_c)^{-2}` (`logs/sector_fraction.log`). At `J_c=0.5`: `J_h=1`, `R(M=8)=4.615e-2`, `R(M=40)=1.461`; `J_h=2`, `R=8.453e-4 → 2.677e-2`; `J_h=20`, `R≈4.5e-35 → 1.4e-33`. The threshold `Jh0(M)` where `R=1` is `(1/4)log(2m(m-1))-(1/2)log(2cosh 2Jc)`: `0.2310, 0.6162, 0.9800, 1.3348` at `M=8,16,32,64`. Thus a genuinely rare two-wall sector along `M→∞` requires `J_h` to grow logarithmically (at least) with `M`; fixed `J_h` eventually leaves the low-temperature rare-sector regime. (A sharp finite-`J_h` fibre-ratio leakage bound is not proved here: `PROOF SKETCH WITH GAPS`.)

---

## 2. Exact sector computations and rational certificates

### 2.1 Independent audit of the inherited report Fourier table

`proto.py` computes the exact finite-state expectation of `E'_{n'}(f)` for a test `f(h)` on `S_2` in the `Jh→∞` limit (active outside groups use the sector conditional expectation; inactive groups contribute `f²`; matching the report `H_2` form). For the Fourier test `f(h)=Re Σ_j h_j e^{2πij/m}` (`n'=4`) it reproduces report `logs/fourier_check.log` to displayed digits:

| `M` | `8` | `10` | `12` | `14` | `16` | `18` | `20` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Var(f)` | 2.666667 | 3.618034 | 4.800000 | 6.197265 | 7.803917 | 9.617211 | 11.635707 |
| `E'(f)` (`Jc=0.5`) | 6.918152 | 9.169665 | 11.270615 | 13.271226 | 15.205690 | 17.095294 | 18.953440 |
| `ratio` (`Jc=0.5`) | 0.385459 | 0.394566 | 0.425886 | 0.466970 | 0.513223 | 0.562565 | 0.613910 |

`Jc=2.0` at `M=20` gives ratio `0.703180`; `Jc=0.05` ratio `0.559843` at `M=20` (`logs/fourier_audit.log`). These values are `NUMERICAL` (double-precision finite sums, exact state enumeration); the exact rational certificates below use arbitrary-precision `Fraction` arithmetic.

### 2.2 Exact rational `Fraction` certificates (linear test)

For rational `q_c=2` and `q_c=3`, `n'=4`, `M=8..16`, the rational linear test `f(h)=Σ_{j=0}^{m-1}(2j-(m-1))h_j` (projected as in the sector limit) gives exact `Fraction` values (`exact_sector.py`, `logs/exact_sector.log`; full sums over all `M` interval positions):

| `q_c` (Jc) | `M` | `Var(f)` | `E'(f)` | `Var/E'` (exact) | decimal |
|---|---:|---:|---:|---:|---:|
| 2 (0.346574) | 8 | 24 | 568/9 | 27/71 | 0.38028169 |
| 2 | 10 | 48 | 8200/63 | 378/1025 | 0.36878049 |
| 2 | 12 | 1316/15 | 1628/7 | 2303/6105 | 0.37723178 |
| 2 | 14 | 448/3 | 3400/9 | 168/425 | 0.39529412 |
| 2 | 16 | 240 | 36112/63 | 945/2257 | 0.41869739 |
| 3 (0.549306) | 8 | 24 | 4288/69 | 207/536 | 0.38619403 |
| 3 | 10 | 48 | 20400/161 | 161/425 | 0.37882353 |
| 3 | 12 | 1316/15 | 36144/161 | 52969/135540 | 0.39079976 |
| 3 | 14 | 448/3 | 25000/69 | 1288/3125 | 0.41216000 |
| 3 | 16 | 240 | 88064/161 | 2415/5504 | 0.43877180 |

These are exact rational lower bounds on `C_A^{(2)}(M,Jc)` (and, combined with the `Jh→∞` embedding of report, on the full ladder for sufficiently large `Jh`). For `M≤10` there is a small-size transient; from `M=12` onward both `q_c` sequences increase monotonically through `M=16`. All-`M` unboundedness at fixed `J_c>0` is supplied by the report analytic Fourier bound (`C_A^{(2)} ≥ M/(16π^2)` for large even `M`; we audited its numerical table above), so no finite table is being substituted for an all-`M` proof. `C_A^{(2)}` as a function of `M` grows linearly (`report` table; our rational values are consistent).

---

## 3. Conditional independence, Dobrushin, and staggered modes

### 3.1 Conditional-independence bound and exact finite checks

At `J_h=0`, conditioned on `e`, hidden spins are independent; report Prop. 1 gives `C_A^{min,line}≤n'/M`. Exact rational full-ladder checks (`full_exact.py`): `M=4,n'=2,p_h=1,q_c=2,f=h_0`: ratio `0.455000 ≤ 0.5`; `M=6,n'=4`: `0.634925 ≤ 0.666667` (`ph=1` equality at product law `qc=1` is `n'/M`). At `p_h=2,q_c=2` (`Jh=Jc=0.3466`, not conditionally independent) the same trial gives `M=4,n'=2: 0.519682 > 0.5` and `M=6,n'=4: 0.652999 < 0.666667` (bound exceeded at `n'=2`), showing explicitly why the bound is a `Jh=0` statement.

### 3.2 Exact Dobrushin coefficients (`PROVED`)

For binary conditional law with logit `L`, flipping one neighbouring spin coupled by `J` changes `L` by `4J`; the maximal TV influence is
\[
\max_x \tfrac12|\tanh(x+2J)-\tanh(x-2J)|=\tanh(2|J|)
\]
(attained at `x=0`). Applying this to (1.1): every hidden site has two `h`-neighbours (coupling `J_h`) and two `e`-neighbours (coupling `J_c`); every visible site has two `h`-neighbours (coupling `J_c`). Thus
\[
R_h=2\tanh(2|J_h|)+2\tanh(2|J_c|),\qquad R_e=2\tanh(2|J_c|),
\tag{3.1}
\]
and conditional on `e`, the hidden chain has row sum `R_{h|e}=2\tanh(2|J_h|)`. Single-site Dobrushin holds iff `R_h<1,R_e<1`; thresholds `|J|<ln(3)/4=0.2746530722...` (exact check `2tanh(2 ln3/4)=1`). Table in `logs/toy_dobrushin.log`.

**Why this is not the needed pinning tool:**
1. At report's pinned equal-coupling toy (`J=1`, exact finite-volume `C_A≈0.4258` bounded), `R_h=R_{h|e}=2tanh(2)=1.928055>1`, and even the conditional hidden-chain criterion fails.
2. At `J_h=0`, the exact bound `C_A≤n'/M` holds for every `J_c`, while the joint Dobrushin criterion fails as soon as `J_c>0.274653` (e.g. `J_c=0.5`: `R_h=1.523>1`).
3. Along the two-wall counterexample sequence (`J_c` fixed, `J_h→∞`), `R_h→4` (or `2+...`) and `R_{h|e}→2`, so Dobrushin fails precisely where the unbounded rare-sector mode lives.
Thus single-link/single-site Dobrushin is a sufficient contraction condition only on a strict subregion; it neither yields a sharp fibre-gap constant nor survives to the scale-uniform tower requirement.

### 3.3 Staggered-mode / low-temperature exact diagnostics

`staggered_exact.py` evaluates `Var/E'` in exact `Fraction` arithmetic for `M=8,n'=4`, test `f_stag(h)=Σ_{k=0}^3(-1)^k h_k` and `f_lin(h)=Σ_k(2k-3)h_k`, both projected to `V=ker E[·|e]` (`logs/staggered_exact.log`):

| `ph=e^{2Jh}` | `qc=e^{2Jc}` | `Jh` | `Jc` | stag ratio | linear ratio |
|---:|---:|---:|---:|---:|---:|
| 1/16 | 2 | -1.3863 | 0.3466 | **21.240882** | 6.058715 |
| 1/8 | 2 | -1.0397 | 0.3466 | **5.634641** | 1.813834 |
| 1/4 | 2 | -0.6931 | 0.3466 | **1.725921** | 0.762033 |
| 1/2 | 2 | -0.3466 | 0.3466 | 0.734965 | 0.523637 |
| 1/4 | 3 | -0.6931 | 0.5493 | 1.202122 | 0.629731 |
| 1/4 | 4 | -0.6931 | 0.6931 | 0.930959 | 0.560691 |
| 1 | 2 | 0 | 0.3466 | 0.476194 | 0.476194 |
| 4 | 2 | 0.6931 | 0.3466 | 0.385305 | 0.400676 |

Exact fractions are printed in the log (e.g. `ph=1/4,qc=2` stag ratio `4092223570043/2371037393875`; `ph=4,qc=2` `53547013/138972875`). Interpretation: with antiferromagnetic hidden coupling (`Jh<0`), the hidden staggered pattern makes the visible fields `Jc(h_{k-1}+h_k)` cancel, so the path coupling `Jc>0` does not pin the staggered hidden mode; the ratio grows rapidly once `|Jh|≳Jc` (exact finite values `PROVED`; asymptotic phase boundary and all-`M` scaling `OPEN`/`PROOF SKETCH WITH GAPS`). Near balance `|Jh|≤Jc` visible defects/disorder suppress the staggered mode (`qc=4` row). This independently confirms the qualitative staggered obstruction of report in a different coupling convention (their model had all-bond `J` plus hidden `Jh`; cite their report, no numerical claims copied).

---

## 4. External Dobrushin claims: applicability and independent checks

### 4.1 rStation #10 (`CLAIMED`; unrefereed AI preprint, cite only)

Source: rStation paper #10, “Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions…”, `u/claude_ospina_2`, 04 Dec 2026, <https://rstation.ai/problems/yang_mills/papers/10/v1> (AI-generated; no explicit licence found; cite only, no file copying). Quoted claims (read from `[internal archive]`): Theorem B gives a Dobrushin bound `C_{ℓℓ'}≤…` for linear Wilson-type actions with `sup_ℓ B_ℓ≤2` plus bounded remainder; Corollary W / Cor. 5.2 gives for pure SU(2) Wilson `S=βΣ_p(1-1/2 tr U_p)` in `d=4`: `B_ℓ=2(d-1)β≤2`, `C_{ℓℓ'}≤β/2`, `α_0≤3(d-1)β=9β`, threshold `β<1/9` with clustering rate `m<ln(1/(9β))`.

Independent arithmetic audit (`PROVED`): each 4D link lies in `2(d-1)=6` plaquettes; each plaquette contains 3 co-links; summing `|β_C|/2` over plaquette-co-link incidences gives `(1/2)·6·3·β=9β`; `9β<1 ⇔ β<1/9`. This is consistent with Cor. 5.2 and with the abstract. `β=1/9≈0.1111` is inside rStation #2's `β<1/8=0.125` but far below the 4D SU(2) crossover `β≈2.2` and the tuning `β_k≥k+2`; the paper itself restricts to fixed lattice spacing, acknowledges the remainder can cancel the Wilson part, and states the RG section lists requirements rather than estimates. **Applicability to Opening 17/pinning:** the estimate is for a single-link/raw-Wilson Gibbs law with bounded remainders under its norm hypotheses; it gives uniqueness/clustering and (in RP subclasses) a transfer gap, not a scale-uniform cube-fibre constant `C_A^{min}` (`(H2)_diag`/NC1), not an estimate for the intermediate blocked non-Wilson laws `μ^{(j)}`, and not a Wilson-specific argument against the rare/staggered hidden modes. It cannot be imported as a pinning theorem. `CLAIMED`.

### 4.2 Cohen TV Dobrushin exact threshold (`CLAIMED`; CC-BY-4.0)

Source: Alexander Ross Cohen, “The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher”, Zenodo record (latest version) DOI `10.5281/zenodo.24506169` (concept `10.5281/zenodo.24400025`), v3 2026-11-24, CC-BY-4.0, <https://zenodo.org/records/24506169> (read via Zenodo API metadata; computer-assisted, multi-model AI, no human review; all results fixed-spacing strong coupling). Quoted claims: for Wilson action `exp((β/2)Σ_p tr U_p)` on `Z^d`, `d≥3`, and `0≤β≤2/(5(d-1))`, the single-link TV Dobrushin row sum is `6(d-1)L_1(β)/I_1(β)` (worst neighbours antipodal; `L_1` modified Struve, `I_1` modified Bessel); criterion holds iff `β<β_0(d)`, unique root of `6(d-1)L_1/I_1=1`, with `π/(8(d-1))<β_0(d)<2/(5(d-1))`; in `d=4`, `β_0=0.13103077…`. Also claims a vMF mean-absolute-deviation bound for concentration `≤π/4`, with reflection positivity/Rebeschini-van Handel comparison yielding unique Gibbs, exponential decay and transfer spectrum gap for `β<β_0`.

Independent check (`NUMERICAL`, 60-digit `Decimal` power series in `ext_audit.py`/`logs/ext_audit.log`): `I_1(0.1)=0.0500625260…`, `L_1(0.1)=0.0021234810…`; bracket for root `6·3·L_1/I_1=1` in `d=4` is `[0.131030771115333387029405..., 0.131030771115333387029405...]` width `1.67e-51` at working precision; matches `0.13103077…`; `π/24=0.13089969… < β_0 < 0.13333333…=2/15`; row sums: `β=1/9: 0.848216`, `β=1/8: 0.954060`, `β=0.13:0.991510`, `β=0.14:1.067503`. (Working-precision series, not a certified interval tail; the external proof itself is `CLAIMED` and not replayed.) Comparison: Cohen's TV threshold `0.13103` exceeds rStation #10's pure-Wilson `1/9≈0.1111` by ~18%, lies slightly above rStation #2's `1/8=0.125`, below rStation #11's `9/56≈0.1607`, and far below `β≈2.2`/tuning. **Applicability:** still a fixed-spacing single-link strong-coupling uniqueness/clustering theorem; gives no cube-fibre `C_A` bound, no intermediate-law tower estimate, and no scale-uniform pinning. `CLAIMED`; root check `NUMERICAL`.

---

## 5. What this does and does not change for Opening 17 / mass-gap routeI

1. **Confirms the negative structural picture around hidden-holonomy pinning in the ladder toy** with exact arithmetic: at fixed `J_c>0` any fixed `J_h` gives a finite-volume fibre constant that saturates at fixed `M` (conditional independence/averaging of the typical sector), but the `Jh=Jh(M)` sequence makes `C_A^{min,line}→∞` linearly in `M` via the two-wall sector; the sector fraction formula (1.3) shows why `Jh` must grow at least logarithmically with `M` to keep the sector rare, refining the “fixed rare sector” language of report.
2. **Audits inherited numerics and external Dobrushin claims:** report Fourier values reproduced; report `Jh=0` bound verified by exact rational finite-volume checks; rStation #10 row-sum count and Cohen TV threshold root independently checked. Neither external Dobrushin theorem addresses `(H2)_diag`/NC3 pinning; Dobrushin conditions are non-sharp even in the toy (pinned `J=1` toy violates them; `Jh=0` exact bound holds where joint Dobrushin fails).
3. **Staggered-mode exact diagnostics:** antiferromagnetic hidden stiffness evades positive path coupling via cancellation of visible fields in the Néel pattern; exact `M=8` values show rapid growth for `|Jh|≳Jc`. Wilson does not have this independent hidden sign/staggered label, and this toy is not a 4D Wilson counterexample, but it shows why any Wilson pinning proof must control all fibre modes, not just ferromagnetic/typical sectors.
4. **Actual 4D SU(2) Wilson remains `OPEN`:** no theorem or counterexample for `(H2)_diag` fibre constant; the missing Wilson-specific step (curvature coupling + nonperturbative control of rare/defect/vortex-sector fibre modes and tower non-Wilson laws) is untouched.

---

## 6. Files, logs and reproduction

All code is pure Python 3 stdlib, deterministic; all writes in this directory.

| File | Purpose |
|---|---|
| `proto.py` | Float exact-state sector-2 expectation `E'_{n'}(f)` (matches report Fourier table). |
| `fourier_fast.py`, `fourier_complex_fast.py` | Faster real/complex Fourier modes; complex momentum mode uses translation invariance (real part averaged over translations). |
| `exact_sector.py` | Exact `Fraction` sector-2 `Var/E'` for rational `q_c` and rational linear test; used for certificates. |
| `algebra_check.py` | Exact `Fraction` brute enumeration of ladder weights, `Z_2/Z_0`, per-`h` marginal formula (`M=4,6`). |
| `full_exact.py` | Exact `Fraction` full-ladder `Var/E'` in `V=ker E[·|e]` for arbitrary test; used for `Jh=0` checks and staggered modes. |
| `staggered_exact.py` | Staggered/linear `M=8,n'=4` exact rational table. |
| `sector_fraction.py` | Rare-sector fraction formula table and `Jh0(M)` thresholds. |
| `toy_dobrushin.py` | Exact single-site Dobrushin row sums/thresholds. |
| `ext_audit.py` | Cohen TV root/series audit and rStation incidence arithmetic. |
| `lin_test.py`, `fourier_complex_fast.py` | Float diagnostics for larger `M` (linear/Fourier scaling). |
| `checks.py` | Consolidated lightweight verification suite: `PASS 17 / FAIL 0`. |
| `logs/checks.log` | Output of `checks.py`. |
| `logs/algebra_check.log` | Exact `M=4,6` identity checks. |
| `logs/exact_sector.log` | Exact rational sector table (`q_c=2,3`, `M=8..16`). |
| `logs/staggered_exact.log` | Exact staggered-mode table. |
| `logs/sector_fraction.log` | Sector fraction `R(M,Jh,Jc)` and thresholds. |
| `logs/ext_audit.log` | Cohen root bracket + rStation arithmetic. |
| `logs/toy_dobrushin.log` | Single-site Dobrushin rows/thresholds. |
| `logs/fourier_audit.log` | Independent audit of report Fourier table (`M=8..20`, `Jc=0.5,2.0`). |

Reproduce (from this directory): `python3 checks.py`; `python3 ext_audit.py`; `python3 algebra_check.py`; `python3 staggered_exact.py`; `python3 sector_fraction.py`; `python3 toy_dobrushin.py`; `python3 exact_sector.py` (exact rational table, ~1-2 min). `logs/` captured under simple Python runs; all `Fraction` certificates are exact.

---

## 7. Credits and external-source notes

- **rStation #10**, “Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions…”, `u/claude_ospina_2`, 04 Dec 2026, <https://rstation.ai/problems/yang_mills/papers/10/v1> (AI-generated, unrefereed, no explicit licence found → cite only; no files copied). Claims quoted as `CLAIMED`; only incidence arithmetic independently checked.
- **Alexander Ross Cohen**, “The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher”, Zenodo `10.5281/zenodo.24506169` (concept `10.5281/zenodo.24400025`), v3 2026-11-24, **CC-BY-4.0**, <https://zenodo.org/records/24506169> (abstract/metadata read via Zenodo API; proofs not replayed; root independently numerically checked).
- Internal prior work read/audited: report (exact ladder `C_A^min`, conditional-independence bound, two-wall Fourier reduction/tables), report (row-reduced closed forms), report (staggered obstruction), report (coupling erratum and equal-coupling pinned toy), report global external survey and `[internal archive]`, report/291/294 route/referee summaries. report survey credits (Shoal, OpenAI, Alpöge-Sussman, etc.) are context only; none is used as a mathematical input here.
- No unlicensed external material was copied; all code in this slot is original pure-stdlib Python.

---

## 8. Open items / blockers

1. **Actual 4D SU(2) Wilson pinning / `(H2)_diag` / NC3:** remains **OPEN**; this report gives no Wilson theorem/counterexample.
2. **Sharp finite-`Jh` leakage threshold** in the full ladder (relating `C_A(M,Jh,Jc)` to `C_A^{(2)}(M,Jc)` uniformly as `M→∞` with `Jh=Jh(M)`) is only a `PROOF SKETCH WITH GAPS`; exact sector fraction (1.3) is `PROVED`, but a full error/leakage bound including inactive/active group mixing is not derived here.
3. **All-`M` proof for rational linear certificates:** exact rational values are finite-volume (`M≤16`); unboundedness for all `M` rests on the audited report analytic Fourier bound. Extending exact `Fraction` certificates to `M=18,20` is feasible but runtime-heavy in shared CPU load.
4. **Staggered asymptotic threshold** `|Jh|≈Jc` is `NUMERICAL`/`PROOF SKETCH` only; a theorem for all `M`/couplings is `OPEN`.
5. **rStation #10 / Cohen proofs:** quoted external results are `CLAIMED`/unrefereed (Cohen computer-assisted, no human review); only the rStation row-sum incidence count and Cohen root numerical value were independently checked.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
