# Independent Replication and Referee Verdicts for Finite-Volume and Model-Class Yang-Mills Results

## Summary card

| Item | Claim label (as stated) | Referee verdict | Scope / erratum |
|---|---|---|---|
| Nontriviality repair of the cutoff-scaling gap theorem + trivial-limit transfer counterexample | `PROVED` abstract; `PROVED-CONDITIONAL` for actual Wilson; `COUNTEREXAMPLE`/`PROVED` in rational 2-state model | **PASS WITH ERRATUM** | Abstract operator/OS theorem and 0+1D rational transfer models only; proof-text erratum in Lemma A(4) only; actual 4D Wilson `(E-OS)_sub+(UG-W)_sub(c)+(NT-W)` `OPEN` |
| All-coupling single-link Wilson-closure no-go from the six-link central-flip annihilator | `PROVED` / `COUNTEREXAMPLE` | **PASS WITH ERRATUM** | Actual finite-volume 4D SU(2) Wilson, `L>=4`, every real `beta!=0`, local single-link marginal; prose misstatements of `phi` Taylor coefficients only; no continuum/mass-gap claim |
| Sharpened global Hessian spectrum and curvature bracket at the fully frustrated critical point | `PROVED` finite-volume spectral/curvature | **PASS WITH ERRATUM** | Actual finite-volume 4D SU(2) Wilson canonical metric; actual check count `70/0` not `72/0`; exact `beta_CD` in `[1/12,1/8]` `OPEN`; no global `-16 beta` floor claim; no Clay claim |
| Certified canonical-coupling star-kernel cumulants and `C_4` sign change | `PROVED` + certified intervals | **PASS** | Actual 4D SU(2) Wilson local six-plaquette star kernel, finite-volume only; `C_4` root bracket black-box only; convention erratum verified |
| Exact one-parameter classification of the two-state transfer counterexample | `PROVED` model class | **PASS** | Finite 2-state reversible transfer model only; covers both endpoint sequences of the repair |
| All-coupling six-plaquette star-cumulant no-go (independent route) | `PROVED` all-coupling local no-go | **PASS** | Finite-torus actual Wilson local star/marginal; overlaps the central-flip no-go consistently |
| Refreshed external proof-claim triage and constant audit | `PROVED` triage/constants | **PASS** | External claims `CLAIMED` only; no external 4D actual-Wilson input imported |

- **Scope:** every audited result is a finite-volume actual-Wilson local/finite-torus theorem, an abstract operator statement, or a model-class computation, exactly within its stated scope. No reviewed result proves actual 4D SU(2) Wilson existence, thermodynamic/continuum limit, uniqueness, mass gap, or the Clay statement; all remain `OPEN`.
- **Method:** black-box rerun of each published exact check script from its file, plus independent from-scratch pure-stdlib reimplementation with own constructions and exact rational arithmetic for the three strongest claims (18/0, 11/0, 16/0 independent checks). No imports from the audited scripts, no network, no file reads in the replicas.
- **Black-box rerun totals:** 27/0, 25/0, 70/0, 38/0, 64/0, 45/0, 32/0 across seven audited suites; all matched the stored logs except one report's prose count (`72` vs actual `70`).
- **Constants independently checked:** `c=1/8192`; `delta=e^c-1=1.2207776338377108e-4`; `a_*=log(1/delta)=9.010852...`; `epsilon_c=1.4902980e-8`; `2c-1/4097=1/16781312`; `Delta_N=N log((2N+1)/(2N-1)) in (1, 2N/(2N-1)]`, sharper `1+1/(3(N^2-1))`; trivial-family `Var=(N-1)/N^2`, `C(t)=Var r_N^t`, `X_N(10)<1/20000<c`; `G=y^2/2-y^4/24+y^6/144-y^8/720+13y^10/43200`; `C_6=320x^6-3584x^8+(163072/5)x^10+...`; `phi'(u)=360u^2/((1+9u)(1+4u)(1+u))`; `phi=120u^3-1260u^4+10584u^5+...`; `C_6(1/2) approx 0.938652071895`; local Hessian floor `4`; global `-24 beta`; `U*` spectrum `{0:19,4:12,8:18,12:12,16:3}` per color on `L=2`; `L=2` tangent dim `192`, gauge `45`, horizontal dim `147`, total nullity `57`, Morse index `135`, bottom multiplicity `9`; bracket `1/12<=beta_CD<=1/8`.
- **One-line summary:** Independent from-scratch replication confirms the strongest recent finite-volume and model-class results, finds only minor prose/count errata in two reports, and confirms that all actual 4D SU(2) Wilson continuum, mass-gap and Clay claims remain open.

---

## 1. Method

Each audited claim was tested in two layers:

1. **Black-box rerun** of the published exact check script, capturing output verbatim.
2. **Independent replica** in pure Python 3 standard library using exact `Fraction` arithmetic, own matrix/torus/series constructions, own certified rational bounds for `log`/`exp`, no imports from sibling code, no file reads and no network.

The audited snapshot contains the seven landed computational suites listed above. No script failed; every stored log count reproduced except the prose count in one report, noted below.

## 2. Independent replica results

### 2.1 Nontriviality repair and trivial-limit counterexample

Independent replica: 18/0 checks.

- Re-derived the rational bounds for `c, delta, a_*, epsilon_c` and `2c>1/4097` with own series and tails.
- Re-derived `Delta_N = sum_{j>=0} 1/((2j+1)N^{2j}) > 1` and `Delta_N <= 1 + 1/(3(N^2-1)) <= 2N/(2N-1)` with exact log brackets for `N=2..150`.
- Verified both two-state families for `N=2..150`: symmetric `p=q=1/(2N+1)` with `Var=1/4`, `C(t)=r_N^t/4` (physical-time correlations do not vanish), and asymmetric `p=2(N-1)/(N(2N+1))`, `q=2/(N(2N+1))` with stationary `(1/N,(N-1)/N)`, `Var=(N-1)/N^2`, `C(t)=Var r_N^t -> 0`; both share `tr=1+r_N`, `det=r_N` and the same rescaled gap.
- Verified the one-box trace bound independently: `r_N^{10N}<1/20000<c=1/8192`, hence `X_N(10)=log(1+r_N^{10N})<c`, and `T=floor(Ns)>=10N` monotonicity for all `s>=10`.
- Erratum confirmed (proof text only): the displayed `<=` chain in the Lemma A(4) proof is vacuous and should be `sup_f (Var-C(1))/Var = 1-lambda_1 >= 1-e^{-c/N}`. The lemma statement and Theorem 1 are unaffected; the inherited operator statement's vacuum-projection defect is correctly repaired in the new Lemma B.

### 2.2 All-coupling single-link Wilson-closure no-go

Independent replica: 11/0 checks.

- Built the actual periodic torus star for `L=4,5,6`: six incident plaquettes around a fixed link `g`, six disjoint three-link complementary paths, 18 distinct outer links, six distinct distinguished links. With the primer's ordered-path convention the remaining-plaquette intersection distribution on `L=4` is exactly `{0:1512, 1:6, 2:12}`; every single-plaquette character therefore misses at least two distinguished links and is annihilated by the six-way central-flip difference. Since any remaining plaquette has four links, the annihilation argument needs only distinctness of the six chosen links.
- Verified the finite-difference identity `alt[d]=sum_k (-1)^k C(6,k)(6-2k)^d` vanishes for `d=0..5` and equals `46080` at `d=6`; derived `F(y)=I_1(2y)/y`, `G=log F`, and `C_6=320x^6-3584x^8+(163072/5)x^10+O(x^12)` by an independent series recurrence.
- Verified `phi'(u)` numerator `[0,0,360]` exactly for `phi(u)=log(1+9u)-6log(1+4u)+15log(1+u)`, giving `phi(u)>0` for `u>0`, hence `C_6(x)>0` for all real `x!=0` via the Bessel product.
- Certified `R(x)=F(6x)F(2x)^15/F(4x)^6>1` by positive-term rational bounds at `x=1/8,1/4,1/2,1,2` (`R_lo(1/2)=1.598916218`, consistent with `C_6(1/2) approx 0.938652`).
- Erratum (prose only): the report states `phi(u)=120u^3-180u^4+...`; exact is `120u^3-1260u^4+10584u^5+...`. The report also calls the `phi` Taylor coefficients "positive" / "all positive"; they alternate in sign with positive numerator `9^k-6*4^k+15`. The published check script tests the correct alternating-sign identity, and the theorem uses only `phi'>0` and `phi(0)=0`. Verdict: all-coupling finite-volume actual-Wilson local no-go `PROVED` as labelled.

### 2.3 Sharpened global Hessian spectrum and curvature bracket

Independent replica: 16/0 checks.

- Verified the Lemma 1 algebra certificate exactly (`Ae=(3/2,1/2,-1/2,-3/2)`, `|Ae|^2=5`, `M=P_e A P_e` with `Me=0`, `M` skew, `M^3+M=0`, `||M||_F^2=2`, `sqrt(5)<9/4`), and sampled the quartic inequality `|S|^4+4|K|^2<=16r^4` and local floor `p_0|S|^2-2p.K>=-4r^2`; equality `-16=-4*4` at `P=-I`, `B_i=(1,0,0)`.
- Built the `L=2` torus (`V=16,E=64,P=96`), explicit fully frustrated sign configuration `U*`; verified all 96 plaquette holonomies `-I`, `V_beta(U*)=12 beta V` (`1344/5` at `beta=7/5`), and integer curl `Q=D^T D` with diagonal incidence 6.
- Exact rational ranks of `Q-lambda I` per color give nullities `19,12,18,12,3` for `lambda=0,4,8,12,16` (ranks `45,52,46,52,61`), yielding per-color spectrum `{0:19,4:12,8:18,12:12,16:3}`; totals nullity `57`, Morse index `135`, bottom `-16 beta` multiplicity `9`.
- Gauge coboundary rank `15` per color (`45` total) with image in `ker Q`; harmonic nullity `4` per color (`12` total), horizontal dimension `147`, index `45` per color (`135` total). Verified `2-16 beta` values at `0,1/12,1/8,1/7,1,2` and the bracket `1/12<=beta_CD<=1/8`.
- Erratum (counts only): the report states `SUMMARY PASS=72 FAIL=0` with group counts `A=4,B=5,C=37,D=25,E=2`; the published check script and log actually give `70 PASS / 0 FAIL` with `A=4,B=5,C=32,D=27,E=2`. All mathematical statements survive. The final report correctly makes no claim of a global `-16 beta` floor or of a 4D `Z_2` enumeration (4D `L=2` has `2^49` gauge orbits; `2^17` is the 3D `L=2` count). Verdict: PASS at finite-volume actual-Wilson scope.

### 2.4 Star-kernel certification, two-state classification, alternate no-go, external triage

- **Star-kernel certification:** black-box rerun 38/0 (18 corruption rejections). Independently reconciled `G` and `C_6` series and certified `C_6>0` at canonical `beta=1/2,1,2,4` via the independent positive-term bounds above; verified the convention erratum (`x=beta/2`, `beta=2x`; the prior wave's `beta_W=4x` points map to canonical `beta=1/2,1,2`). The `C_4` root bracket and uniqueness derivative bound were verified only by black-box replay and leading-series coefficients, not by an independent interval reimplementation. Finite-volume local scope; PASS.
- **One-parameter two-state classification:** rerun 64/0 (18 corruption rejections). Verified `p=t s_N`, `q=(1-t)s_N`, `pi=(1-t,t)`, `r_N=(2N-1)/(2N+1)`, `Var=t(1-t)(f_1-f_2)^2`, trivial iff `t_* in {0,1}`, nontrivial two-level limit with gap 1 iff `0<t_*<1`. My earlier replica explicitly covers `t=1/2` and `t=(N-1)/N`. Model class only; PASS.
- **Alternate six-plaquette no-go:** rerun 45/0. Independent proof of the same all-coupling local no-go from `C_6>0` (polynomial `(1+36t)(1+4t)^15-(1+16t)^6` with positive coefficients), `C_2>0`, and a `C_4` sign change. Methods differ from the central-flip proof and conclusions agree; PASS (overlap noted).
- **External triage:** rerun 32/0. Exact constant assertions (finite-torus orbit-bound arithmetic, SU(3) interval endpoints, inherited thresholds, GF(2) bit counts) matched; external theorem claims remain `CLAIMED` and no external 4D actual-Wilson input is imported; PASS.

## 3. Coverage and caveats

- Two reports carry only prose/count errata: the `phi` Taylor coefficient/sign wording in the central-flip no-go report, and the pass/group counts in the Hessian-spectrum report; the underlying published check scripts test the correct facts and pass 25/0 and 70/0 respectively.
- The gap-repair report's Lemma A(4) proof line has a miswritten inequality chain (statement true); this is shared with the independent adversary audit of the same snapshot.
- Not independently audited here: a late-arriving `x^4` extended-closure computation (its own log reports a 45-check pass, outside this audit's replica), several late proof/bridge/formalization/consumer notes, and the Chief/Deputy control artifacts. A 19-suite clean-rerun harness (1,923 checks) was not re-executed in full, but seven of the suites it pins were independently rerun and matched.
- Every audited actual-Wilson statement is finite-volume local/finite-torus. No result in this audit proves or refutes actual 4D SU(2) Wilson existence, thermodynamic/continuum limit, uniqueness, mass gap, or the Clay statement; those remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
