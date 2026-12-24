# earlier report - Campaign C15 Bridge/Consumer 2 (B2): Actual-Wilson consumer contract for E / mass gap / H2, corrected E-cutoff, and overclaim ledger

## Integrator card

- **Slot / role / wave:** earlier report, Bridge/Consumer 2 (B2), Campaign C15 (report); date 2026-12-23.
- **Exact claims and labels:**
  1. **E-handoff contract (corrected two-sided theorem; `PROVED-CONDITIONAL` on `(R_p^D)` and a two-sided reference bound, `COUNTEREXAMPLE` to the one-sided form in the abstract positive-partition class).** Under `(R_p^D)` with rate `x_N=L^{-γN}` and `|D_∞(ℓ_0)|<2/137`, `ε:=2/137-|D_∞(ℓ_0)|>0`, every integer `K_0≥(1/γ)log_L(C_p^D ℓ_0^p/ε)` gives `|D_N(ℓ_0)|≤2/137` for all `N≥K_0` (= seed `E`). The one-sided hypothesis `D_∞(ℓ_0)<2/137` used in the seed consumer theorem is insufficient: the exact negative-shift family `log Z_r(S)≡-1/15` has `D_N≡-1`, `ρ≡0`, all `(R_p)` with `C_p=0`, `D_∞=-1<2/137`, yet `|D_N|=1>2/137`.
  2. **Two-box E handoff (`PROVED-CONDITIONAL`).** If `|ρ_{N,K_0}(ℓ_0)|,|ρ_{N,K_0}(2ℓ_0)|≤ε` for all `N≥K_0`, then `|D_N(ℓ_0)|≤|D_{K_0}(ℓ_0)|+17ε`; constant `17` is sharp, and at `D_{K_0}=0` the exact error ceiling is `ε≤(2/137)/17=2/2329`.
  3. **UPT card (`PROVED-CONDITIONAL`; `(UPT)` `OPEN` for Wilson).** `(UPT)` delivers `(R_0)` with `C_0=C_{poly}A_0` (defect constant `17C_0`, canonical inversion `1/15`, round trip `17/15`) and `E` directly; it is strictly stronger than two-box `(CB0)`, fixed-two-box `(CB1)` and `(UCA)`.
  4. **Mass-gap and H2 cards (`OPEN`; scope verdict `PROVED` for the audited typed graph/non-edge).** No C15/C20 hypothesis or theorem in the audited corpus implies a continuum mass gap, `(H2)_diag`/Wall-II inputs, or the C17 `H2` quantity. The only consumer edge into existence is via the scalar seed `E`; the three missing bridge lemmas WII-1..WII-3 remain `OPEN`. Any claim `UPT ⇒ H2` or `E ⇒ mass gap` is an overclaim.
  5. **Operator/defect consumer card (`PROVED`).** Exact constants `16+2^p` (`17,18,20,24,32`), `1/(16-2^p)` (`1/15,1/14,1/12,1/8,∞`), finite-horizon `(J+1)/16` (`(J+1)/81` for `q=3`), log `ζ(b)/16` for `b>1` (one-log loss), log threshold `b>1`, tower collapse factor `1/(1-L^{-γ})`, transfer window `s_max(p)=1+γ/p`, two-state sharp `(R_4^D)` constant `C_D^*≈11.324910344148` (`NUMERICAL` bracket), critical sums at `L=3,γ=4` equal to `1/80,1/26,1/8,1/2`, and the `1027↔1028` flat/cyclic phase boundary.
- **Scope:** every positive theorem is exact operator/sequence algebra, conditional consumer algebra, or an explicit statement in the **abstract positive-partition class**. No actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap, or H2 estimate is proved; all remain `OPEN`. No breakthrough claim is made.
- **Constants certified:** `17, 18, 20, 24, 32`; `1/15, 1/14, 1/12, 1/8`; `17/15, 9/7, 5/3, 3`; `2/137=0.01459854…`; `2/2055=2/(15·137)`; `2/2329`; `1/4097`; `1/16781312`; `4093/274945015808`; `1/8192`; `ζ(2)/16∈(0.10280,0.10282)`; `ζ(3)/16∈(0.0751,0.0752)`; `ζ(4)/16∈(0.06764,0.06765)`; `R=1-log cosh1∈(0.566219,0.566220)`; `C_D^*=11.324910344148…`; `1027<q<1028`; `J_exact=J+log(1+e^{-32})=8.366359531711632…`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic, reads no files, **246 PASS / 0 FAIL**).
- **One-line public summary:** Consumer-ready theorem cards and exact constants for the dilation-defect bridge to E, mass gap and H2, with a corrected two-sided E cutoff, sharp two-box/tower certificates, and an explicit overclaim ledger.
- **Opening exploited:** report Campaign C20 seed corpus (`campaigns/report/C20/DOSSIER.md`; reports earlier report, earlier report, earlier report, earlier report, earlier report, earlier report), in particular the earlier report B1 consumer-chain compilation whose compressed E statement carried the one-sided cutoff.
- **Ledger item moved:** **C15-L8** (E/C01/C03 consumer bridge and actual-Wilson instantiation): corrected quantitative E handoff with certified counterexample, exact E cutoff procedure, and line-locked theorem-card/source verdicts. Scope enforcement for **C15-L1..L5/L7** via the overclaim/erratum ledger. Actual-Wilson leaves unchanged `OPEN`.

---

## 1. Definitions used by consumers (from the audited corpus)

For each cutoff depth `r` and side `S` in a side class `𝒮⊂(0,∞)` closed under `S→2S`: `Z_r(S)>0`, `F_r:=lim_{S→∞}S^{-4}\log Z_r(S)`, `G_r(S):=\log Z_r(S)-F_rS^4=o(S^4)` (canonical), `ρ_{N,K}:=G_N-G_K`, `D_r(S):=16\log Z_r(S)-\log Z_r(2S)`, and the exact dilation identity `D_N-D_K=Tρ_{N,K}=16ρ_{N,K}(S)-ρ_{N,K}(2S)` (earlier report §1 lines 19-23; earlier report eq. (1.1) lines 24-32). Targets:

- `(R_p)`: `|ρ_{N,K}(S)|≤C_p S^p x_K`; `(R_p^D)`: `|D_N(S)-D_K(S)|≤C_p^D S^p x_K`, for all `N≥K≥1`, `S∈𝒮`, `0≤p<4`, `x_K=L^{-γK}`, `γ=a-υ>0`.
- `E` (as fixed in the C20/C15 corpus, earlier report §1 line 28; earlier report Thm 2): `∃ℓ_0 ∃K_0 ∀N≥K_0: |D_N^{(2)}(ℓ_0)|≤2/137`.
- `(UPT)`: uniform all-torus Kotecky-Preiss class for `A_K^W` and `A_K^W+W_{N,K}` with constants independent of `K,N,S` and `‖W_{N,K}‖_*≤x_K≤A_0L^{-γK}` (earlier report line 29).
- `(CB0)`: two-box coarse action in a controlled strong-coupling class with one-box trace `X≤1/8192`; `(CB1)`: approximate reference actions with summed free-energy comparison error `<1/4097` (earlier report line 30; earlier report lines 226-230).

All fixed-box/`E` results below are conditional on such hypotheses; the hypotheses are `OPEN` for actual 4D SU(2) Wilson.

## 2. Consumer-ready theorem cards

### Card E-1 - Quantitative E handoff (corrected two-sided form) · `PROVED-CONDITIONAL`

**Hypotheses.** Canonical `G_r`, `(R_p^D)` with `0≤p<4`, `x_N=L^{-γN}`, and at a fixed side `ℓ_0`:
`|D_∞(ℓ_0)|<2/137`, where `D_∞(S):=lim_{N→∞}D_N(S)` exists by Theorem 2(a) below. Put `ε:=2/137-|D_∞(ℓ_0)|>0`.

**Conclusion.** For every integer
`K_0 ≥ (1/γ) log_L(C_p^D ℓ_0^p / ε)` (i.e. `C_p^D ℓ_0^p L^{-γK_0}≤ε`), one has
`|D_N(ℓ_0)| ≤ |D_∞(ℓ_0)| + C_p^D ℓ_0^p L^{-γK_0} ≤ 2/137` for all `N≥K_0`,
so seed `E` holds at `ℓ_0`. Under `(R_p)` replace `C_p^D` by `(16+2^p)C_p`; under the two-box input use Card E-2.

**Proof.** Theorem 2(a) (all-box propagation, earlier report lines 137-142) gives `|D_N(S)-D_∞(S)|≤C_p^D S^p x_N` for all `N`. At `S=ℓ_0` and `N≥K_0`, `|D_N(ℓ_0)|≤|D_∞(ℓ_0)|+C_p^Dℓ_0^p L^{-γK_0}≤|D_∞(ℓ_0)|+ε=2/137`. ∎

**Necessity of two-sided control (`COUNTEREXAMPLE`, abstract positive class).** The hypotheses with one-sided `D_∞(ℓ_0)<2/137` do not imply `E`. Take `log Z_r(S):=-1/15` for every `r,S` (so `Z_r>0`), `F_r=0`, `G_r≡-1/15=o(S^4)` canonical, `ρ_{N,K}≡0` (all `(R_p)` and `(R_p^D)` hold with `C_p=C_p^D=0`), and `D_r≡16(-1/15)-(-1/15)=-1`. Then `D_∞=-1<2/137`, yet `|D_N|=1>2/137` for all `N`, so `E` fails at every box. This is the negative mirror of the earlier report Prop. 3 positive constant family `log Z_r≡c` (`D=15c`); both are certified in `checks.py` §S5. If an independent lower bound `D_N(ℓ_0)≥-2/137` is available, one-sided `D_∞<2/137` suffices; absent such a sign/lower bound, the two-sided hypothesis is required.

**Certified numeric instance.** `C=1, ℓ_0=1, p=1, ε=1/137, L=2, γ=19/10`: `K_0=4`, certified exactly by `2^{57}<137^{10}≤2^{76}` (`checks.py` §S5), and `|D_N(1)|≤|D_∞(1)|+2^{-19N/10}≤|D_∞(1)|+1/137≤2/137` for all `N≥4`.

### Card E-2 - Two-box terminal handoff · `PROVED-CONDITIONAL`

**Hypotheses.** Fixed `K_0`, fixed physical box `ℓ_0`, and `|ρ_{N,K_0}(ℓ_0)|≤ε`, `|ρ_{N,K_0}(2ℓ_0)|≤ε` for all `N≥K_0`.

**Conclusion.** `|D_N(ℓ_0)|≤|D_{K_0}(ℓ_0)|+17ε` for all `N≥K_0`; hence `E` holds at `ℓ_0` whenever `|D_{K_0}(ℓ_0)|+17ε≤2/137`. At `D_{K_0}=0` the exact admissible ceiling is `ε≤2/2329≈0.0008587`; for `ε=1/4097`, `17ε=17/4097≈0.0041494<2/137≈0.0145985`.

**Sharpness.** `D_N-D_{K_0}=Tρ_{N,K_0}(ℓ_0)=16ρ(ℓ_0)-ρ(2ℓ_0)`; on `|ρ(ℓ_0)|,|ρ(2ℓ_0)|≤ε` the maximum of `|16a-b|` is `17ε`, attained at `(a,b)=(ε,-ε)`. Exact arithmetic `2/137-17/4097=5865/561289>0` and `(2/137)/17=2/2329` is checked in §S5. (Inherited from earlier report §0.5 lines 64-72; absolute-value triangle closure added here.)

### Card E-3 - (UPT) direct path · `PROVED-CONDITIONAL` (`(UPT)` `OPEN`)

Under `(UPT)`: (i) `|G_{K,W_{N,K}}(S)-G_K(S)|≤C_{poly}x_K` uniformly in `S,K,N`, giving `(R_0)` with `C_0=C_{poly}A_0`, defect constant `17C_0`, canonical inversion constant `1/15`, residual↔defect round trip `17/15`; (ii) the reference KP expansion gives `|D_K^{(2)}(ℓ_0)|≤CM_0^3e^{-caM_0}` at fixed `ℓ_0` as `K→∞`, i.e. `E` directly. The literal chain `(UPT)⇒(R_0)⇒E` is invalid at the second arrow (earlier report Prop. 3/4 lines 90-102); consumers must cite the two arrows separately. `(UPT)` is strictly stronger than two-box `(CB0)`, fixed-two-box `(CB1)`, and `(UCA)`. Adjacent-step weakening: `(REF)+(AR_0)` imply `(R_0)` with `C_0=C_{0,adj}A_0/(1-L^{-γ})` and `E` (earlier report Thm 2 lines 45-49, 134-140).

### Card MG-1 - Mass gap · `OPEN` (no C15/C20 edge)

No theorem in the C20/C15 corpus proves a continuum mass gap or supplies a continuum-gap input. In the audited typed consumer graph (earlier report §6 lines 236-262, 293-302), the C20 outputs `C20_OP_CLASS, C20_RP, C20_LOG, C20_TOWER, C20_UPT, C20_CB0, C20_CB1` reach only `E_SEED`, `CTL_SCALAR`, `E1_SCALAR` and conditionally `WIGHTMAN`; they do **not** reach `CONTINUUM_GAP` or any wall-II node. `E` is a fixed-box scalar defect seed and carries no spectral-gap content. Consumers must not cite any C15/C20 result as a mass-gap theorem.

### Card H2-1 - (H2)_diag / Wall-II H2 and C17 H2 · `OPEN` (no proved bridge)

- For `(H2)_diag` / block-averaging Wall-II inputs (`H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC`): no C15/C20 hypothesis implies any of them; the typed graph has a non-edge, and the three needed lemmas WII-1 (terminal KP class → uniform coarse block SDPI/H2), WII-2 (scalar defect → trace/FVC budget), WII-3 (defect bound → `BP_loc`/coherence/fibre) are all unproved (earlier report §6.3 lines 256-262, §8 line 301). Positivity/reflection-positivity alone does not fix coherence/fibre constants (cited in earlier report §6.2). Label `OPEN`; this is an absence of any proved implication or algebraic identity, not a theorem that no future Wilson-specific lemma could exist.
- For the C17 `H2` node: C20/C15 is orthogonal to C17 in the interface map (earlier report §7 line 281: "Orthogonal; no edge either way"), and `E` feeds C17 only through an independent continuation input, never as an H2 bound.
- The only shared downstream node of C15/C20 with existence is `E_SEED`; any consumer citation `UPT ⇒ H2` or `(R_p) ⇒ (H2)_diag` is an overclaim and must be rejected.

### Card OP-1 - Defect/residual operator and tower constants · `PROVED`

| Statement | Exact constant | Source (line-locked) | Checks |
|---|---|---|---|
| `(R_p^D)⇒(R_p)` (q=2, p=0..3) | `1/(16-2^p)=1/15,1/14,1/12,1/8` | earlier report §2 lines 43-53; earlier report Cor 1.1 lines 75-91 | §S0 |
| `(R_p)⇒(R_p^D)` (q=2) | `16+2^p=17,18,20,24,32` (p=4 ∞ inverse) | same | §S0 |
| Canonical residual↔defect round trip p=0 | `17/15` (sharp) | earlier report line 13; earlier report line 142 | §S0 |
| Finite-horizon amplification | `(J+1)/16` (q=2), `(J+1)/81` (q=3) | earlier report §2 lines 39-41 | §S1 |
| Log defect b>1 → residual b−1 | exact norm `ζ(b)/16`; `ζ(2)/16∈(0.10280,0.10282)`, `ζ(3)/16∈(0.0751,0.0752)`, `ζ(4)/16∈(0.06764,0.06765)` | earlier report Thm 3 lines 81-86; earlier report §1.2 lines 90-111 | §S2 |
| Log threshold | `b>1`; at `b=1`, `H(2^n)≥1+n/2↑∞` | earlier report Thm 3; earlier report Thm 1 | §S2 |
| Tower collapse / adjacent suffices | `1/(1-L^{-γ})` sharp | earlier report line 28-31; earlier report §0.3 lines 32-42 | cited |
| Coexistence tower ratios | `C_p^{min}=3^{(4-p)K}`, UPT ratio `3^{4K}`, `R=1-log cosh1∈(0.566219,0.566220)` | earlier report §2.3 lines 124-126 | §S3 |
| Two-state `(R_4^D)` sharp constant | `C_D^*=11.324910344148…` (`NUMERICAL` bracket `(11.3249,11.3250)`, root `y*=0.3008181520898991…`) | earlier report Thm 2 lines 78-95 | §S3 |
| Transfer endpoint | `s_max(p)=1+γ/p`: at γ=19/10 `29/10,39/20,49/30,59/40`, `59/40<3/2` (margin `1/40`); at γ=1 `2,3/2,4/3,5/4` | earlier report §5.2 lines 212-224 | §S4 |
| Critical-box geometric sums (L=3,γ=4,p=0..3) | `1/80, 1/26, 1/8, 1/2` | earlier report Thm 3(a) line 161 | §S4 |
| Absolute-log critical threshold | `b>1` summable with `C_D(4/(γlog_2L))^bζ(b)`; residual-only needs `b>2` | earlier report Thm 3(b),(d) lines 162-181 | §S4 |
| `(CB1)` budget constants | `2/8192-1/4097=1/16781312>0`; `2/8192-3/8192^2-1/4097=4093/274945015808>0` | earlier report Thm 4 line 118; earlier report line 230 | §S5 |
| Flat/cyclic phase boundary | `1027<q=1/(e^{2/2055}-1)<1028`; `D(1027)>2/137>D(1028)`; margin `>1.15×10^{-9}` | earlier report §1 lines 42-63 | §S7 |

## 3. Overclaim and erratum ledger (flag + correction + lock)

| ID | Overclaim / compressed statement | Exact correction | Label of correction | Evidence / lock |
|---|---|---|---|---|
| **O1 (new, main)** | earlier report Thm 2c (lines 133-134, proof line 146), §0 line 16, edge B7 line 201, §8 item 6 line 300: `D_∞(ℓ_0)<2/137` ⇒ quantitative `E` with `D_N(ℓ_0)≤2/137`. | Under the corpus definition `E: |D_N(ℓ_0)|≤2/137`, the hypothesis must be two-sided: `|D_∞(ℓ_0)|<2/137`, `ε:=2/137−|D_∞(ℓ_0)|`. Counterexample: `log Z_r≡−1/15` gives `D≡−1`, `ρ≡0`, `(R_p)` with `C_p=0`, `D_∞=−1<2/137`, yet `|D_N|=1>2/137`. Keep one-sided form only if a lower bound `D_N≥−2/137` is separately supplied. | `PROVED-CONDITIONAL` (+ `COUNTEREXAMPLE` abstract to one-sided) | §S5 checks: negative shift, `2/2055`; Card E-1 |
| **O2** | "`(R_p)` for all `p<4` ⇒ `(R_0)`" (consumer limit argument). | False: odd-anchor tower `S_s=3^{s^2}`, `x_s=3^{-s}`, `log Z_r(S_s)=(1/16)1_{s<r}` satisfies `(R_p)`,`(R_p^D)` for every `p>0` (e.g. `C_1=1/16`, `C_1^D=1`) but fails `(R_0)` since residual `1/16` and defect `1` at `S_s,N=s+1,K=s` exceed any `C3^{-s}`. | `COUNTEREXAMPLE` abstract | earlier report §0.4 lines 56-62, proof lines 130; §S6 |
| **O3** | "All residual bounds `(R_p)` (even `C_p=0`) / `(R_0)` ⇒ `E`." | False: constant family `log Z_r≡c` has `ρ≡0`; `D≡15c>2/137` iff `c>2/2055` (`c=log2/15` gives `D=log2>2/137`), so `E` fails at every box. `E` also does not imply `(R_0)`. | `COUNTEREXAMPLE` abstract | earlier report Prop 3 lines 90-94; §S5 |
| **O4** | Pointwise defect vanishing `b(S)→∞` (or defect ratio →0) ⇒ log-improved residual bound at `p=4`. | False: tower `S_K=3^K`, `J_K=K+1`, `ε=1/(J_K+1)` has defect ratio `1/(K+2)→0` everywhere and residual ratio exactly `1/16` at every `S_K`; violates every `(R_p)` `p<4` and every `(log)^{-b}` bound `b>0`. Exact defect-level criterion is dyadic summability `H(ε)=sup_jΣ_{m≥0}ε_{j+m}<∞` (`b>1` for `(j+1)^{-b}`). | `PROVED` operator algebra + `COUNTEREXAMPLE` abstract | earlier report Prop 2 lines 64-73, Thm 3 lines 81-86 |
| **O5** | Finite-box `(CB0)` data ⇒ `(R_0)` or all-side control. | False for any finite box list `B`: choose prime `q` not dividing `B∪2B`; `log I_N(q^K)=(1/16)1_{N≥K+1}` gives `D_N≡0` on `B∪2B` (trace `X=0≤1/8192`) but defect increment `1` at `q^K`, violating `(R_0)`. `(CB0)` supplies `E` only via exact block-spin propagation, conditionally. | `PROVED` separation abstract | earlier report Thm 4 lines 110-118; §S6 |
| **O6** | `E`/"two-box `(CB1)`" as a residual-norm smallness; `earlier report` bracket `C_*∈[1/(16(α-1)), α/(16(α-1))]`; `32` as sharp `(R_4^D)` constant. | `(CB1)` budget is summed free-energy comparison error `<1/4097` (not action norm; two-state response `Δ=0.566219` exceeds it by factor `>2000`); exact log norm is `ζ(α)/16` for `α>1, β≤α-1` (bracket superseded); sharp two-state `(R_4^D)` constant is `C_D^*=11.3249103441…`, `32` is only a valid coarse bound. | `PROVED` / tightening | earlier report §1.2 lines 90-111; earlier report §0 items 2-3, §5; §S3 |
| **O7** | earlier report eq. (0.7) limit `J=16Δ−log2` dropping `g(16)`. | `G_K(2R_K)=g(16)=log(1+e^{-32})≈1.26641655×10^{-14}≠0`; exact limit `J_exact=J+g(16)=8.366359531711632…`; no inequality or tower conclusion changes. | `ERRATUM` | earlier report line 28, §5; §S8 |
| **O8** | earlier report Prop. 4 log tower used against an absolute-log consumer weight `S^4/[log_2(2S)]^b`. | That tower is ray-relative (`S_0=3^k`); at `S=3^K` its ratio to the absolute weight grows like `(1+Klog_2 3)^b`. Corrected absolute-log tower has `h_k=1/[16(1+8k/5)^b]`, defect constant `1`, increments `1/(1+8K/5)^b` (ratio to bound in `[(15/16)^b,1]`), harmonic at `b=1`. | `PROVED`/scope correction | earlier report Remark 4.1 line 185, Thm 3(c) lines 167-183; §S4, §S6 |

**Scope note (no hidden overclaims found).** earlier report, earlier report, earlier report, earlier report, earlier report and earlier report label all actual-Wilson inputs `OPEN` in their body and status ledgers (e.g. earlier report lines 15, 123; earlier report line 49, 152; earlier report line 5, 159; earlier report line 6, 142; earlier report lines 18, 321; earlier report line 6, 129). The only consumer-visible defect found is the compressed one-sided `E` cutoff O1 and the associated `D_∞≤2/137` equivalence phrasing in earlier report line 300 (which likewise needs `|D_∞|≤2/137` or a sign/lower bound). No abstract tower or finite-box result is presented as an actual 4D Wilson measure.

## 4. Consumer decision procedure (exact, no hidden quantifiers)

To certify `E` for a future actual-Wilson input, a consumer checks **one** of:

1. **All-side defect route (Card E-1).** Obtain `(R_p^D)` (some `p<4`, explicit `C_p^D,γ,L`) on a doubling-closed side class and a two-sided bound `|D_∞(ℓ_0)|<2/137`; set `ε=2/137−|D_∞(ℓ_0)|>0`, `K_0=⌈(1/γ)log_L(C_p^Dℓ_0^p/ε)⌉`; then `|D_N(ℓ_0)|≤2/137` for all `N≥K_0`. If only `(R_p)` is known, use `C_p^D=(16+2^p)C_p`.
2. **Two-box route (Card E-2).** Obtain uniform two-box response `|ρ_{N,K_0}(S)|≤ε` on `S∈{ℓ_0,2ℓ_0}` for all `N≥K_0` and one reference value has `|D_{K_0}(ℓ_0)|+17ε≤2/137`. No all-side `(R_0)` or `(UPT)` is needed.
3. **UPT route (Card E-3).** Prove `(UPT)` with explicit `(a,θ,ρ_0)`: then `E` follows directly from reference KP decay and `(R_0)` follows separately; never route `(UPT)⇒(R_0)⇒E`.
4. **Finite-depth adjacent route (earlier report Thm 2).** Prove `(REF)` (`|D_k(ℓ_0)|→0`) and `(AR_0)` with `x_k≤A_0L^{-γk}` and `|G_{k,W}-G_k|≤C_{adj}x_k`; choose `K_0` with `|D_{K_0}(ℓ_0)|≤1/137` and `17C_{0,adj}A_0L^{-γK_0}≤1/137`.

For mass gap or H2 the decision is `OPEN` with no shortcut: a consumer must supply an independent Wilson-specific estimate (one of WII-1..WII-3 for H2; a separate spectral/continuum-gap input for mass gap). None of (R_p), (R_p^D), log bounds, `(UPT)`, `(CB0)`, `(CB1)`, `E`, or towers supplies one.

## 5. Certified computation

Run from the repository root:
```sh
python3 the working archive report/checks.py > the working archive report/checks.log
tail -1 the working archive report/checks.log   # SUMMARY: PASS=246 FAIL=0
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`), deterministic, reads no files. Sections:
- **S0** power constants `16+2^p`, `1/(16−2^p)`, products `17/15,9/7,5/3,3`, `p=4` resonance, `2/137≈0.0145985`.
- **S1** finite-horizon rational matrix/iteration checks `Tρ=δ`, sharp `(J+1)/16` (`J=0..12`) and `(J+1)/81` for `q=3`.
- **S2** certified alternating-series brackets for `ζ(2),ζ(3),ζ(4)` and `/16` values; harmonic lower bound `H_{2^n}≥1+n/2` for `n=1..8`.
- **S3** `cosh1`, `log cosh1`, `R=1−log cosh1∈(0.566219,0.566220)` via rational series; coexistence constants `3^{(4−p)K}`, `3^{4K}`; 60-digit Decimal brackets for `C_D^*∈(11.3249,11.3250)`, stationary root `y*≈0.3008181520898991` refined by bisection (`|N−yN'|<10^{-40}`), coarse grid upper check.
- **S4** transfer windows at γ=19/10 and γ=1, `59/40<3/2` margin `1/40`; critical geometric sums `1/80,1/26,1/8,1/2`; `log_2 3<8/5` (`3^5=243<256=2^8`), ratio bound `[(15/16)^b,1]`; `1+8k/5≤3(k+1)` harmonic lower bound.
- **S5** `2/2055=2/(15·137)`, `15·(2/2055)=2/137`; E-cutoff exact integer certificate `2^{57}<137^{10}≤2^{76}`; two-box `17` sharpness and exact margins `2/137−17/4097=5865/561289`, `2/2329`; CB1 budget identities `1/16781312`, `4093/274945015808`; negative-shift counterexample to one-sided `E`; positive constant-shift failure of `E`.
- **S6** odd-anchor `p=0` tower `S_s=3^{s^2}, x_s=3^{-s}`: oddness, `S_s x_s≥1`, `(R_1)` constant `1/16`, failure at `p=0` (`3^s/16→∞`); prime-coordinate CB0 model for `q=3` and `q=5∤B∪2B`; absolute-log tower `16h_K=1/(1+8K/5)^b`, ratio lower bound and harmonic bound.
- **S7** exact rational certificates for `1027<q<1028` via Taylor bounds on `e^{2/2055}−1`, and `D(1027)>2/137>D(1028)`, `D(1026)>2/137` via alternating log series.
- **S8** `g(16)=log(1+e^{-32})≈1.26641655×10^{-14}`, `J_exact≈8.366359531711632`, `J_exact−J=g(16)`.

All exact inequalities use `Fraction`; transcendental constants use certified rational series brackets or explicitly labelled high-precision brackets. Finite rational checks certify the stated algebra and finite inequalities, not analytic actual-Wilson estimates.

## 6. Line-locked source verdicts and ledger change

| Source (file + lines) | Statement locked | Verdict for consumers |
|---|---|---|
| earlier report lines 26-30, 34-53, 57-73, 81-102 | Definitions, envelope Thm 1, power constants, tower Thm 2/Prop 2, log Thm 3, bridge Prop 3/4 | `PROVED` operator/algebra; abstract separations; actual Wilson `OPEN` |
| earlier report lines 11-20, 24-49, 134-142 | All-αβ norm, iterated-log, tower uniformization, coexist tower, adjacent-step `(REF)+(AR_0)` | `PROVED` / `PROVED-CONDITIONAL`; Wilson inputs `OPEN` |
| earlier report lines 11-42, 56-74, 134-142 | Two-weight inversion, log norm, tower collapse, `p0=0` tower, two-box `17` seed theorem | `PROVED` / `COUNTEREXAMPLE` abstract; `17` sharp |
| earlier report lines 12-41, 110-118, 122-142 | Cross-weight/log norm, two-state `C_D^*`, transfer table, finite-box `(CB0)` separation, erratum | `PROVED` (+`NUMERICAL` bracket), `ERRATUM`; Wilson `OPEN` |
| earlier report lines 45-102, 119-148, 152-185, 193-262, 293-321 | Weighted-ray classification, all-box propagation, Thm 3, Remark 4.1, consumer edges, Wall-II non-edge, missing lemmas | `PROVED`/`PROVED-CONDITIONAL`; **Thm 2c/B7 E cutoff corrected here (O1)**; Wall-II/mass-gap `OPEN` |
| earlier report lines 17-24, 67-86, 92-105 | Exact 1027/1028 phase boundary, rank repair, flat-layer erratum | `PROVED` in constrained classes; actual Wilson `OPEN` |

**Ledger change.** C15-L8 moves from `OPEN` (seed only) to an accepted consumer contract: Card E-1 (corrected two-sided quantitative `E`), Card E-2 (sharp two-box handoff), Card E-3 (UPT direct), Card MG-1 and Card H2-1 (explicit `OPEN` no-edge verdicts), and Card OP-1 (locked operator constants), with the certified counterexample to the one-sided cutoff (O1) and the full overclaim ledger. All actual-Wilson targets (`(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap, H2) remain `OPEN`. earlier report out.

*End of REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
