# report - Exploitation reserve C07/C08: seam/excess-discounted (G2-rest) cluster tail and certified beta=0.56 window

**Slot:** report (Exploitation Reserve, C07/C08) · **Date:** 2026-12-23 · **Workdir:** `working archive/report/`
**Code/logs:** `exact_cert2.py` → `cert_056.log`, `checks.py` → `checks.log` (**13 PASS / 0 FAIL**), `ref_opt_fast.py` → numeric ceiling scan; combinatorial search scripts `search_tetra.py`, `search_tetra_anneal2.py` with logs. Pure Python 3 stdlib, exact `Fraction` decisions; no shared-file or `public repository` edits.

## 0. Results

1. **New component-discount lemma (`PROVED`, algebra).** In report's unfolding `U=Σ(π,id)` of a connected sheet component `K` (`F` faces, support `n` plaquettes), every connected component `C` of `U` (`f` faces, `n_C` distinct support plaquettes, `m_l` link pair multiplicities) is one of:
   - **(E) embedded single-sheet** (`e:=f−n_C=0`, every link `m_l=1`), with component weight `≤x^f`; or
   - **(N) non-embedded**, with component weight `≤(2/3)x^f` (indeed `≤[(4/9)/(q_eff Ψ²)]^e x^f≤(4/9)x^f` when `e≥1`, and `≤(2/3)x^f` for single-sheet seam `e=0`).
   Here `x=u q_eff Ψ²`, `u=I₂/I₁`, `q_eff=q_s/(1−F_s)²`, `Ψ=(1−2F_s/3)^{-1}`. The proof uses only `c(m)=2^m/(m+1)!≤(2/3)^{m−1}`, `2^F−n` link counting (report excess-sheet discount), parity `F` even, and the fact that a single-sheet seam link has even degree `≥4` (`m_l≥2`, hence at least one `c(m_l)≤2/3` factor). Embedded single-sheet support counts are bounded by `3κ μ^f` (v4 Lemma 117 / report, `κ=0.582502182…`, `μ=4.227436…`).

2. **Refined finite fixed-point bound (`PROVED` given report's imported v4 A14/submultiplicativity).** For `f≥18`, replace the 5-choice tail of report by the split bound
   `N_component_weight(f) ≤ 4·[3κ(μx)^f + (2/3)·3·5^{f−1}x^f]`,
   and in the rooted-cluster generating function `S(z)` replace the `f≥18` tail by
   `3κ(μxz)^{18}/(1−μ²x²z²) + (2/3)·(3/5)(5xz)^{18}/(1−25x²z²)`.
   With `T_hi` any rational satisfying `S((1+T_hi)²)≤T_hi` and `T_hi≥S(1)`, the disconnected-unfolding contribution is bounded by `R_disc=4(T_hi−S(1))`; connected unfolding tail by `S_emb + (2/3)R_tail`. All inequalities are exact outward `Fraction` Bessel enclosures (`M=32`) and exact rational comparisons.

3. **Certified window at `β_W=14/25=0.56` (`PROVED-CONDITIONAL`, exact arithmetic).** At `β=14/25`, `F_s=33/2500=0.0132`, `q_s=1000001/1000000`:
   | quantity | exact upper value |
   |---|---:|
   | `u_hi`, `a1_hi` | `0.1382057876`, `0.0128158030` |
   | `x_hi` | `0.1444593965` |
   | `S_emb` | `0.0019951112` |
   | `R_low` (doubled cube, seams12/16, caps, n11) | `0.0000076406` |
   | refined connected tail `(2/3)R_tail` | `0.0095789024` |
   | `S(1)`, `T_hi`, `R_disc=4(T_hi−S(1))` | `0.0028993323`, `0.0032975999`, `0.0015930702` |
   | total | `0.0131747245 < 0.0132` |
   | **exact rational margin** | **`2.52755×10^{-5} > 0`** |
   Exact `Fraction` sign check passes (`cert_056.log`, `pass_exact=true`, `fixed_ok=true`). This beats report's repaired `β=0.55` certificate and crosses its stated `0.556` row that had failed after adding `R_disc`; it is a fixed-coupling strong-coupling polymer statement only.

4. **Audit of report and constants.** (i) report's `N_ℓ(12)=51302` includes only `+500` allowance for n=11 caps, whereas the 36 cap supports through a fixed link have `16` pairings × `180` rootings = `2880` candidate connected-unfolding maps; we replace it by the safe `N_12=1650+49152+2880=53682`, and still pass. (ii) At report's own point (`F_s=7/500, q_s=2001/2000`) exact Bessel enclosures with minimal `T_hi≈0.003164` give margin `≈1.76×10^{-4}` (their printed `3.11×10^{-5}` came from coarse `x` rounding `0.14239839` and `T_hi=0.0032`); no failure, only margin under-reporting. (iii) Exact constants `κ=123770063698302504051/212480000000000000000`, `μ>20000/4731`; `u` exact; `ρ(a+b)≤ρ(a)ρ(b)` checked for `1≤a,b≤24` at `β=0.539,0.556,0.56`. (iv) The refined certificate is conditional on the same finite `F≤16` census and quoted v4 sheet/tree inputs as report; replacing the uniform `(2/3)` nonembedded factor by `≈0.425` for true multisheet components is the next numerical gain but needs separate map counts.

5. **C08 bridge scouting (`NUMERICAL` negative search, not a theorem).** Extending all stored `2^4` closed supports (`weight≤10`) by one-plaquette closure iteratively to weights `11..16` yields new support counts `(3840,4032,3840,2688,768,48)` and **zero** supports with profile `{2:2f−6,3:4}` and tetrahedral 4-trivalent-link incidence; stochastic searches on `3^4`/`4^4` found only the 3-block `n=11` cap geometry (`[5,5,1]`, all four trivalent links among the same 3 blocks). No lattice-embeddable negative spin-network activity found; global sign `I(A;β)≥0` remains `OPEN`.

## 1. Proof of the component-discount lemma

Let `C` be a connected component of the unfolded square-map `U=Σ(π,id)`: a closed connected square-tiled surface with `f(C)` faces, `n_C` distinct support plaquettes, and link pair multiplicities `m_l^{(C)}` (half the number of square edges of `C` mapping to lattice link `l`). Let `e=f(C)−n_C`.

- For every link used by `C`, `m_l^{(C)}≥1`; `Σ_l m_l^{(C)}=2f(C)` and `|L(C)|≤2n_C`. Since `c(m+1)/c(m)=2/(m+2)≤2/3`, `c(m)≤(2/3)^{m−1}`.
- If `e≥1`: `∏_l c(m_l)≤(2/3)^{2f−|L|}≤(2/3)^{2f−2n_C}=(4/9)^e`. Using `ρ(k_p)≤∏_C ρ(k_{p,C})` submultiplicativity, `q_eff^{n_C}≤q_eff^{n_C}` and `Ψ^{|L|}≤Ψ^{2n_C}` gives component weight `≤u^f(4/9)^e(q_eff Ψ²)^{n_C}=x^f[(4/9)/(q_eff Ψ²)]^e≤(4/9)x^f` (since `q_eff Ψ²>1` for all `F_s∈(0,1), q_s>1`). In particular `≤(2/3)x^f`.
- If `e=0`, every face maps to a distinct support plaquette (single-sheet, `f=n_C`). If `C` is not embedded, some lattice link has degree `≥3`; since all faces are single-sheet the link occurrence count equals that degree and must be even, so degree is `4` or `6` and some `m_l≥2`. Then `∏_l c(m_l)≤(2/3)^{2f−|L|}≤2/3`, giving weight `≤(2/3)x^f`. If all links have degree 2 (`m_l=1`), `C` is an embedded single-sheet support and number of such maps through a fixed link is `≤3κμ^f` (v4 Lemma 117, as used in report).

Combining, for every `f≥18` (parity even):
`sum_{C through fixed link, f(C)=f} weight(C) ≤ 3κ(μx)^f + (2/3)·3·5^{f−1}x^f`,
and the global factor `4` from the v4 A14 join/surgery bound gives the `4·[…]` connected-unfolding contribution. The rooted component-cluster bound `T≤S((1+T)^2)`, `R_disc=4(T−S(1))` is exactly report's, with the refined `S(z)`; any rational `T_hi≥S(1)` satisfying `S((1+T_hi)^2)≤T_hi` bounds every finite cluster sum by monotone iteration `T_{m+1}=S((1+T_m)^2)`, `T_0=0`, and gives `R_disc≤4(T_hi−S(1))`. ∎

## 2. Reproduction

From `working archive/report/`:
```
python3 exact_cert2.py 14/25 33/2500    # prints exact certificate JSON, pass_exact true
python3 checks.py                       # 13 PASS / 0 FAIL
python3 search_tetra.py                 # 2^4 extension census weights 11..16; zero tetrahedral
python3 search_tetra_anneal2.py 3 30 1  # stochastic 3^4/4^4 search (numeric only)
```
External credits (read-only internal inputs): report (unfolding + cluster fixed point), report (excess-sheet discount), report/104 (census/parity), v4 Lemma 117 constants as audited in earlier working reports, report C08 dossier. No external unlicensed material copied.

## Labels (strict, once)

- `PROVED`: component-discount lemma (`(4/9)^e` multisheet, `2/3` seam single-sheet); refined `S(z)`/fixed-point majorant inequality; exact arithmetic identities and Bessel enclosure inequalities in `checks.py`.
- `PROVED-CONDITIONAL`: certified `(G2-rest)` window at `β_W=14/25=0.56` (exact margin `2.52755×10^{-5}`) conditional on report's imported v4 Theorem A14/sheet-tree identities, submultiplicativity `ρ(a+b)≤ρ(a)ρ(b)`, finite `F≤16` census/completeness `(FC≤16)` and quoted low-order terms. Not conditional on any unproved multi-sheet count beyond these named inputs.
- `NUMERICAL`: profile ceiling around `β≈0.56005`; negative tetrahedral-support searches (`2^4` extensions, `3^4/4^4` stochastic).
- `OPEN`: exact `(FC≤16)` completeness, all-order support-growth `μ<4.1`, sharper multisheet map split, crossover `~2.2`, actual 4D SU(2) Wilson `E`/`(G2-rest)`/mass gap and Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
