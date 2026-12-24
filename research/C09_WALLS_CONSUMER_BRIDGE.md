# Consumer bridge: mass-gap route/block-averaging route/existence dependency DAG and corrected fixed-coupling certificate for strong-coupling polymer positivity

**Verdict.** The strong-coupling non-KP polymer-positivity programme is a fixed-coupling theory. Its accepted results give exact finite polymer/sheet data, a corrected conditional fixed-`β_W=0.55615` lattice-gap profile certificate, sharp method ceilings, and counterexamples. They supply **no edge** to actual-Wilson mass-gap route (`E`, `(B_tun)`, `(FVC)`), block-averaging route (`(H2)_diag`, `BP_loc`), constructive existence, or the Clay root. Every missing hypothesis is named explicitly below. No actual 4D SU(2) Wilson weak-coupling, continuum, existence, or mass-gap theorem is claimed; Clay remains `OPEN`.

## 1. Corrected exact fixed-coupling certificate

With `u=I_2(β_W)/I_1(β_W)`, `a_1=I_3(β_W)/I_1(β_W)`, `q_eff=q_s/(1−F_s)^2`, `Ψ=(1−2F_s/3)^−1`, `x=u q_eff Ψ^2`, the named hybrid profile is

```
S_emb = 12 Σ_{n∈{6,10,12,14,16,18,20,22}} N_p(n) x^n
        + 12 κ (μ_117 x)^24 / (1−(μ_117 x)^2)
R_low = 108 a_1^6 q_eff^6 Ψ^12 + 3680 u^12 q_eff^12 Ψ^23
        + u^16 q_eff^16 (119040 Ψ^31 + 17920 Ψ^30 + (62720/9) Ψ^28)
        + R_caps12 + R_caps16 + R_caps18
R_caps12 = (5200/3) a_1 u^10 q_eff^11 Ψ^20
R_caps16 = (538720/9) a_1 u^14 q_eff^15 Ψ^28
R_caps18 = a_1 u^16 q_eff^17 [ (670784/9) Ψ^32 + (8467712/27) Ψ^31 + (1011200/27) Ψ^30 ]
R_tail(μ=5,even) = (12/5)(5x)^18/(1−25x^2)
```

with `κ = 123770063698302504051/212480000000000000000`, `μ_117 = 20000/4731`, corrected `N_p(6,10,12,14,16,18,20,22) = (4,60,80,1092,2728,23508,80480,551408)` (the `n=12,16` entries replace stale `(90,2772)`), and outward exact Bessel enclosures for `u,a_1`.

At `β_W=11123/20000`, `F_s=3/200`, `q_s=1001/1000`, `x=0.144509753819`:

| Variant | total | margin | `T_0` | gap lower |
|---|---:|---:|---:|---:|
| stale `(90,2772)` + `R_caps12` | `0.014991719078` | `8.280922e-6` | 11608 | `5.8356204651e-5` |
| stale counts + caps12/16/18 | `0.014991720630` | `8.279370e-6` | 11608 | same |
| **corrected `(80,2728)` + caps12/16/18** | **`0.014991710658`** | **`8.289342e-6`** | **11608** | **`5.8356204651e-5`** |

Exact rational arithmetic certifies `total < F_s`, wrapping at `T_0=11608` and failure at `11607`; `T_0 > 1/(q_s−1)=1000` gives monotonicity for all `T≥T_0`; the 40-term positive series gives gap `≥5.8356204651258×10^-5`. The corrected `β=0.556` row has `total=0.015946653895`, margin `5.334611e-5`, `T_0=11626`.

**Conditional theorem (`PROVED-CONDITIONAL`).** Assume (i) quoted v4 sheet→support tree identities `(H_tree)`; (ii) corrected finite-support census through `F≤18` over the named support census including exact `R_caps12,R_caps16,R_caps18`, plus quoted `N_p(18,20,22)=(23508,80480,551408)` and the Lemma-117 tail `n≥24`, with `(FC≤16)` ≥6-cube-filling completeness and all non-one-doubled `F=18` multi-sheet sectors still `OPEN`; (iii) a valid weighted all-order seam/mixed-`k` multi-sheet tail majorant `R_G2 ≤ S_emb(corrected)+R_low(caps12/16/18)+R_tail(5,even)` `(H_tail)` - degree-≥3 seam links and mixed `k` remain unproved. Then `(M°)` holds for all `T≥11608` at fixed `β_W=11123/20000` and the SU(2) lattice transfer gap is at least `5.8356204651×10^-5` in lattice units. This is a fixed-bare-coupling lattice statement, not actual tuned 4D SU(2) Wilson weak coupling or a continuum theorem.

## 2. Consumer DAG and exact cut sets

The machine-readable dependency DAG has 46 nodes, 14 AND-hyperedges, and 10 constraint/obstruction relations; it is acyclic (topological order covers all 46 nodes). Nodes separate proved/quoted base facts, explicit open leaves, fixed-coupling results, and root targets. The single proved base node is the coarse v7 Cor.166 (`H1`: `BP(n_0,1/2)` on diagonal coarse blocks for `0≤β_k≤k+2`). All other premise nodes are open leaves.

**Reachability/cut-set verdicts (`PROVED` graph audit):**
- No strong-coupling result node derives any mass-gap route (`E`, `(B_tun)`, gap), block-averaging route (`(H2)_diag`, `BP_loc`, gap), existence, or Clay target.
- The corrected fixed-coupling gap requires exactly `{H_tree, H_fin, H_tail}`; dropping any one blocks it, and even all three derive neither `Smith-E node` nor `H2-diag node`.
- `Smith-E node` cut sets: `{tuned-box node}`, or `{CTL_s, X_cont(s)<1/8192}`, or the portal `{M1_uniform_KP}` (plus `M1′` `(M°)⇒D_W` if starting from the fixed-`β` certificate).
- `H2-diag node` cut sets: package A `{BL, BP_f}` (with top-step `F,D`), package B `{M1, M2}` (fixed `C_A^0>1`, all intermediate laws), or `{BorelRem}` (cancellation of the `t=2` branch, continuation to `c_r>c_*=3π²/11=2.6917102912`, uniform `(B4)`). `BL` alone does not derive `(H2)_diag`.
- `block-averaging-gap node` additionally needs base `H1` and `{Def44 diagonal limit/nontriviality/AC regularity}`; existence/Clay needs `{Balaban (B1)-(B4)/(SVG-W), O4c/LOC2, L10/(L10-NF), weighted (I1)/(I2), Wightman/OS}` plus mass-gap route or block-averaging route gap.

**Exact open hypothesis sets:** `M1` = uniform-in-`N` Kotecký-Preiss constants `(α_N,r_N)` for the Wilson character polymer gas at `β_N(h)/4→∞` with `inf r_N>0`, `sup α_N<∞` (or resummed multiscale equivalent); `M1′` = `(M°)⇒` uniform `D_W` defect majorant; `M2` = multiscale reference-layer `ζ` mixing/intermediate non-Wilson tower laws; `M3` = uniform block-averaging route split constants `C_A,Γ` independent of `k,j,L_0,k`; `M4` = Def.-44 diagonal limit/nontriviality/AC regularity; `BL` = actual-Wilson boundary-layer norm `||Σ_xD_x||≤C_∂n'^3`; `BP_f` = weak-coupling/tower block-Poincaré gap; `M1/M2` (SDPI) = all-`f` `β_0≤1+K_0/n` and leakage `κ≤K_1/n` or `/n^2`.

## 3. Portal, separation, and block-averaging route obstruction

**Portal (`PROVED-CONDITIONAL` on quoted Smith identity and standard KP defect bound).** If KP holds at every `β_N(h)/4` with `(λ_N,α_N,r_N=λ_N−α_N)` and `224 α_N n_N^4 e^{-r_N n_N}≤2/137` for `n_N=ℓ_0L^N` and all large `N`, then Smith `E` holds. Uniform `(α_*,r_*)` suffices; the exact `β_W≤0.09` SU(2) constants `(17/50,9/200)` give exact `U(783)=0.014269472333 < 2/137=0.014598540146 < U(782)=0.014850159882`, so `n_crit=783`.

**Coupling separation (`PROVED` arithmetic + quoted Smith shooting `β_N≥e^20/2`, `β_eff=β_N/4≥e^20/8`):**

| Ceiling `β_*` | `β_eff/β_* ≥` | `β_N/β_* ≥` |
|---|---:|---:|
| corrected certificate `0.55615` | `1.09045×10^8` | `4.36182×10^8` |
| first-strip endpoint `0.600203` | `1.01042×10^8` | `4.04168×10^8` |
| local-zero `1.96162046` | `3.09161×10^7` | `1.23664×10^8` |
| crossover `2.2` | `2.75662×10^7` | `1.10265×10^8` |

Also `2.2/0.55615=3.955767`, `0.600203/0.55615=1.079211`, `14/0.55615=25.173`; at `β=14` (the `k=12` block-averaging route endpoint), `w_cube(14)=2.054804000623` exceeds the nearest local zero `r_min=0.024190252493511` by `84.943471×`. Hence fixed-`β` strong-coupling results are logically orthogonal to mass-gap route without `M1` and cover no `k≥12` block-averaging route endpoint.

**block-averaging route quantifier obstruction (`PROVED` arithmetic + quoted definitions).** `(H2)_diag` quantifies over all `k≥12`, all `0≤β_k≤k+2`, all diagonal even `L_0,k` in the Cor.166 range, all intermediate non-Wilson laws, uniform `C_A` and summable `C_B`. strong-coupling statements concern only bare-Wilson fixed-`β` reference-layer data; they supply no `(BL)`, `BP_f`, SDPI `M1/M2`, intermediate-law split, or Def.-44 input.

**Borel ledger context (`PROVED` finite algebra / `PROVED-CONDITIONAL` / `OPEN A20`).** Cost-20 mixed-spin completeness adds family C `(35/216)ρ_{1/2}^8ρ_1^6` (area 14, 1632 supports) and family D `(27/1024)ρ_{1/2}^{17}ρ_{3/2}` (area 18, 864 supports). Exact partial `[β^20]E_c1 = 57453578057/21917218111488000 + A20/2^20`; known decomposition exact (`57060613457/21917218111488000 + 641/130459631616 + 413/64424509440 + 35/14495514624 + 9/2147483648`). The Borel `t=2` known numerator is `−33016720`, missing area-20 term `−41943040A20`; negativity iff `A20>−412709/524288≈−0.787180`; positive-aggregate extension if `A20>0`. Area-20 `A20` remains `OPEN`, and even its closure leaves cancellation of the local `t=2` log branch and uniform `(B4)` open for block-averaging route.

## 4. Exact finite results and errata

- 78-neighbour cube graph: 1062 edges, degrees `{22:12,24:48,34:6,42:12}`, `α=8`, 532,956 independent sets, `r_min=0.024190252493511`, thresholds `β_KP=1.402595540094`, `β_Shearer=1.404348147438`, `β_FP=1.454086143788`, `β_localzero=1.961620460494`, `β_tree=2.144940249228<2.2`; `w_cube(2.2)=0.040165819655` (ratio `1.660413`), `w_cube(14)=2.054804000623` (ratio `84.943471`).
- Unweighted multi-sheet entropy: `N_k=12(k!)^12((k-1)!)^6` with `F=6k`; `N_k^{1/(6k)}→∞`; `ΣN_kx^{6k}=∞` for every `x>0`; `N_4=20446719959719867318272>3·5^23=35762786865234375` (ratio `5.72×10^5`). The `3·5^{F-1}` count and every unweighted finite-`μ` count tail are refuted at all orders; weighted cube family at `β=0.539` is `≤8.485×10^-10`.
- Exact link matching: `L(kvec)=2^m/(m+1)! nadm(kvec)`, `m=Σk_i/2`; degree-2 `L(k,k)=2^k/(k+1)`; `L(2,2)=4/3`, `L(1,1,2)=4/3`, `L(2,2,2)=8/3`, `L(1,1,1,1)=2`. `L(2,2,2)^2/L(2,2)^3=3` refutes the degree-2 per-plaquette profile factor at degree-3 seam links. Embedded degree-2 bound: `h_k=ρ(k)(2^k/(k+1))^2`, `Σ_{k=2}^{24}h_k=0.0284622410123`, `5Σh=0.142311205<1`, `B_deg2≤1.538812106×10^-5` at `β=539/1000`, tail `≤1.404×10^-148`.
- Corrected support counts: `N_p=(4,60,80,1092,2728,23508,80480,551408)` (`n=12,16` corrected from `(90,2772)`; `n=18..22` quoted); boundary classes `{6:4,10:36,12:160,14:468,16:3927}`, plus 192 `k=5` embedded `n=16` classes (total 4119 classes); `(FC≤16)` ≥6-cube-filling completeness OPEN.
- Cap census: 36 `n=11` caps aggregate `5200/3`; 888 `n=15` caps aggregate `538720/9`; 4,056 `F=18` one-doubled caps aggregate `11491264/27` split into `R_caps18` coefficients `670784/9` (`Ψ^32`), `8467712/27` (`Ψ^31`), `1011200/27` (`Ψ^30`); six weight subgroups; 24 anomalous embedded caps have `conn_w=3` vs `260/27` at the same link-degree profile, so cap weights are not profile-determined. Other `F=18` multi-sheet sectors remain OPEN.
- Parity/profile brackets: `F` even; corrected profile ceiling bracket `[0.55615,0.557]` (0.557 infeasible in 219 exact rational intervals); at `β_0=0.600203` tail-rate brackets odd `μ∈(9/2,91/20)`, even `μ∈(23/5,47/10)` (witnesses `F_s=3/200,q_s=1001/1000` margins `6.141e-4`, `1.759e-3`; upper endpoints infeasible in 41/27 intervals); `μ=5` fails both parities; zero-tail finite low part infeasible at `β=11/10` (61 intervals). These are ceilings for the named formal profiles, not non-KP or Wilson no-gos.
- `0.539-0.5402` certificates remain `PROOF SKETCH WITH GAPS` (inherit refuted unweighted tail and open `(FC≤16)` completeness). Stale consumer constants with `(90,2772)` and missing caps16/18 are superseded.
- Bridge to the toron/principal-box, constructive-RG, and renormalization campaigns: the toron campaign gets only a fixed-coupling benchmark/negative control, not `(B_tun)/(CTL)_s`; the constructive-RG campaign gets exact weights and the anomalous-cap profile warning, not `(CF)_SN` positivity or `(CB0)/(CB1)`; the renormalization/existence campaign gets no `O4c/LOC2`, `L10`, `c2/B_eff`, or weighted `(I1)/(I2)` input, and the finite-support Borel ledger does not close the block-averaging-route Borel remainder.

## 5. Reproduction and labels

All load-bearing inequalities were checked with pure Python 3 standard-library exact rational arithmetic (Bessel positive-series enclosures with geometric tails, exact wrapping integer search, rational alternating-series bounds, exact matching recursion, exact cap-cap aggregate sums, DAG topological/reachability/cut-set checks): corrected profile certificate/brackets, coupling separation, exact `n_crit=783`, link-matching/cap aggregates, cost-20 Borel ledger, and DAG acyclicity/reachability. Output: zero failures.

**Labels.** Corrected fixed-coupling certificate and gap = `PROVED-CONDITIONAL` on `(H_tree,H_fin,H_tail)`; DAG, portal/separation arithmetic, link/cap/Borel arithmetic = `PROVED` finite/arithmetic (portal/separation also use quoted Smith/v7 statements); unweighted tail/seam profile factor/anomalous cap weight = `COUNTEREXAMPLE`/`PROVED` obstruction; profile ceilings = `PROVED` arithmetic/`CEILING`; actual 4D SU(2) Wilson `E`/`(B_tun)`/`(H2)_diag`/`BL`/`M1`/`M2`/`Def44`, crossover, existence, continuum mass gap, and Clay = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
