# Principal-box limit: kernel-checked rational/finite core, variable-block floor theorem, and L-smooth eventual-exactness witness

## Integrator card

- **Claims and labels.** (F1-1, `PROVED`, Lean-kernel-checked finite/rational algebra) Sector-labelled finite spectra: straight-path blocking by every `L>=2` preserves sector labels, raises weights to power `L`, commutes with composition `L*M`, and satisfies the exact sectorwise power-trace identity `sumPowSector e (blockList L l) m = sumPowSector e l (L*m)`. (F1-2, `PROVED`) Tightness counting `K*eta<=C`, two-atom power-sum uniqueness, and the exact PTE(4,3) rational finite-sampling collision (moments 1-3 equal, moment-4 difference `720/28561`). (F1-3, `PROVED`) General-`P` floor defect `T_{PN}=P T_N+floor(P r/q)` with `r=(N p) mod q`, exactness criterion `T_{PN}=P T_N <=> P r<q`, variable-block chain criterion `exactChain Ls <=> (prod Ls) r<q`, all-`K` ray criterion `forall K, T_{L^K N}=L^K T_N <=> q | N p`, eventual incremental exactness `eventual <=> exists K, q | L^K (N p)`, its coprime `L`-smooth corollary `eventual <=> exists K, q | L^K`, and the erratum witness `L=6, s=1/2, N_0=1` (fails at `K=0`, exact from `K=1` on, `2` not a power of `6`, `2` does not divide `6^0`, `2` divides `6^1`). (F1-4, `PROVED`) Rational threshold/consumer certificates: `c=1/8192=2^-13`, `2c=1/4096`, `c<2/137`, `C_*D_*=3416/3425<1`, pinning margins `(32/63)^8/64<c` and `(32/63)^15/64<c`, and the finite rational `log 2` partial-sum bound `c < sum_{k=1}^n 1/(k 2^k)` for all `n>=1`. (F1-5, `PROVED` conditional exact-square core) On nonnegative rationals `x^2<y^2 => x<y`, concrete bracket `aHigh/2<zSep^2`, and if `a<=aHigh`, `sZ^2=a/2`, `zSep^2<sS^2` with nonnegative `sZ,sS`, then `sZ<sS`; the two transcendental hypotheses `a*<=aHigh` and `zSep^2<(s*_SU2)^2` are certified independently in `checks.py` by 80-digit Decimal arithmetic (theta-sum root residual `<1e-79`), not in Lean. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, Wilson floor smoothing, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`; no actual-Wilson theorem, counterexample, or toy-to-Wilson upgrade is claimed.**
- **Scope.** Exact finite-list/rational/natural-number algebra only: finite spectra, floor arithmetic, and rational constants. No measures, transfer operators, real exponentials/logarithms, Blaschke/Montel theory, Schatten analysis, or Wilson action is formalised. The 2D threshold statement is a conditional exact-square algebra lemma plus Decimal certification of its two external numerical hypotheses; it is a 2D reduced-model arithmetic check, not a 4D Wilson statement.
- **Constants.** `c=1/8192=1.220703125e-4`; `2c=1/4096`; `2/137=0.0145985401...`; `C_*D_*=3416/3425`; `(32/63)^8/64=6.9230...e-5<c`; `(32/63)^15/64=5.6...e-7<c`; `log 2=0.69314718055...>c`; `delta=e^c-1=1.220777633837710765e-4`; `a*=log(1/delta)=9.010852311502157306e0`; `aHigh=901085232/10^8` (`aHigh-a*=8.4978e-9`); `zSep=212259892/10^8`; `s*_Z2=2.1225989154221008065...`; `s*_SU2=2.1225989508054868832...`; gap `3.53833860767e-8`; `zSep^2=4.5054261751851664 < (s*_SU2)^2=4.50542630596055...`.
- **Files.** `CLAIM.md`; `earlier report.lean` (750 lines, `import Init` only); `CheckAxioms.lean`; `axioms.log` (47 declarations); `checks.py`; `checks.log` (40765 PASS / 0 FAIL, deterministic, pure Python 3 stdlib, reads only files in this directory); `run_all.sh`; `lean_compile.log`; `lean_version.log`; `REPORT.md`.
- **One-line public summary.** A self-contained Lean 4 kernel-checked rational development proves the variable-block and eventual-exactness floor theorems, the L-smooth erratum witness, sectorwise block-spin power-trace algebra, tightness/PTE finite-sampling identities, rational consumer constants, and an exact conditional square comparison separating the 2D Z2 and SU(2) thresholds, with zero sorry and only standard axioms; all actual 4D SU(2) Wilson limits remain open.
- **Opening exploited -> result -> ledger item moved.** earlier report Theorem 1 / earlier report Proposition 1.3 and Chief ruling E7 (variable-block `M_K x_0<1`; L-smooth, not power-of-`L`, eventual incremental exactness) plus earlier report finite-list Lean core and earlier working reports threshold dossiers -> new self-contained Lean development formalising the general-`P` defect, variable-block chain criterion, eventual-exactness divisibility theorem, coprime L-smooth equivalence, and L=6/denominator-2 erratum witness, plus sector-labelled traces, tightness/PTE, constants and exact-square reduction -> campaign C02 items: `C02-L5` exact floor-arithmetic core newly formalised and axiom-audited; `C02-L3` sectorwise finite-rational block-spin core; `C02-L1/L2` finite-sampling/tightness core; `C02-L6/L8` constants audited; `C02-L7` conditional arithmetic separation fixed in exact squares. Actual 4D Wilson targets remain `OPEN`.

---

## 1. Results and theorem map

### 1.1 Sector-labelled finite spectra and block-spin core (`C02-L3`, finite-rational core)

For a finite list `l : List (Nat × Rat)` of `(sector label, weight)` pairs, `sectorWeights e l` keeps the weights with label `e`, and `blockList L l` maps `(k,x)` to `(k, x^L)`.

Lean theorems (all kernel-checked, no axioms beyond standard):

- `sectorWeights_blockList`: `sectorWeights e (blockList L l) = (sectorWeights e l).map (fun x => x^L)`.
- `sector_trace_block`: `sumPowSector e (blockList L l) m = sumPowSector e l (L*m)` for every `L,m,e`.
- `blockList_comp`: `blockList M (blockList L l) = blockList (L*M) l`.
- `sector_trace_block_comp`: `sumPowSector e (blockList M (blockList L l)) m = sumPowSector e l (L*M*m)`.
- `blockList_label_preserved`: every pair `(k,x) in l` maps to some `(k,y) in blockList L l`.

Statement-fidelity: this is the exact finite-rational power-trace algebra underlying the aligned-plane sectorwise straight-path blocking statement and all-`L` composition. It is not the geometric twist-intertwining proof (which is finite-group geometry in the seed reports) and not the actual Wilson transfer identity; the naive coarse spatial-link spectrum identity in `d>=2` is already refuted in the seed record and is not restated here.

### 1.2 Tightness, two-atom uniqueness, PTE(4,3) (`C02-L1/L2`, finite core)

- `atom_count_le`: if every entry of a finite rational list is `>= eta` and its sum is `<= C`, then `(length : Rat)*eta <= C`. This is the exact finite tightness-counting core (no infinite-dimensional compactness claim).
- `two_atom_unique`: power sums of orders 1 and 2 determine two rational atoms up to permutation.
- `pte43_collision`: `pteA=[1/13,5/13,8/13,12/13]` and `pteB=[2/13,3/13,10/13,11/13]` are positive weights in `(0,1)`, agree at moments 1,2,3 (`2`, `18/13`, `14/13`) and differ at moment 4 by exactly `720/28561`. This is the finite-sampling barrier core: moment data up to order 3 on arbitrary finite grids does not determine a 4-atom positive spectrum.

Statement-fidelity: finite rational witnesses only; they are not transfer-operator spectra or actual-Wilson trace limits.

### 1.3 General-`P` floor defect, variable-block chains, and all-`K` rays (`C02-L5`)

Let `T_N = floor(N p/q)` for rational scale `s=p/q` (`q>0`), `r=(N p) mod q`.

- `floor_mul_defect`: `floorBox p q (P*N) = P*floorBox p q N + (P*r)/q`.
- `floor_mul_eq_iff`: `floorBox p q (P*N) = P*floorBox p q N <=> P*r<q`.
- `floor_step_eq_iff`: specialization `P=L`, recovering `{Ns}<1/L`.
- `floor_witness_3_2_7_10`: `T_3*2 = 4 != 3*T_2 = 3` at `s=7/10`.
- `floor_boundary_witness`: `P*r=q` already fails: `s=1/2, L=2, N=1` gives `T_2=1 != 2*T_1=0`.
- `exactChain_iff` (variable-block theorem, rational core of earlier report Theorem 1): for a list `Ls` with all `L in Ls` satisfying `1<=L`, all consecutive variable-block steps `floorBox p q (L*N)=L*floorBox p q N` hold iff `blockProd Ls * r < q`. The proof uses remainder propagation `mod_mul_eq_of_mul_mod_lt` and induction on the block list; the strict boundary `P*r=q` fails (`exactChain_boundary_fail`, `exactChain_example_ok`).
- `floor_all_K_compat`: `(forall K, T_{L^K N}=L^K T_N) <=> q | N p` for `L>=2`; the witness `exists_pow_mul_ge` gives divergence of the defect quotient when `r>0`.

Statement-fidelity: exact rational floor arithmetic for all models. It does not assert any uniform floor-smoothing bound for actual 4D Wilson actions; that input remains OPEN.

### 1.4 Eventual incremental exactness and the L-smooth erratum witness (`C02-L5`)

Define `LSmooth L q := exists K, q | L^K`. The central new theorem is:

- `eventual_increment_iff_div`: for `L>=2`, there exists `K0` such that for all `K>=K0`, `T_{L N_K}=L T_{N_K}` with `N_K=L^K N` iff there exists `K` with `q | L^K * (N p)`.
  Proof outline: let `r_K=(L^K N p) mod q`. A step at `K` is exact iff `L*r_K<q`. If `r_K=0`, every later remainder is `0` and every later step is exact. If a considered `K` has `r_K>0`, exactness for all subsequent steps would force `r_{K+j}=L^j r_K` and `L^{j+1} r_K<q` for every `j`, contradicting `exists_pow_mul_ge` (choose `j` with `q <= L^j r_K`). Hence eventual exactness forces some zero remainder, and conversely a zero remainder persists by `mod_mul_eq_of_mul_mod_lt`.
- `eventual_increment_iff_LSmooth`: if `Nat.Coprime q (N*p)`, then eventual incremental exactness holds iff `LSmooth L q`, i.e. the reduced denominator `q` is `L`-smooth. This is the exact finite number-theoretic content of the Chief ruling E7 and earlier report Proposition 1.3: `L`-smooth, not necessarily a power of `L`.
- Certified erratum witness `L=6, s=1/2, N_0=1`: `floor_witness_L6_half_eventual` proves `exists K0, forall K>=K0, T_{6*(6^K)}=6*T_{6^K}` (witness `K0=1`, using `2 | 6^1` and coprimality `Nat.Coprime 2 1`); `floor_witness_L6_half_fail_K0` proves the step already fails at `K=0` (`T_6=3 != 6 T_1=0`); `two_not_pow_six` proves `6^k != 2` for every `k`; `two_not_dvd_six_pow_zero` and `two_dvd_six_pow_one` pin the divisibility boundary. Denominator `2` is not a power of `6` yet is `6`-smooth.

Statement-fidelity: exact natural-number arithmetic only; this fixes the wording erratum in the floor lane and formalizes the finite theorem, without proving Wilson floor smoothing.

### 1.5 Rational threshold and consumer constants (`C02-L6/L8`)

Lean theorems: `two_pow_13_eq`, `cStar_mul_8192`, `two_cStar_eq_inv4096`, `pinning_margin_lt_cStar`, `pinning_margin_15_lt_cStar`, `CstarDstar_eq`, `CstarDstar_lt_one`, `cStar_lt_smithDStar`, `log2Partial_one`, `log2Term_nonneg`, `log2Partial_mono`, `log2Partial_ge_half`, `log2_gt_cStar`. The finite partial-sum bound `log2Partial_ge_half` proves `log 2 > c` using only rational arithmetic (no real logarithm in Lean). The exact consumer identity `(1708/25)*(2/137)=3416/3425<1` and both pinning rational margins are checked by the kernel; `checks.py` additionally rechecks them with `Fraction`.

### 1.6 Conditional exact-square 2D threshold separation (`C02-L7`, arithmetic core)

- `rat_lt_of_sq_lt_sq`: for nonnegative rationals `x,y`, `x^2<y^2 => x<y` (proved from `y^2-x^2=(y-x)(y+x)` and `Rat.lt_of_mul_lt_mul_right`).
- `aHigh=901085232/10^8`, `zSep=212259892/10^8`, and `aHigh_half_lt_zSep_sq : aHigh/2 < zSep^2` (exact kernel arithmetic).
- `threshold_separation_conditional`: if `a<=aHigh`, `sZ>=0`, `sZ^2=a/2`, `zSep^2<sS^2`, and `sS>=0`, then `sZ<sS`. The proof chains `sZ^2<=aHigh/2<zSep^2` and applies `rat_lt_of_sq_lt_sq` twice.
- External numerical hypotheses certified in `checks.py` section C (80-digit Decimal): `a*<=aHigh` (margin `8.4978e-9`), `delta~1.2207776338377108e-4`, `a*~9.010852311502157`, `s*_Z2=sqrt(a*/2)=2.1225989154221008065...`, `s*_SU2=2.1225989508054868832...` with `X_SU2(s*_SU2)-c` residual `<1e-79`, `zSep^2=4.5054261751851664 < (s*_SU2)^2=4.50542630596...`, and ordering `s*_Z2<zSep<s*_SU2`.

Statement-fidelity: exact-square algebra is Lean-checked; the two transcendental numerical hypotheses are Decimal-certified outside Lean and explicitly named. This is a 2D `Z_2`/`SU(2)` threshold arithmetic separator, not an actual 4D Wilson result.

---

## 2. Statement-fidelity audit (what is and is not formalised)

| Headline | Seed/report source statement | Lean formalisation | Fidelity verdict |
|---|---|---|---|
| Sector block trace | All-`L` aligned-plane sectorwise blocking / power-trace identity | labelled finite `(Nat × Rat)` lists; `sector_trace_block`, `sector_trace_block_comp` | finite-rational algebra only; geometric intertwining/actual Wilson not formalised |
| Tightness count | Atom-counting bound under total trace budget | finite list `atom_count_le` | finite combinatorics only; no compactness/infinite atoms |
| Two-atom / PTE(4,3) | Relay/PTE finite-sampling barrier | `two_atom_unique`, `pte43_collision` | exact rational witnesses, not transfer spectra |
| Variable-block floor | `K` consecutive exact variable-block steps iff `M_K x_0<1` (earlier report Thm1) | `exactChain_iff` with `r=(Np) mod q`, `P=prod Ls` | exact for rational `s=p/q`; irrational handled only in seed prose, not Lean |
| All-`K` ray | Infinite exact ray iff `N_0 s in Z` | `floor_all_K_compat` (`q | N p`) | exact rational arithmetic |
| Eventual/L-smooth | Eventual incremental exactness iff reduced denominator `L`-smooth (E7 erratum) | `eventual_increment_iff_div`, `eventual_increment_iff_LSmooth`, L=6 witness | exact finite number theory; coprime hypothesis explicit |
| Consumer constants | `c`, `2/137`, `3416/3425`, pinning margins, `log2>c` | rational theorems listed in 1.5 | exact rational statements; `log2` only via finite series lower bound |
| 2D threshold separation | `s*_Z2<s*_SU2` certified arithmetic | conditional `threshold_separation_conditional` + exact `aHigh_half_lt_zSep_sq`; Decimal cert of `a*<=aHigh`, `zSep^2<(s*_SU2)^2` | conditional Lean algebra + external Decimal hypotheses, not an unconditional analytic Lean proof |

**Explicitly NOT formalised in Lean:** real exponentials/logarithms, theta functions/Bessel functions, measure theory, transfer operators, Blaschke/Montel/analytic interpolation, Schatten/analytic bounds, strong-coupling/polymer estimates, actual 4D SU(2) Wilson action, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, Wilson floor smoothing, `(B_tun)`, Smith `E`, or the mass gap. No `sorry`, `admit`, `native_decide`, `unsafe`, `partial`, or new `axiom` appears in the Lean source.

---

## 3. Axiom, sorry, and reproducibility audit

- **Compile:** `run_all.sh` executes Lean 4.37.0-rc2 (commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`) on `earlier report.lean`; exit `0`, `lean_compile.log` empty of errors/warnings. Toolchain log in `lean_version.log`.
- **Axioms:** `CheckAxioms.lean` prints axioms for 47 required theorems into `axioms.log`. Every line is either `does not depend on any axioms` or `depends on axioms: [propext, Classical.choice, Quot.sound]` (or a subset); no other axiom appears. There are zero `sorry`, `admit`, `native_decide`, user `axiom`, `unsafe`, `partial def`, `implemented_by`, or `extern` tokens.
- **Independent Python checks:** `python3 checks.py > checks.log` -> `SUMMARY: 40765 PASS / 0 FAIL`, `ALL CHECKS PASSED`. Pure Python 3 stdlib (`fractions`, `decimal`, `hashlib`, `math`, `os`, `re`), deterministic, reads only own Lean/CheckAxioms/axioms files. Sections: A hygiene/declarations/axioms; B exact Fraction verification of every Lean identity, exhaustive finite floor/chain/eventual-exactness tables, constants and log-2 sums; C 80-digit Decimal certification of `a*<=aHigh` and `zSep^2<(s*_SU2)^2` (`s*_SU2` residual `8.95e-80`); D statement-fidelity guards (`actual 4D Wilson OPEN`, no Wilson theorem declaration, no transfer/measure/Real exp/log definitions).
- **Reproduce:** from this directory run `bash run_all.sh` (or `python3 checks.py`). Logs: `lean_compile.log`, `lean_version.log`, `axioms.log`, `checks.log`.
- **Key files hashes:** `earlier report.lean` SHA-256 `5c763c8556050a33f054f37e1d4acca056028da93e08a8da9b1489492538e651` (750 lines, 28252 bytes).

---

## 4. Ledger impact and remaining OPEN items

- **`C02-L5`:** exact floor-arithmetic core newly formalised and axiom-audited: general-`P` defect, variable-block `exactChain` theorem, all-`K` ray congruence, eventual incremental exactness equivalence, coprime L-smooth corollary, and certified `L=6, s=1/2, N_0=1` erratum witness. Status of the exact arithmetic item: `PROVED` (formal core); actual-Wilson floor smoothing remains `OPEN`.
- **`C02-L3`:** sector-labelled finite-rational block-spin power-trace/composition core `PROVED` (Lean); geometric intertwining and actual-Wilson `(FV-LIM)/(RG-LIM)` remain `OPEN`.
- **`C02-L1/L2`:** tightness count, two-atom uniqueness, and PTE(4,3) finite-sampling barrier `PROVED` in finite-rational core; actual-Wilson `(CTL)_s` and `(P)_s` remain `OPEN`.
- **`C02-L6/L8`:** rational threshold/consumer constants audited (`PROVED`); actual-Wilson `(B_tun)`/Smith `E` remain `OPEN`.
- **`C02-L7`:** exact-square conditional separator `PROVED` in rational algebra with Decimal-certified external hypotheses; actual-Wilson UV-tightness separator remains `OPEN`.

**Final status.** Actual 4D SU(2) Wilson principal-box limit, no-escape, all-`L` actual-Wilson block-spin equivariance, UV-tail propagation, tuned-box bound, Smith `E`, and mass gap remain `OPEN`. This report contributes a kernel-checked finite/rational formalization and audit layer only; it claims no 4D Wilson theorem, counterexample, or analytic bound.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
