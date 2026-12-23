# report (C07 E2) - Machine-checkable exact-rational certificates for the parity (G2-rest) polymer frontier, local ceilings, and a new F=16 cap shell

**Slot:** report · **Campaign:** C07 (non-KP polymer positivity beyond the local ceiling) · **Role:** E2 computation/certification.
**Files in this slot:** `cert_engine.py`, `run_certificates.py`, `finalize.py`, `lemmas.py`, `caps_ext.py`, `caps16_cert.py`, `endpoint_check.py`; outputs `logs/certificates.json`, `logs/lemmas.json`, `logs/caps_ext.json`, `logs/caps16_cert.json`, `logs/endpoint_caps16.json`, `logs/summary.txt`, `tables/certified_ceilings.csv`, `tables/points.csv`. Pure Python 3 stdlib (`fractions.Fraction`), no floats in any decision.

## 0. Results

1. **Exact rational ceiling brackets (5 profile models, `PROVED` exact arithmetic).** For the formal parity hybrid entropy functional of the `(G2-rest)` frontier (embedded terms `S_emb` + exact low-weight non-embedded terms `R_low` + 5-choice/even tail `R_tail`, parameters `(β,F_s,q_s)`, monotone increasing in `q_s` and `F_s`), monotonicity in `q_s` reduces infeasibility to `q_s=1`; exact rational Bessel enclosures (`M=28`, positive-term series + geometric tail) and adaptive rational interval subdivision over `F_s∈(0,1)` certify:

| model | feasible rational point (exact margin) | exact infeasible β (boxes/leaves) | exact bracket | float ceiling |
|---|---|---|---|---:|
| `F1_old16_par18` (S≤16 legacy 90/2772, par R18) | β=0.553940, Fs=189/12500, qs=1.000001: **+3.2599e-5** | 0.554070 (257/129) | [0.553940, 0.554070] | 0.5540031 |
| `F1_new16_par18_caps` (corrected 80/2728 + caps, par R18) | β=0.553940, Fs=189/12500: **+3.2524e-5** | 0.554070 (257/129) | [0.553940, 0.554070] | 0.5540030 |
| `F3_emb22_par18_caps` (emb through 22, par R18) | β=0.556670, Fs=3/200: **+3.4218e-5** | 0.556800 (263/132) | [0.556670, 0.556800] | 0.5567366 |
| `F4_emb22_par24_caps` (emb through 22, par R24) | β=0.600150, Fs=29/2500: **+2.8708e-5**; also β=0.600203, Fs=0.01157, qs=1.000001: **+3.2497e-6** | 0.600280 (219/110) | [0.600150, 0.600280] | 0.6002104 |
| `F5_emb22_nopar24_caps` (odd tail R24) | β=0.587800, Fs=287/25000: **+3.3881e-5** | 0.587930 (241/121) | [0.587800, 0.587930] | 0.5878696 |

   Every infeasibility certificate is a complete finite tree: on each leaf `[a,b]`, the exact lower bound `total_lo(a)` (using `u_lo(β)` and `q_s=1`, valid since the functional is increasing in `F_s` and `q_s`) exceeds `b`, or the tail diverges (`5x≥1` or `μx≥1`). This turns report's numerical scan (`0.55400/0.55674/0.60021/0.58781`) into certified brackets and proves the parity functional's exact local ceiling lies in `(0.55394,0.55407]` (F1), `(0.55667,0.55680]` (F3), `(0.600150,0.600280]` (F4), `(0.587800,0.587930]` (F5). **Consequence:** parity + exact embedded data through 22 cannot reach `0.600203` unless the 5-choice non-embedded tail starts at `F≥24` (F4); with `R_tail` from `F=18` the ceiling is `≤0.55680`, and with data through 16 only `≤0.55407`. All are method-scoped local ceilings, not universal no-gos.

2. **Boundary witnesses at the first-strip endpoint (`PROVED` exact arithmetic).** For F4 (`R_tail` from 24, parity), an explicit rational certificate passes at β=`600203/1000000` exactly: `Fs=1157/100000`, `qs=1000001/1000000`, exact upper-bound margin `+3.2453e-6` including both cap shells (`R_caps` F=12 and new `R_caps16` F=16, whose exact upper bounds at this point are `≤9.28e-8` and `≤3.69e-9`). Thus the formal F4 functional crosses `0.600203` with exact margin ~`3.2e-6`, not merely numerically. This remains conditional on the imported shell counts/tail lemmas (below).

3. **New exact F=16 cap shell (`PROVED` finite enumeration on all ≤3-cube-filled embedded spheres; residual completeness `OPEN`).** Extending report's F=12 cap census (`n=10` spheres) to all embedded closed spheres obtainable as boundaries of ≤3-cube link-connected animals (9180 animals, exact translation classes):
   - `n=10`: 36 embedded translation classes, 36 cap supports, `conn_w=260/27` each, `L=20`, aggregate through-link `(L/4)·conn_w = 5200/3` - reproduces report exactly (independent enumeration plus imported exact sheet evaluator).
   - `n=12`: 32 of 40 embedded translation classes present; **0 caps** found.
   - `n=14`: 444 embedded translation classes present; **888 cap supports** (canonical `γ∪{q}`, `q` doubled), every one with `conn_w=260/27`, `L=28` links, aggregate `(L/4)·conn_w = 538720/9`.
   These F=16 multi-sheet components (`14` single-sheet plaquettes + one doubled cap, total sheet weight `F=16`) are a shell not included in report's `R_caps` term. Exact new activity term: `R_caps16 = (538720/9) a_1 u^{14} q_eff^{15} Ψ^{28}`. Exact rational upper bounds: `≤1.4148e-9` at the β=0.556 certificate, `≤1.3660e-9` at 0.55, `≤3.6902e-9` at 0.600203. Adding it leaves all feasibility certificates positive (`0.556` margin `5.3346e-5`; endpoint margin `3.2453e-6`). Completeness of the cap census against the 8 remaining `n=12` and 24 remaining `n=14` classes (4-cube-only) is `OPEN`; the shell-size scaling makes their total smaller than the quoted margins by orders of magnitude, but no completeness proof is claimed.

4. **Exact Bessel/sheet-factor checks and errata sensitivity (`PROVED` finite exact).** Exact rational enclosures at β=`600203/1000000` give `u=I2/I1∈[0.147847987291,0.147847987291]` (matches report), `a1=I3/I1∈[0.014680117953,…]`. Exact sheet factors `h(k)=ρ(k)/u^k` are bounded at β=0.600203 by `h(2)≤0.755529`, `h(3)≤0.424088`, `h(4)≤0.187740` (and at 0.556 by `0.754757/0.423045/0.186970`), tightening report's quoted `0.76117/0.42917/0.19056` at 0.6. Exact Stirling identity `Σ_{μ∈S_k}2^{-cyc(μ)}=(2k-1)!!/2^k` verified for `k=1..8`. Multi-sheet counterexample integers re-verified: doubled cube `12·4096=49152>3·5^5=9375`; tripled cube `12·(6·3·2^5)·6^12=15,045,919,506,432>3·5^17=2,288,818,359,375`. Corrected translation-deduplicated embedded counts `N_p(12,16)=(80,2728)` (report/100) vs stale `(90,2772)` used in earlier working reports code: at the report β=0.556 point (`Fs=2/125, qs=1001/1000`, F3 emb22 through 22, parity R18, caps), exact margin is `+5.334773e-5` with corrected counts vs `+5.333738e-5` with stale counts; the correction only enlarges the margin (erratum confirmed, conservative). The exact β=0.55 margin is `+5.604171e-4`; `R_caps` upper bound at 0.556 is `≤9.2783e-8`.

5. **Corruption tests (all pass).** `finalize.py` runs 8 verifier corruption tests: feasible verifier accepts the exact base certificate (`+3.252e-5`) and rejects β above ceiling (`−5.120e-5`), perturbed `F_s`, parity-flipped model, tail start 12, and `q_s=1000`; infeasibility verifier accepts β=0.55407 (257 boxes) and rejects β=0.5539 below ceiling (unresolved feasible box after 202 boxes). A separate corruption test on Bessel enclosures is implicit: all decisions use rational `lo/hi`; replacing `u_hi` by `u_lo` leaves lower-bound certificates valid and can only enlarge margins.

## 1. Machine-checkable definitions and reproduction

Exact engine `cert_engine.py`: Bessel `I_n(β)=Σ_m (β/2)^{n+2m}/(m!(m+n)!)` evaluated in `Fraction`; partial sum is a lower bound, tail bounded by `next_term/(1−r)` with `r=(β/2)^2/((M+1)(M+n+2))<1/2` (`M=28`); `u=I2/I1`, `a1=I3/I1` intervals by monotone quotient. Model functional (F3/F4/F5):
`Φ = 12 Σ_{n∈Sset} N_p(n)x^n + 12κ(μx)^{s}/(1−(μx)^2) + R_low + R_tail`,
with `q_eff=q_s/(1−F_s)^2`, `Ψ=1/(1−2F_s/3)`, `x=u q_eff Ψ^2`, `κ=123770063698302504051/212480000000000000000`, `μ=20000/4731`, `R_low=108 a1^6 q_eff^6 Ψ^12 + 3680 u^12 q_eff^12 Ψ^23 + u^16 q_eff^16(119040Ψ^31+17920Ψ^30+(62720/9)Ψ^28) + caps`, `caps = (5200/3)a1 u^10 q_eff^11 Ψ^20` (optional `caps16=(538720/9)a1 u^14 q_eff^15 Ψ^28`), `R_tail=(12/5)(5x)^r/(1−(5x)^2)` (parity, `r=start_R`) or `/(1−5x)`. `Sset` is `{6,10,12,14,16}` (F1) or through 22 (F3-F5), `s=18` or 24.

Reproduce from this slot (pure stdlib; run in slot dir):
```
python3 run_certificates.py   # ~7 min: float bracket search + exact Fraction subdivision -> logs/certificates.json, tables/*.csv
python3 finalize.py           # key points, endpoint witness grid, 8 corruption tests
python3 lemmas.py             # Bessel/h(k)/Stirling/counterexample/caps arithmetic -> logs/lemmas.json
python3 caps_ext.py           # exact <=3-cube cap census (L,M,cap classes) -> logs/caps_ext.json (~100 s)
python3 caps16_cert.py        # exact R_caps16 bounds and amended margins
python3 endpoint_check.py     # full endpoint margin with both cap shells -> logs/endpoint_caps16.json
```
All decisions use `Fraction`; float values appear only as diagnostic search brackets and printed displays.

## 2. Claim ledger and labels

- Exact ceiling brackets for F1/F3/F4/F5 models, exact endpoint feasibility point, exact Bessel/sheet-factor/Stirling/counterexample arithmetic, corruption-test outcomes: **`PROVED` exact finite rational computation** (method-scoped to the stated profile functional and named imported terms).
- F=12 cap aggregate `5200/3` and F=16 cap aggregate `538720/9` (888 classes) for all embedded spheres obtainable from ≤3-cube fillings: **`PROVED` finite enumeration on that class**; completeness against 4-cube-only embedded spheres (`8` at n=12, `24` at n=14) is **`OPEN`**; F=18+ non-embedded shell counts remain **`OPEN`**.
- `β=0.556`/`0.55`/`0.600203` certificates remain **`PROVED-CONDITIONAL`** on the imported low-weight/shoulder formulas (corrected embedded table through 22, earlier working reports seam+caps, κ/μ embedded tail) and on an all-order multi-sheet tail lemma (report's `3·5^{F-1}` counterexamples still refute the naive tail; `R_tail` is the single-sheet 5-choice/even bound only). Actual 4D SU(2) Wilson strong-coupling continuation / mass gap: **`OPEN`**; no top-tier/a candidate result or Clay claim. Credit: report (seam data), earlier working reports/report (profile & counterexamples), report (translation-deduplicated embedded counts/support audit), report (0.556 point, 36 F=12 caps, exact sheet evaluator), report (parity lemma and numerical ceilings). No external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
