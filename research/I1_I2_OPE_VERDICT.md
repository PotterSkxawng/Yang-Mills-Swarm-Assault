# report - R2 Referee/Replication: Opening 33 (`I1`/`I2` OPE, Ward/F3 and scalar reconstruction)

**Slot:** report (R2 Referee/Replication, Opening 33) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED` (complete elementary argument or exact finite algebra checked here), `PROVED-CONDITIONAL` (proved from explicitly named unproved inputs), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (explicit finite model/kinematic identity, not the actual Wilson law unless stated), `OPEN`. Ancillary `QUOTE`/`FACT` flags mark source locators/external statement-fidelity facts and are never counted as 4D Wilson proofs.

---

## 0. Verdict card

| # | Target / claim | Independent replication here | Verdict |
|---:|---|---|---|
| 1 | Smith source anchors (`s06:rem:UVL`, `s06:thm:averaged-UVL`, `s06:lem:births-all`, `s07:lem:parity-ward`, `s07:rem:IB`, `s07:prop:FT`, `s07:thm:ward`, `s08:F3`, `s08:spin-form`, `sec10` E1) | All exact line locators and quoted phrases confirmed in Smith TeX; hashes `sec05 8cc991e3…`, `sec06 da0361f9…`, `sec07 0f5cfd28…`, `sec08 6d8db1e1…`, `sec09 7f6e2d7e…`, `sec10 8573025c…` | `PROVED` locators (`QUOTE`) |
| 2 | Smith `(I1)` pointwise joining-scale history-weighted local norm | `s06:rem:UVL` explicitly says averaged UVL and the tower property do not imply it; no Smith estimate supplies the missing density/operator-representative input | `OPEN`; actual Wilson `(I1)` not proved |
| 3 | Modified `(I1')_good` / `(I1')_av`; weights | `(I1')_good` is pointwise only on `Omega'_{k+1}` and part (c) needs the large-field envelope/budget `(H4-lf)` (`sec06.tex:2153-2155`), omitted from earlier working reports; `(I1')_av` scalar global follows from averaged UVL + contraction + geometric sum; finite-state density criterion `w_i ≤ C ν(A_i)` is sharp (atom-wise, not coarse-event-wise); only trivial atom-mass weight exists, with no positive floor under refinement | `PROVED` algebra/finite models; `PROVED-CONDITIONAL` on `(H4-lf)` for good set; actual `(I1')_varpi` `OPEN` |
| 4 | Power-margin exponent `sigma = max(7-w, 7-d)` | Exact channel theorem: with `s_j = aL^j`, `a=L^{-N}`, residual order `w`, channel dimension `d=d_C` and optional weight-floor loss `kappa` (decaying floor), raw pairing after Ward prefactor is `a^{-σ(w,d;κ)}` times a positive factor, with `σ(w,d;κ) = max(7-w, 7-d+κ)`; at `κ=0`, `σ = max(7-w,7-d) = 7-min(w,d)`, and at critical `d=w+κ` an extra `N≈log(1/a)` log factor (no log at `d=6,w=7,κ=1`) | `PROVED` exact algebra; 2304 + 4320 + 1008 exact `Fraction` identities scanned, 0 mismatch |
| 5 | Exact coincident subtraction of all `d_C≤5` channels | Load-bearing: unremoved `d_C=4` gives raw `σ=3` (divergent), `d_C=5` gives `σ=2` (no margin), `d_C=0` constant word gives `σ=7`; no parity choice removes these; approximate subtraction needs relative suppression `a^θ` with `θ>1` (`d_C=4`) or `θ>0` (`d_C=5`). The actual residual OPE with coincident subtraction and dictionary closure is not in Smith | `PROVED` algebra for necessity/thresholds; actual exact subtraction `OPEN` |
| 6 | Parity `w≥7` sharpness | Min `w>5` at order `m=0` is `7`; at first order `m=1` is `6` (with `L^{j+1-N}≤1`). Parity only removes the critical `d_C=6` log: consistent hypothetical `w=6` after `d_C≤5` removal gives `β_N a N = β_N a log(1/a)` (`σ=1<2`), **not** `O(β_N)` (`σ=2`); literal weight-6 sentence in `s07:rem:IB` double-counts the dimension shift | `PROVED` parity algebra; `COUNTEREXAMPLE` to power-sharpness reading; errata below |
| 7 | Weight-loss threshold `κ<1` (`(IB_γ)` / `(FT1)` window) | Decaying weight floor `w_min ≳ s_j^{κ}` gives `1/w_min ≲ s_j^{-κ}`, worst `d_C=6,w=7` raw `σ=1+κ`, so survival iff `κ<1`; exact window `γ∈(1,2-κ]`; fixed Smith `γ=1+η` survives iff `κ≤1-η`; subtract `d_C≤5+κ` (`m>4+κ`); `L≥2` constants `≤2`; `N^P` harmless iff `P log N < (1-κ) N log L` | `PROVED` algebra conditional on weighted `(I1')_varpi`; actual Wilson density floor `OPEN` |
| 8 | Conditional scalar reconstruction chain | `(H-I1-ext)+(H-OPE-ext)` [OPEN] ⇒ `σ=1<2` ⇒ `(IB_η)` for every `η∈(0,1)` ⇒ `(FT1)` ⇒ Ward/stress `thm:ward` ⇒ F3 (`s08:F3`) + annulus ⇒ canonical contact on scalar sector ⇒ `SO(4)` covariance (`s08:spin-form`) ⇒ scalar E1 (needs `E` = Hypothesis 10.16) ⇒ scalar-sector Wightman reconstruction Thm `s10:reconstruction-thm` on `H_0`. Nonscalar/frame E1 needs extra `(SD two-frame)`, Ward on frame lists, `(AN)`; sharp-time fields, spatial coincidences, mass gap remain open | `PROVED-CONDITIONAL` on named open inputs; actual Wilson chain `OPEN` |
| 9 | External comparators (an external public claim Oct package, Cohen one-phase, humanise PR #339, Armstrong informalization) | report survey integrated; local raw excerpts confirm: an external public claim/YM README explicitly disclaims unique infinite-volume limit and mass gap; Cohen proves four equivalent forms of one phase inside an external public claim's objects, does not settle one phase or touch `(U2)`/mass gap; humanise PR #339 proves `JointExistence` from a scalar generalized free field (statement-fidelity control, no defect in upstream proof); Armstrong map lists estimates still to supply and explicitly does not claim uniqueness/clustering/mass gap. None is a bridge to Smith `(I1)`, `(I2)`, Ward/F3, or `E` | `FACT`/`QUOTE` external statement fidelity; `OPEN`/no bearing as mathematical input to the chain |
| 10 | New errata found in prior internal reports | (i) **report sign error** in displayed weight floor: writes `w_min ≥ c s_j^{-κ}` (and `1/w_min ≤ C s_j^{κ}`) while its own channel count uses `s_j^{d_C-w-κ}` and concludes `σ=1+κ`, `κ<1`; consistent floor is decaying `w_min ≥ c s_j^{+κ}`, `1/w_min ≤ C s_j^{-κ}`. (ii) **report table row `w≥8`** prints `β_N a^{w-5}` for `d_C=6,7`, but for `d_C<w` the exact total is `β_N a^{d_C-5}…` (e.g. `w=8,d=6` scales as `a`, not `a^3`). (iii) **report `κ=1,d=6` “(log)”** spurious: exact sum `Σ s_j^{-2}` has no `N` factor. (iv) **report “unremoved d_C=5 is σ=2 for every w”** should read `w≥5` (`σ=3` for `w=4`; `d_C=4` gives `σ=3` for `w≥4`). (v) Confirmed report/Smith literal weight-6 `O(β_N)` erratum and earlier working reports `(H4-lf)` omission | `PROVED` algebra/errata; main conclusions unaffected |
| 11 | Actual 4D SU(2) Wilson `(I1)`, `(I2)`, Ward/F3, `E`, mass gap | No report here proves any of these; no actual-Wilson counterexample is claimed | `OPEN`; no breakthrough result is claimed |

**Bottom line.** Opening 33 is a conditional existence-side chain, not a proof of 4D Yang-Mills. Its strongest exact content is the channel power-margin theorem `σ(w,d;κ)=max(7-w,7-d+κ)` (at `κ=0`, `σ=max(7-w,7-d)`) and the proof that **exact coincident subtraction of all `d_C≤5` channels**-not parity `w≥7`-supplies the power margin `σ<2`; parity buys only the worst-channel logarithm. The chain reaches scalar-sector Wightman reconstruction only under `(H-I1-ext)+(H-OPE-ext)+E` (plus standard Smith source inputs), all `OPEN`. We independently replicated the exact algebra (7,632 exact Fraction identities scanned, 0 mismatches; 188 PASS assertions) and corrected four minor errors in prior reports, chiefly the report weight-floor sign.

---

## 1. Primary-source anchors (independently verified in Smith TeX)

`checks.py` §0 verifies SHA-256 prefixes and exact lines:
- `sec05.tex:72-74` `s05:lem:low`: `sFiveV_0=R`, `sFiveV_1=sFiveV_2=sFiveV_3=0` (so the only low `d_C<4` channel is the constant `d_C=0` word; connectedness must kill/remove it).
- `sec06.tex:2134-2160` `s06:lem:births-all`: (a) small-field bound on `Omega'_{k+1}` under `(H1)-(H3)`; (c) large-field bound needs extra `|A^i_{k,X}-A^i_{k,X}(0)|≤M'^i_{k,X}` on `Omega_k(X)^c` and budget `Σ_X e^{κd_k(X)}M'^i_{k,X}≤a'^i_k` (`sec06.tex:2153-2155`, “`(H4-lf)`”).
- `sec06.tex:2574-2606` `s06:thm:averaged-UVL` / `s06:eq:UVL`: averaged bound; line 2603: “no joining-scale conditional insertion norm is asserted here.”
- `sec06.tex:2852-2876` `s06:rem:UVL`: line 2870 “averaged estimate and the tower property do not imply it”; the history-weighted norm must come from the density/operator representative and scalar cavities.
- `sec06.tex:4815-4817` `s06:eq:joint-size`: joining-scale bound “in the history-weighted class.”
- `sec07.tex:2098-2108` `s07:prop:FT` assumes `(SD)`, `(LF)`, and `(IB)` with `L^{(1+η)(j-N)}` (`0≤j<N`, line 2104).
- `sec07.tex:2241-2261` `s07:lem:parity-ward`: equivariant map vanishes unless `w≡m+1 (mod 2)`; order zero in `χ`: `w≥7`; first order: `w≥6` with factor `L^{j+1-N}`; remainder `R_ν` starts at `a^7` and `A^χ_0-(β_N/(2aD))Σχ(ax)H^{≤5}_ν(x) = (β_N a^2/(2D)) a^4 Σχ(ax) a^{-7}R_ν(x)`.
- `sec07.tex:2430-2468` `s07:rem:IB`: remaining channel contributes `β_N a^2 s_j^{d_C-7}` up to logs (singularity `s_j^{d_C-11}` times cell volume `s_j^4`); needs residual OPE with coincident subtractions, equivalently `C_π a^{-σ}(1+log(1/a))^Q` with `σ<2`; dictionary does not contain `R_ν` and `s06:thm:ope` itself assumes `(I1)`.
- `sec07.tex:2688-2722` `thm:ward`: Ward identity and stress tensor under hypotheses of `thm:local-fields(ii)` and `(I2)`=`(IB)`.
- `sec08.tex:478` `s08:spin-form`: canonical contact on scalar sector gives `SO(4)`-covariance on `S_{n,≠}`; `sec08.tex:958` `s08:F3`: stress tensor is in frame span and Ward identity on scalar-sector lists; `sec08.tex:1096-1105`: twisted identity from F3 + annulus, then `SO(4)` covariance.
- `sec09.tex:834` `hyp:terminal`; `sec09.tex:4362` “This paper does not prove it.” (`E` open).
- `sec10.tex:194-198` `(E1)` assumes `hyp:terminal` (rate `m>0`); `sec10.tex:447` `s10:reconstruction-thm` scalar-sector Wightman reconstruction.

These locators are `QUOTE`/`PROVED` locator facts; they do not assert any unquoted theorem beyond Smith.

---

## 2. Independent replication: exact channel power-margin theorem

### 2.1 Setup and derivation (`PROVED` algebra)

Write `s_j = L^{j-N} = a L^j` (`j=0,…,N-1`), `a=L^{-N}`. Suppose the residual starts at weighted order `w`: `R_ν(x)=a^w W_w(x)+…` with `W_w` a bounded local gauge-invariant word of dimension `w`; the Ward source prefactor is (from `s07:lem:parity-ward`, line 2259)
```
(β_N/(2aD)) Σ_x χ(ax) R_ν(x) = (β_N a^{w-5}/(2D)) a^4 Σ_x χ(ax) W_w(x),
```
so the insertion coefficient is `β_N a^{w-5}` (`β_N a^2` for `w=7`, `β_N a` for `w=6`). By the dimension count of Theorem `s06:thm:short-distance`(iii), the `W_w`-frame-field OPE coefficient into a channel `C` of dimension `d=d_C` has singularity `r^{d-w-4}`; smearing over a dyadic shell of radius `s_j` in 4D multiplies by `s_j^4`, giving per-step lattice term
```
B_j(d;w) = β_N a^{w-5} s_j^{d-w} (1+log(1/s_j))^P .
```
If a weighted `(I1')_varpi` has a decaying weight floor `w_min(s_j) ≥ c s_j^{κ}` (the only sign consistent with the weighted bound convention; see §3.3 and erratum E1), then `1/w_min ≤ C s_j^{-κ}` multiplies the coefficient bound by `s_j^{-κ}`, so replace `d-w` by `d-w-κ`:
```
B_j(d;w,κ) = β_N a^{w-5} s_j^{d-w-κ} (1+log(1/s_j))^P .
```
Let `r:=d-w-κ` and `T(w,d;κ) := β_N a^{w-5} Σ_{j=0}^{N-1} s_j^{d-w-κ}`. Exact geometric sums:
```
r<0 (p=-r=w+κ-d>0):
  T = β_N a^{d-5-κ} L^p (1-a^p)/(L^p-1)
r=0 (critical):
  T = β_N a^{w-5} N                      (plus log^P; critical N)
r>0:
  T = β_N a^{w-5} (1-a^r)/(L^r-1)
```
The raw pairing after the Ward prefactor is `Raw := T/(β_N a^2)` (this is the `C_π a^{-σ}` quantity of `s07:rem:IB`, since Smith's `a^2` Ward prefactor is fixed). Therefore
```
Raw = a^{-σ(w,d;κ)} × Q,      Q>0 bounded above and below for fixed L>1,
σ(w,d;κ) = max(7-w, 7-d+κ).
```
At `κ=0`: **`σ(w,d) = max(7-w, 7-d) = 7 - min(w,d)`**. Critical case `r=0` (`d=w+κ`, e.g. `w=7,d=7,κ=0` or `w=7,d=8,κ=1`) carries extra `N^{P+1}≈(log(1/a))^{P+1}`; at `d<w+κ` the finest scale `j=0` dominates; at `d>w+κ` the sum is bounded. (For `κ=0`, `d=6,w=7` has `r=-1`, no log; `d=7,w=7` has `r=0`, `Raw=N`.)

Exact finite checks (`checks.py`):
- **κ=0:** 2,304 exact `Fraction` closed-form identities over `L∈{2,3,4,5,7,16}`, `N=1..8`, `w=4..9`, `d=3..10`, 0 mismatches. Highlights: `T(7,6)=β_N a(1-a)L/(L-1)`; `T(6,6)=β_N a N`; `T(7,7)=β_N a^2 N`; `T(8,6)=β_N a L^2(1-a^2)/(L^2-1)`.
- **Unremoved low channels:** 1,008 exact identities for `d=0..5`, `w=4..9`, `L∈{2,3,5,7}`, `N=1..7`, 0 mismatches. `d=0` gives `T~a^{-5}` (raw `σ=7`); `d=1,2,3` give lattice `a^{d-5}` (`σ=6,5,4`), and `d=4,5` give raw `σ=3,2`; `d=4,5` raw exponent is `7-d`, **independent of `w`**.
- **Weighted κ:** 4,320 exact `Fraction` identities over `L∈{16,81}`, `N=1..5`, `w=4..9`, `d=3..10`, `κ∈{0,1/4,1/2,3/4,1,5/4,3/2,2}`, 0 mismatches; verified `Raw=a^{-σ}×positive` with exact `σ=max(7-w,7-d+κ)`.

### 2.2 Sharp thresholds (`PROVED` algebra; `PROVED-CONDITIONAL` on `(H-I1-ext)+(H-OPE-ext)`)

1. **Exact `d_C≤5` subtraction is load-bearing for every `w`.**
   - `d_C=4` raw `σ=3` (lattice `β_N a^{-1}`; divergent); `d_C=5` raw `σ=2` (lattice `β_N·Θ(1)`; no margin); `d_C=0` raw `σ=7` (if not killed by connectedness/low-part extraction). Partial suppression by `a^θ` gives `σ_eff=3-θ` (`d_C=4`, need `θ>1`) and `σ_eff=2-θ` (`d_C=5`, need `θ>0`).
2. **After removing `d_C≤5`, remaining `d≥6`:** `sup_{d≥6} σ(w,d;κ=0)=max(7-w,1)`. Thus `σ<2` iff **`w≥6`**. Worst remaining channel is always `d=6`, with `σ=1`: for `w=7` no log (`Raw=a^{-1}L(1-a)/(L-1)`); for `w=6` critical `Raw=a^{-1}N`; for `w≥8` `Raw=a^{-1}L^{w-6}(1-a^{w-6})/(L^{w-6}-1)` bounded by `a^{-1}/(L-1)`; `w=5` gives `σ=2` at `d=6` (critical, no margin); `w≤4` gives `σ≥3`.
3. **Parity role:** order zero `w≥7` removes the `d_C=6` critical log of a hypothetical order-zero `w=6` residual (`N` factor), a `1/log(1/a)` improvement, not a power of `a`. First-order `m=1` weight-6 term carries `L^{j+1-N}`, so its `d_C=6` critical sum is `Σ L^{j+1-N}=L(1-a)/(L-1)=O(1)` (log-free). The literal sentence in `s07:rem:IB:2455-2456` (“had the residual started at weighted order 6, the same count would give `O(β_N)`”) is an `ERRATUM`: correct consistent count is `β_N a N=β_N a log(1/a)` (`σ=1`), obtained by shifting both prefactor `a^2→a` and singularity `r^{d_C-11}→r^{d_C-10}`; keeping the `w=7` singularity while lowering the prefactor double-counts the dimension shift. (The actual Smith theorem has `w≥7` order zero; its conclusion is unaffected.)
4. **κ threshold:** with `d_C≤5` removed and `w=7`, worst `d_C=6` gives `σ=1+κ`, so `σ<2` iff **`κ<1`**. At `κ=1` critical: `Raw~a^{-2}` at `d_C=6` (geometric, no log); `d_C=7` gives `σ=1`; `d_C=8` is critical (`σ=0` with log); `κ>1` fails. General subtraction threshold: after removing `d_C≤m`, smallest remaining dimension `m+1` has `σ=max(7-w,7-(m+1)+κ)<2` iff `m>4+κ`, so one must subtract `d_C≤5+κ` (integer `≤5` for `κ<1`, `≤6` for `1≤κ<2`).
5. **`(IB)` / `(FT1)`:** post-subtraction `Raw=O(a^{-σ}(log)^Q)` with `σ<2` maps to `(IB_η)` for every `η∈(0,1)` (and `(FT1)`): explicit per-step ratio for `w=7,d≥6` is `a s_j^{d-6-η}≤1` (checked exact for `L∈{2,3,5,7}`, `N=2..8`, `η∈{1/4,1/2,3/4}`, `d=6..10`); `η=1` boundary has ratio `L^{-j}≤1`, sum `~N` (gives `a log(1/a)` and implies any `η<1`). The window is `γ∈(1,2-κ]`; fixed Smith `γ=1+η` survives iff `κ≤1-η` (`η=1/2` requires `κ≤1/2`); `L≥2` uniform constants `≤2`; `N`-log harmless iff `P log N <(1-κ)N log L`; no `n`-uniform bound is supplied (Smith's `C_{n,Ψ}` depends on fixed `n`).

### 2.3 Errata found / confirmed in prior reports

- **E1 (report sign; `PROVED` algebra):** report §0(4) and §3.2 write `w_min(s_j) ≥ c s_j^{-κ}` (“i.e. `1/w_min ≤ C s_j^{κ}`”) and then substitute `B_j = β_N a^{w-5} s_j^{d_C-w-κ}`, obtaining `σ=1+κ` and threshold `κ<1`. These two displays are algebraically inconsistent: `w_min ≥ c s_j^{-κ}` would give `1/w_min ≤ C s_j^{+κ}`, `B_j` with `s_j^{d_C-w+κ}`, and `σ=1-κ` (improving with `κ`, contradicting the threshold). The internally consistent and physically meaningful version is **decaying floor `w_min(s_j) ≥ c s_j^{+κ}`** (as in report §4.2 where `κ=limsup log(1/w_min)/log(1/a)`), so `1/w_min≤C s_j^{-κ}`, `B_j` carries `s_j^{-κ}`, and `σ=1+κ`, threshold `κ<1`; exact finite check at `L=16,N=4,κ=1/2` gives raw exponent `3/2` for the decaying floor vs `1/2` for the printed sign. Correct the displayed floor inequality and lines 308/319 (`s_j^{-k}`→`s_j^{k}`, `floor` decay) in any public export.
- **E2 (report table row `w≥8`; `PROVED` algebra):** the row prints `β_N a^{w-5}` for `d_C=6,7`; for `d_C<w` the exact total is `β_N a^{d_C-5}…`, e.g. `w=8,d_C=6` is `β_N a L^2(1-a^2)/(L^2-1)` (scales as `a`, not `a^3`). The text formula (180-182 in report) is correct; fix the table row.
- **E3 (report `κ=1,d_C=6` “(log)”; `PROVED` algebra):** at `w=7,d=6,κ=1`, `r=-2<0`, `Raw=Σ s_j^{-2}=a^{-2}(1-a^2)/(1-L^{-2})`, no `N` factor; it is critical no-margin (`σ=2`) but not logarithmic. (The critical log at `κ=1` is `d=8`, `σ=0`.)
- **E4 (report “unremoved `d_C=5` is `σ=2` for every `w`”; `PROVED` algebra):** true for `w≥5` (`d=5<w` or critical `w=5`); for `w=4`, `d=5>w` gives `σ=7-w=3`; similarly `d=4` gives `σ=3` only for `w≥4` (for `w<4`, `σ=7-w>3`). Physical residuals have `w≥6`, so conclusions unaffected; qualify wording.
- **E5 (confirmed prior errata):** report/`OPE.md` literal weight-6 `O(β_N)` (`σ=2`) is wrong (correct `β_N a log(1/a)`, `σ=1`); earlier working reports `(I1')_good` omits `(H4-lf)`; report §2.4 “event-wise domination on coarse events” is false as stated (must be atom-wise on conditioning atoms or pointwise local density; report C4/report §2.3 repair); earlier working reports `checks.py` unremoved `w=6` low-channel tests used `w=7` singularities instead of consistent `w=6` ones (lower-bound conclusions still true, but exponent verification was wrong). Our `checks.py` tests the consistent sums.

---

## 3. Exact coincident subtraction, Ward/F3 hypotheses, and missing inputs

### 3.1 What “exact coincident subtraction” means (`QUOTE` + `PROVED` obstruction)

`s07:rem:IB` (`sec07.tex:2458-2465`) says the needed proof input is: *the operator product expansion of the residual `R_ν` against the frame fields with its coincident subtractions*, the analogue of Theorem `s06:thm:ope` for the pair `(R_ν, frame)`: the channels of dimension at most `5` identified with the low parts `K_j` extracted by `P_{≤5}` and removed, and the higher channels bounded with their singularities, equivalently a bound `C_π a^{-σ}(1+log(1/a))^Q` with some `σ<2` on the connected pairing of `a^4 Σ_x χ(ax) a^{-7} R_ν(x)` with the probe **after removal of its dimension-≤5 channels**. Smith says this is not proved: the dictionary of `s06:thm:ope` is closed under lower mixing with admissible components and **does not contain `R_ν`**, and that theorem itself assumes `(I1)`.

Exactness matters:
- From `OPE.md`/report finite-torus mixing: `|Z_{AB}(k)|≤C s_k^{d_B-d_A}(1+\log(r_*/s_k))^{P_A}`; lower blocks (`d_B<d_A`) grow as `s_k^{-(d_A-d_B)}`. There is no cutoff-uniform bound on bare coefficient vectors; power-divergent lower mixing is exact via signed normal-product subtraction, not by dropping terms.
- Kinematic necessity (`PROVED` in the channel model): any unsubtracted `d_C=4` channel yields raw `a^{-3}` regardless of `w`; `d_C=5` yields `a^{-2}`; `d_C=0` (constant word `sFiveV_0=R`, `sFiveV_{1,2,3}=0`) yields `a^{-7}`. Approximate subtraction with relative error `a^θ` needs `θ>1` (`d_C=4`) or `θ>0` (`d_C=5`) to restore `σ<2`. State-dependent weights do not repair missing subtraction: a bounded-below weight `≥c>0` preserves `σ=2/3`, while a weight vanishing like `a^η` on a good stratum of fixed mass loses order-one data; under the sharp admissibility `w≤Cν(atom)`, the canonical weight has no floor under refinement (report §6; replicated here §4).

### 3.2 Conditional chain (`PROVED-CONDITIONAL`; all premises OPEN)

```
(H-I1-ext): Smith pointwise (I1) for an extended dictionary D_ext containing W_7=a^{-7}R_ν,
            its lower-mixing partners, renormalized representatives and frame fields. [OPEN]
(H-OPE-ext): analogue of s06:thm:ope for W_7 against dimension-4 frame fields: coefficient
            singularity |C^C_{W_7,B}(r)| ≤ C r^{d_C-11}(1+|\log μr|)^P, remainder
            ≤ C_{n,Ψ} g(r)^n r^{-11} for every n, AND exact identification/subtraction of
            ALL d_C≤5 channels with low parts K_j, with no leftover contact term. [OPEN]
      ↓ (channel theorem, §2: σ=1<2; unremoved d_C≤5 ruins it)
(IB_η) for every η∈(0,1)  [equivalently a C_π a^{-σ}(log)^Q bound, σ<2]
      ↓ Prop. s07:prop:FT (assumes (SD),(LF))
(FT1) ⇒ (FT)
      ↓ Theorem s07:thm:ward (assumes thm:local-fields(ii) and (I2)=IB; (SD),(CAL),(LF),(FT) hold by s07 props)
F3 (s08:F3): stress tensor T in frame span and scalar-sector Ward identity
      ↓ s08:annulus (twisted identity) + Lemma s08:derivatives + s08:F1
canonical contact on scalar sector; Corollary s08:spin-form ⇒ SO(4)-covariance on S_{n,≠}
      ↓ sec10 (E1), which assumes Hypothesis hyp:terminal (E) with rate m>0
scalar E1 on D_0, S_{n,≠}
      ↓ Theorem s10:reconstruction-thm (scalar-sector Wightman/OS reconstruction on H_0)
scalar-sector Wightman theory on H_0.
```

**Hypotheses/status table (`checks.py` locators in §0):**
- `(H-I1-ext)` `OPEN`; `(H-OPE-ext)` `OPEN`; `E` = Hypothesis 10.16 (`hyp:terminal`) `OPEN` (“This paper does not prove it”, `sec09.tex:4362`); actual `(I1)`, `(I2)` `OPEN`.
- `(SD)`, `(CAL)`, `(LF)` are Smith propositions conditional on the existence/source chain; the chain is non-circular in `(I2)`/Ward/F3 (`thm:ward` assumes `(IB)`, not vice versa).
- Nonscalar/frame E1 needs extra `(SD)` on two-frame lists, Ward identity on frame lists, and `(AN)` (`R_FRAMEE1`, `OPEN`); sharp-time fields and restriction across spatial coincidences are `OPEN`; no mass gap is obtained.
- `(I1')_good` is pointwise only on `Omega'_{k+1}` and requires `(H4-lf)` (`M'`, `a'` at `sec06.tex:2153-2155`); `(I1')_av` gives only `L^1` averaged control; the sharp finite-state density criterion (atom-wise `w_i≤Cν(A_i)`) and refinement no-go are replicated in `checks.py` §4 (Model B coarse-union counterexample `w(Z)||E[h|V]||=50` vs `Cε=0.01`; 4096-vector sufficiency; `q_{1,2}=p_A/2`; `p_A/m` kills any floor). This is Smith's missing density/operator-representative input `OPEN`.

---

## 4. External comparator statement fidelity (report verified survey integrated)

report (`the working archive`, 97 PASS checks) is the completed global survey; we inspected its local raw evidence read-only for exact statements. None of these external items supplies a mathematical input to Opening 33's chain or closes `(I1)/(I2)/E`; they are statement-fidelity/consumer-chain comparators only.

| Comparator | Verified content (local raw check) | Bearing on Opening 33 / label |
|---|---|---|
| **an external public claim Oct package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`; Apache-2.0; report verified 9,477 Lean files / 9,508 blobs, 97.5 MB | README: constructs relativistic QFT from 4D Wilson lattice for simple compact G; “It does not prove that the infinite-volume limit is unique or that there is a mass gap.” KITP 3rd/4th statements: standard statements validated; formal theorem initially “a bit too weak”, stronger tests passed, release “not an endorsement”; Clay page Unsolved. Shoal issues #8 (V-2 rerun), #11 (V-5 Alpöge-Sussman build, SU(2), one observable, subsequential, standard axioms, no gap) record verification limits | No bridge to Smith's construction, coupling/dictionary, `(I1)`, `(I2)`, Ward/F3 or `E`; `OPEN`/no mathematical input (statement-fidelity comparator; `QUOTE` source facts) |
| **Cohen, “One phase or many?”** (27 Nov 2026; Zenodo doi `10.5281/zenodo.24614275`; CC BY 4.0; `OtherMindset/congress-lean` commit `601d864…`; built against `an external public claim-YM-20261028` commit `3456e5e7`) | Theorem A (no hypotheses, an external public claim hierarchy): `SinglePhase ⇔ Clusters(lattice limit) ⇔ UniqueHeat ⇔ |X|≤1`; phases differ at short distance only through condensates; dimension-4 one number (stress trace); ~130 lemmas in 8 files; “We do not settle it”; “Nothing here bears on (U2) or on the submission’s mass-gap claims”; AI-produced, one-machine build, no human peer review | Vocabulary/statement-fidelity comparator for vacuum uniqueness/clustering only; not an OPE/Ward/residual-subtraction or mass-gap input; cannot replace Smith `(I1)/(I2)`/Ward/F3; `NO-BEARING`/`OPEN` |
| **humanise PR #339** (`hairer/humanise-yang-mills`, merged 2026-11-13, commit `58ebf015…`; CC-BY-4.0) | Proves `YangMills.jointExistence_of_freeField : YangMills.JointExistence` from a scalar generalized free field; axioms `[propext, Classical.choice, Quot.sound]`; no sorry; “So the public statement is satisfied, for every simple gauge group, by a theory with no Yang-Mills content… shows no defect in the upstream Lean proof and says nothing against `YangMills.constructed`” | Free-field control for existence-statement fidelity; confirms an existence statement alone (and similarly kinematic OPE/Ward/Wightman structure) does not imply YM content or a mass gap; no input to Smith chain (`QUOTE` external fact) |
| **Armstrong informalization** (`scottnarmstrong/yang-mills-informalization`, Apache-2.0; Lean pinned to `3456e5e75cf8…`) | Map of an external public claim proof: 8 parts / 32 units; 989 key statements over ~413,000 source lines; 3rd draft 278 pp (13 Nov 2026); Gunaratnam revision 306 pp (17 Nov 2026) whose `PROOF-STATUS.md` lists estimates still to be supplied; explicit “**Not claimed:** uniqueness or subsequence-independence of the infinite-volume limit, clustering of the full limit, a mass gap, or agreement with perturbation theory to all orders”; AI-written and still under review | Existence-side human-readable map only; no Smith `(I1)/(I2)`/Ward/F3 input; statement-fidelity alignment with an external public claim's “no uniqueness/no gap” limits; `NO-BEARING` |
| Other report external frontier (Goldstein-Guevara 3D abelian Higgs `qed3-mass-gap` Apache-2.0; Shoal #8/#11; rStation; Hexagon 2610.00341v7; Smith Zenodo 24094979; Alpöge-Sussman cite-only no-licence) | report verified: strongest new formalized gauge-theory result is 3D abelian Higgs, not pure 4D YM; all conditional reductions have open inputs (`E`, one-box seed, etc.); no external result closes `(I1)/(I2)/E` | No mathematical input to Opening 33; calibrated `OPEN` context only (see report §4-§7 for credits/licences) |

**Credits/licences for cited external work:** an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge & E. Sussman `Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); KITP Yang-Mills Working Group statements 3-4; A. R. Cohen, “One phase or many?” Zenodo `24614275` (CC BY 4.0; `OtherMindset/congress-lean` commit `601d864…`); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); S. Armstrong `scottnarmstrong/yang-mills-informalization` (Apache-2.0); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) / Hexagon `2611.00321v2`,`2611.00369v2` (CC-BY-4.0); S. Armstrong `balaban-lean` (Apache-2.0); M. Hairer et al. humanise (CC-BY-4.0); report survey for full lead-list credits. Do not copy unlicensed files.

---

## 5. Explicit OPEN items / blockers

1. **`(I1)`** pointwise joining-scale history-weighted local-norm bound for actual Wilson (Smith `s06:rem:UVL`); equivalently a valid weighted `(I1')_varpi` with density floor `ρ_j(v)≥c>0` / atom floor on conditioning states, or an operator-representative construction; averaged UVL + tower is provably insufficient (Model A/B, density criterion, refinement no-go). `OPEN`.
2. **`(H-I1-ext)`:** `(I1)` for the extended dictionary containing `W_7=a^{-7}R_ν` and its lower-mixing partners; `OPEN`.
3. **Exact coincident subtraction / `(H-OPE-ext)`:** residual `R_ν`-frame OPE with all `d_C≤5` channels (including `d_C=0` constant word or its connectedness vanishing) exactly identified with low parts and removed, remainder and higher-channel singularities bounded uniformly; dictionary closure under `R_ν` not supplied by Smith; finite-torus lower mixing diverges `s_k^{d_B-d_A}`. `OPEN`.
4. **`E` / Hypothesis 10.16 / mass gap:** `OPEN` (Smith `sec09.tex:4362` “This paper does not prove it”); without `E`, E1 and scalar Wightman reconstruction do not follow, and no mass gap is obtained.
5. **Nonscalar/frame E1:** extra `(SD)` on two-frame lists, Ward on frame lists, `(AN)`; sharp-time fields, spatial-coincidence contacts, full OS for all fields; `OPEN`.
6. **Actual 4D SU(2) Wilson `(I1)`, `(I2)`, Ward/stress/F3, scalar E1, Wightman reconstruction, mass gap:** all `OPEN`; no top-tier/a breakthrough or actual-Wilson counterexample here.

---

## 6. Reproducible checks

Run from `[redacted]/yang-mills`: `python3 the working archive > the working archive` (pure Python 3 stdlib, deterministic, writes only stdout; reads Smith TeX and report raw files read-only). Result: **188 passed, 0 failed** (`checks.log`). Sections: §0 Smith hashes/32 line locators + external raw phrase locators; §1 parity enumeration and first-order `L^{j+1-N}`; §2 2,304 `κ=0` + 1,008 low-channel + 4,320 weighted exact `Fraction` channel-sum identities and `σ(w,d;κ)` checks; §3 four errata checks (weight-floor sign, `w≥8` table, `κ=1` no log, `d=5` wording); §4 finite-state density criterion (exhaustive 4,096 vectors), Model B coarse-union counterexample, atom-mass martingale/refinement; §5 `(IB)` per-step ratios for `η∈{1/4,1/2,3/4}` and `η=1` boundary, `σ↔γ` and `κ<1`/subtraction-threshold windows.

All analytic assertions here are limited to the explicit elementary algebra/identities and conditional reductions labelled above; no proof of actual Wilson `(I1)`, `(I2)`, Ward/F3, `E`, or the mass gap is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
