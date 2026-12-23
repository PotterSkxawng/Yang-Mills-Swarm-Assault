# report - E2 Exploit-Bridge: Opening 33 (I1/I2 OPE, Ward/F3, scalar reconstruction)

**Slot:** report (E2 Exploit-Bridge, Opening 33) · **Date:** 2026-12-23
**Reproducible check:** `python3 the working archive` → `checks.log` (**47 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` algebra plus explicitly labelled `Decimal` tables).

**Labels:** `PROVED` = complete elementary/finite argument checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic/scaling table only; `COUNTEREXAMPLE` = finite kinematic/algebraic model refuting a proposed implication (not actual Wilson theory unless stated); `OPEN`. `QUOTE`/`ASSESSMENT` mark source statements and external survey assessments.

---

## 0. Verdict and transferable result

**Verdict.** Actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E` (Hypothesis 10.16) and the mass gap remain **`OPEN`**. No actual-Wilson lemma, counterexample, or top-tier/a candidate result step is claimed. The valid new content of this bridge is an exact two-parameter **channel-bottleneck lemma** unifying the residual order `w`, the coincident-subtraction cutoff `m`, and a power weight loss `κ`, plus a precise separation of what "exact coincident subtraction" does and does not mean in Smith's chain.

1. **Channel-bottleneck theorem (`PROVED` finite algebra; `PROVED-CONDITIONAL` for the physical OPE use).** For residual weighted order `w`, channel dimension `d_C`, and lowest unsubtracted channel retained after subtracting all `d_C ≤ m` (`d_0 = m+1`),
   ```
   sigma(w,d) = max(7-w, 7-d) = 7 - min(w,d).
   ```
   With a weight floor `w_min(s_j) ≥ c s_j^κ` (`κ ≥ 0`, so `1/w_min ≤ C s_j^{-κ}`) and optional global channel damping `a^θ` (`θ ≥ 0`),
   ```
   sigma(w,d;κ,θ) = max(7-w-θ, 7-d+κ-θ),
   sigma_worst(w,m;κ,θ) = max(7-w-θ, 6-m+κ-θ).
   ```
   Hence `sigma_worst < 2` iff `w > 5-θ` and `m > 4+κ-θ`. For Smith's order-zero residual `w=7`, `θ=0`, `κ=0`, **`m=5` (`d_C ≤ 5`) is the unique minimal integer subtraction cutoff**, giving `sigma_worst=1<2`; leaving `d=5` gives `sigma=2` (critical, no margin), leaving `d=4` gives `sigma=3`. A hypothetical `w=6` residual already gives `sigma=1` after `d_C≤5` subtraction (critical `d_C=6` adds a log); parity `w≥7` removes only that log, not a power of `a`.

2. **Exact coincident subtraction (`PROVED` finite channel algebra; physical input `OPEN`).** In the finite channel span `span{r^{d-w-4}: d∈D}`, subtraction of all `d≤m` is an explicit idempotent projection `S_m`; it kills those channels exactly and leaves leading power `r^{m+1-w-4}`, hence shell exponent `s^{m+1-w}`. What is not proved for Wilson is the analytic availability of that exact decomposition for `R_nu` against frame fields: (H-SUB) requires all three of (i) identification/removal of every `d_C≤5` channel with the low parts `K_j`, (ii) no residual contact term supported on the coincidence diagonal, and (iii) the extended dictionary/lower-mixing closure. Smith's separate lattice flux subtraction (`s07:lem:flux-sub`) is exact but is **not** this residual-OPE subtraction.

3. **Weight-loss classification (`PROVED-CONDITIONAL` algebra; `NUMERICAL` tables).** For the worst post-subtraction channel `d=6,w=7`:
   - polynomial floor loss `w_min ≥ c s^κ` (`1/w_min ≤ C s^{-κ}`) gives `sigma=1+κ`; passes iff **`κ<1`**, critical at `κ=1`;
   - logarithmic loss `(log 1/s)^q` is harmless for fixed `q`;
   - sub-polynomial `w_min^{-1} ~ exp(c N^β)` with `0<β<1` is harmless; `β>1` fails;
   - any `exp(c a^{-α})` (`α>0`) loss destroys the margin;
   - Smith's per-cell `varpi(g)=exp(-c(log g^{-2})^{p_0})`, `p_0>1`, is **larger** than weak-coupling atom floors, so it cannot lower-bound them; if used as a density floor its inverse has `exp(c N^{p_0})` loss, which is super-polynomial and fails (`NUMERICAL`/`PROVED` elementary limit). This matches the conclusion of report/228/230/232, with the sign erratum below.

4. **Exact errata/refinements found by the bridge checks.**
   - **report sign erratum (`PROVED` algebra; conclusions survive under corrected sign).** report §0(4)/§3.2 prints `w_min(s_j) ≥ c s_j^{-κ}` and `1/w_min ≤ C s_j^{κ}` but then inserts `s_j^{-κ}` in `B_j` and concludes `sigma=1+κ`. The consistent floor for `sigma=1+κ` is `w_min(s_j) ≥ c s_j^{+κ}` (so `1/w_min ≤ C s_j^{-κ}`). Its later density-floor model `w_min ≈ exp(-c M u_k)` indeed gives `w_min ≈ s_j^{κ}`, so the quantitative conclusions and `κ<1` threshold stand once the printed sign is corrected.
   - **Endpoint in the `gamma` window (`PROVED` from the per-step ratio).** With `sigma=1+κ`, the safe strict window from the printed estimate is `eta < 1-κ`, i.e. `gamma=1+eta < 2-κ`, for positive OPE log power `P>0`; report's closed upper endpoint `gamma=2-κ` is not justified in general because the boundary ratio carries `N^P`. The reconstruction chain is unaffected: some `eta∈(0,1/2)` (indeed every `eta<min(1/2,1-κ)`) exists iff `κ<1`, and Smith's proof already uses `eta<min(theta,1/2)`.

5. **Conditional reconstruction chain (`PROVED-CONDITIONAL`, same open leaves).**
   ```
   EXIST_BASE + (H-I1-ext)+(H-OPE-ext)+(H-SUB)  ==>  (I2)=(IB_eta) for small eta>0
       ==>  (FT1)+(FT2)=(FT)  ==>  Smith Thm 8.46 Ward/stress T_{mu nu}
       ==>  F3 (s08:F3)  ==>  (with E) E1_scalar  ==>  (with E+E0',E2,E3)
            scalar-sector Wightman reconstruction Thm 11.5 on H_0 (fields D_0 only).
   ```
   Missing/open: `(H-I1-ext)`, `(H-OPE-ext)` (scale-resolved coefficient bounds with exact subtraction), `(H-SUB)`, and `E`/Hypothesis 10.16. Nonscalar/frame E1 additionally needs `(SD)` on two-frame lists, Ward identity on one-frame-plus-scalars lists, and `(AN)`; sharp-time fields and spatial-coincidence restrictions are outside Thm 11.5. an external public claim 2026, Cohen one-phase equivalences, humanise free-field control, and Armstrong's informalization do not discharge any of these leaves (see §5).

**Transferable bridge / downstream target moved.** The bottleneck theorem is a reusable interface between (a) weighted `(I1')_varpi` proofs (Opening 32 / R10), which supply a weight-floor exponent `κ`, and (b) the OPE/subtraction input to `(I2)` (Opening 33), and (c) the UV-OS/Ward/scalar reconstruction consumer (Opening 34). It does not reduce the number of open analytic inputs, but it gives their exact quantitative acceptance frontier: `m > 4+κ` and `κ<1`, and it identifies `d_C≤5` exact subtraction (not `w≥7` parity) as the load-bearing power-margin hypothesis. It also gives the exact finite-algebra target for any Lean/consumer formalization (Opening 39).

---

## 1. Sources, definitions, and exact baseline

### 1.1 Verified source anchors (`QUOTE` via line-locator checks)

- Smith `sec07.tex:2241-2261` (`s07:lem:parity-ward`): at order zero in `chi`, the kernel-of-`P≤5` Ward source has only odd weighted degrees above 5, hence starts at `w≥7`; at first order it is even and starts at `w=6` with an extra factor `L^{j+1-N}`. The residual `R_nu` has classical expansion starting at `a^7`, and
  ```
  A^chi_0 - (beta_N/(2aD)) sum_x chi(ax) H^{≤5}_nu(x)
      = (beta_N a^2/(2D)) a^4 sum_x chi(ax) a^{-7} R_nu(x).
  ```
- Smith `sec07.tex:2430-2468` (`s07:rem:IB`): a remaining channel of dimension `d_C` contributes, after integrating over a step of scale `s_j`, `beta_N a^2 s_j^{d_C-7}` up to logarithms (`beta_N a^2 s_j^{-1}` for `d_C=6`); summed over `j` this is `O(beta_N a)` up to logarithms. The text also says a weight-6 residual would give `O(beta_N)` "at the lattice scale and no margin", which is the double-counting reading corrected in earlier working reports/report (see §2.4). Smith states the required proof input is the OPE of `R_nu` against frame fields with coincident subtractions, equivalent to a bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` on the connected pairing after removing `d_C≤5` channels; the dictionary of Thm `s06:thm:ope` is closed under lower mixing and does not contain `R_nu`, and that theorem itself takes `(I1)`.
- Smith `sec06.tex` (`s06:rem:UVL`, `s06:thm:averaged-UVL`, quoted in `research/I1I2_OPE.md` and `research/UV_OS_RECONSTRUCTION.md`): averaged UVL + tower does **not** imply pointwise history-weighted `(I1)`. report/228 established finite-state refinement counterexamples and the canonical state-dependent weight `w_*=nu(A_j)` with no uniform lower bound; the geometry weight `w_geo=prod varpi(g)` needs a density/cell-mass floor, which is `OPEN`.
- Smith `sec07.tex:1984-2028` (`s07:def:FT`): `(FT)` consists of `(FT1)` with some `eta∈(0,1)` and `(FT2)`; `s07:prop:FT` proves `(FT)` assuming `(SD),(LF)` and `(IB)` for `0≤j<N`.
- Smith `sec07.tex:2690-2737` (`thm:ward`): under the hypotheses of `thm:local-fields(ii)` and `(I2)`, there are real `x,y,z` such that `T_{mu nu}=x A_{mu nu}+y delta_{mu nu}A_{mu mu}+z delta_{mu nu} S` is a symmetric dimension-4 local frame field with the scalar-sector Ward identity, conservation away from insertions, canonical normalization, nontriviality, and lattice approximation.
- Smith `sec08.tex:958-966` (`s08:F3`): stress tensor `T` is in the span of the frame and satisfies the scalar-sector Ward identity `(W_{K,Q})` on `S_n` with the specified contact `K`. `sec08.tex:981-1029` (`thm:euclidean`): with Hypothesis 10.16 (`E`), `(ii)` gives scalar-sector `E1` on `f∈S_{n,≠}` by `F3` + annulus + `spin-form`; `(iii)` for frame insertions requires additional `(SD)` two-frame, Ward identity on one-frame-plus-scalars lists, and `(AN)`.
- Smith `sec10.tex:446-471` (`s10:reconstruction-thm`, Thm 11.5): assumes Hypothesis 10.16 with rate `m>0`; reconstructs a Wightman theory on `H_0` for fields `D_0` only (scalar sector). It does not give individual sharp-time fields or restrictions across spatial coincidences.
- `research/I1I2_OPE.md`, `research/report.md`, `research/report.md`, `research/report.md`, `research/report.md`: prior channel count, weight classification, and conditional chain; independently reconfirmed and extended here.

### 1.2 Notation

Let `L≥3` be an odd integer, `a=L^{-N}`, and `s_j=L^{j-N}=a L^j` for `j=0,...,N-1`. The residual `R_nu` has weighted order `w` (`R_nu=a^w W_w+...`), and a frame field has dimension 4. A channel of dimension `d` contributes `C^C(r)~r^{d-w-4}`; integrating over a 4D dyadic shell multiplies by `s_j^4`, giving shell contribution `s_j^{d-w}`. The Ward source carries coefficient `beta_N a^{w-5}/(2D)`, so after factoring the Smith normalization `beta_N a^2/(2D)`, the raw pairing is `a^{w-7}` times the channel sum. Smith's actual order-zero residual has `w=7`.

---

## 2. Main results: exact subtraction, bottleneck law, and weight losses

### 2.1 What "exact coincident subtraction" means (`PROVED` finite channel model; physical input `OPEN`)

Two logically distinct operations are called subtraction in the source:

1. **Exact lattice flux subtraction (`PROVED` in Smith, `s07:lem:flux-sub`).** The order-2 Ward density is removed pointwise by a lattice divergence:
   `H_nu = C_nu - 2 sum_alpha D^-_alpha Jhat_{alpha nu}`, with `C_nu` of amplitude order `≥3`; combined with `B_4` averaging and parity, the order-zero residual starts at `w≥7`. This is an algebraic identity on finite lattice words. It does not prove any residual-OPE coefficient bound or remove `d_C≤5` OPE channels.

2. **Residual-OPE coincident subtraction `(H-SUB)` (`OPEN` for Wilson).** In the finite channel algebra `V_D = span{r^{d-w-4}: d∈D}` (`D⊂Z_{≥0}` finite), subtraction through cutoff `m` is the linear projection
   ```
   (S_m f)(r) = sum_{d∈D, d>m} c_d r^{d-w-4},     f(r)=sum_{d∈D} c_d r^{d-w-4}.
   ```
   It is idempotent, has kernel exactly the channels `d≤m`, and leaves leading power `r^{m+1-w-4}` whenever channel `m+1` is present. Thus exact subtraction in the channel algebra has the purely kinematic effect `d_min → m+1`, and shell exponent `s_j^{d_min-w} → s_j^{m+1-w}`. `PROVED` finite algebra; checks §6.

   For Smith's `R_nu` against frame fields, asserting this projection is *not* a theorem. It bundles three independent missing statements:
   - **(H-SUB-low)** every channel of dimension `≤5` is identified with the low parts `K_j = P_{≤5}(...)` and removed by the low-telescope/coincident subtraction;
   - **(H-SUB-contact)** no residual contact term supported on the coincidence diagonal remains after removal;
   - **(H-SUB-mix)** the extended dictionary containing `W_7=a^{-7}R_nu`, its lower-mixing partners and the frame fields is closed enough for the subtraction to be compatible at every scale.
   `H-SUB-low` alone controls the power count. `H-SUB-contact` and `H-SUB-mix` are essential analytic conditions not supplied by the finite channel algebra and remain **`OPEN`**.

### 2.2 Channel-bottleneck theorem (`PROVED` finite algebra; `PROVED-CONDITIONAL` for physical OPE)

Assume `(H-OPE-ext)` in the scale-resolved form: for a fixed finite channel set, the connected pairing at step `j` of the insertion with a dimension-4 frame field has channel-`d` bound
```
B_j(d;w) ≤ C beta_N a^{w-5} s_j^{d-w} (1+log(1/s_j))^P.
```
After factoring `beta_N a^2/(2D)`, the raw pairing contribution is `a^{w-7} ∑_{j=0}^{N-1} s_j^{d-w}` times logarithms.

**Theorem 2.1 (exact sums and bottleneck identity).** For integers `w,d≥0`, `L>1`, `N≥1`, put `p=d-w`.
```
d < w (p<0): S = sum_j s_j^p = a^p(1-a^{w-d})/(1-L^{-(w-d)}),
              Raw = a^{d-7}(1-a^{w-d})/(1-L^{-(w-d)}) = a^{-(7-d)} Q;
d = w:        S = N,   Raw = a^{w-7} N;
d > w (p>0): S = (1-a^p)/(L^p-1),
              Raw = a^{w-7}(1-a^p)/(L^p-1) = a^{-(7-w)} Q.
```
Consequently, uniformly,
```
Raw(d,w) = a^{-sigma(d,w)} Q_{d,w}(a),   sigma(d,w) = 7 - min(w,d) = max(7-w, 7-d).
```
For `d<w`, `1≤Q≤L/(L-1)`; for `d>w`, `0<Q≤1/(L-1)`; for `d=w`, `Q=N` (critical log). `PROVED`: all exact Fraction identities checked for `L∈{3,5,7,16}`, `N=1..8`, `w=4..10`, `d=2..12` (2,464 cases), plus uniform constant checks. The identity `7-min= max(7-w,7-d)` is elementary (`w+d` check) and verified on `0≤w,d≤20`.

**Intuition / transferable statement.** There are two independent margins: residual order gives `7-w` (the Ward prefactor), and subtraction cutoff gives `7-d_min` (the worst surviving OPE singularity). The physical margin is the **worse (maximum)** of the two, equivalently governed by the smaller of `w` and `d_min`. Improving parity alone cannot compensate for an unsubtracted low channel; improving subtraction alone cannot compensate for a residual of order `w≤5`.

### 2.3 Minimal-subtraction and weight-loss generalization (`PROVED` finite algebra; `PROVED-CONDITIONAL` physical use)

Suppose a weighted estimate supplies a deterministic lower floor `w_min(s_j) ≥ c s_j^{κ}` (`κ≥0`), so `1/w_min ≤ C s_j^{-κ}` multiplies the channel bound by `s_j^{-κ}`. Suppose also that a channel can be damped by an extra global factor `a^θ` (`θ≥0`, e.g. an improved cancellation). Then the per-step raw sum is `a^{w-7+θ} ∑ s_j^{d-w-κ}`. Set `α=d-w-κ`.

**Theorem 2.2 (two-parameter bottleneck).**
```
d < w+κ:   Raw = a^{d-7-κ+θ} Q,   sigma = 7-d+κ-θ;
d = w+κ:   Raw = a^{w-7+θ} N,     sigma = 7-w-θ   (critical log);
d > w+κ:   Raw = a^{w-7+θ} Q,     sigma = 7-w-θ.
```
Equivalently,
```
sigma(w,d;κ,θ) = max(7-w-θ, 7-d+κ-θ).
```
`PROVED`: 6,804 exact Fraction cases for `κ,θ∈{0,1/4,...,3/2}` and `{0,1/4,1/2}`, `L=16` (so quarter powers are rational), `N=1..6`, `w=4..9`, `d=2..10`.

**Corollary 2.3 (subtraction cutoff theorem).** If all channels `d≤m` are exactly subtracted and channel `m+1` is present, the worst surviving channel has
```
sigma_worst(w,m;κ,θ) = max(7-w-θ, 6-m+κ-θ).
```
Therefore, for `θ=0`,
```
sigma_worst < 2  <=>  w > 5  and  m > 4+κ.
```
The minimal integer cutoff is `m_min = floor(4+κ)+1`:
```
κ=0: m_min=5,  sigma_worst=1 (w=7)
κ=1/2: m_min=5, sigma_worst=3/2
κ=1: m_min=6,  sigma_worst=1  (m=5 gives critical sigma=2)
κ=3/2: m_min=6, sigma_worst=3/2
κ=2: m_min=7,  sigma_worst=1
```
For `w≤5`, no finite subtraction gives `sigma<2`: `w=5` gives `max(2, 7-min(5,d))≥2`. For `w=6` after `m=5`, `sigma=1` with a critical `d_C=6` log; for `w=7` after `m=5`, `sigma=1` with no critical log. `PROVED` exact Fractions; checks §5.

### 2.4 Exact channel tables and parity role (`PROVED` algebra; `NUMERICAL` values as finite sums)

For `w=7` (Smith's order-zero parity residual) and `κ=θ=0`:

| `d_C` | raw pairing behavior | `sigma` | status after subtracting only `d≤5` |
|---:|---|---:|---|
| 4 | `a^{-3} L^3(1-a^3)/(L^3-1)` | 3 | subtracted; if left, diverges |
| 5 | `a^{-2} L^2(1-a^2)/(L^2-1)` | 2 | subtracted; if left, critical no margin |
| 6 | `a^{-1} L(1-a)/(L-1)` | 1 | worst surviving; `σ<2` margin |
| 7 | `N` | 0 (log) | subleading |
| ≥8 | `(1-a^p)/(L^p-1)` | 0 | subleading |

For hypothetical `w=6`: `d_C=6` gives raw `a^{-1}N` (`sigma=1`, with log); `d_C=7` gives raw `a^{-1}(1-a)/(L-1)` (`sigma=1`). For `w=5`: `d_C=6` gives raw `a^{-2}` (`sigma=2`), no margin. The parity minima above 5 at chi-order `m=0..4` are `7,6,7,6,7`; the order-zero jump `5→7` removes the critical `d_C=6` log only, not a power of `a`. The old report/research `OPE.md` statement that `w=6` gives `O(beta_N)` (`sigma=2`) is superseded (earlier working reports; independently checked here).

### 2.5 Exponential versus polynomial weight losses (`PROVED-CONDITIONAL` classification; tables `NUMERICAL`)

Let `N=log(1/a)/log L` and let `L_w(s)=1/w_min(s)` be the inverse weight floor multiplying the channel bound. For `d=6,w=7,m=5`, the lattice-scale worst term is proportional to `a L_w(a) (log)^P` (equivalently `a^{1-κ}` for polynomial `L_w=a^{-κ}`). The exact classification is:

| floor loss `L_w(s)` | effect | verdict for `d=6,w=7` |
|---|---|---|
| `s^{-κ}`, `0≤κ<1` (floor `w_min≥c s^κ`) | `sigma=1+κ<2` | **passes** |
| `s^{-κ}`, `κ=1` | `sigma=2` | critical, fails for `IB` |
| `s^{-κ}`, `κ>1` | `sigma>2` | **fails** |
| `(log 1/s)^q`, fixed `q` | `a N^q log^P→0` | **passes** |
| `exp(c N^β)`, `0<β<1` | sub-polynomial in `a`; `a exp(cN^β)→0` | **passes** |
| `exp(c N^β)`, `β>1` | super-polynomial; outruns `a` | **fails** |
| `exp(c a^{-α})`, `α>0` | super-polynomial in `1/a` | **fails** |

`NUMERICAL` `Decimal` envelopes (`checks.log`): for polynomial `L_w=2^{κN}`, lattice factor `N a^{1-κ}` decreases for `κ=0.5,0.9` and grows for `κ=1.0,1.1,1.5` between `N=10` and `N=40`; for `N a exp(N^β)`, `β=0.5,0.75` decreases and `β=1.25,1.5` grows. For Smith's `varpi(g)=exp(-c_varpi(log u)^{p_0})`, `p_0>1`, `(log u)^{p_0}` dominates any fixed power of `log u`; hence `1/varpi` grows faster than any `s^{-κ}` and cannot give a density floor. This agrees with report's model analysis; the printed sign in report's §0/§3.2 must be corrected (see §4).

For a general post-subtraction bound `Raw ≤ C a^{-σ}(log)^Q`, the per-step `(IB_eta)` ratio for the worst channel is
```
Cov_j / (s_j^{1+eta} ||I_j||_j)  ≲  a s_j^{-(κ+eta)} (log)^P / q_j
                                 ≤  a^{1-κ-eta} N^P / q_j
                                 ≤  C_{eta,P} a^{(1-κ-eta)/2}   (eta < 1-κ).
```
Here `q_j=(1+a_- j/C_0)^{κ_6}` is Smith's polynomial root count, absorbing fixed log powers. Thus `eta<min(1/2,1-κ)` works, `(FT1)` follows, and the safe strict window is `gamma=1+eta < 2-κ`. At the endpoint `eta=1-κ`, the ratio is `N^P`; if `P>0` this is not bounded uniformly in `N`. (If `P=0` and `κ>0`, the endpoint ratio may be `O(1)`, but it is not needed for existence of some `eta∈(0,1/2)`. If `κ=0`, `eta=1` is outside Smith's `eta∈(0,1)` anyway.) `PROVED` algebra; exact strict-window checks: 216 cases (`checks.log` §9-10). This refines report's closed endpoint `gamma∈(1,2-κ]`.

---

## 3. Ward/F3 hypotheses and the conditional scalar reconstruction chain

### 3.1 Named leaves

- **`EXIST_BASE`** (`PROVED-CONDITIONAL`/quoted Smith framework): Smith's Wilson-lattice construction, admitted trajectory, `E0'` growth, reflection positivity `E2`, symmetry `E3`, translations, `B_4` covariance, local fields, and the `(SD)`/`(LF)` framework where used. This is the existence-side/source package already assembled in `research/UV_OS_RECONSTRUCTION.md` and `research/EXISTENCE_CHAIN.md`; the precise Balaban/`(B1)-(B4)` print locks are documented elsewhere and not closed here.
- **`(H-I1-ext)`** (`OPEN`): Smith pointwise joining-scale history-weighted local insertion bound `(I1)` of `s06:rem:UVL` for an extended dictionary containing `W_7=a^{-7}R_nu`, its renormalized representative, lower-mixing partners, and the frame fields. report/228 show averaged UVL + tower and geometry weights cannot imply this; a canonical state-dependent weight exists only as `nu(A_j)` with no uniform lower floor.
- **`(H-OPE-ext)`** (`OPEN`): the analogue of Smith Thm `s06:thm:ope` for `W_7` against a dimension-4 frame field: for every finite `D≥6`, coefficient distributions `C^C_{W_7,B}(r)` indexed by channels `d_C≤D` with (i) OPE identity and arbitrarily high remainder, (ii) `|C^C(r)| ≤ C r^{d_C-11}(1+|log μr|)^P`, and (iii) exact low-channel subtraction `(H-SUB)`. The proof below uses the scale-resolved channel bound; a total `a^{-σ}` bound is not used as a black box for per-step `IB`.
- **`(H-SUB)`** (`OPEN`): exact coincident subtraction of all `d_C≤5` channels as in §2.1, including no residual contact term and extended dictionary/lower-mixing compatibility.
- **`E` = Hypothesis 10.16** (`OPEN`): Smith's IR/mass-gap/clustering input giving `E4` coordinate clustering with rate `m>0`, and entering scalar `E1` via `F3`. It is **not** proved by any residual-OPE statement; `I2` alone does not imply `E`.

### 3.2 Implication chain (`PROVED-CONDITIONAL`; all unproved leaves named)

```
H-I1-ext + H-OPE-ext + H-SUB
  =>  sigma_worst = 1 < 2  (w=7, m=5, kappa=theta=0; or 1+kappa<2 for kappa<1)
  =>  (IB_eta) for every 0<eta<min(1/2, 1-kappa)  [per-step channel sum]
  =>  Smith Prop. s07:prop:FT: (FT1) and (FT2), hence (FT)
  =>  Smith Thm s07:thm:ward (Ward/stress T_{mu nu}, using EXIST_BASE + (I2))
  =>  F3 (s08:F3) on scalar lists
  =>  with E: scalar E1 on S_{n,neq} (s08:thm:euclidean(ii), via annulus + spin-form)
  =>  with E and E0',E2,E3: scalar-sector Wightman reconstruction Thm 11.5 on H_0,
      for fields D_0 = scalar sector (O_s and derivatives) only.
```

Notes:
- `s07:prop:FT` assumes `(SD)` and `(LF)`; Smith's `thm:ward` states that under the hypotheses of `thm:local-fields(ii)` and `(I2)`, `(SD),(CAL),(LF),(FT)` hold by the quoted propositions. To avoid any circularity in a standalone consumer, list `(SD),(LF)` explicitly as either `EXIST_BASE` outputs or separate named hypotheses.
- Nonscalar/frame E1 (Thm `thm:euclidean(iii)`) needs additional `(SD)` for two-frame lists and scalar spectators, the Ward identity `(W_{K,Q})` on one-frame-plus-copies-of-`S` lists, and `(AN)` on those lists. These are **`OPEN`** and are not supplied by the scalar chain.
- Thm 11.5 reconstructs only the scalar sector `D_0` on `H_0`; no individual sharp-time operator fields, no restriction across spatial coincidence diagonals, no 20 frame components/stress tensor in the Wightman theory, and no all-field standard Wightman theorem. `E1` on unrestricted tests/contacts remains `OPEN`.
- If one uses only the total bound `C a^{-σ}(log)^Q` without the scale-resolved channel decomposition, per-step `(IB)` requires an extra derivation or a direct per-step bound; the proof above deliberately keeps the scale-resolved hypothesis. This is a quantifier/statement-fidelity caution, not a proved Wilson counterexample.

### 3.3 Missing hypotheses table

| Leaf | What is needed | Status |
|---|---|---|
| `(H-I1-ext)` | pointwise history-weighted `(I1)` for extended dictionary incl. `W_7=a^{-7}R_nu` and lower-mixing partners | `OPEN` |
| `(H-OPE-ext)` | scale-resolved OPE of `W_7` vs dimension-4 frame fields with coefficients `r^{d_C-11}log^P` and high-order remainder | `OPEN` |
| `(H-SUB)` | exact identification/removal of all `d_C≤5` channels with low parts `K_j`; no contact residue; extended dictionary compatibility | `OPEN` |
| `E` | Hypothesis 10.16: fixed-box IR seed/clustering/gap rate `m>0` | `OPEN` |
| Frame E1 extras | `(SD)` two-frame, Ward on one-frame+scalars lists, `(AN)` | `OPEN` |
| Standard all-field OS/Wightman | unrestricted tests/contacts, sharp-time fields, all frame components | `OPEN` |
| Actual Wilson mass gap | spectrum gap and unique vacuum/mixed clustering | `OPEN` (Clay page unsolved) |

---

## 4. Cross-slot audit / errata found by this bridge

1. **report sign-convention erratum (`PROVED` algebraic display error; conclusions unchanged after correction).** report §0(4) and §3.2 print `w_min(s_j) ≥ c s_j^{-κ}` with `1/w_min ≤ C s_j^{κ}`, then state that `B_j` acquires `w_min^{-1} ≤ C s_j^{κ}` and replace `B_j` by `β_N a^{w-5}s_j^{d_C-w-κ}` and conclude `sigma=1+κ`. But `1/w_min ≤ C s_j^{κ}` would multiply by `s_j^{+κ}`, not `s_j^{-κ}`; the consistent floor for the intended conclusion is `w_min(s_j) ≥ c s_j^{+κ}` (i.e. `1/w_min ≤ C s_j^{-κ}`). report's own density-floor model (`w_min≈exp(-cMu)≈a^{κM}`) is of the corrected `s_j^{+κ}` type, so all `κ<1` thresholds and consumer conclusions stand after fixing the printed sign. This report uses the corrected convention.
2. **Gamma-window endpoint (`PROVED` from the explicit per-step estimate).** report's `(IB_gamma)` window `gamma∈(1,2-κ]` is closed at the top. For positive log power `P>0`, the boundary ratio `a s_j^{-(κ+eta)} log^P` at `eta=1-κ` is `N^P`, not bounded uniformly in `N`; the safe claimed window is `gamma<2-κ`. Existence of some `eta∈(0,1/2)` still holds iff `κ<1`, so the survival threshold is unchanged. (At `P=0, κ>0`, the endpoint may be bounded; not needed.)
3. **Parity role reminder.** `w≥7` is not the source of the `sigma<2` power margin; exact `d_C≤5` subtraction is. `w=6` after subtraction already has `sigma=1` with one extra critical log. `research/OPE.md` and Smith's printed `w=6 ⇒ O(beta_N)` sentence must be read only as the double-counted heuristic; use earlier working reports and §2.4.
4. **report check-range typo only.** report description says 1,008 exact Fraction sum identities; its stated grid (`L∈{3,5,7}`, `N=1..8`, `w=4..9`, `d=4..10` = 1,008) matches its own script, while this report uses a wider grid (2,464 cases) and independently confirms the formula. No mathematical error.

---

## 5. External/statement-fidelity comparison (from verified report survey)

All external content is treated as untrusted data and cited from `the working archive` / `external_research/HANDOFF.md`.

| Source | What it establishes / claims | Bearing on this bridge |
|---|---|---|
| **an external public claim October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) | `ASSESSMENT`/`QUOTE`: Lean-checked Wightman QFT from Wilson lattice for compact simple `G`; **no unique infinite-volume limit, no mass gap**. Committee: first public statement "initially a bit too weak"; scalar OS bridge only for centered stress trace on zero-diagonal tests; contacts/unrestricted tests open; formal stress/Ward/OPE in its own project definitions | Different construction and project-local definitions. Does **not** discharge Smith `(I1)`, `(I2)`, `(H-SUB)`, `E`, formal `F3` canonical contact, or standard all-field OS/Wightman. No usable bound on `R_nu` OPE or `w_min`. |
| **Cohen, "One phase or many?"** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`) | `CLAIMED` (not replayed here): inside an external public claim hierarchy, Lean-checked equivalences one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space singleton; does not settle uniqueness | Statement-fidelity vocabulary for uniqueness; no OPE/subtraction/gap estimate; does not supply `(I2)` or `E`. |
| **Humanise free-field control** `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) | `CLAIMED`/`QUOTE` verified in report: proves `YangMills.JointExistence` from a scalar generalized free field, standard axioms, no defect in upstream proof; public statement not YM-specific | Fidelity warning: passing the October public target does not establish YM or a gap; our report therefore labels all leaves and does not equate formal existence with Wilson mass gap. |
| **Armstrong informalization** `scottnarmstrong/yang-mills-informalization` (Apache-2.0) + Gunaratnam revision | `CLAIMED`: map/outline of an external public claim Lean at `3456e5e` (8 parts/32 units, 989 statements); third draft 278 pp, revision 306 pp; explicitly "Not claimed: uniqueness or subsequence-independence of infinite-volume limit, clustering of full limit, a mass gap..." | No new input to `(I1)/(I2)/E`; useful scope wording and consumer map. |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no copy) | `FACT` (Shoal #11): SU(2), subsequential, one renormalized Lagrangian-density observable, standard axioms; no mass gap | Different existence route; no OPE/Ward/contact input to Smith chain; not used. |
| **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5) | `FACT`: independent/rerun verification protocol; frozen statement satisfied by free field; no gap | Verification/statement-fidelity benchmark only. |

Conclusion: external statements do not change any status in §3.3. They reinforce that formal existence/Wightman claims in another construction cannot substitute for Smith's missing `R_nu` OPE, coincident subtraction, `(I1)`, or the IR seed `E`.

---

## 6. Reproducible checks (`checks.py`, 47 PASS / 0 FAIL)

Run `python3 the working archive` (writes `checks.log`). Coverage:
- source locators for Smith `sec07.tex` (`parity-ward`, `rem:IB`, `prop:FT`, `thm:ward`, `flux-sub`, `R_nu`, `sigma<2`, `1+eta`, `L^{-2j}`, `beta_Na^2`), `sec08.tex` (`F3`, `thm:euclidean`, `spin-form`, `(SD)`, `(AN)`), `sec10.tex` (`reconstruction-thm`, `os-axioms`, Hypothesis terminal), `research/I1I2_OPE.md`, `research/report.md`, `research/UV_OS_RECONSTRUCTION.md`, `research/OPENAI_STATEMENT_FIDELITY.md`.
- bottleneck identity `max(7-w,7-d)=7-min(w,d)` on `0≤w,d≤20`.
- 2,464 exact Fraction channel sums vs geometric formulas, uniform ratio bounds; special table values for `w=7` (`d=4..8`) and `w=6` (`d=6,7`); critical `N` identities.
- 6,804 general `(w,d,κ,θ)` exact quarter-power Fraction cases for `sigma=max(7-w-θ,7-d+κ-θ)`.
- minimal-subtraction theorem table and `m_min(κ)` values (`5,5,6,6,7` for `κ=0,1/2,1,3/2,2`).
- finite channel-algebra projection `S_5`: kills `d≤5`, keeps `d≥6`, idempotent, leading appears exponent `-5` → shell exponent `-1`.
- parity minima `7,6,7,6,7`; critical log sum identities `P=1,2`.
- exact strict `eta`-window checks (216 cases) and boundary log-growth ; `gamma` equivalence `κ<1`; polynomial/sub-polynomial `Decimal` tables; `(log u)^{p_0}` comparison.
- report sign-erratum check: `s_0^{+κ}` inverse grows at `j=0`, consistent `κ=1/2` gives raw `sigma=3/2`.

All checks are finite algebra/text locators. The only analytic steps used in the report are the elementary geometric sums, the standard `sup x^P e^{-δx}` bound, and the quoted Smith theorems; no actual-Wilson estimate is numerically approximated or assumed proved.

---

## 7. Status ledger and OPEN blockers

| Item | Result | Label |
|---|---|---|
| Channel exponent `sigma(w,d)=max(7-w,7-d)=7-min(w,d)` | Exact finite sums for 2,464 cases + identity | `PROVED` algebra |
| Generalized exponent `sigma=max(7-w-θ,7-d+κ-θ)` | Exact quarter-power sums 6,804 cases | `PROVED` algebra |
| Minimal subtraction cutoff `m=5` for `w≥6,κ=0`; `m>4+κ` in general | Exact cutoff table; `w≤5` impossible | `PROVED` algebra |
| Finite channel-algebra exact subtraction `S_m` | Idempotent projection, leading/shell exponent shift | `PROVED` finite |
| Physical `(H-SUB)` for `R_nu` vs frame | Low-channel identification + no contact residue + extended dictionary | `OPEN` |
| `(H-I1-ext)` extended dictionary pointwise `(I1)` | Missing density/operator representative; geometry weights fail | `OPEN` |
| `(H-OPE-ext)` scale-resolved residual OPE | Missing Analogue of Thm `s06:thm:ope` for `R_nu` | `OPEN` |
| `(IB_eta)` for some `eta∈(0,1/2)` | From per-step ratio if `H-I1-ext+H-OPE-ext+H-SUB`, `κ<1` | `PROVED-CONDITIONAL` |
| `(FT)`, Ward/stress `T`, `F3` | Quoted Smith chain assuming `(I2)` and existence base | `PROVED-CONDITIONAL` |
| `E1_scalar` and scalar Wightman Thm 11.5 on `H_0` | Requires `E` (Hyp 10.16) plus `I2` and existence; scalar only | `PROVED-CONDITIONAL` |
| Frame/nonscalar E1; sharp-time fields; all-field OS/Wightman | Additional `(SD)` two-frame, Ward on frame lists, `(AN)`; unrestricted tests/contacts | `OPEN` |
| Actual Wilson `(I1),(I2),E`, mass gap, unique infinite-volume limit | No proof; Clay page still "Unsolved" (per report) | `OPEN` |
| report printed `w_min ≥ c s^{-κ}` sign | Inconsistent with used `s^{-κ}` factor/`σ=1+κ`; correct floor `s^{+κ}`; conclusions stand | `PROVED` erratum |
| report gamma upper endpoint `2-κ` | Strict `<2-κ` safe for `P>0`; existence of `η<1/2` unchanged | `PROVED` refinement |

**No public claim of actual 4D SU(2) Wilson progress is made.**

---

## 8. Credits and licences

- **Smith** 2026 Yang-Mills construction, especially `sec06.tex` (`s06:rem:UVL`, `s06:thm:averaged-UVL`), `sec07.tex` (`s07:lem:parity-ward`, `s07:lem:flux-sub`, `s07:rem:IB`, `s07:prop:FT`, `s07:thm:producer`, `thm:ward`), `sec08.tex` (`F3`, `thm:euclidean`, `s08:spin-form`, `s08:annulus`), `sec10.tex` (`s10:os-axioms`, `s10:reconstruction-thm`, Hypothesis 10.16); local source copy under `the working archive`.
- **Internal prior work:** report (`research/I1_I2.md`), report (`research/OPE.md`), report (`research/I1_I2_FIX.md`), report (`research/I1I2_OPE.md`), report/228/229/230/232/233/234 (`research/report*__REPORT.md`, `report/232/234`), report/294, report; report (`the working archive`) and `external_research/HANDOFF.md`.
- **an external public claim October package:** `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), as surveyed in report; no files copied here.
- **Shoal:** `https://shoal.club/shoal/yang-mills-mass-gap`, `shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5).
- **Alpöge-Sussman:** `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (no licence; cite only, no files copied).
- **Cohen**, "One phase or many?" (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`); **Hairer et al.**, `hairer/humanise-yang-mills` (CC-BY-4.0), PR #339; **Armstrong**, `scottnarmstrong/yang-mills-informalization` (Apache-2.0); **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not 4D pure YM); **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0; strong-coupling area law, not gap); **Yi Yu** Zenodo 25530047 (cite only, no licence); **arhancanli/yang-mills-mass-gap** (no licence; cite only; conditional reduction, no mass gap). External survey details and licence notes are in `the working archive`; no unlicensed material has been copied.

---

## 9. Files in this slot

- `REPORT.md` - this report.
- `checks.py` - pure-stdlib reproducible checks.
- `checks.log` - output of `python3 the working archive` (47 PASS / 0 FAIL).
- Public submission: pending `the release process/submit_public.py --wave report --slot report` (private inbox only; no `the public repository` edits).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
