# Opening 30 (Literal L10 / E1): repaired Theorem T, asymptotic step-homogeneity, and external audit

**Slot:** report (scout synthesis + exact refinement) · **Date:** 2026-12-23
**Scope:** 4D SU(2) Wilson block-flow L10 `(E1)/(L10-NF)`; conditional closure, exact checks, and external comparators. No unconditional L10, mass gap, or a breakthrough claim is made.

## 0. Verdict

Actual-4D-SU(2)-Wilson literal L10 / `(E1)` / `(L10-NF)` remains **OPEN**. The canonical conditional closure is report `L10_E1.md` Theorem T **as repaired by report** (`(SI)`→`(SI+)`), together with report `C2_UNIFORM`; report A1/A2 are the sharp model-class independence obstructions. report gives the centered-feedback normal form (CFN), report the T1/T2/T3 split and acyclic dependency graph, report exact finite-jet/transient certificates, report proof-envelope thresholds, report the reconciliation ledger.

## 1. New exact refinement here: asymptotic step-homogeneity `(SI+)_asym` (`PROVED-CONDITIONAL`)

Exact `(SI+)` `c_{2,k}≡c_2` is sufficient but not necessary. With `u_k=g_k^{-2}`, `R_*^G=Σ_{m≥0}L^mG`, `B_eff=c_2(R_*^G)`, replace `(SI+)` by the tube-uniform asymptotic condition
```
sup_{R∈R_*^G+B_r}|c_{2,k}(R)−c_2(R)| ≤ C_0 u_k^{-1}(1+log u_k)^{32},
L_k=L+ΔL_k, ||ΔL_k|| ≤ C_L u_k^{-1}(1+log u_k)^{32},
G_k=G+ΔG_k, ||ΔG_k||_* ≤ C_G u_k^{-1}(1+log u_k)^{32},
```
keeping the one-loop lock `b_k≡A_L` exact. Then all hypotheses of repaired Theorem T still give `(NF1′)-(NF4)` with the same remainder exponent `M_r=32`:
```
β^B_{k+1}=A_L+c_2(R_*^G+δ_k)/u_k+r_k,   |r_k|≤C_r u_k^{-2}(1+log u_k)^{32},
δ_{k+1}=Lδ_k+Ψ_k(δ_k),   Lip(L)≤ρ<1,   ||Ψ_k||_*≤C_ψ/u_k.
```
Consequently the CFN normal form `v=u+a(δ)/u` (`a(δ)=−Σ_{n≥0}[c(L^nδ)−B_eff]`) and L10_LITERAL Thm 3.5 give T1 forward containment (`B_eff≤B_L`), T2 two-sided normal-form window (`B_eff=B_L`) and exit (`B_eff>B_L`). The rate is sharp: for `d_k=const·u_k^{-α}(1+log u_k)^β`, the residual ratio to `u_k^{-2}(1+log u_k)^{32}` is `u_k^{1−α}(1+log u_k)^{β−32}`; it passes iff `α>1`, or `α=1` and `β≤32`, and fails for `α<1` or `α=1,β=33` or `α=0` at fixed step (including convergent `θ_k=2^{-k}`). A `b_k` shift enters directly at `O(u_k^{-α})` and is not absorbable, so `b_k≡A_L` remains load-bearing. Tube uniformity is essential: `c_{2,k}(0)≡0` while slopes vary (`N_k=1/4,1/2`) gives `B_eff(k)=1/4,1/2` and defeats any fixed `B_eff`, though structural bounds hold uniformly. `(SI+)_asym` is not proved for actual Wilson; plausibility: `c_{2,k}` is the order-`g²` coefficient, so an order-`g⁴` step mismatch shifts it by `O(g²)=O(u_k^{-1})`.

## 2. Transient vs pointwise

`T1`/`T2` live in the normal-form coordinate `v`; `T3` (literal original-coordinate all-step `(E1)` with fixed `B`) is strictly stronger. For pure Wilson `R_0=0`, Prop. 4.2 requires `c_2(R_*^G−L^kR_*^G)≡B` for all `k` along the Gaussian orbit. In the exact model `R_{k+1}=R_k/2+1`, `β_{k+1}=A+(B_0+R_k)/u_k`, `B_eff=B_0+2`, one has `|c_{2,k}−B_eff|=2^{1−k}` (not `2^{-k}`), `Σ_{k≥0}=4(1−2^{−N})≤4/h` (not `2/h`): even with `B_eff=B_L` exactly, literal `(E1)` fails for every fixed `B`, while centered `R_0=R_*` or the normal form restores it. The CFN transient layer is `k_*≥ceil([log(Lip(a) r u_0/C_r)−32log(1+log U_*)]/|logρ|)` (remainder constant `C_r` included; report's displayed formula sets it to 1).

## 3. Minimal local lemma and scale/volume

`L_min` = (L1) one-step marginal expansion at arbitrary admitted tail with quadratic `c_2` and `O(u^{-2}(1+log u)^{32})` remainder; (L2) fixed-Banach-norm contracting tail dynamics with `O(1/u)` generation; (L3) `B_eff≤B_L` (containment) or `=B_L` (two-sided). Sufficiency is proved; each clause is necessary in stated model classes (free-`B_eff` local Gaussian model, Jordan-tail/`(NF-sum)` boundary probes, finite-jet obstruction report). Actual remaining inputs: `(SI+)_asym` + exact `b_k≡A_L`, print-checked `(F1-lin),(CH2),(B5′),(O4c)` readings, and `B_eff≤B_L`/`=B_L`; for T3 also transient constancy. Scale/volume: `M=32` threshold `log10 U_*=30.032 (L=3), 29.793 (L=13)`; proof-envelope thresholds T2-T5 `~10^{72.5}` (barrier sum), `10^{420.4}` (unlocalized auxiliary torus gate; removed by localized LL1), `4^{16}S^{64}` (UV gate), `10^{70.9}` (transient visibility). Extensive norm `(NF4)` fails for `V>158.2586` at toy parameters; density feedback is volume-uniform; finite-torus winding residual ratio diverges at fixed `T`.

## 4. External audit (integrated from report; targeted OpenAI check)

- **OpenAI October Lean package** (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; credit OpenAI and Shoal issues #8/#11): existence/Wightman-from-Wilson for simple compact G, **no unique infinite-volume limit and no mass gap**. `submission/README.md` explicitly excludes “all-orders MS-bar matching”. `YM/PertExtension/Running.lean` proves only the leading one-loop running `g·(2b_0 log μ)^{1/2}→1`, `2b_0=11·casimir/(24π²)` (equals `c_G=11/(3π²)` at casimir 8), and states its “leading equivalence DOES NOT identify a position coupling, or estimate the diagrammatic remainder”. `YM/Push/LOOP_COEFFICIENT` (161 files) is a one-loop kinetic-normalization projection inside a step, not the two-loop continuum `B_eff`. Thus **no external `(SM)`/`B_eff` value**.
- **arhancanli/yang-mills-mass-gap** (WIP; no licence → cite only; unrefereed; “mass gap NOT proved”) and **da Silva Jr** Zenodo 25508176 (MIT): conditional one-box partition-function threshold `0.058`. Numerically `0.058/c_*=0.997011` with `c_*=17/(3π⁴)=0.058173899…`, but conceptually distinct (finite-box defect vs two-loop coefficient); no L10 input.
- **Smith** Zenodo 24094979 (CC-BY-4.0): conditional on Hypothesis 10.16; one-box defect `D_N≤2/137` open; unchanged. **One Cube / Hexagon** 2610.00341v7 (CC-BY-4.0): conditional one-cube estimate open. **Balaban audit** (unrefereed single-author; L10 coupling-flow second-order paper missing per Dimock 2013/Mitter 2006; audit's L10 localization is not scholarly consensus): our Theorem T is a conditional reconstruction, not print verification.
- **Other sources credited (no L10 input):** Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only), KITP statements 3/4, Shoal `shoal.club/shoal/yang-mills-mass-gap` #8/#11; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0, 3D abelian Higgs not 4D YM); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, 3D SU(2)); rStation 20 AI preprints (cite URLs, unrefereed, no explicit licence); Yi Yu Zenodo 25530047 (no licence); Cohen “One phase or many?”; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Meurice arXiv:2612.06189; Grover arXiv:2611.07400; OpenAI Haldane; v4 Preprints 202611.1282.v4; Maloney Zenodo 24628312; George Zenodo 23227070; Rémondière Zenodo 24287758; Agience/Sessford. All conditional/unrefereed statuses per report.

## 5. Reproducible checks

Pure Python 3 stdlib: `[internal archive]` → `checks_output.txt`, **77 PASS, 0 FAIL**. Covers constants/roots; quadratic cohomology and rate classification; report parity model and the pointwise-at-origin counterexample; `k_*`, `2^{1−k}`, `4/h`; `V_max=158.258623`, winding ratios `2.218e23`/`1.651e21`; arhancanli/`c_*` ratio; OpenAI one-loop slope `=c_G`; exact static-scheme invariance and log-scheme shift `B→B−aA`. All finite algebra/arithmetic; no actual-Wilson claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
