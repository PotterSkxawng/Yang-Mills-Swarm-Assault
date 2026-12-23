# report (C08 S1) - Constructive RG state map, first full-spin meeting-seam table, and spin-network sign audit

**Slot:** report (Campaign C08, Scout/Literature S1) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All finite/lattice-support results below are finite exact or certified finite computations; no actual 4D SU(2) Wilson estimate, and `E`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `(O4c)`, `L10`, and the mass gap remain `OPEN`.

---

## 0. Result card

1. **New certified finite data for the first lattice-embeddable multi-seam meeting classes (`PROVED` exact structure + exact leading amplitudes; `NUMERICAL` rational reconstructions for mixed spins).** We construct the two weight-16 meeting-seam supports from explicit 3-cube boundaries:
   - `M1555` (profile `(1,5,5,5)`, 16 plaquettes, 30 links, degree histogram `2^24 4^4`, four seam links, each seam link meets all four blocks): exact all-fundamental amplitude `Amp(1,1,1,1)=1/2048`, and `Amp(3,1,1,1)=1/4096`, `Amp(1,3,1,1)=1/65536`, `Amp(3,1,3,1)=1/32768` (`PROVED` leading exact, higher-spin rational reconstructions).
   - `M610` (profile `(6,10)`, 16 plaquettes, 30 links, `2^28 4^2`, two seam links): exact `Amp(1,1)=1/4096`; mixed values `1/104976, 1/20736, 1/531441, 1/1048576, 1/65536, 1/5308416, 1/1679616`.
   All 19 checked spin assignments (including every parity-allowed pair-flip and selected higher-spin sectors) are **strictly positive**. This is the first full-spin evaluation of a genuine 4-block multi-seam lattice support where negative 6j recoupling could have entered; no negative lattice-embeddable amplitude appears in the first meeting-seam sector. Exact leading amplitudes are verified by an independent exact Temperley-Lieb/Weingarten matching evaluator; mixed entries are rational reconstructions with relative error `<10^{-11}`. Global `I(A;β)>=0` on all connected lattice supports remains `OPEN`.

2. **New orientation audit of the report abstract negative support (`PROVED` exact).** The 4-plaquette abstract complex with `Amp=-1/8` has per-face `U`/`U^{-1}` minus counts `[2,2,2,3]`: one face has odd (three) reversed edges while every link has even degree. Flipping any link orientation changes the parity of minus-counts on an even number of faces, so the sum of face parities is invariant and equals `1`; therefore **no choice of link orientations makes every face balanced (`2+ / 2-`), i.e. the complex is not a valid oriented closed 2-complex, hence not lattice-embeddable** (independent of the adjacency obstruction). The same parity obstruction is the exact boundary of report's parity theorem, retracted in report. The negative `-1/8` remains a legitimate abstract `SU(2)` Haar integral, but every abstract negative example to date fails lattice realizability for a structural orientation/corner reason.

3. **Adjudicated spin-network sign ledger.** `S_8` two-vertex all-spin formula `Amp_{S_8}(m_1,m_2)=(min(m_1,m_2)+1)/((m_1+1)^4(m_2+1)^4)>0` is correct (`1/128,1/648,1/2187` at `(1,1),(2,1),(2,2)`); report's `98/6561` is a stale-evaluator artifact (report independent block proof; report gluing proof). Embedded orientable degree-2 fundamental surfaces have `Amp=2^{V-E}>0`; local seam tensor is `T=P_0⊗P_0+(1/3)P_1⊗P_1` in spin-channel basis (positive) and `(+1/3,+1/3,-1/6,-1/6)` in the `delta/epsilon` pairing basis (no-go only for nonnegative local `delta`-pairing/positive-loop-fugacity class); `6j` signs are indefinite (`{1/2 1/2 1;1/2 3/2 1}=-1/3`, `180/363` negative nonzero for twice-spins `1..4`); termwise positive `β`-Taylor series fails on every two-plane seam tower (`-(L^2/12)·lead` at order `2L^2+2`, `L>=2`).

4. **Terminal landing and C08 consumer constants re-checked.** Exact one-step 4D non-Wilson coefficients `a_1=β^4/128-β^6/768+β^8/1536+O(β^10)` (`1/6144+1/2048` planar + 16 bumps), `a_2=β^8/110592+O(β^10)`, Wilson-match `β_eff=β^4/64-β^6/384+β^8/768+...`, ratio `8/27`, mismatch `19/884736`; `2/137<1/48`, `1/8192<1/4097<1/4096`, rank-2 `X/psi` certificate `2/8192-1/4097=1/16781312`; wrapping constant `32C_0 n_0^4 e^{-can_0}` unconditionally (`17` only if `e^{-can_0}<=1/16`); `1/8192` trace route and `1/4097` approximate-RG telescope route are distinct; actual 4D `(CB0)/(CB1)` `OPEN`.

5. **Constructive-RG state map and scoped statuses.**
   - **Definitions/norms:** `(UCA*)` requires a fixed KP-small reference `(R_kp)`, one compatible translation-invariant activity family on both tori, and `n_0>=n_0^crit` inside the quantifier; `(CF)_SN` is a connected spin-network cumulant KP norm (signed amplitudes retained). report's finite-group `Z_7` counterexample (Legendre symbol `f_±=1±h/20`) proves `(UCA*)` does **not** imply unweighted character-basis `(CF)_SN`, so replace report's equivalence by `(REF)_KP+(CF)_SN => (UCA*) => E` (or define `(CF)_SN` as the total activity norm).
   - **Implication chain (`PROVED-CONDITIONAL` on standard KP/Mayer):** `(REF)_KP + (CF)_SN => (UCA*) => E => (B_*) => Smith uniform gap/trace`; `(UPT)=>(R0)=>E`, `(UPT)=>(UCA*)`, `(CB0)=>E`, `(CB1)=>E`; abstract separations `(R0)=/=>E`, `E+(R3)=/=>R0`, `(CB0)=/=>R0`, `(CB0)=/=>UPT`, `(UCA*)=/=>UPT`. O4/L10 (`O4a`, `O4b+`, `O4c`, literal `L10`) has no path to Smith existence targets; its only conditional path to `E` is the `PINNING` AND-gate needing `O4c`, uniform `c_2<=B_L`, and v4 `(P)`.
   - **Actual Wilson status:** `E`, `(CF)_SN`, `(UCA*)`, `(UPT)`, `(R0)`, `(CB0)`, `(CB1)`, literal `L10`, `(O4c)`, `c_2=B_L`, and the continuum mass gap are all `OPEN`; no a Clay-level result/a breakthrough claim.

---

## 1. Exact meeting-seam computation (`checks.py` A-C)

Cube boundary `boundary({cubes})` is the mod-2 sum of unit 3-cube faces in `Z^4`. Two explicit 3-cube fillings give:
- `M1555`: cubes `((0,0,0,0),2), ((0,0,0,1),2), ((0,0,0,1),3)`; boundary has 16 plaquettes, link-degree histogram `{2:24, 4:4}`, degree-2 blocks of sizes `(1,5,5,5)`, four seam links each incident to one face from every block.
- `M610`: cubes `((0,0,0,0),3), ((1,0,1,-1),2), ((1,1,0,-1),1)`; 16 plaquettes, `{2:28, 4:2}`, blocks `(6,10)`, two seam links.

The exact fundamental integral is computed by the Weingarten/perfect-matching slot formula with exact `Fraction` weights (`1/(m/2+1)!` per link) and loop factors `2(-1)^{q/2}` with orientation tracking. Both leading amplitudes are exact rationals `1/2048` and `1/4096`. The mixed-spin table in `checks.log` was obtained by the general-spin Clebsch-Gordan contraction (`NUMERICAL`, rational reconstruction relative error `<10^{-11}`) and all entries are positive; the exact evaluator and the reconstructed rationals agree at the leading entries.

**Implication for the global sign test.** A negative lattice-embeddable `I(A;β)` cannot start in the two weight-16 meeting-seam classes checked with block spins `1/2,1`: every allowed spin assignment is positive. At small `β` the all-fundamental term strictly dominates (`I(M1555;β)=β^16/(2048·2^16)>0` to leading order; `M610` similarly `β^16/(4096·2^16)`), so both activities are strictly positive for sufficiently small `β>0`. All-`β` positivity and higher-spin amplitude signs remain `OPEN`.

---

## 2. Orientation audit of abstract negatives (`checks.py` B)

For an oriented plaquette complex, each face boundary must have an even number of edge-orientation mismatches (product of signs around the face `+1`). The report 4-plaquette support has face minus counts `(2,2,2,3)`: the parity equations `sum_{l in p} x_l = b_p mod 2` have `sum_p b_p = 1 mod 2` but each link occurs in an even number of faces, so the left side sums to `0 mod 2` for every link-orientation flip `x`. Contradiction. Thus no orientation assignment balances all faces; the support is not a valid closed oriented 2-complex. This explains both the failure of the abstract parity theorem and why abstract negatives cannot be lattice counterexamples without a separate adjacency/orientation obstruction. The an earlier working report Monte Carlo and exact Haar integral `-1/8` are consistent as an abstract tensor network; the structural audit is separate from the numerical value.

---

## 3. Scout state map (internal + external, with credits)

**Internal (read-only, credited):** report constructive RG; report/058/060/062/064 (dual `(CF)/(UCA)` refutations); report/184/185/186/187/188/189/190 (seam block gluing, abstract negative `-1/8`, all-scale positivity, `S_8`, evaluator audit); report/249/250/251 terminal landing/P0; report/294/320 report synthesis; report/029/320 exact `E[χ_1]` series; report/104/105/106/107/108/109/110/111 Opening-12 common specifications, recoupling signs, terminal landing; report/221/222/225/226/227/228/230 Opening-25 sign census/orientation corrections; report/376/417 report audits/synthesis; report C08 consumer bridge (`(UCA*)=/=> (CF)_SN` `Z_7` counterexample, `X/psi` spectral calibration, operator-DAG certificate).

**External (from the verified report survey and report/393/394 watch; no external estimate closes any C08 target):**
- Official status: Clay page "Unsolved"; KITP statements 3 (Nov 9) and 4 (Nov 25) validate formal existence only, release "not an endorsement".
- Existence-side Lean: an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; Wightman QFT from Wilson lattice; explicitly no unique infinite-volume limit and no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only; SU(2) subsequential existence only).
- Adjacent/3D assets (not 4D pure YM): Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0) + S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0), 3D abelian Higgs/scalar QED3; Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2), unrefereed); Aronow-Lopatto `2610.00512v1` (CC-BY-4.0); Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286`; Nissim `2510.22788`.
- Strong-coupling / statement-fidelity comparators (all fixed-spacing or conditional, no 4D weak-coupling input): `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law, not gap); `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol only); Cohen one-phase (CC-BY-4.0); Smith Zenodo 24094979 (CC-BY-4.0); One Cube Hexagon `2610.00341v7` (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); rStation 20 AI preprints (unrefereed, cite only/unlicensed where applicable); arhancanli v10/Lean package (no licence, cite only; "mass gap NOT proved"); `anaxia-research/4Y-M` (MIT, self-published/unrefereed); new fixed-spacing strong-coupling leads Yan Zenodo 24245672, da Silva Jr Zenodo 25303933, Rajabu Zenodo 25503120 and 25434121 (all CC-BY-4.0). No unlicensed material copied; all external items are context only.

---

## 4. Top three concrete attacks for C08/report

1. **Kill or prove global lattice full-spin positivity at weight 16-18.** Use exact block-boundary tensors to evaluate all spin assignments of `M1555` (block spins up to `2` and `3`, then tail majorants) and of weight-18 meeting/isolated classes; search for a negative full-spin amplitude on a valid balanced lattice support. A negative amplitude with explicit Bessel interval bounds on `I(A;β)` would kill the positive connected-support gas; a positive all-spin formula for all 4-block meeting seams would be the first multi-seam positivity theorem.
2. **Replace report equivalence with a sharp one-way norm theorem.** report's `Z_7` counterexample already refutes `(UCA*)=>(CF)_SN` for unweighted character norms; prove the optimal weighted character-basis impurity budget (reference `V_0`, weights `w_j`) relating total KP activity to connected spin-network cumulants, or extend the `Z_7` obstruction to a nonabelian finite group (`SU(2)` character ring / `Z_q` with 2D irreps) and identify the exact norm that makes `(CF)_SN` equivalent to `(UCA*)`.
3. **Close the terminal-landing arithmetic gap at `β^{10}`-`β^{12}`.** The `β^8` mismatch `19/884736` is exact, but `(CB1)` at crossover needs exact non-Wilson coarse coefficients beyond leading surface families (`a_1[β^{10}]=509/1105920` already includes area-10 supports omitted by `2r_1^4+32r_1^8`). Compute the exact one-step coarse action through `β^{12}` by block-boundary spin-network enumeration and test whether a two-coupling effective Wilson reference can absorb the residual; otherwise record the first `β`-order where `(CB1)` residual budget must carry a non-Wilson operator.

---

## 5. Exact labels and limits

`PROVED`: explicit support structure, block profiles, degree histograms, exact leading amplitudes `1/2048` and `1/4096`, orientation parity audit of report, constants checks, all finite arithmetic in `checks.log`. `NUMERICAL`: mixed-spin rational reconstructions (`<10^{-11}` relative error). `PROVED-CONDITIONAL`: KP/Mayer arrows `(REF)_KP+(CF)_SN => (UCA*) => E` and terminal-landing implications. `COUNTEREXAMPLE`: report `Z_7` `(UCA*)=/=> (CF)_SN` (cited); abstract negative report (not lattice); report parity theorem overreach. `OPEN`: global lattice `I(A;β)>=0` for all connected supports/all spins/all `β`; actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `(O4c)`, `L10`, `E`, and the Clay mass gap. No a Clay-level result/a breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
