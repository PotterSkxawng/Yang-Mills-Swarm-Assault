# report - Lean Certificates (support slot)

**Slot:** report (Lean Certificates) · **Wave:** report · **Date:** 2026-12-23

**Labels (strict):** `PROVED` = kernel-checked exact rational identity/inequality in `W37Cavalry.lean` (`import Init`, no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`) or complete displayed finite algebra; `PROVED-CONDITIONAL` = conditional on an explicitly named open/unformalized input; `PROOF SKETCH WITH GAPS`; `NUMERICAL` (not used in any Lean PASS/FAIL decision); `COUNTEREXAMPLE` = explicit finite/rational witness in the stated class; `OPEN` = actual 4D SU(2) Wilson or unformalized analytic content.

---

## 0. Verdict at a glance

1. **93 self-contained Lean 4 declarations compile cleanly (`lake env lean W37Cavalry.lean`, exit 0; log `lean_compile.log`).** `W37Cavalry.lean` uses only `import Init`; there is no `sorry`, no `axiom`, no `native_decide`, no Mathlib. **57 concrete rational/integer certificates use kernel `decide` and depend on no axioms at all** (`#print axioms`: "does not depend on any axioms"). **36 universal `Rat` identities** (cubic dictionary `r↔P↔d`, linear facet, LP dual identities and coordinate/p bound lemmas) depend only on Lean's standard axioms `[propext, Classical.choice, Quot.sound]` (`axiom_audit.log`; 93/93 lines, no other axioms). Every theorem is an exact rational identity/inequality or finite enumeration extracted from a `PROVED` finite-algebra claim in report reports.
2. **Independent pure-stdlib replay passes 6707/6707 exact checks (`checks.log`: `TOTAL PASS=6707 FAIL=0`, `ALL PASS`).** All PASS/FAIL decisions use Python `fractions.Fraction`/integer arithmetic; no floating point enters a PASS/FAIL decision. This includes generic exact rational grid checks (e.g. 100+ cubic twist-orbit tuples, LP vertices/duals, F(d1) piecewise vertices) and finite geometric-sum enumeration for `C_sec`.
3. **What is formalized (all `PROVED` finite rational statements; no Wilson closure):**
   - **report (Opening 4):** classic PTE(4,3) power-sum barrier (`p1=p2=p3`, `p4` differs by `720`), exact affine traces at `t=1..4` (`2, 18/13, 14/13, 25458/28561` vs `24738/28561`, difference `720/28561`), Thue-Morse exact top-moment differences for `m=1..4` (`-1, 4, -48, 1536`), affine top differences for `m=4,5` (`1536/83521`, `-40960/13045131`), Newton/elementary-symmetric certificates for the K=5 spectrum (`e1..e5 = 43/15, 983/300, 28/15, 53/100, 3/50`) and PTE pair (`e1..e3` agree, `e4=480/28561` vs `660/28561`), zero-padded escape spectrum.
   - **report / report / report (Opening 5):** cubic twist-orbit dictionary sample `P=(1/2,1/4,1/8,1/8)` ↔ `r=(5/12,1/2,1/4)` ↔ `d=(7/12,1/2,3/4)` and **universal** `Rat` identities `cube_sumP`, `cube_r1..r3` (`r↔P` inverse), `cube_d_facet`, `cube_d_invA..C` (`A,B,C↔d` inverse), `cube_d_of_P`, `cube_twist_sum_P0`, `cube_twist_facet`; linear-facet identity `3d1+3d2+d3 = 8 p_flux = 7-(3r1+3r2+r3)`; all five report orbit-LP vertex certificates (`{1}`, `{1,2}`, `{1,3}`, `{2,3}`, `{1,2,3}` with `K_p=3/2,1,1,5/4,7/8`) **and universal LP dual/bound theorems** `lp1_A..p`, `lp2_sum`, `lp3_sum`, `lp12_dual`, `lp13_dual`, `lp23_dual`, `lpall_dual`, `lp1_A_le..lpall_p_le` (giving `K_A,K_B,K_C,K_p` sharp bounds under nonnegativity and active `d_i≤1`); report piecewise `F(d1)` breakpoints/interior samples; exact compensated cubic example `d=(3/15625,1/10000,1/10000)` → `(A,B,C)=(3/10^6, 9/125000, 47/10^6)`, `p_flux=61/500000`, `S=8-8p=499939/62500`.
   - **report / report (Opening 15):** additive-criterion counterexample `a=d=1,c=1/2,ε=1/4` (`κ=W=1/4`, `α=4/3`, defect `1/3=ε/(1-ε)`, `G=4/3>1+ε=5/4`); undressed counterexample `A=2,C=(1,1),D=diag(1,4)` (`W=1`, `κ=5/8`, `1/4<5/8<1`); fibre witnesses S1/S2 at `n'=4`; sharp `3×3` SPD blocks T1/T2 (`L_*=1/16`, `κ=1/16 = L_*/λ_min(D)` and `κ=1/32 = L_*/λ_max(D)`); RP Gaussian `κ(ρ,a)` exact values `27/779, 675/3619, 81/217`, `a→∞` limit `15/31`, monotonicity samples, RP constant-sector data at `ρ=1/16,a=1` (`S_v=2/47`, `α=47/2`, `α_D=1472/77`, `W=L_*=675/69184`, `D=77/1472`, `κ=675/3619`, `α_DW=κ<αW=675/2944`); report `r=1/46`, `L_*=675/69184`, `α_D=1472/77`, `f=675/3619`; bridge constants `(2/3)(3/8)=1/4`, flat-face `1/64`.
   - **report (Opening 13):** v7 base-in-cube exact `C_sec(ρ=1/2)` at `n'=4,8,16` (`79/20`, `4019/576`, `730531/69632`) with exact geometric-sum terms and `n'=64` exact bracket `15<C_sec<16` in `checks.py`; aspect factors `(2+8/n')^4 = 256, 81, 625/16, 6561/256, 1185921/65536`; corrected single-link `B_dir^sl(ξ)=2ξ²(5-ξ)/(1-ξ)^4` table at `ξ=9/20,9/16,3/4,153/200,96/119`.
4. **What is NOT formalized (honest boundary):** all transcendental/analytic interval certificates (bounds on `δ=e^{1/8192}-1`, `exp/log` thresholds, 2D heat-kernel roots, circle/vMF integrals, `n'=64`/limit numeric brackets); universal `Rat` identities **not** in §5 (all-`n'` `C_sec(n')` formula, full piecewise `F(d1)` proof, derivative-sign proof of `κ(ρ,a)` monotonicity, scalar-block symbolic lemmas beyond concrete certificates); and any actual 4D SU(2) Wilson statement. Actual Wilson `(B°)`, `E`, `(H1)`, `(H2)`, `(W)`, `M2`, mass gap remain **OPEN**.

---

## 1. Reproduce

From `the working archive` (a copy of `lean/lean-toolchain` is present):

```sh
lake env lean W37Cavalry.lean                      # exit 0, no output
lake env lean -o W37Cavalry.olean W37Cavalry.lean  # exit 0
LEAN_PATH=. lake env lean AxiomAudit.lean          # exit 0; standard axioms only
python3 checks.py > checks.log                     # TOTAL PASS=6707 FAIL=0; ALL PASS
```

Logs: `lean_compile.log` (compile output; empty = clean), `lean_status.log` (exit codes), `axiom_audit.log` (all `#print axioms` lines), `checks.log`.

---

## 2. Formalized certificates by source report

### 2.1 report - Opening 4: fixed-box trace / finite-sampling barrier

Source: `the working archive` §§2.1-2.2 (`PROVED` exact rational/integer identities).

| report claim | Lean theorem(s) | Scope / label |
|---|---|---|
| PTE(4,3): `A0={0,4,7,11}`, `B0={1,2,9,10}` agree at `t=1,2,3`, differ by `720` at `t=4` | `pte43_p1..p4`, `pte43_p4_diff` | `PROVED` integer enumeration |
| Affine `r=(x+1)/13`: traces `2, 18/13, 14/13`, `t=4` `25458/28561` vs `24738/28561` (diff `720/28561`) | `pte43_affine_t1..t4` | `PROVED` exact `Q` certificates |
| Thue-Morse top differences `m=1..4`: `-1, 4, -48, 1536`; affine `m=4,5` `1536/83521`, `-40960/13045131` | `tm1_m1`, `tm2_moments`, `tm3_moments`, `tm4_moments`, `tm4_affine_p4_diff`, `tm5_affine_p5_diff` | `PROVED` finite integer identities |
| Newton/elementary symmetric functions of K=5 spectrum `{1/2,1/2,2/3,3/5,3/5}`: `e1..e5=43/15,983/300,28/15,53/100,3/50` | `newton_K5_e1..e5` | `PROVED` exact sums; Newton identities verified exactly in `checks.py` |
| PTE pair elementary symmetrics agree through degree 3 (`2,17/13,4/13`), `e4=480/28561` vs `660/28561` | `pte43_elementary`, `pte43_e4_diff` | `PROVED` exact certificates |
| Zero-padded escape spectrum `{1/2,1/3,0,0}` has `e1=5/6,e2=1/6,e3=e4=0` | `escape_zero_padded` | `PROVED` exact certificates |

### 2.2 report / report / report - Opening 5: flux/twist sector splitting

Source: `the working archive` §2.1-2.2; `the working archive` §1.3; `the working archive` §0, §2.2-2.3 (`PROVED` finite algebra).

| Claim | Lean theorem(s) | Scope / label |
|---|---|---|
| Cubic dictionary on `P=(1/2,1/4,1/8,1/8)`: `r=(5/12,1/2,1/4)` and inverse `P0..P3`; **universal** `cP0..cP3`, `cube_sumP`, `cube_r1..r3`, `cube_d_of_P`, `cube_twist_sum_P0` | `cubic_sample_dictionary`, `cubic_sample_P0..P3`, `cube_sumP`, `cube_r1..r3`, `cube_d_of_P`, `cube_twist_sum_P0` | `PROVED` universal `Rat` identities (standard axioms) + concrete certificates |
| Twist-sum identities `3r1+3r2+r3=3`, `7-8p_flux=3`, `1+3r1+3r2+r3=4=8P0`; universal `cube_twist_facet` | `cubic_sample_identities`, `cube_twist_facet` | `PROVED` universal identity + concrete certificate |
| Linear facet `3d1+3d2+d3=8p_flux` and inverse `A,B,C↔d` | `linear_facet_sample`, `cube_d_facet`, `cube_d_invA..C` | `PROVED` universal `Rat` identities + concrete sample |
| LP vertices `{1}`, `{1,2}`, `{1,3}`, `{2,3}`, `{1,2,3}` active `d_i=1`, `K_p=3/2,1,1,5/4,7/8`; **universal dual/bound lemmas** | `lp_vertex_1`, `lp_vertex_1_2`, `lp_vertex_1_3`, `lp_vertex_2_3`, `lp_vertex_all`; `lp1_A..p`, `lp2_sum`, `lp3_sum`, `lp12_dual`, `lp13_dual`, `lp23_dual`, `lpall_dual`, `lp1_A_le..lpall_p_le` | `PROVED` vertex feasibility + universal sharp `K_{S,O}` bounds; grid non-exceedance in `checks.py` |
| One-twist LP `F(d1)` at breakpoints `1/3, 2/3` and interiors (`1/6→1/4`, `1/2→5/8`, `5/6→13/16`) | `F_breakpoint_1_3`, `F_breakpoint_2_3`, `F_interior_small`, `F_interior_mid`, `F_interior_large` | `PROVED` sample/breakpoint certificates; LP grid in `checks.py` |
| Compensated cubic counterexample `d=(3/15625,1/10000,1/10000)` → `(A,B,C)=(3/10^6,9/125000,47/10^6)`, `p=61/500000`, `S=499939/62500` | `cubic_compensated_example` | `PROVED` exact rational certificate; interval `(1+δ)S` claim in report remains `NUMERICAL`/unformalized |

### 2.3 report / report - Opening 15: weighted coherence `(W)` vs `M2`, RP family

Source: `the working archive` §§1-3; `the working archive` §§0-2 (`PROVED` exact algebra).

| Claim | Lean theorem(s) | Scope / label |
|---|---|---|
| Additive criterion counterexample `a=d=1,c=1/2,ε=1/4`: `κ=W=1/4`, `α=4/3`, defect `1/3=ε/(1-ε)`, `1/(1-ε)=4/3>1+ε=5/4` | `additive_counterexample` | `PROVED` exact rational certificate |
| Undressed-identity counterexample `A=2,C=(1,1),D=diag(1,4)`: `W=1`, `κ=5/8`, `1/4<5/8<1` | `undressed_counterexample` | `PROVED` exact certificate |
| S1 at `n'=4`: `S=1`, `κ=1/2`, `L_*=1/32`, `n'^2L_*=1/2`, `α_D=16`, `κ=α_DL_*` | `S1_n4` | `PROVED` exact certificate (report S1 with `W=1/4`, `α_D=2` at `n'=2` is also in `checks.py` family `n'=4..64`) |
| S2 at `n'=4`: `S=15/16`, `κ=1/16`, `L_*=1`, `n'^2L_*=16`, `λ_max(D)=16` | `S2_n4` | `PROVED` exact certificate |
| Sharp 3×3 SPD T1/T2 blocks: `L_*=1/16`; T1 `κ=1/16=L_*/λ_min(D)`; T2 `κ=1/32=L_*/λ_max(D)` | `T1_sharp`, `T2_sharp` | `PROVED` exact rational block certificates; determinants/SPD checked in `checks.py` (`15/2`, `31/4`) |
| RP family `κ(ρ,a)`: `κ(1/16,1/4)=27/779`, `κ(1/16,1)=675/3619`, `κ(1/16,4)=81/217`, limit `15/31` | `kappaRP_values` | `PROVED` exact values; limit formalized as leading-coefficient ratio `(1-ρ)/(2-ρ)=15/31` and degenerate exact evaluation, not analytic limit theorem |
| Monotonicity samples in `a` and `ρ` | `kappaRP_monotonic_samples` | `PROVED` exact sample inequalities; derivative sign proof is `PROVED` in report by exact algebra, not formalized as universal Lean theorem |
| RP constant sector at `ρ=1/16,a=1`: `C²/A=675/69184`, `D=77/1472`, `S_v=2/47`, `α=47/2`, `α_D=1472/77`, `κ=675/3619`, `α_DW=κ`, `αW=675/2944>κ` | `rp_constant_sector` | `PROVED` exact rational certificates |
| report RP formulas: `r=1/46`, `L_*=675/69184`, `α_D=1472/77`, `f(ρ)=675/3619` | `rp_133_constants` | `PROVED` exact certificates |
| Bridge constants `(2/3)(3/8)=1/4`, `(1)(1/64)=1/64` | `bridge_constants` | `PROVED` exact rational identities |

### 2.4 report - Opening 13: product single-link `(SC)` constants (v7 convention)

Source: `the working archive` §§2.1-2.3 (`PROVED` exact finite algebra).

| Claim | Lean theorem(s) | Scope / label |
|---|---|---|
| `C_sec(ρ=1/2)` at `n'=4`: `T=320`, `79/20` | `csec_n4` | `PROVED` exact certificate |
| `n'=8`: `T=4608`, geometric terms `1080,192,8`, `C_sec=4019/576` | `csec_n8` | `PROVED` exact certificate |
| `n'=16`: `T=69632`, `G_1..G_7=35672,19008,9000,3584,1080,192,8`, exact sum `383581/8`, `C_sec=730531/69632` | `csec_n16` | `PROVED` exact certificate |
| Aspect factor `(2+8/n')^4`: `256,81,625/16,6561/256,1185921/65536` at `n'=4,8,16,32,128` | `aspectFactor_values` | `PROVED` exact rational powers |
| `B_dir^sl(ξ)=2ξ²(5-ξ)/(1-ξ)^4`: `294840/14641`, `184032/2401`, `1224`, `7930969200/4879681`, `1094510592/279841` at `ξ=9/20,9/16,3/4,153/200,96/119` | `bdirSL_values` | `PROVED` exact rational table; `n'=64` `C_sec` bracket exact-checked in `checks.py` |

---

## 3. Consumer map

A detailed table is also in `CONSUMER_MAP.md`. Short form:

- **Exact rational statements in report** → `W37Cavalry.lean` §1 (`Open4PTE`) → consumers: PTE finite-sampling barrier, Newton rank-K tightness, Thue-Morse spectral indistinguishability; Python replay in `checks.py` §A.
- **Cubic twist-orbit/facet/LP statements in report, report, report** → `W37Cavalry.lean` §2 (`Open5Flux`) + §5 (`UniversalRat`, universal `Rat` identities) → consumers: FVC/single-cubic trace-twist, `(B°)` sharp weighted twist criteria, orbit-resolved LP, compensated-example counterexample; Python replay `checks.py` §B.
- **Weighted-coherence/scalar-block/RP statements in report, report** → `W37Cavalry.lean` §3 (`Open15Blocks`) → consumers: sharp `(W)↔M2` fibre factors, additive/undressed counterexamples, S1/S2/T1/T2 sharpness blocks, RP leakage obstruction; Python replay `checks.py` §C.
- **v7 product single-link `(SC)`/aspect constants in report** → `W37Cavalry.lean` §4 (`Open13Aspect`) → consumers: `(LD)+(SC)⇒(X_avg)`, aspect constants, `B_dir^sl` table; Python replay `checks.py` §D.
- **Not yet formalized / routed to future Lean slots (OPEN for Lean):**
  - Transcendental/interval certificates: `δ=e^{1/8192}-1` thresholds (`r_all`, `r_req`, `r_min`, `d1*` intervals), `log(3/δ)`, 2D heat-kernel/transfer roots, `X≤c` numeric brackets in report/040/044/045/133/134/147. Require Mathlib analysis (or rational interval enclosure of `exp/log`) and are outside `import Init`.
  - Universal `Rat` identities still open for Lean: all-`n'` `C_sec(n')` formula, full piecewise `F(d1)` proof, derivative-sign proof of `κ(ρ,a)` monotonicity, scalar-block symbolic chain, general-M `r_all` rational identity. Cubic dictionary/facet and LP dual/coordinate bounds are now universally formalized in `W37Cavalry.lean` §5.
  - report (WPD/martingale floor, exact `sigma_res` arithmetic), report (product-Gaussian chaos pair formula and exact constants), report (Borel t=2 hand arithmetic), and all other report reports still in skeleton/in-progress at snapshot: re-scan when they land and route their exact rational/finite-enumeration claims here or to report..382/430.
  - Actual 4D SU(2) Wilson `(B°)`, `E`, `(H1)`, `(H2)`, `(W)`, `M2`, `(SC)`, mass gap: `OPEN`; no Lean theorem here asserts or implies any actual-Wilson closure.

---

## 4. Files, logs, hygiene

- `W37Cavalry.lean` - 93 theorems, 590 lines, `import Init` only; namespace `report.Cavalry`.
- `AxiomAudit.lean` - `#print axioms` for all 93 theorems; output `axiom_audit.log` (57 no axioms; 36 standard `[propext, Classical.choice, Quot.sound]`; no other axioms).
- `checks.py` - pure-stdlib exact rational replay, hygiene/manifest checks; `checks.log` (`TOTAL PASS=6707 FAIL=0`, `ALL PASS`).
- `CONSUMER_MAP.md` - report→certificate→Lean theorem→consumer table and unformalized routing.
- `lean_compile.log`, `lean_status.log` - compile output and exit codes.
- External credits/citations remain those of the source reports (report/040/044/045/133/134/147) and report; no external file was copied. This slot created no new external claims.

## 5. OPEN / blockers / re-check list

1. **Actual-Wilson targets:** untouched and `OPEN` (see §0 item 4).
2. **Universal symbolic Lean formalization:** if a later earlier working reports Lean slot has Mathlib or a maintained `Rat` library, promote the grid-checked universal identities (cubic dictionary `r↔P↔d`, LP duals, `F(d1)` piecewise proof, `κ(ρ,a)` derivative signs, all-`n'` `C_sec` formula) from concrete certificates to universally quantified theorems.
3. **Pending report reports:** 300+ report slot reports were still skeleton/in-progress at snapshot (2026-12-23 ~10:35 IST). Re-scan substantive `PROVED` exact rational/finite enumeration claims when they land; add certificates to this slot's Lean file or route to report (reserve Lean formalization). Do not modify other slots or `the public repository`.
4. **Submission:** public candidate via `the release process/submit_public.py --wave report --slot report` with `W37Cavalry.lean` as `--lean` extra and `REPORT.md`/`CONSUMER_MAP.md` as public-safe extra; permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
