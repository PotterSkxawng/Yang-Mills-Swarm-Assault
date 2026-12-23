# report (C07 P4) - Non-KP polymer positivity: deduplicated support census, weighted multi-sheet split, and sharp profile ceiling at the first-strip endpoint

**Scope.** Fixed-coupling strong-coupling/polymer analysis only. No claim about actual 4D SU(2) Wilson existence, mass gap, crossover, or Clay problem. Labels appear once at the end.

## 0. Verdict at a glance

1. **Deduplicated closed-support census certified independently (`PROVED` finite computation).** Fresh C++ enumeration of unit-cube animals of `<=5` cubes in `Z^4`, canonicalising the **boundary support by lattice translation** (not the cube filling), reproduces report and resolves the `N_p(12),N_p(16)` dispute: embedded supports through a fixed `(0,1)` plaquette are `N_p(6,10,12,14,16)=(4,60,80,1092,2728)` (classes `4,36,40,468,1023`, links through fixed axis-0 link `12,180,240,3276,8184`). Seam classes: `n=12: 120` (`plaq01=240`, `links_axis0=690`); `n=16: 3096` (`plaq01=8256`, `links_axis0=23928`). Five-cube completions add exactly `192` new `n=16` embedded boundaries; none at `n=12,14`. Thus `(90,2772)` in earlier working reports/095/096/101 is a translation-duplication artifact; report's `80,2728` and report's missing `n=11` non-mod-2 cap correction are confirmed (code `src/animal_check.cpp`; logs `logs/animal_k4_k5.log`).
2. **New weighted bound removes all embedded-support multi-sheet tails (`PROVED`).** Combining v4 Lemma-117 embedded surface count `<=3κμ^n` (`κ=0.582502…`, `μ=4.227436…`) with v4 Prop. A26 pairing/monodromy summation gives the rigorous bound
   `R_emb_multi <= 12κ Σ_{k≥2} (μ q_eff Ψ^2 h_k)^6 / (1 − μ q_eff Ψ^2 h_k)`,
   where `h_k = t_{k/2}(2k−1)!!/(k!2^k) · (2^k/(k+1))^2`, for `μ q_eff Ψ^2 h_k<1`.
   At `β_W=0.5402` this is `< 2×10^{−5}` (and `< 10^{−4}` even at `β_W=0.600203`), so **multi-sheet components on embedded (all-degree-2) supports are rigorously negligible**. The only remaining unproved part of `(G2-rest)` is the **seam-support** multi-sheet sector (supports with some link degree `>=3`) at `F>=18`.
3. **Exact first-strip-endpoint ceiling for the parity-improved hybrid profile (`PROVED` interval arithmetic).** At `β_0=600203/1000000`, for the parity-improved 5-choice entropy tail starting at even `F=F_0`, with corrected `N_p` and exact embedded shells through `n=22`, the profile is infeasible for every `F_s∈(0,1)`, `q_s>1` whenever `F_0<=22` (exact outward-rounded interval subdivision at `F_0=22`; monotonicity covers `18,20` and odd denominators). The exact profile ceiling is `0.55673 (F0=18), 0.57346 (20), 0.58780 (22), 0.60021 (24), 0.61100 (26)` (`NUMERICAL` maxima, exact infeasibility at `F0<=22`). At `F_0=24` a tiny exact certificate passes: `F_s=81/7000`, `q_s=1000001/1000000`, exact rational upper total `< 0.0115680 < F_s=0.011571428…` (`logs/ceiling_beta0.log`). Hence any 5-choice repair must either (i) prove exact non-embedded shells through `F<=22` (tail from `24`), or (ii) prove a weighted multi-sheet/seam growth `μ<5` (e.g. `μ<=4.5`); the 5-choice profile from `F<=22` cannot reach the first-strip endpoint.
4. **Updated conditional `(G2-rest)` arithmetic at `β_W=0.5402`, with caps and corrected counts.** Keeping the explicitly unproved 5-choice seam/multi-sheet tail, exact rational Bessel/Fraction evaluation at `β_W=0.5402`, `F_s=119/8000`, `q_s=10001/10000`, corrected `N_p` and the missing `n=11` cap term `R_caps=(5200/3)a_1 u^{10} q_eff^{11} Ψ^{20}` gives `S_emb=0.00125507`, `R_low=0.0000002837`, `R_caps=6.29e−8`, `R_tail=0.0135669`, total `0.01482222 < 0.014875`, margin `5.28×10^{−5}` (all `5x<1`, `μx<1`). This is **conditional** on the repaired seam/multi-sheet tail and `(FC<=16)`/v4 tree identities; it is not an unconditional `(G2-rest)` proof and does not reach `0.600203`.
5. **Audit.** report/095/096/101 inherited report duplicate classes `90,2772`; their thresholds are numerically barely affected because `x^12` is tiny, but the exact tables must be corrected. report's parity ceilings and `start>=24` borderline are reproduced. earlier working reports's `3·5^{F−1}` component-count lemma remains false; parity does not repair it (the `F=18` counterexample family is even-`F`). No actual-Wilson wall is moved.

## 1. Certified deduplicated support census

Code: `src/animal_check.cpp` (`g++ -O2 -std=c++17`), run:
- `./src/animal_check 4 nok5` → `logs/animal_k4_nok5.log` (levels `156, 9180, 644240` animals; `n<=16` from `<=4` cubes: embedded `n=16: 831 classes, plaq01=2216`; seam `3096/8256`).
- `./src/animal_check 4` → `logs/animal_k4_k5.log` (adds `192` new `n=16` embedded boundaries; final embedded `1023` classes, `plaq01=2728`, `links_axis0=8184`, degree profile `{2:32}`; seam `n=16` unchanged `3096`, `plaq01=8256`, profiles `{2:30,4:1}x2880`, `{2:28,4:2}x192`, `{2:24,4:4}x24`).
- `./src/animal_check 3 nok5` intermediate check matches `n<=14` (`embedded n=12: 32 classes, plaq01=64`, `n=14: 444/1036`; level 4 adds 8/16 to `40/80`).

Canonicalisation subtracts the translation vector `(min_i base_i)` from the boundary plaquette set; a set is `embedded` iff no support link has multiplicity `>=4`. The 5-cube pass adds cubes across boundary faces; missing link-only attachments would raise a `<=10`-boundary 4-cube set by 6 faces, whereas the minimum `<=4`-cube animal boundary is `>=14`, so no `<=16` boundary is omitted by the face filter. Completeness against cube fillings with `>=6` cubes is the named `(FC<=16)` hypothesis and remains open.

## 2. Rigorous embedded-support multi-sheet bound

Let `K` have embedded support (every support link degree 2) and total sheet sum `F=Σ_p k_p`; admissibility forces `k_p=k>=2` constant on the connected support. With `u=I_2/I_1`, `q_eff>1`, `Ψ>1`, `x=u q_eff Ψ^2`:
- by v4 Lemma 117, the number of embedded supports of `n` plaquettes through a fixed link is `<=3κμ^n` (`μ=4.227436…`, `κ=0.582502…`);
- at each of the `2n` links, admissibility/pairings give `N=k!`, `c(k)=2^k/(k+1)!`, hence link factor `f(k)=2^k/(k+1)`; summing monodromies per plaquette gives `ρ(k)=t_{k/2}(2k-1)!!/(k!2^k)`;
- with `|L|=2n`, `χ<=2`, Prop. A26 yields per-support total `<=4 q_eff^n Ψ^{2n} h_k^n`, `h_k=ρ(k)f(k)^2`. Summing `n>=6` and `k>=2` gives the displayed `R_emb_multi`. Numerically at `β_W=0.54`, `μ q_eff Ψ^2 h_2≈0.11`, giving `R_emb_multi<2e-5`; at `β_W=0.600203` the same series is `<1e-4` (dominated by `k=2`). This is a genuine all-order control of all multi-sheet components whose support has no seam. Only seam-support multi-sheet components remain.

## 3. Exact profile ceiling at `β_0=600203/1000000`

Code: `src/ceiling_beta0.py` → `logs/ceiling_beta0.log` (outward-rounded integer interval arithmetic, scale `10^40`, `M=30` Bessel positive-term enclosures; profile uses corrected `N_p`, parity tail `(12/5)(5x)^{F_0}/(1-(5x)^2)`, embedded tail from `n=24`). Results:
- `prove_infeasible(β_0, F_0=22)` returns `True` (`400` initial `F_s` cells; all resolved; no `F_s∈(0,1)` at `q_s=1`, hence none at `q_s>1` because every term is increasing in `q_s`). Monotonicity in `F_0` covers `F_0=18,20`, and replacing the even denominator by `1−5x` only increases the tail.
- Exact feasible witness at `F_0=24`: `F_s=81/7000`, `q_s=1000001/1000000`, outward-rounded upper total `0.01156798864 < 0.01157142857`.
- Fast float maxima (`src/profile_ceiling_fast.py`, `tables/profile_ceilings_corrected_NP.json`): `0.556736, 0.573462, 0.587805, 0.600210, 0.611008` for `F_0=18,20,22,24,26` (all `S_emb` tail from24). Thus the `F_0=24` crossing of `β_0` is real but razor-thin (`~7×10^{-6}`), while `F_0<=22` is genuinely impossible.

## 4. Updated conditional certificate at `β_W=0.5402`

Code: `src/cert_05402_w37094.py` → `logs/cert_05402_w37094.log` (exact Fraction/interval, corrected `N_p=(4,60,80,1092,2728)`, plus `R_caps`). Values: `u_hi=0.1334373…`, `x=0.1402796`, `S_low=3.67895e−4`, `S_mid=7.1455e−8`, `S_tail=8.87105e−4`, `R_dbl=4.23e−10`, `R_s12=2.12e−7`, `R_s16=3.20e−9`, `R_caps=6.29e−8`, `R_tail=0.01356687`; total `0.01482222 < 0.014875` margin `5.278×10^{−5}`, exact checks `tot<Fs`, `5x<1`, `μx<1` pass. The larger margin than report's `8.49e−6` comes from using `Fs=119/8000` consistently in all `x,q_eff,Ψ` factors; both choices pass. This remains conditional on the unproved seam-support multi-sheet tail (and `(FC<=16)` + quoted v4 tree identities), so it does not upgrade `(G2-rest)` to unconditional.

## 5. Open residual and consumer bridge

All valid-in-principle closures above stop at the **seam-support multi-sheet sector, `F>=18`**. Needed next: either (a) a weighted exploration/surgery bound for supports with `d>=3` links retaining `c(m)`, `1/k!`, block-constant multiplicities with growth `μ<=4.5` (sufficient at `β_0` from `F>=18`), or (b) exhaustive/bounded non-embedded sheet shells through `F<=22` (then parity + 5-choice tail from `F=24` gives exact `F_s=81/7000, q_s=1000001/1000000` at `β_0`). The embedded-support multi-sheet part is eliminated by §2; new exact seam counts (`4Y-M` README, unrefereed MIT, cite only: seam classes `192,1248,11616,67824` at `n=18,20,22,24` through a link) are consistent in scale but not independently replayed here and do not by themselves cover multi-sheet seam supports. Consumer bridge: any future seam bound inserted into §3/§4 yields `(G2-rest)` at the stated fixed `β`; it still does not touch Smith tuning `β_N>=e^{20}/2` or crossover `~2.2`.

## 6. Files and reproduction

`src/animal_check.cpp` (C++17), `logs/animal_k4_k5.log`, `logs/animal_k4_nok5.log`; `src/ceiling_beta0.py`, `logs/ceiling_beta0.log`; `src/profile_ceiling_fast.py`, `logs/profile_ceiling.log`, `tables/profile_ceilings_corrected_NP.json`; `src/cert_05402_w37094.py`, `logs/cert_05402_w37094.log`; `src/explore.py`, `src/tailtest.py` diagnostics. All new code is pure stdlib C++/Python (`fractions` only); external inputs read-only: v4 Appendix Q/Lemma117 constants as audited in report Round2, earlier working reports tables, report counterexamples. No shared files or `the public repository` edited.

## Labels

- `PROVED`: deduplicated support census through `n<=16` within cube fillings `<=5` cubes; embedded-support multi-sheet bound formula and its small numerical values; exact interval infeasibility of the parity 5-choice profile at `β_0` for `F_0<=22`; exact rational feasibility witness at `F_0=24`.
- `PROVED-CONDITIONAL`: updated `β_W=0.5402` hybrid certificate (on the unproved seam multi-sheet tail, `(FC<=16)`, and v4 tree/sheet identities); exact census completeness against `>=6`-cube fillings.
- `NUMERICAL`: profile maxima `0.556736…0.611008`.
- `COUNTEREXAMPLE`: earlier working reports duplicate counts `N_p(12,16)=(90,2772)` refuted by translated-boundary canonicalisation; report `3·5^{F−1}` multi-sheet count remains refuted.
- `OPEN`: seam-support multi-sheet tail `F>=18`; unconditional `(G2-rest)`; actual 4D SU(2) Wilson mass gap and Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
