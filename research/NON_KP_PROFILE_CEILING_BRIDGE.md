# report - Campaign C07 Bridge/Consumer 2: exact hybrid-profile ceiling, tail-rate no-go, and consumer-ready conditional `(M°)` certificate

**Slot:** report (C07 B2 Bridge/Consumer 2) · **Wave:** report · **Workdir:** `the working archive` · **Files:** `REPORT.md`, `src/bessel.py`, `src/profile.py`, `src/scan.py`, `src/certify.py`, `src/bridge_checks.py` → `logs/*.log`, `tables/consumer_constants.json` (pure Python 3 stdlib, exact `Fraction` decisions except labelled float scans).

**Conventions.** `β_W` is the strong-coupling lattice coupling (`β_W=4β` in v4 normalization); `u=I_2(β_W)/I_1(β_W)`, `a_1=I_3(β_W)/I_1(β_W)`, `q_eff=q_s(1-F_s)^{-2}`, `Ψ=(1-\frac23F_s)^{-1}`, `x=u q_eff Ψ^2`, `g(F)=(1-F)(1-\frac23F)`. `κ=123770063698302504051/212480000000000000000`, `μ_{117}=20000/4731` (report Lemma 117). `emb3` = quoted `N_p(18,20,22)=(23508,80480,551408)` plus `n≥24` Lemma-117 tail; `caps` = the 36 repaired `n=11,F=12` cap classes with total per-link activity `(5200/3)a_1u^{10}q_eff^{11}Ψ^{20}` (report). No actual 4D SU(2) Wilson weak-coupling theorem or Clay claim is made anywhere below.

---

## 0. Verdict at a glance

1. **New exact conditional `(M°)` certificate at `β_W=55615/100000=0.55615` (`PROVED-CONDITIONAL`, exact arithmetic).** With `F_s=3/200`, `q_s=1001/1000`, `emb3` embedded profile, repaired caps, and the parity-improved even single-sheet 5-choice tail `R_tail=(12/5)(5x)^{18}/(1-25x^2)`, exact outward Bessel enclosures give `x=0.144509753819`, `S_emb=0.000521537685`, `R_low=3.977×10^{-7}`, `R_tail=0.014469783683`, total `0.014991719078 < 0.015`, margin **`8.280922×10^{-6}`**. The exact first wrapping integer is **`T_0=11608`** (wrapping holds at `11608`, fails at `11607`; `q_s^4` monotonicity gives all `T≥11608`), with exact rational lower bound for the lattice gap `T_0^{-1}\log(63/32) ≥ 5.8356204651×10^{-5}` (40-term positive `atanh` rational series). This improves the report conditional `0.556` row by `1.5×10^{-4}` in `β_W`; it remains conditional on v4 tree/sheet identities, repaired `(FC≤16)`, quoted `N_p(18,20,22)`, and a valid weighted multi-sheet tail majorant.

2. **Exact profile ceiling and sharp no-go for the standard 5-choice hybrid profile (`PROVED`, exact rational interval subdivision).** With `emb3`+caps+even μ=5 tail, the hybrid functional is infeasible at `β_W=557/1000` for every `F_s∈(0,1)`, `q_s>1` (219 exact intervals using monotonicity of `g` and positivity of all low terms); combined with the certificate in item 1 it brackets the profile method ceiling to **`[0.55615, 0.557]`** (numerical maximum `0.55673655`, matching report's `0.556737`). This is a method/profile ceiling, not a no-go for non-KP resummations or Wilson.

3. **Exact critical tail-rate brackets at the first-strip endpoint `β_0=600203/1000000` (`PROVED`, exact arithmetic).** For a general weighted non-embedded tail `R_tail(μ)=(12/5)(μx)^{18}/(1-μ x)` (odd) or `/(1-μ^2x^2)` (even):
   - odd: `μ=9/2` is feasible (witness `F_s=3/200,q_s=1001/1000`, margin `6.141×10^{-4}`), `μ=91/20=4.55` is infeasible for all `F_s,q_s` (41 exact intervals); hence **`μ_crit^{odd}∈(4.50,4.55)`** (numeric `4.514895`).
   - even: `μ=23/5=4.6` feasible (margin `1.759×10^{-3}`), `μ=47/10=4.7` infeasible (27 exact intervals); hence **`μ_crit^{even}∈(4.60,4.70)`** (numeric `4.636240`).
   In particular the only currently quoted count-based rate `μ=5` fails for **both** parities at `β_0`, even with the exact `emb3` profile and repaired caps. A valid weighted repair with rate `≤4.50` (odd) or `≤4.60` (even) would close the `0.600203` profile; this remains `OPEN`. At `β_W=11/10` even the explicit positive finite low terms alone (`12Σ_{n≤22}N_p(n)x^n`) exceed `F_s` for all `F_s,q_s` even if every tail is set to zero (83 exact intervals; numerical finite-low ceiling `1.08457`); hence no profile of this functional form can reach crossover `≈2.2`.

4. **Sharp counterexample to unweighted exponential multi-sheet count bounds (`PROVED`, explicit finite combinatorics + exact weights).** For every `m≥2`, the unit-cube support through a fixed link with `k_p=m` on all six faces and any `m`-cycle monodromy on each face admits `(m!)^{12}` admissible link bijections; the dual octahedron is connected, so there are at least `12(m!)^{12}` distinct connected multi-sheet components through a fixed link with `F=6m`. Thus `sup_F N_F^{1/F}=∞`: **no bound `N_F≤C μ^F` with finite `C,μ` can hold unweighted** for multi-sheet components. This proves report's `μ=5` refutation has no count-only repair; any all-order repair must retain the `1/k!`, `2^{cyc}`, and Catalan link-suppression weights. For contrast, exact weighted upper bounds for this cube family at `β_W=0.55` are `1.40×10^{-7}` (`m=2`), `4.36×10^{-10}` (`m=3`), `1.90×10^{-12}` (`m=4`), decaying superexponentially (`5.85×10^{-36}` at `m=12`), so the counterexample family itself is numerically harmless; the obstruction is proof architecture, not positivity.

5. **Consumer bridge / non-circularity (`PROVED` audit).** C07 inputs are fixed-coupling polymer/combinatorial facts only: v4 sheet→support tree identities (quoted), a repaired finite support enumeration (`n≤16` + caps; emb3 counts `n=18,20,22` quoted), and a weighted multi-sheet tail majorant (`OPEN`). C07 does **not** assume `(B°)`, `E`, `(H1)/(H2)`, `BP_loc`, UV/OS transfer, OPE subtraction, or a continuum Hamiltonian. `(M°)`⇒lattice gap is the quoted Round-3/v4 layer. Consumer statements and constants are exported in `tables/consumer_constants.json` and mapped in §4.

---

## 1. Setting and exact objects (`PROVED` definitions; inputs quoted)

From `STRONG_COUPLING_NEW.md` §1 and `SC_SERIES_ROUND3.md`: for a connected sheet component `K` with support `γ_K` (`n=|γ_K|` plaquettes, `k_p=2j_p≥1` sheets, `F=Σ k_p`, links `L(K)`), monodromies `μ_{K,p}`, `w_0(K)=∏_{p∈γ_K} \frac{t_{j_p}}{k_p! 2^{cyc(μ_{K,p})}} ∏_{\ell∈L(K)} c(m_{K,\ell}) 2^{χ(K)}`, `c(m)=2^m/(m+1)!`, `m_{K,\ell}=\frac12Σ_{p∋\ell}k_p`. The Round-3 sufficient inequality is
`S_surf^{1/2}+R_{G2}≤F_s`, `q_s:=q_{eff}(1-F_s)^2>1`, `R_{G2}:=\sup_\ell Σ_{K∋\ell, K∉E_{1/2}} w_0(K)q_{eff}^{n(K)}Ψ^{|L(K)|}`,
plus wrapping `128 F_s T^4 q_s^{-4T}≤1/4097` at `T≥T_0`, which implies `(M°)` for all `T≥T_0` and lattice gap `≥T_0^{-1}\log(63/32)` (quoted v4/Round-3 reduction).

The hybrid profile majorant used in earlier working reports and audited here is, with exact Bessel enclosures (outward `Fraction` series + geometric tail, `src/bessel.py`):
```
S_emb(x) = 48 x^6 + 720 x^10 + 12(90 x^12+1092 x^14+2772 x^16) + 12 κ(μ_117 x)^18/(1-(μ_117 x)^2)   [hyb]
         = 12 Σ_{n∈{6,10,12,14,16,18,20,22}} N_p(n)x^n + 12 κ(μ_117 x)^24/(1-(μ_117 x)^2)             [emb3]
R_low(x) = 108 a_1^6 q_eff^6 Ψ^12 + 3680 u^12 q_eff^12 Ψ^23
           + u^16 q_eff^16(119040 Ψ^31+17920 Ψ^30+(62720/9) Ψ^28)
           + (5200/3) a_1 u^10 q_eff^11 Ψ^20                                  [caps, report repair]
R_tail(μ,x) = (12/5)(μx)^18/(1-μ^2x^2)  [even]  or  (12/5)(μx)^18/(1-μx)  [odd], μ=5 default.
```
`src/profile.py` independently reproduces earlier working reports rows to the printed digits (e.g. `β=0.534` total `0.009201611` even-with-caps; `β=0.55, q_s=101/100` total `0.015439593019` margin `5.60407×10^{-4}`; report `β=0.556, F_s=2/125` total `0.015946662623` margin `5.333738×10^{-5}`).

---

## 2. Certified theorem statements

### Theorem C07-B2-1 (conditional `(M°)` certificate at `β_W=55615/100000`)
**Hypotheses.** (H_tree) quoted v4 sheet→support tree identities (`SC_SERIES_ROUND3`, no `B°/E/mass-gap` input); (H_fin) repaired finite-support census through `F≤16` (including the 36 cap classes/weights of report) and the quoted embedded counts `N_p(18,20,22)=(23508,80480,551408)` with Lemma-117 tail `n≥24`; (H_tail) a valid weighted majorant `R_{G2}≤S_emb^{emb3}+R_low+R_tail(5,even)` for all `K∉E_{1/2}` (in particular a repaired weighted multi-sheet bound; the unweighted count route is impossible by Theorem C07-B2-3).
**Conclusion (`PROVED-CONDITIONAL`).** `(M°)` holds for all `T≥T_0=11608` at `β_W=55615/100000`, with lattice transfer gap `≥T_0^{-1}\log(63/32) ≥ 5.8356204651×10^{-5}`. Exact certificate (`src/certify.py`): `F_s=3/200`, `q_s=1001/1000`, `x=0.144509753819`, `S_emb=0.000521537685`, `R_low=3.977×10^{-7}`, `R_tail=0.014469783683`, total `0.014991719078<0.015` (margin `8.280922×10^{-6}`), wrapping at `T_0=11608` true and at `11607` false; monotonicity `g(T+1)/g(T)=q_s^4(T/(T+1))^4>1` for `T>1/(q_s-1)=1000` gives all `T≥11608`. Exact gap lower bound uses `log(63/32)=2Σ_{k≥0}(31/95)^{2k+1}/(2k+1)` truncated at `k=39`, positive tail.

### Theorem C07-B2-2 (exact profile ceiling and tail-rate brackets)
**a)** (`PROVED`, exact rational subdivision) For the `emb3`+caps+even `μ=5` profile, no `(F_s,q_s)∈(0,1)×(1,∞)` satisfies `S_emb+R_low+R_tail(5)≤F_s` at `β_W=557/1000`. Together with Theorem C07-B2-1 the profile ceiling lies in `[0.55615,0.557]` (numeric `0.55673655`).
**b)** (`PROVED`) At `β_0=600203/1000000`, `μ_crit^{odd}∈(9/2,91/20)` and `μ_crit^{even}∈(23/5,47/10)` (witnesses `F_s=3/200,q_s=1001/1000` feasible at `9/2,23/5`; exact infeasibility at `91/20,47/10`). In particular `μ=5` fails for both parities all `F_s,q_s`.
**c)** (`PROVED`) At `β_W=11/10`, the explicit finite low terms `12Σ_{n∈{6,...,22}}N_p(n)x^n` alone exceed `F_s` for all `F_s,q_s` (zero-tail infeasibility); the finite-low numerical ceiling is `1.08457`. Thus no majorant of this entropy-profile form reaches crossover `≈2.2`.
Method: exact `Fraction` Bessel enclosures; on an interval `[a,b]∋F_s`, `g` decreasing gives `x≥u_lo/g(a)^2` and every term is monotone increasing, so either a lower bound exceeds `b` (prune) or the interval is bisected to width `<10^{-8}`; certificates and interval counts are logged (`logs/certify.log`).

### Theorem C07-B2-3 (no unweighted exponential multi-sheet count bound)
**Statement (`PROVED`).** For each `m≥2`, consider the 12 unit-cube supports through a fixed lattice link, sheet number `k_p=m` on all 6 faces, an `m`-cycle monodromy on each face (one face per plaquette), and arbitrary bijections at each of the 12 cube links between the `m` occurrences of the two incident faces. Every choice yields a connected sheet component (face adjacency = octahedron, connected) through the fixed link with `F=6m`; distinct choices give distinct components. Hence `N_F≥12(m!)^{12}` at `F=6m`, so `sup_F N_F^{1/F}=∞`; no bound `N_F≤Cμ^F` with finite `C,μ` holds for all multi-sheet components. In particular the report `3·5^{F-1}` count has no count-only repair, and report's `F=18` (`m=3`, richer monodromy family) is not an isolated defect.
**Weighted contrast (`PROVED` finite upper bound).** Using `w_0(K)≤4∏_p g_{k_p}` with `g_k≤(β/2)^k/(2(k!)^2)` and Catalan link factor `C_m=(2m)!/(m!(m+1)!)` for summed pairings, the whole `k=m` cube family through a link at `β=0.55` has weight at most `4 g_m^6 C_m^{12}·12((m-1)!)^6`: `1.40×10^{-7}, 4.36×10^{-10}, 1.90×10^{-12}, 7.33×10^{-15}, 5.85×10^{-36}` for `m=2,3,4,5,12`. Thus the obstruction is to unweighted counting, not to a weighted tail lemma (which remains `OPEN`).

### Proposition C07-B2-4 (inherited local ceilings, consumer constants)
Quoted from the report audit (`report/096/097/100/101`, independently reproduced in report by those slots): 78-neighbour cube compatibility polynomial `1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸` (all 8 roots simple real negative, nearest modulus `0.024190252494…`); thresholds `β_KP=1.402595540094`, `β_Shearer=1.404348147438`, `β_clique=1.948815232292`, `β_tree=2.144940249228`, all `<2.2`. These are method ceilings, not no-gos for Wilson. Our exact `u,a_1` enclosures at `β_0=0.600203` match earlier working reports (`u=0.147847987291…`).

---

## 3. What is genuinely new here vs inherited

- **New:** exact conditional certificate at `β_W=0.55615` (margin `8.28×10^{-6}`, `T_0=11608`, exact gap rational bound), improving the report `0.556` row;
- **New:** exact proof of profile infeasibility at `0.557` (tight two-sided bracket `[0.55615,0.557]` with numeric ceiling `0.55673655`);
- **New:** exact tail-rate brackets at `β_0=0.600203` (`μ_crit^odd∈(4.50,4.55)`, `μ_crit^even∈(4.60,4.70)`) and zero-tail low-part infeasibility at `β=1.1`, making precise what a repair of report Lemma 3 would have to supply;
- **New:** all-order unweighted count no-go via the explicit cube `k=m` family plus exact weighted-family decay, separating "count-bound repair impossible" from "weighted tail open".
- **Inherited/checked:** exact Bessel enclosures, κ/μ Lemma-117 constants, earlier working reports row values, 36 cap term, emb3 counts, cube local thresholds.

Errata/qualifications preserved: report Lemma-3 `3·5^{F-1}` count is **false** for multi-sheet components (`COUNTEREXAMPLE`, report; extended here to all `m`); report's `emb3` uses **quoted** `N_p(18,20,22)` not independently re-enumerated; `(FC≤16)` completeness beyond the repaired caps is still `OPEN`; `R_caps` is included in all our numbers; report's `33240` vs `33264` embedded through-link weight is conservative (`33264` used in `S_emb`).

---

## 4. Consumer bridge and public dependency DAG (non-circular)

**Consumer-ready theorem box (copy to consumers).**
> Let `β_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, `T_0=11608`. Assume (i) the v4 sheet→support tree reduction, (ii) the repaired finite-support enumeration through `F≤16` including the 36 cap classes plus quoted `N_p(18,20,22)` and Lemma-117 `n≥24` tail, and (iii) the weighted multi-sheet tail majorant `R_{G2}≤S_emb^{emb3}+R_low+R_tail(5,even)`. Then `(M°)` holds for all `T≥11608` and the SU(2) lattice transfer gap is at least `5.8356204651×10^{-5}` at this fixed coupling. All constants are in `tables/consumer_constants.json`; exact decisions are replayable by `python3 src/certify.py` and `python3 src/bridge_checks.py`.

**DAG edges (explicit, no circularity):**
- `C07 polymer lemma (H_tree+H_fin+H_tail) → (G2-rest) → (M°) at fixed β_W≤0.55615 → lattice gap (quoted v4/Round-3 Theorem 12 layer)`. Arrows are one-way; no consumer feeds back into the proof of (H_tree)/(H_fin)/(H_tail).
- **C06 (adaptive truncation/tail-majorant engine):** needs a valid weighted multi-sheet tail; our brackets say for `0.600203` the weighted rate must satisfy `μ≤4.50` (odd) or `≤4.60` (even), and `μ=5` fails. The exact Bessel enclosure and `prove_infeasible` interval-subdivision engine are reusable.
- **C05 (zero-free to `B°`/tuned box):** C07 supplies only a fixed-coupling strong-coupling `(M°)` window `β_W≤0.55615` and no zero-free transfer to tuned coupling. It cannot be used as a tuned-box `(B°)` input without a new continuation theorem; constraints remain `β_W=0.55615` versus crossover `≈2.2` (ratio `3.956`) and v4 tuned `β_N≥e^{20}/2=2.4258×10^8` (ratio `4.36×10^8`).
- **C08 (constructive RG, `(CF)_SN`, terminal landing):** independent route; C07 assumes no RG/CF_SN input. If C08 proves a stronger positivity/recoupling theorem, it supplies an independent check, not a proof of C07's `(H_tail)`.
- **C16/C17/C18/C19 (existence/UV/OS/OPE):** C07 touches none of UV-OS transfer, Balaban/Smith inputs, `L10`, weighted `I1/I2`, OPE subtraction, Ward/F3, or reconstruction. `(M°)` is a finite-torus lattice datum, not a continuum QFT; fixed-spacing strong-coupling window does not imply continuum existence or a continuum mass gap.
- **C23/Lean & F1/F2:** the certified core is finite exact rational arithmetic plus a finite wrapping integer power comparison and a finite positive rational series lower bound for `log(63/32)`; it is a suitable rational-core Lean target conditional on the named hypotheses, with no `sorry` hidden in arithmetic.
- **Non-circularity check (audit result):** no use of `(B°)`, `E`, `(H1)`, `(H2)`, `BP_loc`, `M2`, UV/OS, OPE, or continuum spectral convergence in C07; `(M°)⇒gap` is a consumer implication only. Any public claim treating `0.55615` as an actual-Wilson/Clay step is an overclaim and is rejected here.

**Public-safe constant table:** `table` fields in `tables/consumer_constants.json`: `β_W=11123/20000`, `F_s=3/200`, `q_s=1001/1000`, `total=0.014991719078`, `margin=8.280922×10^{-6}`, `T_0=11608`, `gap_lower=5.8356204651×10^{-5}`, profile ceiling bracket `[11123/20000, 557/1000]` with numeric `0.55673655`, tail brackets `[(9/2,91/20),(23/5,47/10)]`, finite-low zero-tail infeasible `β=11/10` (numeric ceiling `1.08457`).

---

## 5. Reproduction and files

```
cd the working archive
/usr/bin/python3 src/bessel.py 539/1000        # exact u,a1 enclosures
/usr/bin/python3 src/scan.py                   # float screening only (labelled NUMERICAL)
/usr/bin/python3 src/certify.py                # exact certificates A-E, logs/certify.log
/usr/bin/python3 src/bridge_checks.py          # consumer JSON + exact assertions, logs/bridge.log
```
Key logs: `logs/certify_stdout.log`, `logs/certify.log`, `logs/scan.log`, `logs/bridge.log`, `logs/tighten.log`, `logs/tighten2.log`; table `tables/consumer_constants.json`.

**Labels (stated once):** `PROVED` - exact Bessel enclosures, profile infeasibility at `0.557`, tail-rate brackets at `β_0`, zero-tail low-part infeasibility at `11/10`, cube `k=m` unweighted count no-go and weighted upper bounds, arithmetic core of C07-B2-1. `PROVED-CONDITIONAL` - `(M°)`/lattice-gap conclusion of C07-B2-1 conditional on (H_tree), (H_fin), (H_tail). `COUNTEREXAMPLE` - unweighted `3·5^{F-1}`/finite-μ count bounds for multi-sheet components. `OPEN` - valid weighted all-order multi-sheet tail majorant, `(FC≤16)` completeness beyond repaired caps, independent enumeration of `N_p(18,20,22)`, `0.600203` closure, crossover continuation, all actual 4D SU(2) Wilson weak-coupling/Clay targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
