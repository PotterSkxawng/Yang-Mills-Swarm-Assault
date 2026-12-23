# report - Opening 25: Nonlocal spin-network/loop gas and global sign

**Slot:** report (E1 Exploit-Recent) · **Wave:** report · **Date:** 2026-12-23
**Reproduce:** `cd code && python3 checks.py` → `ALL report CHECKS PASSED (4.7 s)` (`logs/checks.log`).

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` are used on mathematical claims. Finite exact checks are `PROVED` only for the finite statement checked; actual 4D SU(2) Wilson mass-gap / H2 / BL statements remain `OPEN`. No top-tier or a candidate result Wilson claim is made.

---

## 0. Verdict at a glance

1. **Local spin-channel decomposition (`PROVED`, independently re-verified 256/256).** With the report orientation conventions, the four-fundamental seam link tensor has
   \[
   T_{abcd}^{efgh}=\int U_{ab}U_{cd}\bar U_{ef}\bar U_{gh}\,dU
   =P_0^{(a,c),(f,h)}P_0^{(b,d),(e,g)}+\tfrac13 P_1^{(a,c),(f,h)}P_1^{(b,d),(e,g)}
   =\tfrac16(P_{12}+P_{13}+P_{14}),
   \]
   where `P0` is the rank-1 singlet projector and `P1` the rank-3 triplet projector on a pair of fundamental indices (and the `P_{ij}` are the three perfect-matching tensors with both weights `1/6>0`). All spin-channel coefficients (`1, 1/3`) are strictly positive; the negative four-structure coefficients `(1/3,1/3,-1/6,-1/6)` are a basis-change artifact of the mixed `delta/epsilon` basis. The sign obstruction is therefore **not** a negative local spin-channel tensor; it is the signed loop closure `tr(J^q)=2(-1)^{q/2}` plus global nonlocal recoupling. This integrates report/186/189/190 and independently re-checks the exact identity against exact quaternion `S^3` moments (`logs/checks.log` B). For the degree-6 link (`3U+3Ubar`), the pairing expansion `T_3=(1/4!)Σ_{15 matchings}P_M` has all 15 weights positive; it matches exact `S^3` moments on the tested sample (`PROVED-CONDITIONAL` for all 4096 entries, not exhaustively re-run here).
2. **Orientation / 6j audit (`PROVED` finite).** `sn_v3` (report orientation-aware evaluator) reproduces the Catalan moments `∫χ_{1/2}^{2n}=C_n` for `n=1,2,3` (`1,2,5`), is invariant under plaquette orientation reversal on plane, weight-8 seam and weight-10 supports, and agrees with independent explicit 2×2 matrix contraction on the abstract negative support (`-1/2`). Exact Racah 6j audit over twice-spin labels `1..4`: `363` nonzero, `180` negative, `16` symbols with `|6j|=1/3`, **`0` with `|6j|=1/2`**; the named entries `{1/2 1/2 1; 1/2 3/2 1}` and `{1/2 1/2 1; 1 1 1/2}` are exactly `-1/3`, positive control `{1/2 1/2 1;1/2 1/2 1}=+1/6`. The `-1/2` and `-1/3` numbers reported by report are **abstract F=2 support amplitudes** (`8×-1/2, 4×-1/3`), not 6j values. Any mixed-spin or seam-heavy use of the legacy pairing-loop evaluator should use `sn_v3`. (`logs/sixj_audit.log`, `logs/checks.log`.)
3. **Cut-surface boundary lemma and seam gluing theorems (`PROVED`, all spins).** For an embedded closed orientable surface `S` (genus `g`, `F` plaquettes) with uniform character label `a`, cutting along a nonseparating simple closed cycle `γ` of `L≥2` links and keeping seam holonomies `U_0,...,U_{L-1}` gives the exact boundary functional
   \[
   F_{S,a}(U)=C_S(a)\,\chi_a(P)^2,\qquad P=U_0\cdots U_{L-1},\qquad C_S(a)=d_a^{\,2-2g-F},\quad d_a=2a+1.
   \]
   This is proved by rigid index contraction over internal links (no recoupling sums) and Schur orthogonality; it is also checked exactly and symbolically at `L=2, a=1/2` (`F=(z^2+2+z^{-2})/16`). Consequences:
   - **Circle-seam gluing (Theorem A):** two embedded surfaces `S_1,S_2` sharing exactly a nonseparating cycle `γ` of `L≥2` links, uniform spins `a,b`, have
     \[
     \operatorname{Amp}(S_1\cup S_2;a,b)=C_{S_1}(a)C_{S_2}(b)\int_{SU(2)}\chi_a^2\chi_b^2\,dP
     =C_{S_1}(a)C_{S_2}(b)\min(d_a,d_b)>0 .
     \]
     This **completes the all-spin proof** of report's two-plane seam tower `Amp_L(a,b)=min(d,e)/(d^{L^2}e^{L^2})` for all `L≥2` (previously exact at finitely many points / `PROOF SKETCH WITH GAPS`), and gives the general unequal-torus formula `d^{-L_0L_1}e^{-L_0L_2}\min(d,e)`.
   - **Single-link gluing (Theorem B):** embedded surfaces sharing exactly one link have boundary functional independent of that link by gauge invariance, hence
     \[
     \operatorname{Amp}(S_1\cup\cdots\cup S_k;a_1,\dots,a_k)=\prod_i C_{S_i}(a_i)>0
     \]
     for all spins. This proves all-spin positivity of the two-cube seam `1/(d^4e^4)`, and of the weight-10 `(4,6)` cube+torus seam `1/(d^4e^4)`, upgrading report's verified spin grid to a theorem.
4. **Weight-8/10 amplitudes and global sign census (`PROVED` finite / all-spin where stated).**
   - `2^4` all `4888` connected supports of weight `≤10`: fundamental amplitudes positive at weights `4,6,8` (`24,64,864`), weight `10` (`2112`), zero at odd-degree/parity-forbidden supports (`576` at weight 9; `1248` at weight 10), **no negative** (`logs/checks.log` C). Weight-8: `768` embedded + `96` seam supports; every weight-8 support has `I_β(A)>0` for all `β>0`, all spins (`PROVED`: embedded formula + Theorem A `Amp=min(d,e)/(d^4e^4)`). Weight-10: `576` embedded + `768` `(4,6)` seam are `PROVED` positive all spins; `768` `(10,)` single-block single-seam supports have `Amp(a,a)=d^{-10}` (off-diagonal 0), verified on the finite grid `a≤3` in report and all-fundamental `1/1024` re-verified here (`PROVED` finite grid; all-spin `OPEN`). Exact mixed seam values re-computed here: `Amp(1/2,1)=1/648`, `Amp(1/2,1/2)=1/128`; `(10,)` fundamental `=1/1024`; `(4,6)` fundamental `=1/256`.
   - `Z^4` weight-12 isolated `(6,6)` seam: two cube boundaries sharing one link → `1/(d^4e^4)>0` all spins by Theorem B (`PROVED` for the two-cube seam; report classifies the `120` classes as `(6,6)` isolated seams, geometric identification of every class as two cube boundaries cited from report, not re-classified here).
   - **First lattice-realizable multi-seam class `(1,5,5,5)`, `Z^4` weight 16 (`NUMERICAL`-exact finite):** for a representative support (pieces sizes `1,5,5,5`), all-fundamental `Amp(1,1,1,1)=1/2048=32/2^{16}` (matches report `B_exact=32`); exact mixed amplitudes computed with the report reduced degree-2 evaluator are **all positive or parity-zero**: `(2,2,1,1)=1/10368` (three permutations), `(1,2,2,1)=1/52488` (three permutations), `(3,1,1,1)=1/4096`, `(1,3,1,1)=1/65536`, `(3,3,1,1)=1/32768`, `(2,2,2,2)=1/177147`, and all triple spin-1 excitations vanish by parity (`tables/w16_meeting_amplitudes.csv`, `logs/z4_w16_reduced.log`, `logs/w16_more.log`). No negative amplitude was found; global `I(A)≥0` remains `OPEN`.
5. **What is still open.** Global sign `I(A;β)≥0` for every lattice-realizable connected support / all spins (`OPEN`; proved on embedded surfaces, all weight-8, weight-10 embedded and `(4,6)` seams, two-cube and single-link seams; abstract non-embeddable 4-plaquette support has `-1/8` as in report; no lattice counterexample). `(10,)` all-spin positivity; all-spin positivity of `(1,5,5,5)`; canonical positive nonlocal gas ultimately cannot close `(BL)/(X_avg)`/FVC by report/186/188 ceilings. No actual Wilson mass-gap input or a breakthrough claim.

---

## 1. Orientation conventions and exact evaluator audit

- **Corrected evaluator.** Vendored `code/sn_v3.py` from report (exact `Fraction`, rollback union-find with `Z_4` potentials; link tensor verified against quaternion `S^3` moments). Its link convention: plaquette links tuple `(l0,l1,l2,l3)` with corner signs `+,+,-,-` (loop traversal forward/forward/backward/backward). Abstract `F=2` support `((0,4),(1,6),(2,3,5,7))` evaluates `-1/2` with both `sn_v3` and independent `direct_contract.py` explicit matrix multiplication; the earlier working reports legacy evaluator gives `+1/2` (orientation bug).
- **Catalan checks.** Single plaquette `∫χ_{1/2}^{2n}=C_n`: `m=2,4,6` give `1,2,5` (`logs/checks.log` A). Orientation reversal of every plaquette (`links -> reversed(links)`) leaves amplitudes unchanged on plane (`1/16`), weight-8 seam (`1/128`), weight-10 support (`1/256`).
- **6j vs abstract amplitudes.** Exact Racah scan (`logs/sixj_audit.log`): named `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=-1/3`, positive control `+1/6`; in labels `1..4`, `363` nonzero, `180` negative, `16` with `|6j|=1/3`, **no** `|6j|=1/2`. report's `12` negative abstract F=2 seam amplitudes are `8×(-1/2)` and `4×(-1/3)`; the `-1/2` is an amplitude, not a 6j symbol. This resolves the `-1/3` vs `-1/2` comparison convention.

## 2. Spin-channel decomposition (`PROVED`)

For `T_{abcd}^{efgh}` with two `U` and two `Ubar` slots (`log` B):
\[
T=P_0^{(a,c),(f,h)}P_0^{(b,d),(e,g)}+\frac13 P_1^{(a,c),(f,h)}P_1^{(b,d),(e,g)}=\frac16(P_{12}+P_{13}+P_{14}),
\]
with `P0` singlet (`(1/2)εε`), `P1=I-P0` triplet; all 256 entries match exact quaternion `S^3` moments and the three matching tensors. In the mixed `δ/ε` four-structure basis coefficients are `(1/3,1/3,-1/6,-1/6)` with `8` entries `-1/6`, but the same tensor is a positive combination of pairing tensors (`1/6` each) and of spin projectors (`1, 1/3`). Hence the local sign is basis-dependent; the physically meaningful sign in loop evaluation is the signed loop weight `2(-1)^{q/2}` and global recoupling. For the degree-6 link (`3U+3Ubar`) the 15-matching pairing expansion has all weights `1/4!>0` and matches exact `S^3` moments on tested entries; a full 4096-entry exact-moment verification is left as a reproducibility option, not claimed exhaustively.

## 3. Seam gluing theorems and proof of the all-spin amplitude formulas

### 3.1 Cut-surface boundary lemma (`PROVED`)
Let `S` be an embedded connected closed surface with square plaquettes, all carrying spin `a`, and let `γ` be a simple closed cycle of `L≥2` links that is nonseparating (`S\γ` connected). Keep link variables `U_0,...,U_{L-1}` along `γ`, integrate all other links. At every internal link the two incident plaquettes traverse it oppositely, so
\[
\int_{SU(2)} D^a(U)_{ij}D^a(U^{-1})_{kl}\,dU=\frac1{d_a}\delta_{il}\delta_{jk},
\]
a scalar contraction with no recoupling sum. The remaining index network is rigid: the two boundary components of the cut cylinder carry products `P=U_0...U_{L-1}` and `P^{-1}`, hence `F_{S,a}(U)=K\,\chi_a(P)\chi_a(P^{-1})=K\chi_a(P)^2`. Integrating over `U_i` gives the full surface amplitude `C_S(a)=∫_G Kχ_a(P)^2dP=K` by character orthonormality (`∫χ_a^2=1`), and `C_S(a)=d_a^{2-2g-F}` by the embedded-surface formula (report; also `Amp=d^{V-E}` with loops at vertices). For `L=2,a=1/2`, `code/boundary_lemma_check.py` contracts the exact tensor symbolically at `U_0=diag(z,z^{-1}), U_1=I` and obtains `(z^2+2+z^{-2})/16=χ_{1/2}(U_0U_1)^2/2^4` exactly (`logs/boundary_lemma_check.log`).

### 3.2 Gluing theorems (`PROVED`)
- **Circle seam (Theorem A):** gluing `S_1,S_2` along `γ` replaces the two separate integrals by `∫_{G^L}` of `F_1F_2`; since `F_i=C_iχ_{a_i}(P)^2` and Haar convolution over `P=U_0...U_{L-1}` gives `∫_{G^L}f(P)dU=∫_G f(P)dP`,
  \[
  \operatorname{Amp}=C_1C_2\int_G\chi_a^2\chi_b^2\,dP=C_1C_2\sum_{c=0}^{2\min(a,b)}1=C_1C_2\min(d_a,d_b),
  \]
  using `χ_a^2=χ_0+\cdots+χ_{2a}`. For two `L×L` torus planes (`g=1,F=L^2`, `C=d^{-L^2}`) this gives `Amp_L(a,b)=min(d,e)/(d^{L^2}e^{L^2})`, **all `L≥2`, all spins**; for `L=2` `(1/2,1/2)→1/128`, `(1/2,1)→1/648`.
- **Single-link seam (Theorem B):** if surfaces share only one link `ℓ` (and no other link), then for each `S_i` the functional `G_i(U_ℓ)` after integrating all other links is invariant under independent gauge transformations at the two endpoints of `ℓ` (the remaining graph contains both endpoints and all internal integrals are gauge invariant), hence constant in `U_ℓ`. Its constant is `C_{S_i}(a_i)` because integrating `U_ℓ` against a constant recovers `Amp_{S_i}`. Gluing gives `∫dU∏G_i(U)=∏C_i(a_i)>0`. For two cubes (`g=0,F=6`) this is `1/(d^4e^4)`; for cube+torus `(4,6)` also `1/(d^4e^4)`.

These theorems do not extend unconditionally to non-embedded pinched supports or multi-seam `(1,5,5,5)` networks (where 6j signs could enter); that remains `OPEN`.

## 4. Weight tables, global sign census, and new weight-16 sign tests

See `tables/weight8_10_sign_summary.csv` and `tables/w16_meeting_amplitudes.csv`. Summary:
- **2^4 weights 4-10 (all 4888 supports):** fundamental amplitudes exact via `sn_v3`; no negative (`logs/checks.log` C). Weight 8 all spins `PROVED` positive. Weight 10 embedded `576` and `(4,6)` `768` all spins `PROVED` positive; `(10,)` `768` finite grid `Amp(a,a)=d^{-10}`, `Amp(1,1)=1/1024`; all-spin positivity `OPEN`.
- **Z^4 weight 12 `(6,6)`:** two-cube single-link seam `PROVED` all spins `1/(d^4e^4)`; all `120` classes are classified as `(6,6)` isolated seams in report (`B_exact` sum `1920`), matching our theorem once each block is identified with a cube boundary (`PROVED-CONDITIONAL` on that geometric citation).
- **Z^4 weight 16 `(1,5,5,5)` representative:** first lattice-realizable multi-seam class with 4 degree-4 links and 4 degree-2 pieces `(1,5,5,5)`. Exact `sn_v3`/reduced-evaluator amplitudes (`logs/z4_w16_reduced.log`, `logs/w16_more.log`) are listed in `tables/w16_meeting_amplitudes.csv`; all are positive or vanish by the link-parity selection rule (`2+2+2+1=7` odd at seam links). No negative amplitude on a lattice-realizable support was found; global `I(A)≥0` is `OPEN`.

## 5. Canonical signed gas status (integration of report)

The exact Wilson fugacity expansion is a nonlocal gas over link-disjoint connected supports with activities `w_B=u_B I_β(B)`, and a positive connected-support gas exists iff `I_β(B)≥0` for every link-connected closed `B` (report exact characterization; Kotecký-Preiss window there). This slot's theorems prove `I_β(B)>0` for all `β>0` on embedded surfaces, all `2^4` weight-8 supports, and the `(4,6)` weight-10 seam class (and two-cube single-link seams); even if global positivity held, no FK/FKG/local domain-Markov structure follows and the report ceilings on `(BL)/(X_avg)`/FVC are unchanged (`OPEN`).

## 6. Files
- `REPORT.md` - this report.
- `code/checks.py` - master exact checks (A orientation, B spin channel/6j, C 4888-support sign census, D weight-8/10); `logs/checks.log`.
- `code/boundary_lemma_check.py` - symbolic cut-torus boundary lemma `L=2,a=1/2`; `logs/boundary_lemma_check.log`.
- `code/link_spin_channel.py` - m=2 spin-channel 256/256 and m=3 pairing formula; `logs/link_spin_channel.log`; `code/sixj_audit.py`, `logs/sixj_audit.log`.
- `code/z4_w16_reduced.py`, `code/z4_w16_amp.py`, `code/tmp_w16_more.py` - weight-16 `(1,5,5,5)` exact amplitudes; `logs/z4_w16_reduced.log`, `logs/w16_more.log`, `logs/z4_w16_amp.log`.
- `code/explore_z4.py`, `code/inspect_w10.py` - support reconstruction/classification.
- `code/sn_v3.py`, `direct_contract.py`, `link_check.py`, `cone.py`, `seamlib.py`, `spin_integral_v185.py`, `reduced_eval.py` - vendored evaluators from earlier working reports/report with credit (pure stdlib).
- `data/supports_2_4_k10.json` - copied report 2^4 support enumeration.
- `tables/weight8_10_sign_summary.csv`, `tables/w16_meeting_amplitudes.csv`.

## 7. OPEN / blockers
- Global `I(A;β)≥0` for all lattice-realizable connected supports/all spins: `OPEN` (no lattice counterexample; abstract non-embeddable `-1/8` exists; weight-16 `(1,5,5,5)` first multi-seam checks positive/zero).
- All-spin positivity of weight-10 `(10,)` class and weight-16 `(1,5,5,5)`: `OPEN` (finite grids/exact mixed checks only).
- Actual 4D SU(2) Wilson mass-gap / `(H2)` / `(BL)` / `(X_avg)` / FVC: `OPEN`; this line gives only exact spin-network/seam positivity and finite sign tests, no actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
