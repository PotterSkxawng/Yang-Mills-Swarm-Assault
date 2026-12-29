# earlier report - Bridge/Consumer 2 (B2): Source-faithful E contract, weighted E-handoff theorem, and consumer cards for mass gap and H2

## Integrator card

- **Slot / role / campaign:** earlier report, Bridge/Consumer 2 (B2), Campaign C15 (dilation defect, (UPT), (CB0)/(CB1), positive towers), Wave report; date 2026-12-24.
- **Exact claims and labels:**
  1. **E-target split and strictness (`PROVED` definitions/algebra; `COUNTEREXAMPLE` in the abstract positive-partition class; source-locked).** The source-faithful Smith consumer target is the *one-sided* seed `E^+`: `∃` admissible `ℓ_0∈2M_Bℕ`, `∃K≥1`, `D_N(h;ℓ_0)≤2/137` for all `N≥K` (`research/SMITH_AUDIT.md` lines 584-589; `research/THEOREM_A_TO_SMITH.md` lines 21-27, 135, 145). The earlier working reports campaign corpus instead defines `E^{±}` with `|D_N(ℓ_0)|≤2/137` (earlier report line 28; earlier report Theorem 2). Then `E^{±}⇒E^+`, and `E^+⇏E^{±}`: the positive canonical family `log Z_r(S)≡−1/15` has `F_r=0`, `G_r=−1/15=o(S^4)`, `ρ_{N,K}≡0` (all `(R_p)`, `(R_p^D)` with `C_p=C_p^D=0`), `D_r≡−1≤2/137` so `E^+` holds at every box with `K=1`, while `|D_r|=1>2/137` so `E^{±}` fails at every box.
  2. **Weighted E-handoff theorem with exact cutoff and full threshold trichotomy (`PROVED-CONDITIONAL` on `(R_w^D)`; sharpness and threshold families `PROVED` in the abstract positive-partition class).** For *any* positive weight `w` and any rate `x_K=L^{-γK}`, assume `(R_w^D)`: `|D_N(S)−D_K(S)|≤C_w w(S)x_K` for all `N≥K≥1`, `S∈𝒮`. Then `D_∞(S)=lim_N D_N(S)` exists and `|D_N(S)−D_∞(S)|≤C_w w(S)x_N`. At fixed `ℓ_0`, put `δ:=2/137`, `W:=C_w w(ℓ_0)`, `D_∞:=D_∞(ℓ_0)`. (a) If `D_∞<δ`, then `D_N(ℓ_0)≤δ` for all `N≥K_0` for every integer `K_0≥max(1, ceil((1/γ)log_L(W/(δ−D_∞))))`; hence `E^+` holds. (b) If `D_∞>δ`, then `E^+` fails at `ℓ_0`. (c) If `D_∞=δ`, both outcomes occur in positive canonical families satisfying `(R_w^D)` with the same constant `C_w`. The cutoff formula is sharp: any integer `K` with `W x_K>δ−D_∞` admits such a family with `D_K(ℓ_0)>δ`. Instantiating `w(S)=S^p` (`p<4`) recovers the power handoff with `W=C_p^D ℓ_0^p`; instantiating the absolute-log weight `w_b(S)=S^4/[log_2(2S)]^b` (`b>1`) gives the log-defect handoff with `W=C_D w_b(ℓ_0)`.
  3. **Source-faithful correction of earlier report Card E-1/O1 and earlier report Theorem 2c/B7 (`ERRATUM` of scope; both cards retained for their own targets).** earlier report O1 declares one-sided `D_∞(ℓ_0)<2/137` "insufficient" and calls the witness `log Z_r≡−1/15` a counterexample to the one-sided seed consumer theorem. Correction: that verdict is correct only relative to the stronger campaign target `E^{±}`. Relative to the actual Smith target `E^+`, one-sided `D_∞<2/137` is exactly the right sufficient hypothesis (Theorem 2; Smith Prop. 10.76 and Remark 10.77), and the witness *satisfies* `E^+` while failing `E^{±}`. Symmetrically, earlier report Theorem 2c (one-sided `D_∞<2/137` ⇒ `D_N≤2/137`) is literally correct for `E^+` but mismatched with the report's own absolute-value definition of `E`; under `E^{±}` it needs `|D_∞|<2/137`. Consumers must split `E^+_SEED` and `E^{±}_SEED` in the DAG; earlier report B7/DAG uses the one-sided form and is sound only for `E^+_SEED`.
  4. **Mass-gap consumer card (`PROVED-CONDITIONAL`, quoting Smith's deterministic chain; all actual-Wilson inputs `OPEN`).** Under `E^+` at an admissible `ℓ_0∈2M_Bℕ` and `K≥1`, Smith Lemma 10.75 + Proposition 10.76 + Theorem 10.18 give, with `C_*=1708/25` and `q:=C_* sup_{N≥K}D_N(h;ℓ_0)`, `q≤C_*·2/137=3416/3425<1`, `m_{ℓ_0}:=ℓ_0^{-1}log(1/q)≥ℓ_0^{-1}log(3425/3416)>0.002631195…/ℓ_0`, uniform gap `≥m_{ℓ_0}` on the spatial tori of side `2^jℓ_0`, and `ϑ(2^{j-1}ℓ_0/a_N)≤(50/1708)q^{2^{j-1}}`. Composing with Theorem 2(a) gives `m_{ℓ_0}≥ℓ_0^{-1}log(1/(C_*(D_∞+C_w w(ℓ_0)L^{-γK_0})))`. The existence half, (I2), and dyadic-side conditions `ℓ_N=2^{j_N}ℓ_0`, `N2^{-j_N}→0`, remain separate inputs.
  5. **H2 consumer card (source verdict `PROVED` for the non-edge; `OPEN` for every actual implication).** No C15 object - weighted defect bounds, towers, `(UPT)`, `(CB0)/(CB1)`, `E^+`, or `E^{±}` - implies `(H2)_diag` or any block-averaging Wall-II input; the three missing lemmas WII-1..WII-3 stay `OPEN`. Conversely, if `(H2)_diag` is independently proved with constants `C_A<∞`, `Γ≥1`, the One Cube/Theorem A′ route gives `ϖ=min(1/2,1/C_A)/Γ`, `m_*=16ϖ/(625e^2ℓ)`, and, since `n_k→∞`, `m_*^{imp}=ϖ/(16e^2ℓ)=(625/256)m_*` (`625/256=2.44140625`), conditional on the Def.-44 diagonal limit, nontriviality, and uniform renormalization/AC. `(H2)_diag` and `E^+` are distinct sufficient inputs; neither is known to imply the other.
  6. **Overclaim/erratum ledger (new OC-1..OC-3 plus inherited accepted errata).** OC-1 = the earlier report O1 scope overclaim above. OC-2 = earlier report Theorem 2c/B7/§8 item-6 definition mismatch. OC-3 = earlier report B7 and `E_SEED` node must be split into `E^+_SEED`/`E^{±}_SEED`. Inherited errata (power/log constants, `p↓0` tower, `(R_0)⇏E`, pointwise defect vanishing, finite-box `(CB0)` separation, `(CB1)` budget/threshold, `J_exact`, ray-relative vs absolute log) are confirmed as previously accepted, not re-claimed.
- **Scope:** every positive theorem is exact operator/sequence algebra, conditional consumer algebra, or an explicit statement in the **abstract positive-partition class**. No actual 4D SU(2) Wilson `(R_p)`, log-defect bound, `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, `E^+`, `E^{±}`, `(H2)_diag`, or mass gap is proved; all remain `OPEN`. No Clay-level claim.
- **Constants certified:** `C_*=1708/25`; `s_*=2/137=0.01459854…`; `C_*s_*=3416/3425`; `log(3425/3416)∈(0.002631,0.002632)`; `3425/3416=1+9/3416`; `3/274=1.5·2/137`; `2/2055=2/(15·137)`; `log 2∈(0.693147,0.693148)`; `625/256=2.44140625`; `16/625`; `50/1708=25/854`; `17,18,20,24,32`; `1/15,1/14,1/12,1/8`; `17/15`; `2/2329`; `5865/561289`; `1/16781312`; `4093/274945015808`; critical sums `1/80,1/26,1/8,1/2`; `s_max(p)` tables at `γ=19/10` and `γ=1`; `1027<q<1028`; `D(1027)>2/137>D(1028)`.
- **Files:** `the working archive/earlier report/CLAIM.md`, `the working archive/earlier report/REPORT.md`, `the working archive/earlier report/checks.py`, `the working archive/earlier report/checks.log` (pure Python 3 stdlib, deterministic, reads no files, **160 PASS / 0 FAIL**).
- **One-line public summary:** The source-faithful Smith seed is one-sided while the campaign seed is two-sided; the two are strictly separated, a weighted E-handoff theorem with exact cutoff and threshold trichotomy is proved for either target, and consumer-ready constants for the mass-gap and H2 routes are locked with line-level overclaim corrections.
- **Opening exploited:** the unresolved E-definition split between `research/SMITH_AUDIT.md` / `research/THEOREM_A_TO_SMITH.md` (one-sided `E^+`) and earlier report/earlier report (absolute-value `E^{±}`), flagged but not resolved in earlier report §7 item 2, plus earlier report Card E-1/O1, earlier report Theorem 2c/B7, and earlier report B7/`E_SEED`; and the open borderline (`|D_∞|=2/137`) and cutoff-optimality gaps in the E-handoff card.
- **Ledger item moved:** **C15-L8** (bridge to C01/C03/E and actual-Wilson instantiation): source-faithful E-target split, weighted E-handoff theorem, exact cutoff/threshold classification, and consumer mass-gap/H2 cards with line-locked verdicts. **C15-L2** consumer-card row (E handoff for `(UPT)⇒E`/direct seed; target definition corrected). Scope enforcement for **C15-L1..L7** via the overclaim ledger. Actual-Wilson leaves unchanged `OPEN`.

---

## 1. Setting, deterministic identities, and the two E definitions

Fix `L≥2`, `a>0`, `0≤υ<a`, `γ:=a−υ>0`, `x_K:=L^{-γK}→0`. Let `𝒮⊂(0,∞)` be closed under `S→2S`. For each cutoff depth `r` and `S∈𝒮` let `Z_r(S)>0`, assume `F_r:=lim_{S→∞}S^{-4}log Z_r(S)` exists, and put

```
G_r(S) := log Z_r(S) − F_r S^4 = o(S^4),
ρ_{N,K}(S) := G_N(S) − G_K(S),
D_r(S) := 16 log Z_r(S) − log Z_r(2S) = 16 G_r(S) − G_r(2S),
(Tρ)(S) := 16ρ(S) − ρ(2S).
```

Because `16F_rS^4−F_r(2S)^4=0`, the exact identity `D_N−D_K=Tρ_{N,K}` holds. A **weighted defect bound** `(R_w^D)` for a positive weight `w:𝒮→(0,∞)` is: there is `C_w<∞` with

```
|D_N(S) − D_K(S)| ≤ C_w w(S) x_K        for all N ≥ K ≥ 1 and all S ∈ 𝒮.          (1.1)
```

Instances: `w(S)=S^p` (`(R_p^D)`, `0≤p<4`), `w_b(S)=S^4/[log_2(2S)]^b` (`(L_b^D)`, `b>1`), `w≡1` (`(R_0^D)`).

**Source-faithful seed `E^+`.** Fix a compact simple `G`, representation `ρ`, block factor `L`, coupling `h`, and `M_B`. Smith's fixed-box free-energy defect is `D_N(h;S)=16log Z_N(S)−log Z_N(2S)`, and `E` in the source is

```
E^+ : ∃ admissible ℓ_0∈2M_Bℕ, ∃K≥1 :  D_N(h;ℓ_0) ≤ 2/137  for every N ≥ K.         (1.2)
```

This is one-sided; no absolute value appears. Source locks: `research/SMITH_AUDIT.md` lines 584-589 (boxed **(E)** and equivalences `D_∞(h;ℓ_0)<2/137`, one-cutoff form), lines 270-285 (Lemma 10.75 and Proposition 10.76 hypotheses), lines 294-301 (Remark 10.77: "the bound `D_N(h;ℓ_0)≤2/137` for every `N≥K`, or ... `D_∞(h;ℓ_0)<2/137`"); `research/THEOREM_A_TO_SMITH.md` lines 21-27 (`(E_Smith)` displayed without absolute value), lines 135-145, 151-155, 172. The source also records that `2/137` is a tuned smallness threshold making `C_*·2/137=3416/3425<1`, "nothing suggests `2/137` is sharp" (`SMITH_AUDIT.md` lines 634-638).

**Campaign seed `E^{±}`.** The earlier working reports corpus defines

```
E^{±} : ∃ℓ_0 ∈ 𝒮, ∃K_0 ≥ 1 :  |D_N(ℓ_0)| ≤ 2/137  for every N ≥ K_0.             (1.3)
```

Source locks: `the working archive/earlier report/REPORT.md` line 28 (definition with `|D_N^{(2)}(ℓ_0)|≤2/137`); `the working archive/earlier report/REPORT.md` Theorem 2 (lines 134-140) and item 8 (line 48) use this `E`; `the working archive/earlier report/REPORT.md` lines 133-134, 146 state one-sided conclusions while its own `E` refers to the absolute-value definition of earlier report line 28; `the working archive/earlier report/REPORT.md` lines 7, 34-48, 91-95 lock the two-sided correction `O1`.

`E^{±}` is strictly stronger than `E^+`. Both targets are legitimate, but consumer claims must name which one is meant.

---

## 2. Theorem 1 - E^+ versus E^{±}: strict separation and source verdict

> **Theorem 1 (`PROVED` definitions/algebra; `COUNTEREXAMPLE` abstract positive-partition class).**
> 1. `E^{±} ⇒ E^+` (same `ℓ_0`, same `K_0`).
> 2. `E^+ ⇏ E^{±}`. Witness: `G_r(S):=−1/15` for all `r,S`, `F_r:=0`, `Z_r(S):=e^{−1/15}>0`. Then `G_r=−1/15=o(S^4)`, `ρ_{N,K}≡0` so every `(R_p)` and `(R_p^D)` holds with `C_p=C_p^D=0` (and `(R_w^D)` for every weight `w` with `C_w=0`), and `D_r(S)=16(−1/15)−(−1/15)=−1`. Hence `D_r≤−1<2/137` gives `E^+` at every `ℓ_0` with `K=1`, while `|D_r|=1>2/137` makes `E^{±}` fail at every box.
> 3. The positive constant family `G_r≡c>0` has `D_r=15c>2/137` iff `c>2/2055` (e.g. `c=log2/15`, `D=log2∈(0.693147,0.693148)`), failing both `E^+` and `E^{±}`. The exact threshold is `15·(2/2055)=2/137`.

**Proof.** (1) and (3) are immediate. For (2): `Z_r>0` is real-positive; `F_r=lim S^{-4}(−1/15)=0`; `G_r=o(S^4)`; since `G_N=G_K`, `ρ_{N,K}=0`; `D_r=15G_r=−1`. The only tail is `D_r` itself, and `−1≤2/137` while `|−1|=1>2/137`. ∎

**Source-faithful consequence (overclaim verdict).**

- earlier report O1 (`the working archive/earlier report/REPORT.md` lines 91-95) and Card E-1 (lines 34-48) are **correct** for `E^{±}`: one-sided `D_∞(ℓ_0)<2/137` does not imply `|D_N(ℓ_0)|≤2/137`; the family `log Z_r≡−1/15` is a valid counterexample. They are **overclaims** if read as saying the one-sided hypothesis is insufficient for the actual Smith seed `E^+`: relative to `E^+` it is exactly sufficient, and the same witness satisfies `E^+`. The two-sided hypothesis `|D_∞(ℓ_0)|<2/137` implies `E^+` but is strictly stronger than needed for Smith's chain.
- earlier report Theorem 2c/B7/§8 item 6 (`the working archive/earlier report/REPORT.md` lines 133-134, 146, 201, 300) is **literally correct** for `E^+` (`D_∞<2/137` ⇒ `D_N≤2/137` for all `N≥K_0`), but mismatched with the absolute-value `E` defined in its own seed source (earlier report line 28). Under `E^{±}` it needs `|D_∞|<2/137` and the strict margin `ε=2/137−|D_∞|`.
- earlier report §2.1 row B7 (`the working archive/earlier report/REPORT.md` line 43) and the reachability edge `RPD_SUB4 + D_INF_LT → E_SEED` (line 65) use one-sided `D_∞(ℓ_0)<2/137`; they are sound only when `E_SEED` denotes `E^+_SEED`. Consumer DAGs must split the node into `E^+_SEED` (Smith route) and `E^{±}_SEED` (campaign stronger target), with the edge `E^{±}_SEED → E^+_SEED` labelled `PROVED`.
- earlier report §7 item 2 (`the working archive/earlier report/REPORT.md` line 203) correctly flags the definitional mismatch; this report resolves which target the actual consumer needs (`E^+`).

---

## 3. Theorem 2 - Weighted E-handoff: exact cutoff, threshold trichotomy, and sharpness

> **Theorem 2 (`PROVED-CONDITIONAL` on `(R_w^D)`; threshold families and cutoff sharpness `PROVED` in the abstract positive-partition class).**
> Let `w:𝒮→(0,∞)`, `C_w<∞`, and assume `(R_w^D)` (1.1). Then:
> 1. For each `S∈𝒮`, `D_∞(S):=lim_{N→∞}D_N(S)` exists and `|D_N(S)−D_∞(S)|≤C_w w(S)x_N` for every `N≥1`.
> 2. Fix `ℓ_0∈𝒮`, put `δ:=2/137`, `W:=C_w w(ℓ_0)>0`, `D_∞:=D_∞(ℓ_0)`.
>    - (a) **Below threshold.** If `D_∞<δ`, put `ε:=δ−D_∞>0`. For every integer `K_0≥1` with `W L^{-γK_0}≤ε` (equivalently `K_0≥(1/γ)log_L(W/ε)`), one has `D_N(ℓ_0)≤δ` for all `N≥K_0`; hence `E^+` holds at `ℓ_0`. The optimal universal cutoff is
>      `K_0^* := max(1, ceil((1/γ) log_L(W/(δ−D_∞))))`.
>    - (b) **Above threshold.** If `D_∞>δ`, then `D_N(ℓ_0)>δ` for all sufficiently large `N`; `E^+` fails at `ℓ_0`.
>    - (c) **At threshold, undecided.** If `D_∞=δ`, both conclusions occur among positive canonical families satisfying `(R_w^D)` with the same constant `C_w`: there is one with `D_N(ℓ_0)>δ` for all `N≥1` (so `E^+` fails), and one with `D_N(ℓ_0)=δ−W x_N<δ` for all `N≥1` (so `E^+` holds with `K=1`).
> 3. **Cutoff sharpness.** Let `D_∞<δ` and `ε=δ−D_∞>0`. For every integer `K≥1` with `W x_K>ε`, there exists a positive canonical family with `F_N=0` satisfying `(R_w^D)` with constant `C_w`, having `D_∞(ℓ_0)=D_∞`, and satisfying `D_K(ℓ_0)=D_∞+W x_K>δ`. Hence no integer smaller than `K_0^*` is a valid universal cutoff under `(R_w^D)` alone.
> 4. **Two-sided variant.** Replacing `D_∞` by `|D_∞|` throughout (a)-(c) gives the exact handoff and trichotomy for `E^{±}`: `|D_∞|<δ` ⇒ `E^{±}` with the same `K_0^*`; `|D_∞|>δ` ⇒ failure; `|D_∞|=δ` ⇒ both outcomes occur under `(R_w^D)` with the same constant.

**Proof.** (1) For fixed `S` and `N'≥N≥1`, (1.1) gives `|D_{N'}(S)−D_N(S)|≤C_w w(S)x_N`; since `x_N→0`, `D_N(S)` is Cauchy, with limit `D_∞(S)`, and letting `N'→∞` gives the rate.

(2a) For `N≥K_0`, `|D_N(ℓ_0)−D_∞|≤W x_N≤W x_{K_0}≤ε`, so `D_N(ℓ_0)≤D_∞+ε=δ`.

(2b) Choose `N_0` with `W x_N<D_∞−δ` for `N≥N_0`. Then `D_N(ℓ_0)≥D_∞−W x_N>δ` for all `N≥N_0`, so no `K` makes `D_N≤δ` for all `N≥K`.

(2c) On the side class `{2^jℓ_0:j≥0}` put `h(ℓ_0):=1/16` and `h(2^jℓ_0):=0` for `j≥1`; then `(Th)(ℓ_0)=16·(1/16)−0=1` and `(Th)(2^jℓ_0)=0` for `j≥1`. For `σ∈{+1,−1}` define
```
G_N(S) := δ/15 + σ W x_N h(S),   F_N := 0,   Z_N(S) := exp(G_N(S)) > 0.
```
`G_N` is bounded uniformly in `N,S`, hence `G_N=o(S^4)` and `F_N=0` is the exact pressure. At `S=ℓ_0`: `D_N(ℓ_0)=16(δ/15+σW x_N/16)−δ/15=δ+σW x_N`. At `S=2^jℓ_0`, `j≥1`: `D_N(S)=16δ/15−δ/15=δ`. For `N≥K`: at `S=ℓ_0`, `|D_N−D_K|=W|x_N−x_K|≤W x_K=C_w w(ℓ_0)x_K`; at `S≠ℓ_0`, `D_N−D_K=0`. Everywhere `|D_N−D_K|≤C_w w(S)x_K`, so `(R_w^D)` holds with constant `C_w`. For `σ=+1`, `D_N(ℓ_0)=δ+W x_N>δ` for all `N`; for `σ=−1`, `D_N(ℓ_0)=δ−W x_N<δ` for all `N`.

(3) For `σ=+1`, replace the constant `δ/15` by `D_∞/15`: then `D_N(ℓ_0)=D_∞+W x_N`, `D_∞(ℓ_0)=D_∞`, and the same check gives `(R_w^D)` with constant `C_w`, `D_K(ℓ_0)=D_∞+W x_K>δ` whenever `W x_K>ε`. All properties (positivity, `F_N=0`, canonicality) hold as in (2c).

(4) `|D_N(ℓ_0)|≤|D_∞|+W x_N` gives the two-sided below-threshold statement; if `|D_∞|>δ`, either `D_∞>δ` (uses (2b)) or `D_∞<−δ`, in which case `D_N(ℓ_0)<−δ` eventually; at `|D_∞|=δ` choose the sign of `δ/15` in (2c) to make `D_∞=δ` or `−δ` and `σ` to overshoot or undershoot. ∎

**Corollaries (consumer instances).**

- **Power weight `w(S)=S^p`, `(R_p^D)`, `0≤p<4`.** `W=C_p^D ℓ_0^p`; `K_0^*=max(1, ceil((1/γ)log_L(C_p^D ℓ_0^p/(2/137−D_∞))))`. This is the exact one-sided `E^+` version of Card E-1; with `|D_∞|` in place of `D_∞` it is Card E-1 for `E^{±}`, now including the borderline `|D_∞|=2/137` and cutoff optimality.
- **Absolute-log weight `w_b(S)=S^4/[log_2(2S)]^b`, `(L_b^D)`, `b>1`.** `W=C_D w_b(ℓ_0)=C_D ℓ_0^4/[log_2(2ℓ_0)]^b`; the same exact formula gives the log-defect-to-E handoff without passing through a power weight. (At `ℓ_0=1`, `w_b(1)=1` for every `b`, so the formula is identical to the `(R_0^D)` one with `C_D`.)
- **`(R_0)`/`(R_0^D)` weight `w≡1`.** `W=C_w`; `(R_0^D)⇒E^+` from `D_∞<2/137`, while `(R_0)` alone does not supply `E^+` because the constant-shift family `log Z_r≡log2/15` has `ρ≡0` and `D≡log2>2/137` (earlier report Prop. 3).
- **Certified numeric instances.** (i) `L=3, γ=4, w≡1, C_w=1, ℓ_0=1, D_∞=1/137`: `ε=1/137`, `x_1=1/81>1/137`, `x_2=1/6561≤1/137`, so `K_0^*=2`; the sharpness family has `D_1=1/137+1/81=218/11097>2/137`, and `D_N≤2/137` for `N≥2`. (ii) `L=2, γ=19/10, w(S)=S, ℓ_0=1, C=1, ε=1/137`: `2^{57}<137^{10}<2^{76}` gives `K_0^*=4`. (iii) power `p=1, ℓ_0=3, L=3, γ=4, C=1, ε=1/137`: `W=3`, `3^4=81<3·137=411≤6561=3^8`, so `K_0^*=2`; (iv) log `b=2, ℓ_0=2`: `w_b(2)=16/4=4`, `3^4=81<4·137=548≤6561=3^8`, so `K_0^*=2`. All are certified in `checks.py` §S2-S3.

**Scope of Theorem 2.** Part 1-2(a) is the exact transfer from any weighted defect bound plus one reference value `D_∞(ℓ_0)` to the fixed-box seed. Parts 2(b)-(c) and 3 are abstract positive-partition obstructions showing that no stronger conclusion follows from `(R_w^D)` alone; they are not actual Wilson measures. For actual Wilson, every `(R_w^D)` and the value `D_∞(ℓ_0)` remain `OPEN`.

---

## 4. Consumer card MG - From `E^+` to the continuum gap (Smith route)

**Hypotheses consumed (source-locked).** `E^+` at an admissible `ℓ_0∈2M_Bℕ` with `K≥1`; for the continuum conclusion, Smith's conventions on the refining family with dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `j_N≥1`, `N2^{-j_N}→0` (e.g. `j_N=N^2`), and the existence half (Theorem 1.1 clauses) plus the named inputs for O(4) covariance / Wightman structures. None is proved for actual 4D SU(2) Wilson here.

**Card MG-1 (`PROVED-CONDITIONAL`, quoting Smith Lemma 10.75, Proposition 10.76, Theorem 10.18; `research/SMITH_AUDIT.md` lines 270-292, 603-604; `research/THEOREM_A_TO_SMITH.md` lines 21-27, 135-146).** Let `C_*=1708/25` and `q:=C_* sup_{N≥K}D_N(h;ℓ_0)`. Under `E^+`:
```
q ≤ C_*·(2/137) = 3416/3425 < 1,     1−q ≥ 9/3425,
m_{ℓ_0} := ℓ_0^{-1} log(1/q) ≥ ℓ_0^{-1} log(3425/3416)
          > 0.00263119578… / ℓ_0.
```
For every `N≥K` and `j≥0`, the Hamiltonian on the spatial torus `(a_Nℤ/2^jℓ_0ℤ)^3` at `β_N(h)` has gap `≥ℓ_0^{-1}log(1/q_N)≥m_{ℓ_0}`, with `q_N=C_*D_N(h;ℓ_0)`; for `j≥1` its excited trace obeys `ϑ(2^{j-1}ℓ_0/a_N)≤(50/1708)q^{2^{j-1}}`. For the refining family with dyadic sides, `ker H=ℂΩ` and `Δ_⊥≥m_{ℓ_0}`; Theorem 10.18 then gives `spec H⊂{0}∪[m,\infty)` for every `0<m≤Δ_⊥` (and coordinate-direction clustering).

**Composition with Theorem 2 (`PROVED-CONDITIONAL`).** Let `(R_w^D)` hold with `C_w,x_K=L^{-γK}`, and suppose `D_∞(ℓ_0)<δ`. Choose `K_0≥K_0^*` as in Theorem 2(a) so that `W L^{-γK_0}≤ε:=δ−D_∞`. Then for all `N≥K_0`, `D_N(ℓ_0)≤D_∞+W L^{-γK_0}=:D_*≤δ`, so
```
q ≤ C_* D_* ≤ 3416/3425,
m_{ℓ_0} ≥ ℓ_0^{-1} log(1/(C_* D_*)) ≥ ℓ_0^{-1} log(3425/3416).        (4.1)
```
In particular the weighted defect bound plus the single reference value `D_∞(ℓ_0)` gives an explicit gap lower bound through Smith's chain, with exact constants `1708/25`, `3416/3425`, `3425/3416`, `50/1708`, and no circular appeal to `E^{±}`. For strict `W L^{-γK_0}<ε`, `D_*<δ` and the bound in (4.1) is strictly better. If `D_∞(ℓ_0)≥δ`, no such conclusion follows; if `D_∞=δ`, Theorem 2(c) shows `(R_w^D)` alone does not even decide `E^+`. The `2/137` threshold is tuned, not physically sharp (`SMITH_AUDIT.md` lines 634-638): any smaller positive `s_*` with `C_*s_*<1` works in the deterministic chain.

---

## 5. Consumer card H2 - `(H2)_diag`, One Cube/Theorem A′ constants, and the no-C15-edge verdict

**Card H2-1 (`OPEN`; source verdict `PROVED` for the non-edge).** No C15 result in the audited corpus implies `(H2)_diag`, `BP_loc`, `SDPI`, coherence, fibre margin, or any block-averaging Wall-II input. The closure of all C15 output nodes contains none of `H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP` (earlier report §6 lines 236-262, 293-302; earlier report §2.3 line 67); the three missing bridge lemmas WII-1 (terminal KP class → uniform coarse block SDPI/H2), WII-2 (scalar defect → trace/FVC budget), WII-3 (defect/tower bound → `BP_loc`/coherence/fibre) are all unproved (`OPEN`). The C17 `H2` quantity is a separate node with no C15 edge (earlier report §7 line 281). Positivity/reflection-positivity alone does not fix coherence/fibre constants; the repaired non-flat pure-link separator gives `(H1)+(H2)_diag+BP_loc ⇏ E` in a constrained class (earlier report §2), but this does not touch actual Wilson.

**Card H2-2 (`PROVED-CONDITIONAL`, quoting Theorem A′/B2 constants; `research/THEOREM_A_TO_SMITH.md` lines 43-49, 102-121, 180-189, 209-219).** If `(H2)_diag` holds independently on the diagonal dyadic straight-path block tower with constants `C_A<∞`, `Γ≥1` (`C_{A,j}≤C_A`, `∏_{i=j}^kC_{B,i}≤Γ`), then Cor. 166 gives `(H1)` `BP(n_0,1/2)` and Cor. 102 gives `BP(n_k,ϖ)` with
```
ϖ = min(1/2, 1/C_A) / Γ,        n_j=2^j n_0,  ℓ=n_0 a_0.
```
Repaired Theorem A′/B2 then gives, conditional on the Def.-44 diagonal limit, its nontriviality (`H≠ℂΩ`), and the uniform renormalization/AC regularity of observables,
```
m_* = 16ϖ/(625 e^2 ℓ)  = 16 min(1/2,1/C_A)/(625 e^2 Γ ℓ)   (official rate),
m_*^{imp} = ϖ/(16 e^2 ℓ) = min(1/2,1/C_A)/(16 e^2 Γ ℓ)    (improved rate, n_k→∞),
m_*^{imp} = (625/256) m_*,      625/256 = 2.44140625.                       (5.1)
```
At `C_A=Γ=1`: `ϖ=1/2`, `m_*=8/(625e^2ℓ)≈0.001732292/ℓ`, `m_*^{imp}=1/(32e^2ℓ)≈0.004229228/ℓ`, ratio `625/256`. `(H2)_diag` and `E^+` are different finite-volume inequalities: neither is known to imply the other in the corpus (`THEOREM_A_TO_SMITH.md` lines 183-189); Smith's direct `E^+` route does not use `(H2)` or diagonal `BP`, and the One Cube route does not use `E^+`. Therefore any consumer citation `UPT ⇒ H2`, `(R_p) ⇒ (H2)_diag`, `E ⇒ (H2)_diag`, or `E ⇒ mass gap via H2` is an overclaim and must be rejected. (Note also `E^+` alone yields a mass gap only through the separate existence/regularity inputs of Card MG-1, not unconditionally.)

---

## 6. Overclaim and erratum ledger

| ID | Overclaim / compressed statement | Exact correction | Label | Evidence / line lock |
|---|---|---|---|---|
| **OC-1 (new, main)** | earlier report Card E-1/O1: one-sided `D_∞(ℓ_0)<2/137` is "insufficient" for the seed consumer theorem; `log Z_r≡−1/15` refutes one-sided `E`. | Correct only for the campaign target `E^{±}`. For the source-faithful Smith target `E^+`, one-sided `D_∞<2/137` is exact and sufficient (Theorem 2), and `log Z_r≡−1/15` *satisfies* `E^+` (`D=−1≤2/137`) while failing `E^{±}`. Carry both cards with names `E^+`/`E^{±}`. | `PROVED-CONDITIONAL` + `COUNTEREXAMPLE` (abstract) | earlier report lines 7, 34-48, 91-95; SMITH_AUDIT lines 584-589; THEOREM_A_TO_SMITH lines 21-27, 135, 145 |
| **OC-2** | earlier report Theorem 2c/B7/§8 item 6 defines `E` with `|D_N|≤2/137` but states `D_∞(ℓ_0)<2/137 ⇒ D_N(ℓ_0)≤2/137`. | Literal statement is correct for `E^+` and matches Smith; under the report's own `E^{±}` it needs `|D_∞|<2/137`, `ε=2/137−|D_∞|`. | `PROVED-CONDITIONAL` under `E^+`; erratum of definition under `E^{±}` | earlier report lines 133-134, 146, 300; earlier report line 28 |
| **OC-3** | earlier report B7 row `RPD_SUB4 + D_INF_LT → E_SEED` and text `D_∞(ℓ_0)<2/137` | Sound only if `E_SEED` is split into `E^+_SEED` (Smith, one-sided) and `E^{±}_SEED` (campaign, absolute value), with `E^{±}_SEED ⇒ E^+_SEED`; the old single node hides which hypothesis each edge consumes. | `PROVED` graph correction / `ERRATUM` of node typing | earlier report lines 43, 65; earlier report lines 7, 34-48 |
| **OC-4** | earlier report O2-O8 and earlier report E1-E4, earlier report/earlier report accepted errata | Confirmed and carried as baseline: `p↓0` tower `S_s=3^{s^2}` (`(R_p)` all `p>0`, fails `(R_0)`); `(R_0)⇏E` (`log Z_r≡c`, `c>2/2055`) and `E⇏(R_0)`; pointwise defect vanishing insufficient (`H(ε)<∞`, `b>1`); finite-box `(CB0)⇏(R_0)`; `(CB1)` summed budget `<1/4097` with sharp `ψ`-threshold; two-state pressure `F_r=F_0+2x_r`; `p_*` realization corrected; absolute-log `h_1` normalization; `J_exact=J+g(16)`; ray-relative vs absolute-log tower; earlier report Thm 2 line-137 extra `A_0` typo. | inherited `ERRATUM`/`COUNTEREXAMPLE` | earlier report lines 96-102; earlier report; earlier report line 201; earlier report §4 |

**No new actual-Wilson overclaim found.** All seed reports (earlier report/325/327/329/336/494, report accepted reports) label actual 4D SU(2) Wilson targets `OPEN`; the only consumer-visible defects are the definitional conflation OC-1..OC-3 and the borderline/sharpness gaps closed by Theorem 2.

---

## 7. Certified computation and reproducibility

Run from the repository root:
```sh
python3 the working archive/earlier report/checks.py > the working archive/earlier report/checks.log
tail -1 the working archive/earlier report/checks.log    # SUMMARY: PASS=160 FAIL=0
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`), deterministic, reads no files. Sections:
- **S0** Smith constants: `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1−q=9/3425`, `2/137<25/1708`, rational series bracket `log(3425/3416)∈(0.002631,0.002632)`, `3/274<2/137`.
- **S1** `E^+` vs `E^{±}`: negative family `log Z≡−1/15` (`D=−1`, `D≤2/137`, `|D|>2/137`, `ρ=0`), positive constant family (`log2∈(0.693147,0.693148)>2/137`), exact threshold `15·(2/2055)=2/137`, negative controls.
- **S2** extremal families on `{2^jℓ_0}`: `Th=1_{S=ℓ_0}`, `D_N(1)=15c+σαx_N`, `D_N(2^j)=15c`; threshold `δ` overshoot/undershoot for `σ=±1`; `(R_0^D)` row bounds; sharpness at `L=3,γ=4` (`D_1=218/11097>2/137`, `K_0^*=2`) and exact integer chain `2^{57}<137^{10}<2^{76}` (`K_0^*=4`).
- **S3** weighted instances: power `p=1, ℓ_0=3` (`W=3`, `81<411≤6561`, `Wx_2=3/6561≤1/137`); log `b=2, ℓ_0=2` (`w_b(2)=4`, `81<548≤6561`, `Wx_2=4/6561≤1/137`); `w_b(1)=1`.
- **S4** mass-gap/H2 constants: `50/1708=25/854`, refined `q` bound, `625/256=2.44140625`, `(16/625)·(625/256)=1/16`, sample `ϖ=1/2`, `m_*` coefficient `8/625`, `m_*^{imp}` coefficient `1/32`, ratio `625/256`, certified `e^2∈(7.38,7.39)` and sample decimals.
- **S5** inherited consumer constants: power tables and round trips, `5865/561289`, `2/2329`, `1/16781312`, `4093/274945015808`, critical sums `1/80,1/26,1/8,1/2`, `s_max` tables, `59/40<3/2` margin `1/40`, exact `1027<q<1028` Taylor/alternating certificates, `D(1027)>2/137>D(1028)`, `16(1+1/16)=17`, `16(1+t)<32`.
- **S6** corruption/negative controls.

Finite rational checks certify the stated algebra and finite inequalities; transcendental bounds use explicit rational series brackets. They do not certify any actual-Wilson estimate.

---

## 8. Opening → result → ledger change and source verdicts

| Source (file / lines) | Statement locked | Verdict for consumers |
|---|---|---|
| `research/SMITH_AUDIT.md` 259-308, 580-638 | `D_r(h;S)`, **(E)** one-sided `D_N(h;ℓ_0)≤2/137 ∀N≥K`, equivalences `D_∞<2/137` and one-cutoff form; Lemma 10.75, Prop. 10.76; `C_*=1708/25`, `q≤3416/3425`, `m≥ℓ0^{-1}log(3425/3416)`; `2/137` tuned not sharp | `QUOTE`/source-faithful; `E^+` is the actual Smith consumer seed; actual Wilson `E^+` `OPEN` |
| `research/THEOREM_A_TO_SMITH.md` 21-29, 43-49, 102-121, 129-189, 209-219 | Smith route consumes `E^+`; One Cube route consumes `(H2)_diag`; `m_*=16ϖ/(625e^2ℓ)`, `m_*^{imp}=ϖ/(16e^2ℓ)`; `E_Smith` and `(H2)_diag` not known to imply each other | `PROVED-CONDITIONAL` consumer cards; both inputs actual-Wilson `OPEN`; no C15→H2 edge |
| earlier report line 28; earlier report lines 45-49, 134-140 | Campaign `E^{±}` (`|D_N|≤2/137`); adjacent-step route uses `D_{K0}≤1/137` | `E^{±}` strictly stronger than `E^+`; retained as a sufficient target |
| earlier report lines 119-148, 193-262, 281, 300 | All-box propagation, Thm 2c one-sided statement vs absolute-value `E`; consumer edges; Wall-II non-edge; WII-1..3 | Theorem 2c correct for `E^+`; needs `|D_∞|` under `E^{±}`; no C15→Wall-II edge |
| earlier report lines 189-205 | Target reduction; absolute-log theorem; definition qualification one-sided vs two-sided | Confirmed; resolved here by `E^+`/`E^{±}` split |
| earlier report lines 43, 65, 88-129 | B7 row and DAG node `E_SEED` with one-sided `D_inf<2/137`; two-box adjacent bridge | Sound for `E^+_SEED`; split `E^+_SEED`/`E^{±}_SEED` (OC-3); Card E-2 two-box keeps `17`, `2/2329` |
| earlier report lines 7, 34-48, 91-104 | Card E-1 two-sided correction, O1 counterexample, OP-1 constants | Correct for `E^{±}`; scope-corrected for `E^+` (OC-1); all constants confirmed |

**Ledger change.** `C15-L8` moves from the inherited inconsistent single-`E` contract to a source-faithful, machine-checked consumer contract: (i) `E^+` vs `E^{±}` split with strictness witness; (ii) weighted E-handoff Theorem 2 with exact cutoff `K_0^*`, threshold trichotomy, and sharpness for power/log/arbitrary weights; (iii) Card MG-1 with exact constants `1708/25`, `3416/3425`, `3425/3416`, `50/1708`, and explicit separate inputs; (iv) Card H2-1/H2-2 with the no-edge verdict and One Cube constants `min(1/2,1/C_A)/Γ`, `16/625`, `1/16`, `625/256`; (v) overclaim ledger OC-1..OC-4. `C15-L2` consumer card is restated for the source-faithful target without changing any `(UPT)` hypothesis status. All actual 4D SU(2) Wilson targets - `(R_p)` `p<4`, log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E^+`, `E^{±}`, `(H2)_diag`, mass gap, Clay - remain **`OPEN`**; no breakthrough/Clay claim is made.

*End of earlier report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
