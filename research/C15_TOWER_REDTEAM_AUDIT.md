# earlier report - Red-Team 1 (X1), Campaign C15: hostile audit of C15-L4/C15-L1 and C15-L8 bridge scope

## Integrator card

- **Slot / role / wave:** earlier report, Adversarial/Red-Team 1 (X1), Campaign C15 (report); date 2026-12-23/24.
- **Exact claims and labels:**
  1. **C15-L4 errata (4 explicit source errata, all algebraically certified; headline survival verdicts unchanged).** (E1) earlier report two-state family: displayed `F_r=F_0+x_r` is inconsistent with the displayed `G_r=log(1+e^{-2x_rS^4})`; with `Z_r=e^{(F_0+x_r)S^4}2cosh(x_rS^4)` the true pressure is `F_r=F_0+2x_r` (or replace the prefactor by `e^{F_0S^4}`). `ERRATUM` (`PROVED` identity); `C_D^*`/growth/coexistence conclusions survive. (E2) earlier report item 6 explicit realization of every `p_*∈[0,4]`: the stated `S_k=3^{k/p_*}, x_k=3^{-4k}, A_k=1` gives critical exponent `4p_*`, not `p_*`; the parenthetical `x_k=3^{-p_*k}` gives `p_*^2`; `p_*=0` is undefined. Correct families: `(S_k=3^k, x_k=3^{-p_*k}, A_k=1)` or `(S_k=3^{k/p_*}, x_k=3^{-k}, A_k=1)`; `p_*=0` by the earlier report `3^{s^2}` tower. The criterion `(0.2)` and existence statement survive. `ERRATUM`. (E3) earlier report Thm 3 line 82: for `b>1`, the sharp pointwise value is `|ρ_j|=(C_D/16)(Σ_{n≥j+1}n^{-b})S_j^4=(C_D/16)h(j+1)S_j^4/(j+1)^{b-1}`; the displayed `h(j+1)S_j^4` omits `/(j+1)^{b-1}`, is only a loose upper bound for `j≥1`, and is not "attained" by `δ_j` except at `j=0`. The exact `j=0` norm `ζ(b)/16` and threshold `b>1` survive. `ERRATUM`. (E4) earlier report Cor. 1.2(b) lines 97-102 conflate two `h` normalizations: diagonal `K_j(w_abs)=n^bΣ_{m≥0}(n+m)^{-b}/16` (`=n h_1(n)/16`, grows like `n/(b-1)`), whereas the cross-weight norm uses `h_1(n)=n^{b-1}Σ_{k≥n}k^{-b}/16` (sup `ζ(b)/16`). Conclusions `K(w_abs)=∞` and cross norm `ζ(b)/16` survive. `ERRATUM`.
  2. **Independently confirmed consumer erratum (`COUNTEREXAMPLE` in abstract positive-partition class, non-duplicate witness):** earlier report Thm 2(c)/B7 one-sided `D_∞(ℓ_0)<2/137 ⇒ D_N(ℓ_0)≤2/137` does not imply two-sided seed `E`; witness `log Z_r≡−1/15` gives `D≡−1`, `ρ≡0`, all `(R_p^D)` with `C=0`, `D_∞=−1<2/137`, yet `|D_N|=1>2/137`. Correction requires `|D_∞(ℓ_0)|<2/137` (already independently claimed by earlier report O1; this is a second certified witness, not a lane duplicate). Actual Wilson `OPEN`.
  3. **C15-L4 survived claims (`PROVED` operator/abstract class):** envelope inversion `H(ε)/q^4`, finite-horizon `(J+1)/q^4`, power constants `1/(16-2^p)`/`16+2^p`, uniform tower dichotomy `sup_rH(ε^{(r)})<∞`, Prop. 2 positive tower (defect ratio `→0`, residual ratio `1/16`), log threshold `b>1`, coexistence tower `R=1−log cosh1`, `C_p^{min}=3^{(4-p)K}`, all-weight defeat, two-state sharp `C_D^*=11.324910344148…`, odd-anchor `p0=0` tower, and tower collapse `(0.4)` all survive hostile quantifier/constant checks. No abstract tower is an actual 4D Wilson measure.
  4. **C15-L1 verdict (`OPEN`; no proof and no refutation):** no audited seed or report claim supplies actual 4D SU(2) Wilson `(R_p)` (`p<4`) or log-defect `b>1`. Source-faithful kill test confirmed: Smith Prop. 4.32 displayed `C_B≥C(A_0+2)(1+16S^4)e^{32E_*S^4}` (P0_SMITH.md lines 15-21, 128-142) beats every finite `p` and every log power on growing boxes; no Smith-based derivation can close C15-L1. Separators (`(R_0)⇏E`, `E⇏(R_0)`, `p↓0⇏(R_0)`, finite-box `(CB0)⇏(R_0)`) do not refute actual Wilson.
  5. **C15-L8 bridge audit (`PROVED-CONDITIONAL` bridge cards; all Wilson inputs `OPEN`):** C01 route feeds only through corrected two-sided `|D_∞(ℓ_0)|` margin plus `(R_p^D)`/`(R_p)` (or two-box `(TRS_2)`); C03 has no direct C15 edge (only scalar shadow under `(R_p)` + single-side trace limit); 1027/1028 is a constrained flat/cyclic model, not Wilson `E`/`(B_tun)`. earlier report owns the consumer contract; this report adds errata/source-fidelity and bridge scope.
- **Scope:** every positive theorem is exact operator/sequence algebra or an explicit statement in the **abstract positive-partition class**. No actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap, or H2 estimate is proved; all remain `OPEN`. No breakthrough claim is made.
- **Constants certified:** `1/16`; `1/(16-2^p)` (`1/15,1/14,1/12,1/8`); `16+2^p` (`17,18,20,24,32`); `ζ(2)/16∈(0.10280,0.10282)`; `R=1−log cosh1∈(0.566219,0.566220)`; `C_D^*=11.324910344148…`; `3^{(4-p)K}`; `2/137`; `2/2055=2/(15·137)`; `2/2329`; `17/4097<2/137`; `s_max(p)=1+(19/10)/p` (`29/10,39/20,49/30,59/40`, `59/40<3/2`).
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Hostile audit of the positive-tower, endpoint-coexistence and actual-Wilson claims: four certified source errata (two-state pressure, tower realization, log-envelope constant, absolute-log normalization), survival of the core operator/tower theorems, and a scope-clean bridge verdict keeping all actual-Wilson inputs open.
- **Opening exploited:** report C20 seed corpus (`campaigns/report/C20/DOSSIER.md`; earlier report, earlier report, earlier report, earlier report, earlier report, earlier report reports) - specifically the C15-L4 tower/coexistence/two-state claims and C15-L1 Smith kill test.
- **Ledger item moved:** **C15-L4** - four explicit line-locked errata plus survival confirmation of all headline claims; **C15-L1** - line-locked source-fidelity no-go verdict and `OPEN` retention (no proof/refutation); **C15-L8** - bridge scope/errata addendum (C01/C03/E; earlier report consumer contract cross-referenced).

---

## 1. Setting and adversary stance

We attack the leading C15-L4 claims (positive canonical towers, endpoint coexistence, tower non-uniformity, actual-Wilson analogs) and C15-L1 (actual-Wilson `(R_p)` `p<4` or log defect `b>1`) with line-locked citations to the report seed reports. We check quantifiers, constants, uniformity, circularity and inherited source fidelity. We do not duplicate earlier report's clean-room replication, earlier report's consumer contract, or earlier report's rerun package. All calculations are in `the working archive report/checks.py` (exact `Fraction`/`Decimal`, deterministic).

## 2. C15-L4 errata (explicit, certified)

### E1. Two-state coexistence pressure: `F_r=F_0+x_r` is wrong (`ERRATUM`, earlier report lines 18 and 72)

earlier report writes `Z_r(S)=e^{(F_0+x_r)S^4}2\cosh(x_rS^4)`, `F_r=F_0+x_r`, `G_r(S)=log(1+e^{-2x_rS^4})`. But
`2\cosh(t)=e^t(1+e^{-2t})` and `e^{(F_0+x_r)S^4}e^{x_rS^4}=e^{(F_0+2x_r)S^4}`, hence
`log Z_r(S)=(F_0+2x_r)S^4+log(1+e^{-2x_rS^4})`.
Therefore the true pressure is `F_r=F_0+2x_r` (or, keeping `F_r=F_0+x_r`, the prefactor must be `e^{F_0S^4}`). With the displayed prefactor and `F_r=F_0+x_r`, `log Z_r-F_rS^4=x_rS^4+g` is not `o(S^4)` and `G_N-G_K` is not canonical; all displayed `G_r=g`, `ρ`, `δ`, `C_D^*` computations implicitly use `F_r=F_0+2x_r`. Certification: `checks.py` §S0 checks the identity to 65 digits at five `(x,S)` pairs and shows the wrong pressure differs by `xS^4>0`. The two-state constant conclusions are unaffected after the one-line correction.

### E2. Positive-tower realization formula off by factor 4 / square (`ERRATUM`, earlier report item 6 line 37 and proof line 122)

earlier report item 6 states every `p_*∈[0,4]` is realized by `S_k=3^{k/p_*}`, `x_k=3^{-4k}`, `A_k=1` (or `S_k=3^k`, `x_k=S_k^{-p_*}`). Under its own critical exponent
`p_* = lim_k log(A_k/x_k)/log S_k`, the first choice gives
`(4k log 3)/((k/p_*)log 3)=4p_*`, not `p_*` (e.g. `p_*=2` realizes 8; `p_*=4` realizes 16); the parenthetical repair `x_k=3^{-p_*k}` with `S_k=3^{k/p_*}` gives `p_*^2`; and `p_*=0` is undefined. Correct choices are `S_k=3^k, x_k=3^{-p_*k}, A_k=1` or `S_k=3^{k/p_*}, x_k=3^{-k}, A_k=1`; `p_*=0` is supplied by the earlier report odd-anchor tower `S_s=3^{s^2}, x_s=3^{-s}`. The additive criterion `(0.2)` and the trichotomy (`(R_p)` iff `p>p_*`, endpoint iff `sup A_k/(S_k^{p_*}x_k)<∞`) survive. Certification: `checks.py` §S1 exact rational exponent ratios for six `p_*` values plus the `p_*=0` tower ratios.

### E3. Log-envelope "exact residual bound" missing `/(j+1)^{b-1}` (`ERRATUM`, earlier report Thm 3 line 82)

With `ε_j=(j+1)^{-b}` and `q=2`, `T^{-1}` gives
`ρ_j=(1/16)S_j^4Σ_{m≥0}ε_{j+m}=(1/16)(Σ_{n≥j+1}n^{-b})S_j^4=(1/16)h(j+1)S_j^4/(j+1)^{b-1}`,
where `h(n)=n^{b-1}Σ_{k≥n}k^{-b}`. earlier report displays `|ρ_j|≤(C_D/16)h(j+1)S_j^4` and calls it exact/attained. As an upper bound it is true (since `h(n)≥Σ k^{-b}` for `b>1`), but it is loose by `(j+1)^{b-1}` for `j≥1`; e.g. `b=2,j=1` the true value is half the displayed bound, and `δ_j=S_j^4/(j+1)^b` attains the displayed bound only at `j=0`. The exact norm at `j=0` is `ζ(b)/16`, and the threshold `b>1` is unchanged. Certification: `checks.py` §S2 rational integral-test brackets for `ζ(2)` at `j=0..5`.

### E4. Absolute-log `h` normalization conflict (`ERRATUM`, earlier report Cor. 1.2(b) lines 97-102)

For `w_abs^{(b)}(S)=S^4/[log_2(2S)]^b`, on ray `S=2^jS_0` with `c=1+log_2S_0`, `a_j=S_0^4/(j+c)^b`, the diagonal quantity is
`K_j(w_abs)=(1/16)Σ_{m≥0}(n/(n+m))^b=(1/16)n^bΣ_{k≥n}k^{-b}=:h_0(n)/16`, `n=j+c`, with `h_0(n)≥n/(b-1)→∞`.
The cross-weight norm from `X_{w_abs^{(b)}}` to `X_{w_abs^{(b-1)}}` is instead
`(1/16)n^{b-1}Σ_{m≥0}(n+m)^{-b}=h_1(n)/16`, `h_1(1)=ζ(b)`, decreasing to `1/(b-1)`. The report uses one symbol `h` for both (`K_j=h(j+c)/16` with `h≥n/(b-1)` vs `sup h(c)/16=ζ(b)/16`); only `h_0=h_1` at `n=1`. Conclusions survive: diagonal `K=∞`, cross norm `ζ(b)/16` attained on ray `S_0=1`. Certification: `checks.py` §S3 exact `ζ(2),ζ(3)` brackets at `n=1,2`.

## 3. C15-L4 survival verdicts (leading claims attacked and confirmed)

| Claim / source | Verdict | Audit note |
|---|---|---|
| earlier report Thm 1 envelope inversion `H(ε)/q^4`; finite horizon `(J+1)/q^4` | **SURVIVES** | Iteration `ρ_j=Σ_{m<M}q^{-4(m+1)}δ_{j+m}+q^{-4M}ρ_{j+M}`; canonical tail kills last term when `H(ε)<∞`; sharpness telescoping exact. |
| earlier report Thm 2 tower dichotomy `sup_r H(ε^{(r)})<∞` | **SURVIVES** | Uniform application of Thm 1 plus explicit horizon partial sums for necessity; pointwise `ε→0` correctly excluded. |
| earlier report Prop. 2 positive non-uniformity tower | **SURVIVES** | `16ρ_{K,j}−ρ_{K,j+1}=δ_{K,j}` exact; residual ratio `1/16` at anchor; violates `(R_p)` `p<4` and absolute-log bounds. Ray-relative `S_0=3^K` log bound is also violated at interior `j≈J_K/2` (ratio grows like `J_K^b/16`); certified `checks.py` §S4 `K=200`. |
| earlier report Prop. 3 constant family / `(R_0)⇏E` | **SURVIVES** | `log Z_r≡c`: `ρ≡0`, `D≡15c`; `c=log2/15` gives `D=log2>2/137`; exact `15·(2/2055)=2/137`. |
| earlier report Thm 1 all-`α,β` norm `ζ(β)/q^4` iff `β≥α+1` | **SURVIVES** | Complete-monotone tail-ratio lemma and `f_β` reduction checked; strict decrease from `ζ(β)` at `N=1` to `1/α` (critical) or `0`. |
| earlier report item 5 adjacent uniformization `1/(1-L^{-γ})` | **SURVIVES** | Telescoping `ρ_{N,K}=Σρ_{k+1,k}`; geometric sum; sharpness single-side geometric increments. |
| earlier report item 6 positive-tower classification | **SURVIVES with E2** | Criterion `(0.2)` proof uses `2^{(4-p)j}≤1` for `j≤0`; only explicit realization typo E2; corrected families certified. |
| earlier report item 7 coexistence tower `R=1−log cosh1`, all-weight defeat | **SURVIVES** | `R=Δ=log2−log(1+e^{-2})∈(0.566219,0.566220)`; `C_p^{min}=3^{(4-p)K}`, `C_w^{min}=∞` for every `K(w)<∞`. Integer odd-anchor bump `R·1_{S=S_K}` gives same constants without non-integer halves. |
| earlier report Thm 2 two-state tower, `C_4=1`, growth `x_K^{-(1-p/4)}`, `C_D^*` | **SURVIVES with E1** | `g'=−2/(e^{2t}+1)` increasing, `∂_cδ≤0`, max `c=0`; `y_*≈0.300818`, bracket `11.3249<C_D^*<11.3250`; only pressure typo E1. |
| earlier report two-weight log theorem `ζ(α)/16`; tower collapse; `p0=0` tower | **SURVIVES** | Convex trapezoid `ζ(α)≥1/(α-1)+1/2`; odd anchors avoid `2S=S_s`; `S_s=3^{s^2},x_s=3^{-s}` gives `(R_p)` all `p>0`, fails `(R_0)`. |
| earlier report Thm 1 weighted-ray four-way classification; Thm 3 absolute-log tower | **SURVIVES with E4** | `u_j−u_{j+1}=b_j/16` classification proof sound; absolute-log tower defect constant 1, critical increment `1/(1+8K/5)^b`, harmonic at `b=1`; only `h` notation slip in Cor. 1.2(b). |
| Actual-Wilson analogs of any tower | **OPEN** | Every seed labels towers abstract positive-partition class; no local 4D gauge measure claimed. No overclaim found except corrected E-cutoff wording below. |

## 4. C15-L1 audit: actual-Wilson `(R_p)` `p<4` or log-defect `b>1`

**Verdict: `OPEN`; no proof and no refutation in the audited corpus.** We checked all six seed reports plus report sibling claims filed at audit time (earlier report/286/293/296/298). None claims an actual-Wilson estimate; earlier report/325/327/329/336 bodies and status ledgers explicitly mark `(R_p)`, log bounds, `(UPT)`, `(CB0)/(CB1)`, `E` `OPEN`. Two adversarial points:

1. **Smith source kill test is faithfully cited.** `research/P0_SMITH.md` lines 15-21 and 128-142 quote Smith Prop. 4.32's displayed constant and derive `C_B(S,h)≥C(A_0+2)(1+16S^4)e^{32E_*S^4}`. On growing boxes `e^{32E_*S^4}` dominates `S^p` every finite `p` and `(log S)^b` every `b`; thus Prop. 4.32(b)/(d) cannot yield `(R_p)` `p<4` or log `b>1`. This is a lower bound on proof constants, not on true Wilson defects; it rules out that derivation, not the truth of Wilson `(R_p)`/`(R_0)`. `checks.py` §S6 verifies the arithmetic skeleton.
2. **Abstract separators are not actual-Wilson refutations.** Constant family (`(R_0)` with `C=0` but `E` fails), odd-anchor towers, two-state towers and `p0=0` tower are abstract positive-partition families. They refute universal implications such as `(R_p all p<4)⇒(R_0)`, `(R_0)⇒E`, `finite-box (CB0)⇒(R_0)`, not the Wilson-specific statements. Any consumer treating them as Wilson counterexamples is overclaiming.

## 5. C15-L8 bridge audit to C01/C03/E and actual-Wilson instantiation

- **E bridge (corrected, references earlier report O1; independent witness `checks.py` §S5).** Under `(R_p^D)` with `0≤p<4`, `x_N=L^{-γN}`, and the **two-sided** reference bound `|D_∞(ℓ_0)|<2/137`, `ε:=2/137−|D_∞(ℓ_0)|>0`, every integer `K_0` with `C_p^Dℓ_0^pL^{-γK_0}≤ε` gives `|D_N(ℓ_0)|≤2/137` for all `N≥K_0` (seed `E`). The one-sided hypothesis `D_∞(ℓ_0)<2/137` in earlier report Thm 2(c)/B7 is insufficient: `log Z_r≡−1/15` gives `D_N≡−1`, `ρ≡0`, `(R_p^D)` with `C=0`, `D_∞=−1<2/137`, yet `|D_N|=1>2/137`. Under `(R_p)`, replace `C_p^D` by `(16+2^p)C_p`. Two-box alternative: `(TRS_2)` at `{ℓ_0,2ℓ_0}` plus `|D_{K_0}(ℓ_0)|+17ε≤2/137`, ceiling `ε≤2/2329` at zero reference.
- **C01 consumer edge.** C01-L1/L8's route supplies a fixed-box bound `X≤1/8192 ⇒ D≤Φ(c)<2/137` (its L8 target). To compose with C15 it must supply the two-sided `|D_∞(ℓ_0)|` or a lower bound `D_N(ℓ_0)≥−2/137`; a one-sided `D<2/137` alone does not close `E`. Once `(R_p)`/`(R_p^D)` on the four Smith torus-shape families is supplied, the quantitative `K_0` above is non-circular (no import of `E`).
- **C03 non-edge / scalar shadow.** C03 (toron/effective potential, 1027/1028) has no direct C15 edge. earlier report §7 row C03 gives only a scalar shadow: `(R_p)` plus single-side log-trace convergence implies all-side scalar convergence and `F_N` convergence (Thm 2b); sector-resolved spectral convergence, rank/tightness and escape remain C03 inputs. The 1027/1028 transition is a constrained flat/cyclic restriction (earlier report §1; earlier report Thm 4 finite-box `(CB0)` separation), not a Wilson `E`/`(B_tun)` result.
- **Actual-Wilson instantiation.** None: no C15 theorem supplies actual Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap or H2; earlier report Thm 2(c) is conditional and now corrected two-sided. C15-L8 remains `OPEN` for actual Wilson while the consumer contract itself is settled in earlier report.

## 6. Certified computation and reproducibility

Run from repository root:
```sh
python3 the working archive report/checks.py > the working archive report/checks.log
tail -1 the working archive report/checks.log
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`), deterministic, reads no files. Sections: **S0** two-state pressure identity; **S1** positive-tower realization exponent ratios; **S2** log-envelope `ζ(2)` rational certificate and missing factor; **S3** absolute-log `h` normalization with `ζ(2),ζ(3)` brackets; **S4** survival checks (Prop. 2 log violation, constants, two-state/tower arithmetic); **S5** independent one-sided `E` witness and margins; **S6** Smith `C_B` kill-test arithmetic and transfer windows. All exact inequalities use `Fraction`; transcendental checks use certified rational integral-test brackets or high-precision `Decimal` with explicit tolerances. Finite rational checks certify stated algebra/inequalities, not analytic actual-Wilson estimates.

## 7. Line-locked source verdicts and ledger status

| Source lines | Verdict | Change |
|---|---|---|
| earlier report lines 18, 72 | `ERRATUM E1` (`F_r=F_0+2x_r`) | new explicit erratum |
| earlier report lines 37, 122 | `ERRATUM E2` (realization formula; fix families) | new explicit erratum |
| earlier report lines 81-86 | `ERRATUM E3` (missing `/(j+1)^{b-1}`; not attained `j≥1`) | new explicit erratum |
| earlier report lines 97-102 | `ERRATUM E4` (`h_0` vs `h_1` normalization) | new explicit erratum |
| earlier report lines 133-134, 146, 201, 300 | one-sided `E` cutoff insufficient; earlier report O1 independently confirmed | confirmation witness (no duplicate lane) |
| earlier report/325/327/329/336 core tower/operator claims | survive quantifier/constant/source-fidelity audit | C15-L4 headline statements confirmed, errata inserted |
| earlier report/325/327/329/336 actual-Wilson labels; P0_SMITH lines 15-21, 128-142 | C15-L1 `OPEN`; Smith kill test faithful | no proof/refutation; scope locked |
| C01/C03/report ledgers and earlier report §5-§7 | C15-L8 bridge scope; C01 two-sided requirement; C03 non-edge | bridge addendum to earlier report |

**Ledger change.** C15-L4: four explicit certified errata filed and all leading C15-L4 claims survive after correction (no actual-Wilson claim). C15-L1: retained `OPEN` with a source-faithful Smith no-go verdict and explicit warning that abstract separators are not Wilson refutations. C15-L8: bridge/correction audit recorded, cross-referenced to earlier report's consumer contract; all actual-Wilson leaves remain `OPEN`. earlier report out.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
