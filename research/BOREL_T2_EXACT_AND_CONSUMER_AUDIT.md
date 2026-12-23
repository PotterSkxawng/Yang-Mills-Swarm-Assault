# report - Opening 36 (Borel `t=2` / worldsheet cancellation), B3 Breach-Constructive/Adversarial

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Wave:** report
**Snapshot:** 2026-12-23 · **Workdir:** `the working archive` (shared files untouched; `the public repository` untouched).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every toy/model statement is kept separate from actual 4D SU(2) Wilson claims.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Neither unconditional cancellation nor unconditional persistence of a `t=2` Borel singularity in the exact finite-torus 4D SU(2) Wilson/H2 forms is proved. The Clay problem remains open. No top-tier/a candidate result actual-Wilson claim is made here.
2. **New exact all-order hypergeometric/log calculation (`PROVED` exact algebra; independent checks).** Using the zero-balanced hypergeometric expansion and the exact endpoint convolution formula for Borel products, I derive all logarithmic coefficients `A_N` of `B R_j(t)` near `t=2` (`R_j=I_{2j+1}/I_1`) as exact rationals over `π`, and solve the convolution equation `S_{2j+1}=R_j*S_1` recursively. This **refutes the explicit cancellation claim in report**:
   - `5R_{1/2}-6R_{3/2}+R_{5/2}` cancels only the leading two log orders `A_0,A_1`; it has **exact nonzero** `A_2=-15/π` and `A_3=-25545/(8π)`, not four-order cancellation.
   - `R_{1/2}-R_{3/2}` has `A_2=279/(2π)`, `A_3=-927/(16π)`; the exact `k²E_k` limit is `-279/π=-88.8086...`, not the report Richardson value `-61.1139`.
   - The report `k≤80` Richardson limits are pre-asymptotic artifacts: the `1/k` singular expansion has rapidly growing coefficients (its terms at `k=160` already blow up by `N=8..12`), so low-order Richardson extrapolation is invalid. Exact coefficient limits fix the values.
3. **Exact rational complex-saddle connectivity counterexample (`PROVED` toy; upgrades report's numerical polynomial).** The rational degree-6 potential
   \[
   A(x)=\frac{x^6}{6}-\frac{173}{375}x^5+\frac{353}{750}x^4+\frac{178}{375}x^3-\frac{98}{75}x^2+\frac{144}{125}x+\frac{688}{375},
   \]
   with derivative
   \[
   A'(x)=(x+1)\Bigl(x^2-\frac{98}{75}x+\frac{72}{125}\Bigr)(x^2-2x+2),
   \]
   has unique real critical point `x=-1`, the global minimum `A(-1)=0`, and a complex conjugate critical pair `z=1±i` with **exactly** `A(z)=2` (all coefficients rational; exact Gaussian-rational check). Because the only real critical value is `0`, real preimages of `A(x)=a` never collide at `a=2`; the real pushforward density is regular at `a=2`, so the disconnected complex critical value `2` creates **no** physical `t=2` Borel branch. A quartic with a unique real critical point cannot do this (exact sign proof below), so degree 6 is minimal for this one-well toy.
4. **Stale constants flagged and corrected.** The old finite-support area-`≤10` polynomial `2R^4+32R^8+224R^{10}` (`C=-5008/π`, jump `10016`, `[z]G=-3756`) is **superseded** by `2R^4+32R^8+672R^{10}` (`G(1)=706`, `G'(1)=6984`, `C=-13968/π`, jump `27936`, `[z]G=-10476`). Bulk cumulative through area 14 is `-666704/π` (`-688976/π` with mixed cost 16); old `-5008/π` examples in `research/BOREL_CANCELLATION.md`, `research/4D_BOREL_REMAINDER.md`, `research/BLOCK_SERIES_SINGULARITY.md`, `research/BOREL_SADDLES.md` remain superseded.
5. **Constrained spin-sum toy cancellations and legal-torus membership audited.** Exact U(1) cube critical set `{0,3,4,6-2√2,6+2√2,8,9,12}` (`2∉V`, Hessian `det=3/16`, nearest branch `t=3`) and the one-vertex `m`-gon `C_m` Niven exclusion survive independent checks (`2∉V_m` for `m≤120` numerical guard + all-`m` Niven proof quoted). On legal `L=8` tori the classified real channels miss `a=2` (constant-link `f≥2`; `{0,π}` link star `12`, wrapping plane `128`; abelian flux `19.72336>19.7`; 2D U(1) lifts). Legal-torus non-`{0,π}`/complex `A_C=2`, atypical values/pinches, and H2 convolution/zero coincidences remain **`OPEN`**.
6. **Quantifier/consumer repairs accepted and consolidated.** report Q1 (`c∈(c_*,c_r]`), Q2 (`(C2)` must exclude accumulation of nonlinear singularities; repaired `(C2*)` neighborhood analyticity), Q3 (missing zero-mode/log hypothesis `(B0)`), and mismatches M1-M7 are incorporated. `(C1)+(C2*)` is a sharp but near-tautological restatement modulo zero-mode/log separation (report); the conditional Borel remainder theorem covers only a weak-coupling tail `β_k=sk, k≥k_0`, not full `(H2)_diag` (all `k≥12`, all `0≤β_k≤k+2`, intermediate non-Wilson laws `μ^{(j)}`, exponential `L_{0,k}`). `OPEN`.
7. **External integration (report):** no verified external result in the report global survey supplies a 4D complex-saddle classification, a legal-torus `a=2` exclusion, or a Borel `t=2` cancellation theorem. External existence/adjacent-dimension material is credited in §6 and is not treated as a 4D mass-gap input.

---

## 1. Exact hypergeometric log coefficients and Borel convolution (`PROVED` algebra)

Conventions: `z=1/β`, `S_ν(z)=Σ b_k^{(ν)} z^k`, `b_k^{(ν)}=((ν+1/2)_k(1/2-ν)_k)/(k!2^k)`, and `B S_ν(t)={}_2F_1(ν+1/2,1/2-ν;1;t/2)` (`ν=2j+1≥1`). Let `u=1-t/2` and write near `t=2`
\[
\mathcal B f(t)=\sum_{N\ge0} A_N(f)\,u^N\log u+\text{analytic}.
\]
The zero-balanced continuation formula gives
\[
\mathcal B S_\nu(t)=\frac{1}{B(a,b)}\sum_{n\ge0}\frac{(a)_n(b)_n}{(n!)^2}
\Bigl[-\log u+2\psi(n+1)-\psi(a+n)-\psi(b+n)\Bigr]u^n,
\quad a=\nu+\tfrac12,\ b=\tfrac12-\nu,
\]
so
\[
A_n(S_\nu)=C_\nu\frac{(a)_n(b)_n}{(n!)^2},\qquad C_\nu=-\frac1{B(a,b)}=\frac{(-1)^{\nu+1}}{\pi}.
\]
This reproduces `C(R_j)=((-1)^{2j}-1)/π`, `A_1(R_j)=+3/π` (half-integer `j`) and `-8j(j+1)/π` (integer `j`) from earlier working reports (`PROVED`).

**All-order product rule (`PROVED`).** The Borel transform of a product is `B(fg)=d/dt∫_0^t Bf(s)Bg(t-s)ds`. Isolating the two endpoint singularities at `s≈t` and `s≈0` with a fixed local cutoff yields, for every `N≥0`,
\[
A_N^{fg}=\frac1{N!}\sum_{n+m=N}(-1)^m2^m n!\bigl[A_n^f\,a_m^g+A_n^g\,a_m^f\bigr],
\quad a_m^f=[z^m]f.
\tag{1}
\]
Using `a_m^f` (raw series coefficients) rather than jet coefficients is essential. Formula (1) is independently validated in `checks.py` on `f=g=\log(1-t/2)` (giving `A_0=0,A_1=2,A_2=-1` exactly) and numerically on `S_1^2` at `k=120` (`k^2(E_k+2/π)→3/π`).

Since `S_{2j+1}=R_jS_1` formally and `R_j` has raw coefficients from exact series division, (1) solves recursively for `A_N(R_j)`. Table of exact `q_N:=π A_N(R_j)` (entries `N=0..6`):

| `R_j` (`ν=2j+1`) | `q_0` | `q_1` | `q_2` | `q_3` | `q_4` |
|---|---:|---:|---:|---:|---:|
| `R_{1/2}` (`ν=2`) | `-2` | `3` | `-123/32` | `1801/128` | `-664137/8192` |
| `R_{3/2}` (`ν=4`) | `-2` | `3` | `-4587/32` | `9217/128` | `-2943081/8192` |
| `R_{5/2}` (`ν=6`) | `-2` | `3` | `-27387/32` | `-362423/128` | `-136533321/8192` |
| `R_{1/2}-R_{3/2}` | `0` | `0` | `279/2` | `-927/16` | `71217/256` |
| `5R_{1/2}-6R_{3/2}+R_{5/2}` | `0` | `0` | `-15` | `-25545/8` | `-1909305/128` |

Also `Q=I_3/I_1` (`j=1`) has `q_0=0`, `q_1=-16`, `q_2=9`. If `A_L` is the first nonzero log coefficient of a finite combination, exact coefficient asymptotics of `u^L log u` give
\[
E_k:=k\,2^k\,\frac{[z^k]f}{k!}\ \longrightarrow\ (-1)^{L+1}L!\,A_L
\quad(k\to\infty).
\tag{2}
\]
Hence:
- `R_{1/2}-R_{3/2}`: `L=2`, `k²E_k→-2·279/(2π)=-279/π=-88.8086...` (`A_3=-927/(16π)` also nonzero).
- `5R_{1/2}-6R_{3/2}+R_{5/2}`: `L=2`, `k²E_k→-2·(-15/π)=+30/π=+9.5493...`, and its `A_3=-25545/(8π)≠0` gives a nonzero `k³E_k→-76635/(4π)=-6098.1...` as well. It does **not** cancel `u²log` or `u³log`.
- General finite normalized spin combinations can cancel more leading orders only by imposing more linear conditions with more spins; report's three-term weights do not achieve its claimed four-order cancellation. Its reported `-61.1139` and `-0.11` are Richardson extrapolation artifacts from the divergent `1/k` expansion at `k≤80` (`checks.py` records exact q's and limits).

---

## 2. Exact rational complex-saddle connectivity counterexample (`PROVED` toy; `COUNTEREXAMPLE` to naive complex-critical-value inference)

report §3 gave a decimal degree-6 potential (`p≈1.92144,q≈5.52861`) showing a complex critical value at `2` on a disconnected branch. Here is an **exact rational** replacement:

\[
A(x)=\frac{x^6}{6}-\frac{173}{375}x^5+\frac{353}{750}x^4+\frac{178}{375}x^3-\frac{98}{75}x^2+\frac{144}{125}x+\frac{688}{375}.
\]
Exact algebra (`checks.py` §C):
- `A'(x)=(x+1)(x²-98/75 x+72/125)(x²-2x+2)`.
- `disc(x²-98/75x+72/125)=(98/75)²-4·72/125=-3356/5625<0`, and `x²-2x+2=(x-1)²+1>0` for real `x`. Hence the only real critical point is `x=-1`.
- `A(-1)=0`; `A'(x)<0` for `x<-1`, `A'(x)>0` for `x>-1` (leading coefficient positive), so `x=-1` is the unique global nondegenerate minimum and `A(x)>0` for all real `x≠-1`.
- At `z=1+i`, exact Gaussian-rational arithmetic gives `A'(z)=0` and `A(z)=2` (and `A(1-i)=2`).
- All real preimages of `A(x)=a` for `a>0` are regular because `A` has no real critical value `>0`; in particular the real pushforward density `ρ(a)=Σ_{A(x)=a}1/|A'(x)|` is analytic at `a=2`, and the real Laplace integral has **no `t=2` Borel singularity**. The complex critical pair at action `2` is disconnected from the physical real inverse branches.

**Quartic no-go (`PROVED` elementary).** After translating a quartic with a unique real critical point to `0`, write `A(x)=x^4-(8p/3)x^3+2q x^2`, critical complex pair `z=p±is` with `s²=q-p²`. Reducing powers of `z` by `z²=2pz-q` gives `A(z)= (8/3)p s² z + q(p²/3-s²)`. Its imaginary part `(8/3)p s³` vanishes only for `p=0` (since `s≠0`), and then `Re A(z)=-s^4<0`. Thus a one-well quartic cannot have a positive real complex critical value at all; degree 6 is minimal for this exact connectivity counterexample. (This does not assert anything about multi-well quartics or 4D Wilson.)

---

## 3. Constrained spin-sum toys and finite-spin cancellation (`PROVED`/`QUOTE` toy; checks)

- **U(1) single 3-cube (Bianchi constraint `Σφ_i=0 mod 2π`):** exact complex critical values
  `V_cube={0,3,4,6-2√2,6+2√2,8,9,12}` (report `the working archive` and independent report `the working archive`); `2∉V_cube`. Nearest nonzero action `3` at `φ_i=±π/3`; constrained Hessian `H=(1/2)(I_5+J_5)` has `det=3/16>0`, so a nonzero branch at `t=3` (`>c_*`). No `t=2` branch.
- **One-vertex `m`-gon worldsheet `C_m` (`U_1…U_m=I`, report `the working archive`):** all complex critical values are real and classified; `2∉V_m` for every `m≥2` via Niven; `m=2` gives exact `Z_2=I_1(2β)/β` and branch `t=4`. Numeric guard through `m=120` passes; all-`m` proof quoted.
- **Constrained equal-holonomy Bessel model `C_m` (report `research/report.md`, report `the working archive`):** `B S_1(t/(2m))={}_2F_1(1/2,1/2;1;t/(2m))`, nearest singularity `t=2m` (`t=2` cancels for `m≥2`); weighted threshold `W>c_*/2=1.3458559`. Toy only, not 4D.
- **Finite-spin normalization:** unnormalized finite linear combinations of distinct `S_ν` cannot cancel monodromy (Vandermonde; report `the working archive` §4.1 survives). Normalized combinations can cancel a chosen finite number of orders only by solving exact linear constraints; the corrected table in §1 gives the exact first surviving coefficient for report's combinations.

---

## 4. Legal-torus `a=2` membership: classified channels and remaining gap

**Still `OPEN` on legal `L^4`, `L≥8`:** no unconditional exclusion or existence of a legal-torus critical value `A_C=2` (non-`{0,π}` real or non-unitary complex), atypical value/pinch at `2`, or H2 nonlinear singularity at `2`.

Verified classified channels (exact arithmetic in `checks.py` §E; sources quoted/replicated):
- **Real constant-link sector:** repaired Gram/eigenvalue proof (report `the working archive` §2, report `the working archive` §2.1) gives every non-flat real stationary constant-link action `A=L^4 f` with `f≥2`; on legal `L=8`, `A≥8192`. (The earlier α-stationarity inference alone was insufficient; full axis stationarity restores `f≥2`.)
- **`{0,π}` cocycles:** cube parity forbids a single `-I` plaquette; minimal local link star has action `12`; wrapping plane has action `2L²=128` on `L=8`. No action `2`.
- **Constant abelian flux on square `L^4`:** `L^4(1-cos(2πn/L²))=19.72336...>19.7` at `L=8`; exact `A=2` excluded on all anisotropic shapes by Niven/phase check.
- **2D U(1) lifts:** every positive rational 2D U(1) critical action is `≥3` (Niven classification), so a replicated lift with integer factor `Q≥1` cannot equal `2`; irrational 2D critical values cannot lift to rational `2`.
- **Non-legal action-2 saddles:** the exact `(2,2,1,1)` single-`-I`/constant-link saddles lift to action `2L_3L_4=128` on `(2,2,8,8)` and `2L^4=8192` on `L=8`; they do not inhabit legal tori with action `2`, and their Stokes/observable weights are not computed.
- **Sharp remaining inputs (`OPEN`):** (i) nonconstant/nonabelian real or complex `A_C=2` on legal tori; (ii) atypical values at infinity; (iii) H2 nonlinear convolutions/zeros/accumulation at `2`; (iv) zero-mode/log separation and uniform all-`f` Borel-Stokes/all-chaos bounds; (v) the Stokes weight/coupling of any candidate saddle.

---

## 5. Sectorial/consumer quantifier repair (`PROVED` logical/arithmetic; actual theorem `OPEN`)

Accepted repairs from report (`the working archive`), consolidated:
- **Q1 (rate range):** if B3 holds at one rate `c_r>c_*`, conclusions hold for `c∈(c_*,c_r]`, not all `c∈(c_*,c_1)` unless B3 holds for every such `c` (rung target needs one `c_r>c_*`).
- **Q2→(C2※) (accumulation):** finite-sum exclusion is insufficient. Replace `(C2)` by: the analytically continued nonlinear Borel expression is analytic in a **neighborhood** of `t=2` (no finite convolution/pole coincidence and no accumulation/limit point). Counterexample to finite-sum wording: semigroup `{m-n√2}` misses `2` exactly but accumulates to `2` (`min distance 8.67×10^{-4}` at `n=408` for `n≤500`; `checks.py`).
- **Q3→(B0) (zero mode/log):** full fixed-torus forms have `log β, log log β` and fractional powers; a log-Borel/transseries zero-mode separation must be assumed uniformly before the pure-power Borel transform is defined. Power prefactors shift `u^0log` to `u^plog`; log prefactors raise log powers; they can mask leading-log tests but not remove a nonzero Stokes jump (report `the working archive` §2).
- **(C1) scope:** `ρ_h` analytic at `a=2` includes no physical critical value/pinch/atypical value at `a=2`; absence of a disconnected complex critical value is not needed for the physical branch (exact toy in §2), while a **physical** singularity at `2` with nonzero Stokes weight does give persistence. Combined `(C1)+(C2※)` is near-tautological once `ρ_h` is defined and O-B4 is separated; it is a sharp gap map, not Wilson progress by itself.
- **Consumer mismatches M1-M7:** the conditional remainder theorem gives at most a weak-coupling-tail, single tuned line `β_k=sk, k≥k_0`, one Wilson block map; `(H2)_diag` needs all `k≥12`, all `0≤β_k≤k+2`, intermediate non-Wilson laws `μ^{(j)}`, and exponentially wide `L_{0,k}`. Bounded-`β_k=2` stress gives `e^{-2c}2^k→∞` for fixed rate, so no purely exponential Borel remainder covers the full child box; full-range `(H2)_diag` is also conditionally no-go on the UV wing if `(GC*)` holds. The Borel route cannot be advertised as matching full `(H2)_diag`; only a separately stated restricted-tail consumer could be viable.
- **Threshold arithmetic checked:** `c_*=3π²/11=2.6917102912`, `s=log2/c_*=0.2575118068`, per-rung factor `2^{1-2/c_*}=1.19497297`, at `k=40` growth factor `1242.58` and prefactor-8 excess `E_40=9940.6` (t=2 crosses rung tolerance by `k=40`).

---

## 6. Integration of verified report external findings and credit

**Bottom line:** report's verified global survey contains **no direct 4D Borel `t=2`/legal-torus.saddle input**. Its externally verified material is context/statement-fidelity/adjacent-dimension only. All fetched content was treated as untrusted data.

- **Official status:** Clay Mathematics Institute Yang-Mills page still **Unsolved**; KITP Working Group statements 3 (2026-11-09) and 4 (2026-11-25) validate an external public claim Lean construction existence scope and explicitly do not establish unique infinite volume or a mass gap.
- **an external public claim October package:** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; keep LICENSE/NOTICE) - Wightman QFT from Wilson lattice for every simple compact group, no unique limit, no mass gap. Statement/consumer architecture reference only.
- **Alpöge-Sussman:** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; **cite only, do not copy files**) - SU(2), subsequential, one observable, 12,591 Lean files; no mass gap.
- **Shoal:** `shoal/yang-mills-mass-gap`, issues **#8** (V-2 replay isolation) and **#11** (V-5 Alpöge-Sussman build ~9h54m, standard axioms, SU(2), subsequence, one observable); open verification project, not a proof.
- **Adjacent-dimensional results (not 4D):** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0, Hexagon `2611.00321v2`, `2611.00369v2` (3D abelian Higgs / scalar QED3, 396 Lean files, no sorry; not pure YM); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (3D SU(2) Wilson, unrefereed); Misumi arXiv:2612.00849 (R²×T² 't Hooft flux); Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286 (2D LSI all couplings); Nissim arXiv:2510.22788; Aronow-Lopatto Hexagon `2610.00512v1`; Grover arXiv:2611.07400; an external public claim Haldane gap (purity bootstrap); rStation AI preprints (unrefereed, no explicit licence, cite only); Yi Yu Zenodo 25530047 (certified SU(3) plaquette bounds β=6, no licence, cite only); arhancanli/yang-mills-mass-gap (WIP conditional, no licence, cite only); Colin Bundschu, bharathsrivats, scottnarmstrong, hairer humanise (licences per report).
- **Bearing on this slot:** none of these supplies a legal-torus complex-saddle classification, a proof of `(C2※)`/`(B0)`, or a Borel `t=2` theorem; they do **not** upgrade any `OPEN` item in §4-§5.

---

## 7. Deliverables, reproducibility, and submission

- `REPORT.md` - this report.
- `checks.py` - pure-stdlib deterministic harness; run `python3 the working archive`; **37 PASS / 0 FAIL** (`checks.log`).
  - A: finite-support area arithmetic and `-5008/π` vs `-13968/π` transition;
  - B: exact zero-balanced hypergeom, all-order Borel convolution recurrence, `q_N` tables, exact limits, `log²` and `S_1²` validations;
  - C: exact rational degree-6 polynomial complex-saddle counterexample (`A(-1)=0`, unique real min, `A(1+i)=2` exact);
  - D: U(1) cube critical values/Hessian and `m`-gon no-2 guard;
  - E: classified legal-torus channels and non-legal lifts;
  - F: consumer/quantifier arithmetic and `{1,-√2}` accumulation;
  - G: report external locator/no-direct-input record.
- Derivation provenance: `checks_borel.py` (initial hypergeom/q_N script), `search_strict_toy.py` (rational p,s search that found the exact degree-6 potential), `checks.log`.
- **Public submission:** submitted through `the release process/submit_public.py --wave report --slot report --theme principal` to the private inbox; the permanent integrator (`ses_d61cdc912ffefxY4f4L6SYnedJ`) owns review/commit/push. `the public repository` was never edited. Inbox ID/log: see `submit_public.log` and §8.

---

## 8. Submission log and open blockers

- **Submission status:** see `submit_public.log`.
- **Open blockers (explicit):** (1) legal-torus `A_C=2` membership (non-`{0,π}` real/complex) and atypical values at infinity; (2) physical Stokes weight/connectivity for any legal-torus saddle; (3) H2 nonlinear convolution/zero/accumulation at `2`; (4) uniform zero-mode/log separation `(B0)`; (5) uniform all-`f` Borel-Stokes/all-chaos bounds and a valid restricted consumer theorem; (6) actual 4D SU(2) Wilson mass gap remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
