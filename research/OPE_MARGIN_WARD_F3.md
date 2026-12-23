# report - E3 Exploit-Computation: I1/I2 OPE, exact coincident subtraction, power margin `sigma=max(7-w,7-d)`, Ward/F3 and scalar reconstruction

**Slot:** report (Opening 33, E3 Exploit-Computation) · **Date:** 2026-12-23 · **Workdir:** `[redacted]/yang-mills/the working archive`

**Labels (strict):** `QUOTE` = source text with locator; `PROVED` = complete elementary argument/exact finite computation checked here; `PROVED-CONDITIONAL` = follows from explicitly named unproved/source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite sample arithmetic only; `COUNTEREXAMPLE` = explicit finite/abstract model or kinematic identity against a proposed implication (never a counterexample to the actual 4D Wilson theory unless stated); `OPEN`.

---

## 0. Bottom line (for the integrator)

1. **Exact worst-channel margin theorem (`PROVED` algebra).** For a residual of weighted order `w` and a downward-closed coincident subtraction retaining all channels with dimension `d_C >= d` (i.e. removing all `d_C < d`; Smith's `d_C<=5` removal means threshold `d=6`), the worst channel is the smallest retained actual dimension `d_eff` and
   ```
   sigma*(w,d) = max_{d_C in retained} (7 - min(d_C,w)) = max(7 - w, 7 - d_eff).
   ```
   Smith's spectrum is `{0,4,5,6,...}` (`s05:lem:low`: `V0=R`, `V1=V2=V3=0`, `V4,V5,...`), so `d_eff=4` for `d in {1,2,3,4}`, and `d_eff=d` for `d>=4`. For Smith's `d=6` (`d_C<=5` subtracted): `sigma*=max(7-w,1)` = `1` for `w=7` and `w=6` (the latter critical with a log), `2` for `w=5` (critical, no margin), `3` for `w=4`. **Convention warning:** the opening's formula `max(7-w,7-d)` uses `d` = first retained dimension. If `d_s` denotes Smith's maximum subtracted dimension (`d_s=5`), the same quantity is `max(7-w, 6-d_s)` - an off-by-one if the two conventions are conflated. Verified exactly for 110 `(w,d)` pairs and 2240 channel-sum cases (§1, §7).
2. **Critical logs and best possible margin (`PROVED`).** A `log(1/a)` factor `N` occurs in the leading channel iff `d_eff=w` (critical channel retained and leading). If `d_eff<w`, the leading channel is pure power and the retained critical channel `d_C=w` is subdominant by `a^{w-d_eff} N`; if `d_eff>w`, the critical channel is already subtracted. Minimum over `d` of `sigma*` is `7-w` (saturates): for `w=7`, `sigma` runs `1` at `d=6` (`d_C<=5` subtracted), `0` with a log at `d=7` (subtract `d_C<=6`), and `0` log-free for `d>=8`. Thus Smith's `d=6` leaves one full power `a` of headroom (`sigma 1 -> 0`) if a dimension-6 subtraction is added; even a partial suppression `a^theta` on `d_C=6` with `theta>0` improves `sigma` to `1-theta`. For `w=6`, `sigma>=1` always (even at `d>=7`), so the parity jump `6 -> 7` buys only the critical `d_C=6` log, not a power of `a` (independent confirmation of earlier working reports/report).
3. **Weight-loss correction and audit (`PROVED` algebra; `COUNTEREXAMPLE` to a blanket `kappa<1` threshold).** With a polynomial weight floor `w_min ~ s_j^kappa` (coefficient loss `s_j^{-kappa}`, `kappa>=0`), exact channel sums give
   ```
   sigma_single(d_C,w,kappa) = max(7-w, 7+kappa-d_C),
   sigma*(w,d,kappa) = max(7-w, 7+kappa-d_eff),
   sigma* < 2  <=>  w > 5  and  d_eff > 5 + kappa.
   ```
   report/235's claims "`kappa<1` survives, `kappa=1` critical" are valid **only for fixed Smith subtraction `d=6` (`d_C<=5` removed)**. Both reports also state the adaptive rule "subtract every `d_C<=5+kappa`"; applying that rule at `kappa=1` gives `d=7`, and the exact sum then yields `sigma*=1<2` for `w=7` (e.g. `Raw*a = 1, 17/16, 273/256, 4369/4096, ...` for `N=1..5`, `L=16`) and `sigma*=1<2` with critical log for `w=6`. More generally for every finite `kappa>=0`, `w in {6,7}`, the choice `d_eff=floor(5+kappa)+1` gives `sigma* <= 1 + frac(kappa) < 2` (for integer `kappa`, `sigma*=1`). Hence there is **no intrinsic `kappa<1` barrier** in power counting; the cost is raising the finite coincident subtraction threshold by `Delta d ~ kappa` (extra contact channels). The `kappa<1` criterion remains correct if the subtraction order is held at Smith's `d=6`. Log losses are harmless at power level; super-polynomial losses `exp(c s_j^{-gamma})` (`gamma>0`) or super-log `exp(c (log(1/s_j))^q)` (`q>1`) cannot be absorbed by any finite `d` (`exp` beats every polynomial; `q=1` is polynomial `s_j^{-c}`).
4. **Independent exact B4 character certificates (`PROVED` finite).** Over all 384 signed permutation matrices: `dim V5=120 = dim(L20 x Lambda2_6)` (`L=DF-letter space=(R4(x)Lambda2)/Lambda3`, dim 20), `dim DF=84 = dim(R4 x Sym2(Lambda2))`, complement dim 36, and `Hom_{B4}(R4,DF)=Hom_{B4}(R4,V5)=3`, `Hom_{B4}(R4,V5/DF)=0`; `Hom_{B4}(Sym^m R4 (x) R4,V5) = (3,0,26,0,89)` for `m=0..4` (only `m` even, central-inversion parity `w=5` odd). This independently confirms Smith `sec07.tex:2153-2160` (`V5=120`, `DF=84`, both `Hom` dimensions `3`), the parity lemma (`w == m+1 mod 2`, min odd `>5` is `7` at `m=0`, min even `>5` is `6` at `m=1`), and the absence of hidden `d_C=1,2,3` channels.
5. **Signed normal-product/exact-subtraction certificate (`PROVED` finite algebra, abstract toy).** An exact `Fraction` instance of Proposition `s05:prop:signed` at `N=1..6` with low channels `d=0,4,5`: the exact identity `W_a - sum c_i M_i = sum e_s Z_su L_ren_u + sum e_s N_s` holds identically; the lower-mixing coefficients diverge as `a^{-0},a^{-4},a^{-5}` (`a^d c_i = 3, 2^-... , 2`); omitting the `d=5` counterterm leaves a missing coefficient `a^5 * miss = 2 > 0` for `N=1..4` (divergence). Combined with the channel table, unremoved `d_C=0,4,5` give raw `a^{-7},a^{-3},a^{-2}` (`sigma=7,3,2`): exact subtraction of all `d_C<=5` channels is load-bearing, not a formality.
6. **Ward/F3 and scalar reconstruction chain (logic audit; all actual premises `OPEN`).** The dependency DAG is acyclic with open roots:
   - `WARD_F3` (Smith Thm `thm:ward`/F3): `{H-I1-ext, H-OPE-ext, SUBTRACT_LE5}`;
   - `E1_SCALAR` (`s10:os-axioms(E1)` on scalar `D0`, noncoincident tests): those three plus `E_HYP1016`;
   - `WIGHTMAN_SCALAR` (`s10:reconstruction-thm` on `H0`): those plus `OSSP`/existence chain;
   - `E4_COORD`: `{E_HYP1016}` only (coordinate clustering, rate `m`);
   - `E1_FRAME`: `E1_SCALAR + {SD two-frame, Ward on frame lists, AN}`; sharp-time fields add an equal-time extension across spatial coincidences.
   External an external public claim/Cohen/humanise/Armstrong items have **no edge** to any Smith premise; `(I2)` alone does not give `E1`/Wightman without `E`; `WARD_F3` does not depend on `E`. The conditional chain `H-I1-ext + H-OPE-ext (including exact d_C<=5 subtraction) => sigma=1<2 => (IB_eta) for every eta in (0,1) => (FT1) => Ward/F3, and with E => scalar E1 => with E0',E2,E3,OSSP => scalar Wightman on H0` is non-circular; **both hypotheses and E remain OPEN, and the actual 4D SU(2) Wilson theory/Clay mass gap remains OPEN**.
7. **External statement-fidelity check (no new mathematical input).** an external public claim October package `yang-mills-group/YM` pin `319ecd5` (Apache-2.0; 9,477 Lean files): Wightman QFT from Wilson lattice, **no unique infinite-volume limit, no mass gap**, project-local definitions, no bridge to Smith `(I1)/(I2)/E`; Cohen "One phase or many?" (Nov 27, 2026): Lean-checked equivalences one phase ↔ lattice-limit clusters ↔ unique heat-invariant vector ↔ character space `<=1` point **inside the an external public claim hierarchy**, does not settle uniqueness or Smith `(I2)`; `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0): proves `JointExistence` from a scalar generalized free field (free-field control, public statement not YM-specific; no gap); `scottnarmstrong/yang-mills-informalization` (Apache-2.0, with Hairer): 8 parts/32 units, 989 statements, 3rd draft 278 pp + Gunaratnam 306 pp, explicitly lists estimates still to supply and claims no uniqueness/clustering/gap; Shoal issues #8/#11 closed with no gap; Alpöge-Sussman 12,591 Lean files, SU(2), subsequential, one observable, **unlicensed - cite only, do not copy**; Yi Yu Zenodo 25530047 (no licence, cite only): fixed-spacing certified SU(3) plaquette bounds at `beta=6`, no continuum/gap; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0): 3D abelian Higgs/scalar QED3, not pure 4D YM; rStation 20 AI preprints (unrefereed, claimed strong-coupling only); `arhancanli/yang-mills-mass-gap` (no licence, cite only): WIP conditional reduction, threshold `0.058`, "mass gap NOT proved". None discharges `(I1)`, `(I2)`, `E`, `F3`, or scalar reconstruction.

---

## 1. Exact channel power algebra and audited conventions

Set `s_j = a L^j`, `j=0,...,N-1`, `a=L^{-N}`, beta_N = 1 in arithmetic. The Ward source contribution of a channel of dimension `d_C` at a residual of weighted order `w` is
```
T_j(d_C,w) = beta_N a^{w-5} s_j^{d_C-w} (1 + log(1/s_j))^P,
Raw(d_C,w) = T_total / a^2 = beta_N a^{w-7} sum_{j=0}^{N-1} s_j^{d_C-w} (logs),
```
since the Ward prefactor is `beta_N a^2/(2D)`. Ignoring logs for the exact geometric identity (`P=0`; logs only multiply by a bounded power of `N`):

**Lemma 1.1 (`PROVED` exact geometric sums).** For `d_C<w`, `p=w-d_C>0`: `Raw = a^{d_C-7}(1-a^p)L^p/(L^p-1)`; for `d_C=w`: `Raw = a^{w-7} N` (critical log); for `d_C>w`, `r=d_C-w>0`: `Raw = a^{w-7}(1-a^r)/(L^r-1)`. Hence `sigma(d_C,w) = 7 - min(d_C,w)`. (Verified as exact Fractions for `L in {2,3,5,7}`, `N=1..7`, `w=0..9`, `d_C in {0,4,5,6,7,8,9,10}`: 2240 cases, all exact.)

**Theorem 1.2 (`PROVED`).** Let the retained channel set be `{d_C in AVAIL : d_C >= d}`, `AVAIL={0} union {n>=4}`, and `d_eff = min{AVAIL : >= d}`. Then
```
sigma*(w,d) := max_{d_C >= d, d_C in AVAIL} sigma(d_C,w) = max(7-w, 7-d_eff).
```
Brute force `w=0..10`, `d=0..9` (110 pairs) confirms equality. The absent dimensions `d=1,2,3` give `d_eff=4`. With Smith's `d_s=5` (`d=6`), `sigma*=max(7-w,1)`.

**Critical-log classification (`PROVED`).** (i) If `d_eff=w`, the leading channel is `d_C=w` and carries `N` (i.e. `log(1/a)/log L`), plus any `log^P` factors. (ii) If `d_eff<w`, the leading channel `d_eff` is pure power; the retained critical channel `d_C=w` is subdominant by `a^{w-d_eff} N`. (iii) If `d_eff>w`, `d_C=w` is subtracted; leading channel `d_eff` is geometric with no `N`.

**Worst-margin table (`sigma*`, `log` at leading channel):**

| `w` | `d=0` | `d=1` | `d=4` | `d=5` | `d=6` | `d=7` | `d=8` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 7 | 3 | 3 log | 3 | 3 | 3 | 3 |
| 5 | 7 | 3 | 3 | 2 log | 2 | 2 | 2 |
| 6 | 7 | 3 | 3 | 2 | 1 log | 1 | 1 |
| 7 | 7 | 3 | 3 | 2 | 1 | 0 log | 0 |
| 8 | 7 | 3 | 3 | 2 | 1 | 0 | 0 |

**Consequences (`PROVED`).**
- Minimal downward-closed subtraction set for `sigma*<2` with `w>=6` is `{0,4,5}` (`d=6`); if the constant `d_C=0` channel is killed by connectedness, `{4,5}`.
- Unremoved channels: `d_C=5` gives `sigma=2` (no margin) for `w>=5`, `sigma=3` for `w=4` (so "for every `w`" is only true in the residual regime `w>=5`); `d_C=4` gives `sigma=3` for `w>=4`; `d_C=0` gives `sigma=7`.
- Partial coefficient suppression `a^theta` on an unremoved channel shifts `sigma -> sigma-theta`: `d_C=4` needs `theta>1`, `d_C=5` needs `theta>0`; for `d_C=6,w=7` any `theta>0` improves `sigma=1-theta<1`.
- Saturation: `min_d sigma*(w,d) = 7-w`; for `w=7`, `sigma=0` at `d>=7` (with a critical log at `d=7`, log-free at `d>=8`). For `w=8`, `sigma=-1` at `d>=8` but raw is already `O(1)` at `d=7` (`sigma=0`); negative `sigma` means the raw pairing decays.

**Inherited-number audit.**
- Matches report §2.2 exact closed forms and report §0.5; independently reproduces headline values at `L=2,N=4` (`w=7,d_C=6` Raw `=a^{-1}L(1-a)/(L-1)`, `w=7,d_C=5` `=a^{-2}(1-a^2)/(1-L^{-2})`, `w=6,d_C=6` `=a^{-1}N`, `w=6,d_C=5` `=a^{-2}L(1-a)/(L-1)`).
- `d_C=0` is omitted from earlier working reports illustrative tables (already flagged by report/235); raw `sigma=7`.
- report `checks.py:177-180` and report `checks.py:146-148` used the `w=7` singularity `a sum s_j^{-2}` for `w=6,d_C=5`; consistent is `a sum s_j^{-1}`. Exact `L=3,N=2`: consistent `=4/3`, buggy `=10`; both `>=1`, so no inequality false, but PASS lines did not test the claimed exponent (report §1.4 confirmed).
- Stale prose confirmed present in `research/OPE.md`: "A weight-6 residual would give total `O(beta_N)` (`sigma=2`)" and "`6->7` buys exactly the one power of `a`" (ERR-1 of report). Stale event-wise repair and missing `H4-lf` confirmed in `research/I1_I2_FIX.md`/`research/I1I2_OPE.md` (ERR-2/3 of report).

---

## 2. Exact coincident subtraction and signed normal product

Smith's two stages (`sec07.tex:2241-2261, 2430-2468`, `sec05.tex:316-339`):
1. `H_nu = H_nu^{<=5} + R_nu` with `H_nu^{<=5}` the classical jet of weighted degree `<=5` (`s05:lem:jet`); `R_nu` starts at order `a^7` at order zero in `chi`, and `A^chi_0 - (beta_N/(2aD)) sum chi(ax) H_nu^{<=5} = (beta_N a^2/(2D)) a^4 sum chi(ax) a^{-7} R_nu`.
2. The residual-field OPE against a dim-4 frame field has coefficient singularity `r^{d_C-11}`; channels `d_C<=5` (`d_C=0,4,5`) must be exactly identified with low parts `K_j` and removed; remaining channels `d_C>=6` are bounded with singularities (`sigma=1<2` after summation, conditional).

**Signed normal-product certificate (`PROVED` finite algebra, abstract).** With `M_i` dims `d=(0,4,5)`, `L^ren` dim 2, residual `N_s` dim 2, `Zlow=[[1,1,1],[2,1,1]]`, `Z(a)=Z0+a Z1`, `e=(1,1)`, `c0=(0,1,0)` at `a=2^{-N}`, `N=1..6`, exact `Fraction` arithmetic verifies `W_a - sum_i c_i M_i = sum_{s,u} e_s Z_su(a) L_u^ren + sum_s e_s N_s` identically. Moreover `a^0 c_0=3`, `a^4 c_4 = a^4 + 2`, `a^5 c_5=2` (so `c_0=3`, `c_4~2a^{-4}`, `c_5=2a^{-5}` diverge, exact lists in `checks.log`); omitting the `d=5` subtraction leaves `a^5 * missing = 2` for all `N=1..4` (diverges as `a^{-5}`). This is a finite algebraic toy for lower-mixing/contact subtraction, **not** a proof of the Wilson OPE; the actual `R_nu`-frame OPE and exact subtraction remain `OPEN`.

---

## 3. Weight-loss thresholds: polynomial, logarithmic, exponential

Let a weighted or density extraction lose a factor `s_j^{-kappa}` on the `R_nu`-frame coefficient (floor `w_min ~ s_j^{kappa}`, `kappa>=0`). Exact geometric sums with `L=16`, `kappa=m/4` (`m=0..12`, so `16^kappa=2^m` rational), `N=1..5`, `w=4..8`, `d_C in {0,4..9}` (2275 exact Fraction cases) verify:
```
alpha = d_C - w - kappa
alpha<0: Raw_kappa = a^{d_C-7-kappa}(1-a^{-alpha}) 16^{-alpha}/(16^{-alpha}-1), sigma=7+kappa-d_C
alpha=0: Raw_kappa = a^{w-7} N, sigma=7-w (critical log)
alpha>0: Raw_kappa = a^{w-7}(1-a^{alpha})/(16^{alpha}-1), sigma=7-w
=> sigma_single = max(7-w, 7+kappa-d_C), sigma*(w,d,kappa)=max(7-w, 7+kappa-d_eff).
```
**Survival criterion (`PROVED` algebra):** `sigma*<2 <=> w>5 and d_eff>5+kappa`. Equivalently `sigma*` is the `kappa=0` formula with effective threshold `d_eff-kappa` (or `sigma_0 + kappa` when the same channel dominates).

**Audit/correction of report `kappa<1` claim (`PROVED` algebra + `COUNTEREXAMPLE` to blanket reading).**
- Fixed Smith subtraction `d=6` (`d_C<=5` removed), worst channel `d_C=6`: `sigma*=max(7-7,7+kappa-6)=2` for `kappa=1` (critical, no margin), `1+kappa<2` iff `kappa<1`. Thus the report/231/235 `kappa<1` statement is correct **for fixed `d=6`**.
- Adaptive rule "subtract all `d_C<=5+kappa`" (written in report §0.4 and report §0.2/§2.3) requires `d_eff>5+kappa`. At `kappa=1`, choose `d=7` (subtract `d_C<=6`): `sigma*(7,7,1)=max(0,1)=1<2`, confirmed by exact `Raw*a` values `['1','17/16','273/256','4369/4096','69905/65536']` for `N=1..5` (`L=16`); similarly `(w=6,d=7,kappa=1)` has `sigma*=1<2` with critical `d_C=7` log. report line 44 says both "`kappa=1` is critical" and "subtract `d_C<=6` for `1<=kappa<2`": the two statements contradict each other; the correct reading is fixed-`d=6` critical, adaptive-`d=7` surviving.
- General certificate (`checks.log` §3): for every grid `kappa=0,1/4,...,3`, `w=6,7`, `d*=floor(5+kappa)+1` gives `sigma*=1+frac(kappa)<2` (for integer `kappa`, `sigma*=1`). Hence no finite `kappa` is an absolute barrier if the subtraction order may be raised; the cost is `d` extra coincident subtraction/contact channels and the corresponding low-telescope re-identification. `w=5` remains impossible (`7-w=2`).
- Super-polynomial losses: for `exp(c a^{-gamma})` (`gamma>0`), using `exp(x)>x^m/m!` with `m=floor(K/gamma)+1` gives `exp(c a^{-gamma})/a^{-K} > c^m a^{-(m gamma-K)}/m! -> infinity`, so no finite `d` rescues it. For `exp(c (log(1/a))^q)`, `q>1` beats every `(log)^Q`; `q=1` is polynomial `a^{-c}` and absorbable; `q<1` is sub-polynomial/harmless. Log losses `(log(1/s_j))^{-K}` are harmless (sample ratios `11.07, 35.34, 75.36, 130.86` at `N=4,8,12,16` for `K=2`, growing only polynomially).
- The cell-count density-floor model of report (`exp(-c u_k^alpha)`, `u_k ~ c_G(N-k) log L`) maps `alpha<1` to sub-polynomial/log loss (pass), `alpha=1` to polynomial loss `kappa=(3/2)c c_G M_eff` (passes iff `kappa<1` for fixed `d=6`, or after sufficient finite subtraction order per the formula above), `alpha>1` to super-polynomial loss (fails for any fixed finite `d`).

---

## 4. Exact B4 character computation (Smith numbers and parity independently certified)

`checks.py` enumerates all 384 signed permutation matrices `B4` (sampled closure checked). It constructs `R4`, `Lambda2 R4` (dim 6), `Lambda3 R4` (dim 4), `L = (R4 x Lambda2)/Lambda3` = DF-letter space (dim 20), `V5 = L x Lambda2` (dim 120), `DF = R4 x Sym2(Lambda2)` (dim 84), complement `V5/DF` (dim 36), and symmetric powers `Sym^m(R4)` via Newton identities from `tr(G^k)`.

| B4-module | dim | char at `-I` | `Hom_{B4}(R4, .)` |
|---|---:|---:|---:|
| `R4` | 4 | -4 | 1 |
| `Lambda2 R4` | 6 | +6 | 0 |
| `Lambda3 R4` (3-forms / Bianchi) | 4 | -4 | 0 |
| `L = DF-letter (D F modulo Bianchi)` | 20 | -20 | 1 |
| `DF = R4 x Sym2(Lambda2)` (derivative of `F^2` densities) | 84 | -84 | **3** |
| `V5 = L x Lambda2` (all weight-5 monomials) | 120 | -120 | **3** |
| `V5/DF` complement | 36 | -36 | **0** |

All inner products `(1/384) sum_g chi_M(g) chi_N(g)` are exact integers. `Hom(R4,DF)=3`, `Hom(R4,V5)=3`, `Hom(R4,V5/DF)=0` reproduce Smith `sec07.tex:2153-2160` (`dim V5=120`, `dim DF=84`, `dim Hom_{B4}(R4,V5)=dim Hom_{B4}(R4,DF)=3`, quotient zero). For `Sym^m(R4) x R4 -> V5`, exact multiplicities are `m=0:3, m=1:0, m=2:26, m=3:0, m=4:89`; the odd `m=1,3` vanish by central inversion `-I` (`(-1)^{m+1}` on source vs `(-1)^5=-1` on V5), confirming `s07:lem:parity-ward`. Enumerating `w=2r+k` with `r,k>=0` gives min odd `w>5` = 7 (order `m=0`) and min even `w>5` = 6 (order `m=1`), with counts `w=0..9: 1,1,2,2,3,3,4,4,5,5`.

---

## 5. Ward/F3 hypotheses and conditional scalar reconstruction chain

Exact Smith anchors checked in `checks.py` §0 and §5: `s07:lem:parity-ward`, `s07:rem:IB`, `s07:prop:FT`, `thm:ward` (`sec07.tex:2690`), `s08:F3` (`sec08.tex:958`), `s08:annulus` (`sec08.tex:422`), `s08:spin-form` (`sec08.tex:478`), `s10:os-axioms` (`sec10.tex:104`), `s10:reconstruction-thm` (`sec10.tex:447`); plus `s06:rem:UVL` (`sec06.tex:2852`, phrase at `2869-2874`), `s06:thm:averaged-UVL`, `s06:lem:births-all`, `s06:eq:joint-size`, `s06:thm:ope`, `s05:lem:low`, `s05:prop:signed`, `s05:lem:jet`.

**Named hypotheses / missing inputs:**
- **(H-I1-ext)** (`OPEN`): pointwise joining-scale history-weighted local-norm `(I1)` for an extended dictionary containing `report=a^{-7} R_nu`, its lower-mixing partners and frame fields. Smith's dictionary of `s06:thm:ope` is closed under lower mixing with admissible components and **does not contain `R_nu`**; `s06:thm:ope` itself takes `(I1)` (`sec07.tex:2466-2468`).
- **(H-OPE-ext)** (`OPEN`): analogue of `s06:thm:ope` for an earlier working report against dim-4 frame fields: remainder `C_{n,Psi} g(r)^n r^{-11}` for every `n>=1`; coefficient bound `|C^C_{report,B}(r)| <= C r^{d_C-11}(1+|log mu r|)^P` uniformly in `a` and volume (fixed finite dictionary/truncation; constants may depend on `D`); and **exact identification/coincident subtraction of all `d_C<=5` channels** with low parts `K_j` (no unsubtracted `d_C<=5` contact term). `(H-OPE-ext)` contains both the singularity/remainder OPE estimate and the subtraction statement `(SUBTRACT_LE5)`.
- **(H4-lf)** (`OPEN`/omitted in earlier working reports): large-field envelope/budget `|A^i_{k,X}-A^i_{k,X}(0)|<=M'^i_{k,X}` on `Omega_k(X)^c`, `sum_X e^{kappa d_k(X)} M'^i_{k,X} <= a'^i_k`, required by Smith `s06:lem:births-all(c)` for `(I1')_good` (`sec06.tex:2153-2155`); report/234 flagged it; still absent in `research/I1_I2_FIX.md` and `research/I1I2_OPE.md`.
- **E / Hypothesis 10.16** (`OPEN`, independent): mass-gap/terminal clustering seed; `E` is not proved by Smith, an external public claim, or Opening 33.
- **Extra frame E1 inputs** (`OPEN`): `(SD)` on two-frame lists, Ward identity on lists with one frame insertion plus scalar spectators, `(AN)` (`sec08.tex` Thm 9.21(iii)); **sharp-time fields** need an extra equal-time restriction across spatial coincidences and domain/time estimate (`sec10.tex:581-583` still open).

**DAG root sets (`checks.log` §5):**
```
WARD_F3          roots {H_I1_EXT,H_OPE_EXT,SUBTRACT_LE5}
E1_SCALAR        roots {H_I1_EXT,H_OPE_EXT,SUBTRACT_LE5,E_HYP1016}
WIGHTMAN_SCALAR  roots {H_I1_EXT,H_OPE_EXT,SUBTRACT_LE5,E_HYP1016} (+OSSP/existence chain)
E4_COORD         roots {E_HYP1016} (+existence chain)
E1_FRAME         E1_SCALAR + {EXTRA_SD2_WARDANE}
SHARP_TIME       WIGHTMAN_SCALAR + {EXTRA_SHARP_TIME}
```
Edges are acyclic; removing `SUBTRACT_LE5` disconnects the channel-sum branch; `WARD_F3` has no `E` edge; `WIGHTMAN_SCALAR` has both `E` and `H_OPE_EXT` edges; external an external public claim/Cohen/humanise/Armstrong nodes are not ancestors of any Smith node. Conditional chain: `H-I1-ext + H-OPE-ext => Raw O(a^{-1}(log)^Q), sigma=1<2 => (IB_eta)` for every `eta in (0,1)` (per-step ratio `a s_j^{-eta}/q_j <= a^{1-eta}(log 1/a)^P/q_j`, report/233 verified) `=> (FT1) [s07:prop:FT] => Ward/stress F3 [thm:ward, scalar-sector probes only]`; with `E` `=> F3 canonical contact + s08:spin-form => E1_SCALAR [s10:os-axioms(E1)]`; with `E0',E2,E3,OSSP => WIGHTMAN_SCALAR [s10:reconstruction-thm] on H0, D0`. None of these premises is proved for actual 4D Wilson here; all conditional statements are labelled `PROVED-CONDITIONAL`, and the mass gap remains `OPEN`.

---

## 6. External statement fidelity (from report verified survey; no new proof input)

| Source (licence/commit) | What it establishes/claims | Bearing on Opening 33 |
|---|---|---|
| an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, 9,477 Lean files/9,508 blobs) | Machine-checked Wightman QFT from Wilson lattice for simple compact G; KITP 3rd/4th statements; **no unique infinite-volume limit, no mass gap** | Different construction/definitions; proves neither Smith `(I1)` nor `(I2)` nor `E`; formal project-local OPE/Ward only; `RED FLAG` if cited as discharge |
| Cohen, "One phase or many?" (Nov 27, 2026; othermindset.com) | Lean-checked equivalences inside an external public claim hierarchy: one phase ↔ lattice-limit clusters ↔ unique heat-invariant vector ↔ character space `<=1` point (~130 lemmas) | Uniqueness/phase faithfulness only; does not settle uniqueness, does not touch Smith `R_nu` OPE or power margin |
| `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) | Proves `YangMills.JointExistence` from scalar generalized free field; axioms `[propext, Classical.choice, Quot.sound]`; free-field control; no gap | Shows public statement alone not YM-specific; no bridge to Smith `(I1)/(I2)/E` |
| `scottnarmstrong/yang-mills-informalization` (Apache-2.0, with Hairer; pin `3456e5e`) | 8 parts/32 units, 989 statements, 278 pp + Gunaratnam 306 pp; `PROOF-STATUS.md` lists estimates still to supply; explicitly not claiming uniqueness/clustering/gap | Informalization/statement map only; no proof of Opening-33 inputs |
| Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed | Isolated replay/verification; Alpöge-Sussman full build 12,589 modules ~9h54m, standard axioms; **no mass gap**; frozen statement satisfied by free field | Verification protocol/statement fidelity only |
| Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (license None; **cite only, no copying**) | 12,591 Lean files, SU(2) only, subsequential, one observable, OS axioms/asymptotic freedom; no gap | Not usable as Opening-33 input; cite only |
| Yi Yu Zenodo 25530047 (no licence; cite only) | Certified SU(3) plaquette bounds at beta=6: `[0.262983,0.721948]` all translation-invariant Gibbs; narrower conditional; exact rational certificates, two checkers; fixed spacing, no continuum/gap | Certificate-format comparison only; no `(I1)/(I2)/E` input |
| Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 396 Lean files/~194k lines, no sorry) + Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0) | 3D abelian Higgs/scalar QED3 small-coupling subsequential continuum + Hardy gap + non-free four-point; Lean no hypotheses; not pure 4D YM | Adjacent-dimensional methodology/Lean-template only; not 4D Wilson |
| rStation 20 AI preprints (unrefereed; no explicit licence; cite URLs only) | #2/#4/#10/#11/#19/#20 claimed strong-coupling LSI/purity/Dobrushin/one-site gaps; no 4D weak-coupling proof | Calibration only; `CLAIMED` |
| `arhancanli/yang-mills-mass-gap` (no licence; cite only) | WIP conditional reduction vs an external public claim Nov 15, threshold `0.058`, Lean step-a `1/46`, small box 2x4^3 up to `b<=0.91`; "mass gap NOT proved" | Candidate cross-check only; not input |
| `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) | Lean Wilson area law/exponential clustering at strong coupling `4n|beta_W|<1`, zero sorry, 664 theorems; not gap | Statement-fidelity/Lean template only |

---

## 7. Reproducible checks and files

Run from repo root:
```
python3 -u the working archive > the working archive 2>&1
```
`checks.py` uses only Python 3 stdlib (`fractions`, `itertools`, `math`, `os`, `sys`); no third-party code, no network, read-only outside the slot. It checks:
0. 32 Smith TeX phrases/locators with line numbers; stale ERR-1/ERR-2/ERR-3 prose and presence of the report `kappa` tension phrases;
1. B4 exact character table, dimensions, `Hom` values, central-inversion parity, `Sym^m` multiplicities, weight enumeration;
2. 2240 exact channel-sum closed forms (4 `L` x 7 `N` x 10 `w` x 8 `d_C`), 110 worst-channel pairs `sigma*=max(7-w,7-d_eff)`, critical-ratio identities, saturation, headline numbers;
3. 2275 exact `kappa`-shifted channel closed forms (`L=16`, `kappa=0..3` by 1/4, `N=1..5`, `w=4..8`, `d_C in {0,4..9}`), shifted worst-channel theorem, survival criterion, `kappa=1,d=7` counterexample, adaptive `d*=floor(5+kappa)+1` certificate, log-loss samples, elementary exponential/super-log domination;
4. exact signed normal-product identity at `N=1..6`, lower-mixing growth, omitted `d=5` divergence;
5. acyclic Ward/F3 reconstruction DAG, root sets, external non-edges;
6. inherited-number audit (convention off-by-one, `d_C=5` "every w" exception, `kappa<1` fixed-d vs adaptive, earlier working reports exponent bug, `d_C=0` omission, headline exact identities).
`checks.log` records **PASS=165 FAIL=0** (297 lines; script runtime ~1.8 s; full reproducible output).

**No actual 4D SU(2) Wilson theorem is proved or refuted in this slot.** All actual-Wilson steps `(I1)`, `(I2)`, `E`, `F3` (as actual theorem, not conditional), scalar E1, Wightman reconstruction, and the mass gap remain `OPEN`.

---

## 8. Open / blockers and handoff

- **OPEN (hard analytic):** Smith `(I1)` pointwise history-weighted joining norm on bad block fields (requires density/operator-representative/scalar-cavity input; averaged UVL + tower insufficient); `(H-OPE-ext)` residual `R_nu`-frame OPE with exact coincident subtraction of all `d_C<=5` channels and dictionary closure containing `R_nu`; `(H4-lf)` envelope/budget for `(I1')_good`; `E` (Hypothesis 10.16); extra frame E1 inputs `(SD two-frame)`, Ward on frame lists, `(AN)`; sharp-time fields/spatial-coincidence contacts.
- **Errata / action for integrator:** stale statements in `research/OPE.md` (ERR-1) and `research/I1_I2_FIX.md`/`research/I1I2_OPE.md` (ERR-2/3) remain in public research copies; report/235 `kappa<1` claims need the fixed-`d=6` qualifier (and report "leaving d_C=5 gives sigma=2 for every w" needs `w>=5` qualifier). Do not edit `the public repository` directly; route through the permanent integrator.
- **No blockers for this slot's computation:** `checks.py`/`checks.log` are pure stdlib and reproducible; submission to private inbox via `the release process/submit_public.py --wave report --slot report` is made by this slot (see final reply / inbox), integrator owns review and public commit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
