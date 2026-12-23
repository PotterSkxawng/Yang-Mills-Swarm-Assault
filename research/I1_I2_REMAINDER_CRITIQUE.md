# report - B3 Breach-Constructive/Adversarial: Opening 33 (`I1`/`I2` OPE, Ward/F3 and scalar reconstruction)

**Slot:** report (B3 Breach-Constructive/Adversarial, Opening 33) · **Date:** 2026-12-23

**Labels:** `QUOTE` = source text/equation with locator; `PROVED` = complete elementary argument or exact finite algebra checked here; `PROVED-CONDITIONAL` = proved from explicitly named open inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite sample arithmetic only; `COUNTEREXAMPLE` = explicit kinematic/abstract/finite model refuting a proposed implication (not the actual Wilson measure unless stated); `OPEN`.

---

## 0. Bottom line (B3 verdict)

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing here proves or refutes actual Wilson `(I1)`, `(I2)`, `E` (Hyp. 10.16), scalar `E1`, Wightman reconstruction, or mass gap. No breakthrough claim is made. All finite/toy content is labelled accordingly.
2. **Independent replication of the channel power-margin theorem (`PROVED` exact algebra; agrees report/295/299/300).** With `s_j=a L^j=L^{j-N}`, `a=L^{-N}`, residual order `w`, channel dimension `d_C`, and a weight-floor loss `w_min ≥ c s_j^κ` (`κ≥0`, multiplying by `s_j^{-κ}`),
   ```
   sigma(w,d_C;κ) = max(7-w, 7-d_C+κ),    sigma(w,d_C;0) = max(7-w,7-d_C) = 7-min(w,d_C).
   ```
   Critical `N≈log(1/a)` logarithm exactly when `d_C=w+κ` (e.g. `w=7,d=7,κ=0`; hypothetical `w=6,d=6`). The `d_C< w+κ` branch is dominated by `j=0` (`σ=7+κ-d_C`); the `d_C>w+κ` branch is bounded (`σ=7-w`). Exact `Fraction` identities on 960 (κ=0) + 864 (rational κ) tuples, all pass.
3. **Exact minimal subtraction set (`PROVED`, using Smith `s05:lem:low`).** Smith's low grades are `fiveV_0=R`, `fiveV_1=fiveV_2=fiveV_3=0`, `dim fiveV_4=21`, `dim fiveV_5=120` (`sec05.tex:72-80`, `sec07.tex:2152-2154`). Thus the actual low channel dimensions are `{0,4,5}` (total 142), not five consecutive dimensions. Requiring `σ_κ<2` needs `w>5` and subtraction of every formal `d_C≤5` dimension, i.e. the unique inclusion-minimal actual set **`{0,4,5}`** (brute force over subsets confirms uniqueness). Unremoved `d_C=0`: `σ=7`; `d_C=4`: `σ=3`; `d_C=5`: `σ=2`. `w≥6` after exact `{0,4,5}` removal gives `σ_κ=1+κ`; parity `w≥7` removes only the critical `d_C=6` logarithm, not a power of `a`.
4. **New adversarial result A - the literal `(H-OPE-ext)(i)` remainder bound is power-insufficient (`COUNTEREXAMPLE` to the conditional proof as written; fix required).** The prior conditional statements (earlier working reports/report/231/235/report/299/300) use `(H-OPE-ext)(i)`: remainder `≤ C_{n,Ψ} g(r)^n r^{-7-d_B}=C_{n,Ψ} g(r)^n r^{-11}` for every `n≥1`. Because `g(r)=(h+c_G log 1/r)^{-1/2}` (`sec06.tex:43`, `I1I2_OPE.md:...`), this bound **allows** an additive remainder `R(r)=r^{-10}` (more generally any `r^{d_*-11}`, `d_*>0`): `r^{-10}/(g^n r^{-11})=r/g(r)^n→0` as `r→0`, so the bound holds for every fixed `n` with finite `C_n`. Yet smeared over dyadic cells of scale `s_j` this remainder contributes `β_N a^2 g(s_j)^n s_j^{-7}` per step, dominated by `j=0`: raw Ward pairing `~a^{-7}g(a)^n`, i.e. **`σ=7`** (for `R=r^{-10}`: raw `~a^{-6}`, **`σ=6`**). The remainder threshold is `d_*≥6` (`r^{-5}` or better): `σ_rem=7-d_*` for `d_*<7`, log at `d_*=7`, `0` above. **Required strengthening `(i')`:** after exact `{0,4,5}` subtraction the residual `R_ν`-frame OPE remainder must be bounded by `C_{n,Ψ}g(r)^n r^{-5}` (or directly in the increment norm at `σ<2`). Under `(i')` the conditional chain works unchanged (`σ=1`, exact checks below).
5. **New adversarial result B - distributional coincidence/resonance and contact-extension ambiguity (`PROVED` distribution theory).** The OPE coefficient singularity `r^{d_C-11}` is a homogeneous distribution on `R^4` of degree `α=d_C-11`. Its analytic extension has a pole/contact ambiguity exactly when `w-d_C` is even and nonnegative, i.e. `d_C=w-2k` (`d_C≤w`, same parity). For `w=7`: resonant channels are `d_C∈{1,3,5,7}` (d=6 is non-resonant; radial `r^{-5}` has a unique homogeneous finite part); among the actual subtracted channels `{0,4,5}`, **`d_C=5` is resonant** (`α=-6`, log/finite-part ambiguity with a second-derivative contact `∂²δ`), while `d_C=0,4` are non-resonant. Thus "exact identification/subtraction of `d_C≤5`" is **convention-dependent at `d_C=5`** unless a finite-part/reference-scale/contact-extension convention is specified. This ambiguity affects the deterministic finite constant (low-telescope coefficient `c_{A,a}`), not the power `σ` if cutoff-bounded. **Required sharpening `(iii')`:** specify the extension/reference scale for resonant `d_C=5` and state the `d_C=0` removal/connectedness rule explicitly.
6. **New adversarial result C - channel-multiplicity/truncation uniformity missing (`PROVED` algebra).** After `{0,4,5}` removal and `w=7`, summing all channels `d_C=w+p` (multiplicity `N_{w+p}`) gives raw series `Σ_p N_{w+p}/(L^p-1)` (times a bounded factor). It converges if `N_{w+p}=O(L^{(1-ε)p})` (e.g. polynomial multiplicity as expected for local words) and diverges if `N_{w+p}≳L^p` (partial sums grow; see `checks.log` S4). Smith's finite-`D` Theorem `s06:thm:ope` has constants `C_D` with no `D`-uniformity. Any "sum over all channels" claim needs an explicit channel-multiplicity/truncation-uniformity hypothesis; finite-`D` channel bounds plus `(i)` do not supply it.
7. **Weight-loss classification (`PROVED` algebra + `NUMERICAL` samples; agrees report/295/299/300).** After `{0,4,5}` subtraction and `w≥6`: polynomial floor `w_min=s^κ` gives `σ=1+κ` and survives iff **`κ<1`** (`(IB_η)` window `η∈(0,1-κ]`, strictly `<` if log power `P>0`); log floors `(log)^{-K}` are harmless; stretched-exponential floor `exp(-c(log 1/s)^q)` is harmless for `q<1`, polynomial `κ=c` for `q=1`, fails for `q>1`; inverse-scale exponential `exp(-c s^{-ρ})` (`ρ>0`) fails every polynomial margin (`σ=∞`); `varpi(g_j)=exp(Θ((log N)^{p0}))` is super-polynomial in depth `N` but sub-exponential in `s_j^{-1}`, cannot absorb `L^{QN}` or an exponential-in-depth spike; only the separation exponential `e^{-δ d/s_k}` beats root×`varpi` losses. Averaged UVL + tower alone supplies no positive/polynomial floor (Model B no-go; report; checks S6).
8. **Ward/F3 and scalar reconstruction chain (`QUOTE` + `PROVED-CONDITIONAL`; all inputs OPEN).** `F3` (`s08:F3`) follows from `thm:ward` under `thm:local-fields(ii)` + `(I2)` only (**no `E` needed**). `E` enters only via `F4` scalar gap → clustering/`(AN)` → annulus/twisted identity + `F3` + canonical contact (`K=0=dD` on scalar sector) → `s08:spin-form` → scalar `E1`; then `s10:reconstruction-thm` gives scalar-`D_0` Wightman reconstruction on `H_0` using `E+I2+E0'/E2/E3`. Nonscalar/frame `E1` needs extra `(SD two-frame)`, Ward on frame lists, and `(AN)`; sharp-time fields and spatial-coincidence contacts remain `OPEN`. No circularity if `(H-I1-ext)` and strengthened `(H-OPE-ext)` are kept separate. Note §3 property `(F3)`/Lemma `s03:lem:F3c` ("coupling response") is a different object (report) and gives no shortcut to §8 F3 or `(I1)/(I2)`.
9. **External comparators (report verified survey): no discharge.** an external public claim Oct package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) constructs a Wightman QFT from Wilson lattice but its own README says it does not prove unique infinite volume or mass gap; project-local OPE/Ward dictionary not matched to Smith's `R_ν`/F3. Cohen "One phase or many?" (CC BY 4.0; an external public claim hierarchy) proves `SinglePhase ↔ Clusters ↔ UniqueHeat ↔ |X|≤1`, not OPE/Ward/Smith F3 or mass gap. `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) proves `YangMills.JointExistence` from a scalar generalized free field (free-field statement-fidelity control; no defect in upstream proof). Armstrong `scottnarmstrong/yang-mills-informalization` (Apache-2.0; 8 parts/32 units; 278 pp draft / 306 pp revision; `PROOF-STATUS.md` lists estimates to supply) explicitly does not claim uniqueness, clustering, or mass gap. Shoal issues #8/#11 verification facts; Alpoge-Sussman cite-only (no licence; do not copy). None is an input to `(I1)`, `(I2)`, `E`, or Smith `F3`.

---

## 1. Primary-source locators and independent exact checks

`checks.py` S1 verifies 21 Smith TeX locators plus prior/external survey anchors:
- `sec05.tex:72-80` `s05:lem:low`: `fiveV_0=R`, `fiveV_1=fiveV_2=fiveV_3=0`, `dim fiveV_4=21`; `sec07.tex:2152-2154`: `dim fiveV_5=120`, `dim D F=84` (dimension count `1+21+120=142` credited to report).
- `sec06.tex:43` `g(r)~bar g(r)=(h+c_G log(1/r))^{-1/2}`; `sec06.tex:4763-4789` `s06:thm:ope` (coefficient `r^{d_C-d_A-d_B}`, remainder `g(r)^n r^{-d_A-d_B}`); `sec06.tex:2134-2160` `s06:lem:births-all`; `sec06.tex:2574-2606` averaged UVL; `sec06.tex:2851-2876` `s06:rem:UVL` ("averaged estimate and the tower property do not imply it").
- `sec07.tex:2241-2262` `s07:lem:parity-ward` (order-zero `w≥7`; first-order `w≥6` with `L^{j+1-N}`; Ward display); `sec07.tex:2430-2469` `s07:rem:IB` (channels `d_C≤5` low parts `K_j`; remaining channel `β_N a^2 s_j^{d_C-7}`; `σ<2`; dictionary does not contain `R_ν`); `sec07.tex:2098-2142` `s07:prop:FT`; `sec07.tex:2690-2737` `thm:ward`.
- `sec08.tex:958-966` `s08:F3`; `sec08.tex:478` `s08:spin-form`; `sec10.tex:194-198` `(E1)`; `sec10.tex:446-471` `s10:reconstruction-thm`.

### 1.1 Channel theorem exact forms (`PROVED`; checks S2, S3)

For `s_j=a L^j`:
```
d<w:  Raw(w,d) = a^{-(7-d)} * L^{w-d}(1-a^{w-d})/(L^{w-d}-1),   factor in [1, L/(L-1)]
d=w:  Raw(w,w) = a^{-(7-w)} * N,                                critical log
d>w:  Raw(w,d) = a^{-(7-w)} * (1-a^{d-w})/(L^{d-w}-1),          factor in (0, 1/(L-1)]
```
Raw is the connected pairing after dividing by the fixed Ward prefactor `β_N a^2/(2D)`; lattice total is `β_N a^2 Raw`. Exact table for `w=7`: `d=0..10` raw powers `σ=7,6,5,4,3,2,1,0(log),0,0,0`; for `w=6`: `7,6,5,4,3,2,1(log),1,1,1,1`. For `d_C<w` the exponent is independent of `w` (UV/`j=0` dominated), confirming that unremoved `d_C=4` (`σ=3`), `d_C=5` (`σ=2`), `d_C=0` (`σ=7`) are fatal regardless of parity. Brute force over subsets of `{0,...,8}` for `w=6,7` confirms `{0,1,2,3,4,5}` (formally; actual `{0,4,5}`) is the unique inclusion-minimal subtraction set giving `σ<2`. Independent of report/299/300.

### 1.2 Weighted generalization (`PROVED`; checks S5)

Per-step weighted term `a^{w-7} s_j^{d_C-w-κ}`; exact rational checks `L∈{9,81}`, `κ∈{1/4,1/2,3/4,5/4}`, `N=1..3`, `w=4..9`, `d=0..11` (864 checks) confirm:
```
r:=d-w-κ<0:  Raw*a^{7+κ-d} = Σ_j (L^r)^j = (1-(L^r)^N)/(1-L^r) >1
r=0:         Raw*a^{7-w} = N  (critical log)
r>0:         Raw/a^{w-7} = (L^r)^{-N}(1-(L^r)^N)/(1-L^r) bounded
=> sigma(w,d;κ)=max(7-w, 7-d+κ).
```
After `{0,4,5}` subtraction and `w≥6`, `σ_κ=1+κ` (since `7-w≤1`); `σ_κ<2 ⇔ κ<1`. This confirms report/295/299/300 and corrects the initially loose guess `κ+max(7-w,7-d)` (false when `d>w+κ`).

### 1.3 First-order weight-6 term and parity (`PROVED`; checks S9; minor wording sharpening)

`L^{j+1-N}=s_{j+1}≤1` for `0≤j≤N-1` (max `=1` at `j=N-1`), not merely `≤L` as report states; harmless either way. If the first-order `w=6` contribution uses `β_N a^2 L^{j+1-N}s_j^{d-7}`, `d=6` total is `β_N N L a^2` (tiny); if it uses consistent `w=6` count `β_N a L^{j+1-N}s_j^0`, sum `≤β_N a L/(L-1)`; both `O(β_N a)`. report's refined Taylor-order rule `σ_A(m;w,d)=max(0,w-m-d)` agrees. Parity `w≥7` removes only the critical `d=6` logarithm; it is not the source of the power margin.

---

## 2. Adversarial result A: literal `(H-OPE-ext)(i)` remainder is insufficient (`COUNTEREXAMPLE`)

### 2.1 Statement used by prior conditional reductions

report `research/I1I2_OPE.md:147`, report `research/I1_I2_FIX.md:147`, report line 104, report line 114, report line 47/204, report line 124-126, report line 179 state `(H-OPE-ext)(i)` as an `R_ν`-frame OPE identity whose remainder obeys
```
|R_{W_7,B,D}(r)| <= C_{n,Ψ} g(r)^n r^{-7-d_B} = C_{n,Ψ} g(r)^n r^{-11}    for every n>=1,
```
and then conclude `σ=1<2` by summing the *coefficient* channel bounds only, saying the remainder is "handled as in Smith". This does not follow from the stated bound.

### 2.2 Explicit allowed remainder destroying `σ<2` (`PROVED`; checks S8)

By Smith `sec06.tex:43`, `g(r)≈(h+c_G log(1/r))^{-1/2}` (so powers `g(r)^n` decay only logarithmically). Choose an additive remainder distribution `R(r)=c r^{-10}` (homogeneity `-10`, i.e. `d_*=1`). Then for every fixed `n≥1`:
```
|R(r)|/(g(r)^n r^{-11}) = c r / g(r)^n = c r (h+c_G log(1/r))^{n/2} -> 0 (r->0),
```
bounded on `(0,1]`; so `R` satisfies the literal `(i)` for all `n` (with finite `C_n=sup r/g^n`). It is invisible to coefficient bounds `(ii)` and to exact `{0,4,5}` subtraction `(iii)`. Smeared over dyadic cells of scale `s_j` (volume `s_j^4`), its contribution per step is `β_N a^2 g(s_j)^n s_j^{d_*-7}`:
- for `d_*=1`: `β_N a^2 g(s_j)^n s_j^{-6}`, summed over `j=0..N-1` dominated by `j=0` → `β_N a^2 g(a)^n a^{-6} = β_N a^{-4}g(a)^n` lattice; raw after `β_N a^2` → `a^{-6}g(a)^n`, **`σ=6>2`** (ratio to `a^{-6}` stays `0.27-0.43` for `L=3,5`, `N=4..8`, checks S8);
- for the literal bound itself `d_*=0`: raw `~a^{-7}g(a)^n`, **`σ=7`** (scaled ratio `0.29-0.43`, only logarithmic suppression).

General remainder singularity `r^{d_*-11}` gives
```
sigma_rem(d_*) = 7-d_*  (d_*<7),  log (d_*=7),  0 (d_*>7);
sigma_rem<2  <=>  d_*>=6.
```
Exact threshold table `d_*=0..9` verified (S8). The reason is simple: the inherited `r^{-11}` bound is the *full* `d_A+d_B=11` correlator homogeneity corresponding to the `d_*=0` (vacuum-like) channel; after subtracting `d_C=0,4,5` the remainder must be re-bounded at the first unsubtracted channel `d_C=6`, i.e. `r^{-5}`.

### 2.3 Required fix and repaired conditional statement (`PROVED-CONDITIONAL`)

Replace `(H-OPE-ext)(i)` by
```
(i') after exact {0,4,5} subtraction, |R_rem(r)| <= C_{n,Ψ} g(r)^n r^{d_*-11} with d_*>=6
     (equivalently O(g(r)^n r^{-5}); or a d_*-uniform remainder bound),
```
and state `(i')` uniformity in `a≤a_0(r)`, volume, and channel truncation/multiplicity (see §4). Then the `d_*=6` remainder contributes per step `β_N a^2 g(s_j)^n s_j^{-1}`, sum dominated `j=0` → lattice `β_N a g(a)^n ≤ Cβ_N a`, raw `a^{-1}g(a)^n`, `σ=1`, same as the `d_C=6` channel; combined `σ=max(1,1)=1<2`. Remainder with `d_*≥6` is harmless. This is a **logical strengthening of the hypothesis**, not a claim that Smith's actual OPE remainder fails; Smith's own theorem bounds remainders of the full correlator before residual subtraction, where `r^{-11}` is natural. It does mean the prior "handled exactly as in Smith" sentence is not valid as written and must be replaced by `(i')`.

---

## 3. Adversarial result B: coincident-subtraction resonance and contact extension (`PROVED` distribution theory; checks S7)

### 3.1 Radial homogeneity/resonance table

For `w=7`, coefficient singularity `r^{α}`, `α=d_C-11`; in 4D `d^4x=r^3 dr dΩ`, integrand `r^{d_C-8} dr`. Exact radial integrals on `a≤r≤1`:
- `d_C<7`: `Raw ~ (1/(7-d_C)) a^{-(7-d_C)}` (UV/`j=0` dominated) - matches `σ=7-d_C`;
- `d_C=7`: `log(1/a)` - critical log, `σ=0+log`;
- `d_C>7`: finite `1/(d_C-7)` - `σ=0`.
Numerical table at `ε=1e-3` in checks S7 (`d=0`: `1.43e20`; `d=1`: `1.67e17`; ...).

Homogeneous distributions `r^α` on `R^4` have analytic-continuation poles/contact obstructions exactly at `α=-4-2k`, `k=0,1,2,...`; with `α=d_C-w-4` this is
```
d_C = w-2k <= w,  w-d_C even  (same parity).
```
For `w=7`: **resonant `d_C∈{1,3,5,7}`**; `d_C=6` (`α=-5`) is non-resonant and has a unique homogeneous finite part `r^{-5}`; `d_C=4` (`α=-7`), `d_C=0` (`α=-11`) are non-resonant. For `w=6`: resonant `{0,2,4,6}`. Exact equivalence checked for `w=0..10,d=0..12`.

### 3.2 Consequence for "exact coincident subtraction"

Among the actual subtracted channels `{0,4,5}` at `w=7`, `d_C=5` is resonant (`α=-6=-4-2`): two homogeneous extensions of `r^{-6}` off the diagonal differ by a contact distribution of the same homogeneity (`∂²δ`-type). For `d_C=7` (`α=-4`) the difference is `cδ`; for `d_C=5` it is a second-derivative contact. With a cutoff-bounded coefficient this changes only the finite constant (the low-telescope pairing / deterministic `c_{A,a}`), not the power `σ`; `d_C=7` changes the log by a constant. But it shows:
1. **"exact identification/subtraction" is ambiguous unless the finite-part/contact-extension convention and reference scale at resonant `d_C=5` are specified.** The separated-point OPE coefficients do not select the extension.
2. **`d_C=0` must be explicitly removed or shown to vanish** (`s07:lem:ibp` gives `mu_a(A_0^χ)=0` for single-field probes, hence connectedness kills `d_C=0` there - report §2; for multi-field probes/contact terms it is not automatic). Unremoved `d_C=0` is the single worst channel (`σ=7`).
3. **Sharpened `(iii')`:** specify finite-part convention/reference scale for resonant `d_C=5` (and `d_C=1,3` if present in extensions), state `d_C=0` removal/connectedness, no unsubtracted contact term. `d_C=4,5` remain load-bearing for `σ<2`.

Exact check S7: scaling `T_c(φ_s)=FP∫|x|^{-4}φ(x/s)dx+cφ(0)` for `s=1e-2,1e-4,1e-6` has `log` part invariant `S_3 log(1/ε)` and extension difference `c` independent of `s` (constant shift). No power `σ` change.

---

## 4. Adversarial result C: channel multiplicity and `D`-uniformity (`PROVED` algebra; checks S4)

Smith `s06:thm:ope` is stated for finite dictionary/truncation `D`, with constants `C_{n,Ψ}`, `C`, `P_{AB,D}` allowed to depend on `D`; no `D→infinity` uniformity is proved (report `research/OPE.md` §1.2). After `{0,4,5}` removal and `w=7`, the raw sum over all remaining channels of dimension `d_C=7+p` (`p≥1`; or `d_C=6` term separately) is
```
Raw_channels = a^{-1}*Q_6 + sum_{p>=1} N_{7+p} * (1-a^p)/(L^p-1) * bounded factor,
```
where `N_d` is the multiplicity of channels of dimension `d` (times any coefficient norms). Since `(1-a^p)/(L^p-1) ~ L^{-p}`:
- if `N_{7+p}=O(L^{(1-ε)p})` (e.g. polynomial/subexponential spectral density as in local words), the sum converges uniformly, bounded by `C/(1-L^{-ε})` (checks: `N=1`, c=0; partial sums bounded by `L/(L-1)^2`; c=1/2 geometric majorant);
- if `N_{7+p}=L^{c p}` with `c≥1`, partial sums diverge (`c=1` term `≥1`, partial sum `≥P`; `c=2` term `>L^p`); at fixed `a=1/81` and `D=14` lattice sums `c=0,1,2` are `1.03e-4, 1.17e-3, 5.01e-1` and grow with `D`.

Thus any claim summing over all channels needs an added hypothesis **(H-mult)**: `N_{7+p}=O(L^{(1-ε)p})` (or uniform finite-`D` constants / an OPE remainder that absorbs `D→∞`). The finite-`D` channel theorem itself is unaffected. This is another precise missing input for the `R_ν`-frame OPE theorem beyond `(H-I1-ext)+(H-OPE-ext)`.

---

## 5. Weight-loss classification: polynomial vs logarithmic vs exponential

Checks S5, S6; agrees report/295/299/300.

| weight floor on receiving states | effective per-step factor (`1/w_min`) | worst raw `σ` after `{0,4,5}`, `w≥6` | consumer |
|---|---|---|---|
| `(I1)` unweighted (κ=0) | `1` | `1` (`a^{-1}(log)^Q`) | survives `(IB_η)`, every `η∈(0,1)` |
| polynomial `w_min ≥ c s_j^κ` (`0<κ<1`) | `s_j^{-κ}` | `1+κ<2` | survives `(IB_η)` for `η∈(0,1-κ]` (`η<1-κ` if `P>0`) |
| critical `κ=1` | `s_j^{-1}` | `2` (`~(1-a^2)/(1-L^{-2})`, no critical `N` log; log powers only from `P`) | fails `(FT1)` decay; no margin |
| `κ>1` | `s_j^{-κ}` | `1+κ>2` | fails |
| log floor `w_min ≥ c(log 1/s_j)^{-K}` | `(log)^K` | `1` (unchanged) | harmless |
| stretched exp `w_min ≥ c exp(-c'(log 1/s)^q)` | `exp(c'(log)^q)` | `q<1`: sub-polynomial harmless; `q=1`: polynomial `κ=c'` (survive iff `c'<1`); `q>1`: super-polynomial, fails (`σ=∞`) | only `q≤1` possibly survives |
| inverse-scale exp `w_min ≥ c exp(-c' s^{-ρ})`, `ρ>0` | `exp(c' s^{-ρ})` | `a^{-1}exp(c'a^{-ρ})` beats every `a^{-K}`; `σ=∞` | fails all polynomial margins |
| Smith `varpi(g_j)=exp(-c(log g_j^{-2})^{p0})`, `p0>1`, along AF tuning | `exp(Θ((log N)^{p0}))` | `o(N)` but super-polynomial in `N`; cannot absorb `L^{QN}` or spike `q=e^{-cN}` | geometry weight only; not a state density floor |
| separation exponential `e^{-δ d/s_k}` (in `(I1)`/UVL) | helpful decay `e^{-δ L^n/2}` | makes joining series summable vs root `L^{n(d_A+d_B+8)}` | essential |

**Tower/averaged no-go (`PROVED` finite models; checks S6):** for any floor `w_j→0` on fine/good states, pick subevent probability `q=w_j/(2C)` and fine spike `h=2ε/q` on half the fiber; then `ν|h|=ε` (averaged UVL holds) but `w_j E[h|F_j]=w_j ε/q=2Cε>Cε`; exact for `C=1,10,100` and floors `1/2,1/64,10^{-6}`. Also `q` can be chosen as small as any vanishing floor (including exponential), so averaged UVL+tower produces no floor; the table is conditional on a genuinely new density/operator-representative lower bound. Numerical S6: `exp(c s^{-1/2})` beats `a^{-10}` by `10^5-10^6` in log10 for `N=12..30`; quasipolynomial `exp(N^2)` beats `a^{-10}` from `N=12` onward.

---

## 6. Ward/F3 hypotheses, conditional reconstruction chain, exact missing inputs

### 6.1 Dependency table (`QUOTE`/`PROVED` logic; agrees report/300)

| Statement | Hypotheses beyond standing trajectory/Balaban + Smith Props | Uses `E`? | Locator |
|---|---|---|---|
| `(IB)`=`(I2)` | increment-birth bound for `D_j`, `|Cov(F_π,D_j)|≤C_{π,η}||χ||_{C^3}L^{(1+η)(j-N)}||I_j||_j/||χ||_∞` | No | `sec07.tex:2098-2108` |
| `s07:prop:FT` | `(SD)`, `(LF)`, `(IB)` | No | `sec07.tex:2098-2142` |
| `thm:ward` | `thm:local-fields(ii)` + `(I2)`; scalar-sector probes only | No | `sec07.tex:2690-2737` |
| `F3` (`s08:F3`) | `thm:ward(1)` (so `(I2)`) | **No** | `sec08.tex:958-966` |
| `F4` scalar gap | `E`=Hyp. `hyp:terminal` | Yes - only here | `sec08.tex:967-976`; `sec09.tex:834-840` |
| `(AN)`/clustering | `E` via `F4` + F1-F3 | Yes via `F4` | `sec08.tex` `s08:clustering` |
| twisted identity | translation inv. + `(W_{K,Q})` + `(AN)` | indirectly | `sec08.tex` `s08:annulus` |
| scalar `E1` on `S_{n,≠}` | `E` + `I2` via `F3`; on scalar sector `K=0=dD`; `s08:spin-form` | Yes (`E+I2`) | `sec08.tex:981-997,1096-1105`; `sec10.tex:194-198` |
| frame/nonscalar `E1` | extra `(SD)` two-frame, Ward on one-frame+`S` lists, `(AN)`; full frame also `N=0`/all-list | Yes | `sec08.tex:998-1014` |
| Wightman reconstruction scalar `D_0` | `E+I2+E0'/E2/E3` (+ `SD/CAL/LF/FT`) | Yes | `sec10.tex:446-471` |

- **`F3` does not need `E`.** `E` is needed only for `F4` (gap/clustering) and hence scalar `E1`/reconstruction.
- **`E + I2` does not give frame/nonscalar `E1`.** Extra two-frame/one-frame-Ward/`(AN)` hypotheses are required.
- **`(I2)` alone does not give reconstruction** (no `E`); conversely `E` alone does not give `F3`/scalar `E1` without `(I2)`.
- **Sharp-time fields, spatial-coincidence contacts** are not proved by reconstruction (`sec10.tex:560-583`; report no-go `S_2=Σ∂_μ²δ^4`).
- **Two distinct `F3`s:** `s03:lem:F3c` "coupling response" (holomorphy in current coupling, feeds fixed-box bootstrap/complex-history Lemma CH1, not Ward/OPE) vs `s08:F3` (stress Ward identity). Citing the former for the latter is a `RED FLAG` (report §0.5).

### 6.2 Repaired conditional theorem (`PROVED-CONDITIONAL`; all inputs OPEN)

Assume:
- `(H-I1-ext)`: Smith pointwise joining-scale history-weighted local norm for extended dictionary containing `W_7=a^{-7}R_ν`, lower-mixing partners, frame fields;
- `(H-OPE-ext')`: `W_7`-frame OPE with `(ii)` coefficient bound `|C^C(r)|≤C r^{d_C-11}(1+|\log μr|)^P`, **`(i')` strengthened remainder `≤C_{n,Ψ}g(r)^n r^{-5}`** (or direct increment-norm `σ<2` bound), **`(iii')` exact removal of `{0,4,5}` with specified finite-part/contact convention at resonant `d_C=5` and explicit `d_C=0` connectedness/removal**, plus `(H-mult)` channel-multiplicity/truncation uniformity (`N_{7+p}=O(L^{(1-ε)p})` or direct remainder absorption);
- `E` (Hyp. 10.16) and `E0'/E2/E3` for `E1`/reconstruction; extra frame hypotheses for frame `E1`.

Then: channel sum `O(β_N a (log)^Q)`, raw `σ=1<2` → `(IB_η)` for every `η∈(0,1)` → `(FT1)`/`(FT)` → `thm:ward` → `F3` → (with `E`) scalar `E1` on `D_0`, `S_{n,≠}` → (with `E0'/E2/E3`) scalar-`D_0` Wightman reconstruction on `H_0`. Exact checks S10 verify the logical closure and the `κ<1` window. Everything conditional is `OPEN` for actual Wilson; `(i')`/`(iii')`/`(H-mult)` are our additions to the missing-input list; `d_C=6` presence/worst-case remains unproved (if `d_C=6` vanished or were subtracted, `σ` drops to `0` for `w≥7` - report/300 Attack 1).

---

## 7. External comparator statement fidelity (report verified survey integrated; no mathematical input)

| Comparator | Verified content | Bearing on Opening 33 |
|---|---|---|
| an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files / 9,508 blobs) | Wightman QFT from 4D Wilson lattice for compact simple G; README: does not prove unique infinite-volume limit or mass gap; project-local definitions/dictionary; committee called initial target "a bit too weak" then strengthened | Statement-fidelity/architecture comparator; **no bridge** to Smith `R_ν`, `(I1)`, `(I2)`, `F3`, `E`; `OPEN`/no input |
| Cohen, "One phase or many?" (CC BY 4.0; `OtherMindset/congress-lean` commit `601d864…`; an external public claim hierarchy) | Lean-checked equivalences `SinglePhase ↔ Clusters(lattice limit) ↔ UniqueHeat ↔ |X|≤1`; ~130 lemmas/8 files; does not settle one phase or touch mass gap | Uniqueness/vacuum statement-fidelity only; different hierarchy; no OPE/Ward/`R_ν`/mass-gap input |
| humanise PR #339 (`hairer/humanise-yang-mills`, merged 2026-11-13; CC-BY-4.0) | Proves `YangMills.JointExistence` from a scalar generalized free field; axioms standard; no defect in upstream proof; public statement satisfied by non-YM theory | Free-field statement-fidelity control; confirms kinematic/existence statements alone do not imply YM content or gap; no Smith input |
| Armstrong informalization (`scottnarmstrong/yang-mills-informalization`, Apache-2.0; 8 parts/32 units; 278/306 pp) | Human-readable map of an external public claim Lean at commit `3456e5e…`; `PROOF-STATUS.md` lists estimates to supply; explicitly "Not claimed: uniqueness/subsequence-independence, clustering, mass gap, perturbation agreement" | Existence reading/statement-fidelity comparator; no Smith `(I1)/(I2)/F3/E` input |
| Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (license None; cite only) | Isolated rerun / second party; Alpoge build 12,589 modules ~9h54m, SU(2), one observable, subsequential, standard axioms, no gap; do not copy unlicensed files | Verification-protocol/consumer-chain comparison; no gap input |
| Adjacent lower-dimensional / conditional external work (Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), Misumi R²×T², Shen, Piazza-Shen, rStation, arhancanli, Yi Yu) | report verified: strongest new formalized gauge result is 3D abelian Higgs, not 4D pure YM; all others conditional/unrefereed or fixed-spacing; no `(I1)/(I2)/E` input | Context/calibration only; no substitution for Smith inputs; see report §4-§7 for full credits/licences |

Credits/licences: an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman cite-only (no licence; no files copied); Shoal issues #8/#11; KITP statements 3-4; Cohen CC BY 4.0; humanise CC-BY-4.0; Armstrong informalization Apache-2.0; report for full external lead-list credits. No external result is treated as a proof of 4D YM or of any Smith input.

---

## 8. OPEN items / blockers and status ledger

| Item | Status | Strongest verified content |
|---|---|---|
| Actual Wilson `(I1)`, `(I1')_varpi`, `(H-I1-ext)` | `OPEN` | averaged UVL+tower insufficient; only tautological atom-mass weight; no density floor |
| Actual residual `R_ν`-frame OPE `(H-OPE-ext')` | `OPEN` | dictionary misses `R_ν`; `s06:thm:ope` assumes `(I1)`; **must strengthen remainder to `(i')` `r^{-5}` and specify `(iii')` contact/scale + `(H-mult)`** |
| exact `{0,4,5}` coincident subtraction | `OPEN` | load-bearing for `σ<2`; `d_C=5` resonant finite-part convention |
| Actual `(I2)`=`(IB)` | `OPEN` | equivalent to post-subtraction `σ<2`; remainder fix needed |
| `E`=Hyp. 10.16 / mass gap | `OPEN` | independent; not in any OPE/Ward estimate; Smith does not prove it |
| Ward/F3/scalar `E1`/scalar reconstruction | `PROVED-CONDITIONAL` on open inputs | `F3` needs `(I2)` only; `E` only via `F4` for scalar `E1`; frame E1 extra; sharp-time/contacts open |
| exact channel theorem `σ=max(7-w,7-d)`, `σ_κ=max(7-w,7-d+κ)`, minimal set, multiplicity obstruction, floor taxonomy, remainder threshold, resonance table | `PROVED` finite algebra/kinematic (not actual Wilson theorem) | checks.py **5741 PASS / 0 FAIL** |
| literal `(H-OPE-ext)(i)` remainder `r^{-11}` sufficient for `σ<2` | `COUNTEREXAMPLE` (kinematic) | allowed `R=r^{-10}` gives `σ=6`; need `d_*≥6` (`r^{-5}`) |

**Blockers:** none for this slot's deliverables; all actual-Wilson inputs remain mathematically `OPEN`; public submission made/attempted via `the release process/submit_public.py --wave report --slot report` (private inbox; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` untouched). **No breakthrough claim is made; Clay problem remains OPEN.**

---

## 9. Reproducibility

From `[redacted]/yang-mills`:
```
python3 the working archive > the working archive 2>&1
```
Pure Python 3 stdlib; deterministic; no third-party imports; read-only outside this slot. Output: **TOTAL PASS=5741 FAIL=0**. Sections: S1 locators (21 Smith + prior/external anchors); S2 exact channel sums (960 tuples); S3 minimal-subtraction brute force; S4 channel multiplicity; S5 weighted κ exact identities (864 tuples, formula `max(7-w,7-d+κ)`); S6 polynomial/log/exponential floors + tower spikes; S7 radial/resonance/contact extension; S8 remainder-insufficiency counterexample; S9 first-order factor; S10 conditional chain/window logic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
