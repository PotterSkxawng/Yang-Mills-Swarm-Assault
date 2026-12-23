# report Hostile Synthesis: Stale "OPEN" Items, False Errata, and Adjudications

**Slot:** report (Reserve 15: hostile synthesis) · **Wave:** report · **Snapshot:** 2026-12-23
**Scope:** cross-opening hostile red-team of landed report reports and synthesis snapshots. Every `PROVED` item below is exact finite algebra/analysis or a finite/model-class computation; **no actual 4D SU(2) Wilson target is proved, refuted, or promoted to top-tier/a candidate result. Clay problem remains OPEN.**

## Executive table

| ID | Conflict / stale synthesis item | Adjudication | Label |
|---|---|---|---|
| H1 | report "corrects" report thin-torus constant `C=Z_2(3/2)/(2π)=1.43774554…` to `0.50832…` | report's erratum is false. `m1+m2+m3` odd allows m3 even when `m1+m2` is odd; both m3 parities have the same leading half-density. Full `C=1.43774554…`; `0.50832` is the wrongly restricted `m1+m2` even sum. | `PROVED` exact expansion; `ERRATUM` to report |
| H2 | report claims full-space product-Gaussian `C=2` with `2(1−2/n')²/(1+14/n')→2`; report E37-13 calls `C∈(1,2]` open | report's shared-block constants are wrong: exact sign Gram gives `||W_{++}||²=3/16`, `<W_{++},W_{--}>=-1/16`, `ρ=-1/3`. Exact incidence gives `R/n'^3=2(1−2/n')²/(3+10/n')=1/11,4/21,9/34` at `n'=4,6,8`, tending `2/3`; report/117 `C=1` stands. | `PROVED`; `COUNTEREXAMPLE` to report `C=2` |
| H3 | report E37-05 calls report `/4` vs report/340 `/16` a normalization difference/OPEN | Genuine sharper closure: report proves `δ²≤αβκ` and `C_B^*=(1+K_0/n)(1+rK_1/(n−K_1))`, giving `K_1^*=n_0(1−a)²/[4(1+a)]`, boundary `K_∞=K_0+2K_1/(1−a)`, example `ϖ_max=e^{−φ}/φ²=0.0757393` (`407.8×` old). report/340 optimize only the old lossy closure. | `PROVED`; `ERRATUM` to report E37-05 status |
| H4 | report/415 E37-14 leaves 2D SU(2) torus normalization unresolved | Resolved by earlier working reports in favour of report: `Z_n=e^{−βn²}Σ_m(2I_{m+1}(β)/β)^{n²}`; report dropped `(m+1)^{−n²}`. `Z_1^raw=1+β/4+β²/6+5β³/192+…` vs `1+β/2+β²/4+…`; retract `β≈1.12750` and `0.49681`; corrected `D_3=2/137` at `2.7251055970`, `D_2` at `1.0255995853`; `D_n→∞` survives. | `PROVED`; `ERRATUM` |
| H5 | report still cites report long-correlation Gaussian `C_sec~3.3√V` | Stale; earlier working reports exact limit `C_sec(γ,ρ)=4/(1−ρ)tanh²(√γ/2)/[1−(2/√γ)tanh(√γ/2)]∈(4/(1−ρ),12/(1−ρ))`; at `γ=1,ρ=1/2` `22.5487055974…`, `γ→0` `24`. `V≤24` trend was finite-size; hidden-map/island/Ising counterexamples remain. | `PROVED` limit; `ERRATUM` |
| H6 | report prints `a_*(r)=a_*+\log r+O(1/r)` | Exact: `a_*+\log r+c/2−c/(2r)+O(r^{-2})`, `c=1/8192`, constant `c/2=6.10358×10^{−5}` not absorbable in `O(1/r)`. | `PROVED`; minor `ERRATUM` |
| H7 | report defines `W:=n'^2L_*`; report defines `W:=L_*` | Same symbol differs by `n'^2`; normalize public text to `Λ=L_*`, `C_wc=n'^2Λ` (target `C_wc≤K ⇔ Λ≤K/n'^2`). | Notation drift |
| H8 | report/288 `η∈(0,1−κ]` vs report flags manifest `η∈(0,1−1/κ]` | Compatible once separated: Smith `(FT1)` needs only some `η∈(0,1)` (`κ=0`); with floor `s_j^{−κ}`, exact derived window is `η∈(0,1−κ)` for log power `P>0`, endpoint `η=1−κ` allowed iff `P=0`. Retire manifest `1−1/κ` typo. | `PROVED` algebra; `ERRATUM` |
| H9 | report row sum `W(n')=(2n'−1)^4−(2n'−4)^4`; report polynomial `4n'^3−6n'^2+4n'−1` | report confirmed: `W_actual=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831` at `n'=2,4,6,8`) vs raw union (`81,2145,10545,29889`); `R_w=(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15` (`65` at `n'=4`, not `175`). | `PROVED`; `ERRATUM` |
| H10 | Public-doc mismatches report E1-E4 plus report/290/288 prior errata | `OPEN_PROBLEMS.md` item 8 still asks dead raw `R_coh≤C n'^2`; item 19 contradicts `STATUS.md` conditional `(G2-rest)` `β_W=0.539`; `docs/FORMALIZATION.md` says avoid `sorry` while `ChallengeV02` has one intentional draft `sorry`; `TARGET.md` says no Lean challenge exists. report `C'=C+Bc_0−Ac_1`; report `Q` range `0<Q≤…` with `Q<1` possible; report endpoint `P=0`. | Textual/errata; integrator action |

## Cross-opening circularities and quantifier traps

- **Zero-free/B° (Openings 6/9):** bare top-gap criterion is exact only in two-state PSD transfer; multi-state exact criterion is `N g_1−log M_eff≥a_*` with `M_eff=Σ_{k≥1}e^{−N(g_k−g_1)}`, uniform shift `log(d−1)`. Along AF tuning `β_N≈c_1\log N`, fixed box gives `T0Δ_lat→0` and `B°` fails; moving box `T0=τN` turns the criterion into a physical mass-gap condition - circular if used as proof. Zero-free strips alone cannot imply `B°`.
- **Principal box (Opening 4):** `(CTL)_s⇔(RG-LIM)_s` for all `L≥2` (odd-`L` restriction removed) is an equivalence, not an analytic input; `(B_tun)` single-time trace is strictly weaker than `(P)`/`(CTL)`; `(P)` does not control UV multiplicity.
- **`(LD)+(SC)⇒(X_avg)` (Opening 16):** `(SC)` is not necessary; hidden-map/hidden-island give `C_sec=n'`/`2n` counterexamples; long-correlation Gaussian counterexample is dead (H5). Missing inputs: all-layer `(LD)` and Wilson `(SC)` with explicit `C_sec(ξ,ρ)`.
- **Coherence/consumer chain (Openings 13/15/19/20):** `(W)`/`M2` equivalent only up to `(d_max,α_D)`/`(c_0,α_D,τ)`; `R_coh≤C n'^3` plus `α_D` gives `κ≤α_D C/n'`; fixed margin `m=C_A^0−α>0` mandatory. Normalize `C_wc=n'^2Λ`.
- **Seam/offset (Opening 22):** exact 16-offset overlap matrix improves finite-`n'` constants; seam incidence+RP+bounded covariance alone cannot give `O(n'^3)`; actual missing hypothesis is `(SO)`/`(CM)`, not more geometry.
- **Existence/OPE/c2/Borel (Openings 29/32/33/36):** literal Smith `varpi`-history density floor is false asymptotically for Smith's own `varpi`; state-dependent maximal `w_*=ν(A_j)` makes the averaged inequality tautological, so the density/operator-representative input remains `OPEN`. `d_C≤5` subtraction load-bearing; `w≥6` suffices, `w≥7` buys only log. `c2^∞=B_L` open; eigenvalue `1` is the obstruction; Dini `1/(u\log u)` first non-Laurent divergence. Nonabelian `S²` constant-holonomy orbit gives a simple pole, not the U(1) log; legal-torus `t=2` open.
- **Statement fidelity:** no external statement matches Jaffe-Witten 4D SU(2) mass gap; WP0 `ChallengeV02` draft unfrozen, one `sorry`, missing AF/OPE/trace anomaly/OS↔Wightman/global group.

## Next-wave priorities (minimal missing lemmas)

1. **Errata closure & canonical synthesis:** enforce H1-H10; choose report closure; mark stale report/415 items; patch public E1-E4.
2. **Product-Gaussian `C=1` + Wilson `(SO)/(CM)`:** self-contained sign-Gram proof and Wilson-specific seam decay/common-mode elimination; close `R_coh≤C n'^3` + `α_D`.
3. **Fibre margin `α_D`:** compute `λ_min(D_block)` and prove/refute uniform bound (no curated report report).
4. **Entropy-corrected `B°` along actual tuning:** uniform trace/multiplicity control without fixed-box/gap circularity.
5. **Opening 16 `(X_avg)`:** all-layer `(LD)` and quantitative Wilson `(SC)`.
6. **Weighted `(I1′)_varpi`:** replace false literal floor by atom-mass/purity floor; exact endpoint `η=1−κ` with log power.
7. **Legal-torus Borel `t=2`:** gauge-quotiented critical-manifold exponent rule, `A=2` saddles, convolution collision `−2+4=2`.
8. **R9 canonical closure + Cor. 102; existence/Lean statement freeze; unlanded Opens 7/8/14/19/23/24/25/34/39.**

## Reproducibility and external credit

- Exact checks accompany this synthesis in the private slot (`report/checks.py` → `checks.log`, **55 PASS / 0 FAIL**, pure stdlib): constants, H1 numeric/series, H2 exact Gram/incidence/Fractions for `n'=4,6,8`, H3 scalar inequality/constants, H4 Bessel series, H5 limit, H7/H8/H9/H10 arithmetic.
- **External credits/licences:** Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5), verification protocol only; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence-only, no unique infinite-volume limit or mass gap), KITP statements 3 (2026-11-09) and 4 (2026-11-25); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy files; SU(2), subsequential, one observable, no gap); external survey report; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not 4D pure YM), Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0, S. Armstrong `balaban-lean` Apache-2.0; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Grover arXiv:2611.07400; an external public claim Haldane gap (2026-09-24); rStation papers (AI-generated, no explicit licence; cite only); arhancanli/yang-mills-mass-gap (no licence; cite only); Yi Yu Zenodo 25530047 (no licence; cite only); Smith Zenodo 24094979 CC-BY-4.0; One Cube Hexagon `2610.00341v7`; v4 Preprints 202611.1282.v4 (MIT `anaxia-research/4Y-M`); da Silva Jr Zenodo 25508176 MIT; Rémondière, Maloney, George CC-BY-4.0; Cohen "One phase or many?" DOI 10.5281/zenodo.24614275 CC-BY-4.0; `hairer/humanise-yang-mills` CC-BY-4.0; `scottnarmstrong/yang-mills-informalization` Apache-2.0; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0; `ColinBundschu/mass-gap` Apache-2.0; `AIdevsmartdata/yang-mills-lean-statement` Apache-2.0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
