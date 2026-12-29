# Certified exact bounds for the strong-coupling polymer witness through the F=20 embedded-base shell

**Scope.** Fixed-coupling four-dimensional SU(2) strong-coupling polymer/sheet combinatorics at coupling `beta = 11123/20000 = 0.55615`, with parameters `F_s = 3/200`, `q_s = 1001/1000`, `q_eff = 40040/38809`, `Psi = 100/99`. The result is conditional on the inherited finite-support shell census and tail majorant; it is not a theorem about actual four-dimensional SU(2) Wilson positivity, crossover, mass gap, continuum limit, or the Clay problem, all of which remain open.

## Main result

Including every known polymer shell through the one-doubled `F=20` embedded-base cap shell (including the previously missing `F=16` five-doubled shell, the `F=18` one-tripled and four-doubled shells, and the exact `n=16` embedded single-sheet tightening), certified outward rational enclosures bound the fixed-coupling remainder by

```
total <= 0.014998992403528 < 3/200 = 0.015,
margin = F_s - total >= 1.007596472058353e-6 > 0.
```

The bound is decided in exact rational arithmetic; the floating decimals above are display values only. Even without adopting the exact `n=16` tightening, the conservative bound remains positive with margin `>= 1.007593867781952e-6`.

The new `F=20` one-doubled embedded-base cap shell contributes

```
R_caps20 = 1,672,624 * a_1 * u^18 * q_eff^19 * Psi^36,
1.648073651897507e-11 <= R_caps20 <= 1.648073651897507e-11
```

(exact rational bracket width `1.31e-88`), where `u = I_2(beta)/I_1(beta)` and `a_1 = I_3(beta)/I_1(beta)`. Its upper bound is only `1.64e-5` of the certified margin. Relative to the pre-`F=20` base, 61,138 copies of this shell keep the certified margin non-negative and 61,139 copies flip it negative; relative to the final row, which already includes one copy, 61,137 additional copies keep it non-negative.

## Exact verification layers

1. **Outward rational Bessel brackets.** `I_n(beta)` for `n=0..5` is enclosed by its positive power series through `M=60` plus the geometric tail bound `t_{61}/(1-rho_61)`, rationalized outward to multiples of `10^-80`. Recurrence identities `I_{v-1}-I_{v+1}=(2v/beta)I_v` (`v=1..4`) hold on interval overlaps, `M=120` brackets nest inside `M=60` inside `M=30`, and 100-digit decimal series values lie inside all six fraction intervals.

2. **Term-by-term interval table.** All 17 witness terms (embedded shells, base/seam terms, cap shells `F=12,16,18,20`, two-/three-/four-/five-doubled and tripled shells, non-mod-2 terms, and the inherited residual tail envelope) are enclosed with exact rational endpoints; all are strictly positive. Every inherited quoted constant (`R_n11 = 7.281583584e-6`, `R_caps18^(3) = 9.974050727e-13`, `R_caps16^(5) = 1.606466689e-11`, `R_four18 = 8.664077524e-13`, `R_caps20 = 1.648073652e-11`) is reproduced.

3. **Version-chain reconciliation.** The certificate reproduces the earlier rows exactly: corrected-no-`R_n11` (`8.289342201e-6`), complete-profile-plus-`R_n11` (`1.007758617e-6`), low-shell (`1.007628277e-6`), one-tripled (`1.007627280e-6`), the `F=16` five-doubled row (`1.0076122123e-6`), the four-doubled row (`1.007626413e-6`), the merged row omitting the four-doubled term (`1.007613819e-6`), the pre-`F=20` complete row (`1.007610349e-6`), the wide `F=20` row (`1.007593868e-6`), and the tightened `F=20` row (`1.007596472e-6`).

4. **Independent combinatorial replay.** An independent scan of the published size-16 and size-18 boundary-class cache (`sha256 01c09cad...`) finds 15,348 size-18 classes, of which 6,476 are all-degree-2: 6,380 connected spheres (`chi=2`) and 96 disconnected `6+12` bases (`chi=4`), each carrying exactly 3 caps. This gives 19,140 sphere caps plus 288 bridge caps, with direction-0 link sums 172,260 and 2,592. Exact surface traversal gives representative weights `(conn,tot,states) = (260/27,12,32)` for sphere caps and `(16/3,16/3,32)` for bridge caps; all 288 bridge caps are uniformly `(16/3,16/3,32)` and 147 sampled sphere caps are uniformly `(260/27,12,32)`. The aggregate coefficient is `172260*(260/27)+2592*(16/3)=1658800+13824=1672624`. The size-16 control reproduces 828 sphere bases + 3 torus bases, 768 sphere caps + 24 torus caps with link sums 6,144 and 192.

5. **Exact link and cap algebra.** For degrees 2, 3, 4 and 6 and total sheets at most 14 (167 profiles: 28/45/55/39), three independent matching evaluators agree, including explicit brute force on all 57 profiles with total sheets at most 10; the degree-3 closed form agrees on all 45 degree-3 profiles. Inherited seam values `L(k,k)=2^k/(k+1)`, `L(2,2,2)=8/3`, `L(2^4)=8`, `L(2^6)=4832/63`, `L(1,1,4)=0` and the exact ratio formula `R(t)^2` for `t=1..7` are reproduced. State-table derivations confirm the tripled weight `2170/81` (7,776 states), the bridge per-monodromy `8/3+8/3=16/3`, and all cap-sum identities. The exact single-sheet `n=16` embedded weight is 32,664 rather than the conservative 32,736, a difference of exactly 72 (`72 x^16 = 2.604276400298e-12` at the witness).

6. **Boundary arithmetic.** Supporting exact checks confirm `2.2/0.55615 = 44000/11123`, all local threshold upper bounds strictly below 2.2 (largest regular-tree bound `2.144940249229`, gap `0.055059751`), wrapping thresholds `T_0 = 11608, 11626, 11613` at the three named couplings, lattice gap lower bound `5.835620465126e-5`, the withdrawn `0.600203` endpoint (`R_n11 = 1.857857e-5` flipping the old margin), and portal `n_crit = 783`. None of these is an actual-Wilson crossover theorem.

## Corruption controls and reproducibility

A clean-room verifier re-derives every Bessel bracket, ratio, term, row, margin, and kill-multiplicity inequality from the exact rational certificate and checks the certificate SHA-256 digest. It rejects all 12 tested corruptions (endpoint swap, zeroed shell term, `1e-30` perturbation of the `F=20` upper endpoint, corrupted `F_s`, corrupted margin, corrupted positivity flag, corrupted Bessel endpoint, corrupted kill multiplicity, corrupted `q_eff`, corrupted source hash, dropped term, corrupted grid precision). The certifier additionally runs sensitivity controls (dropping/adding shell terms, artificial `+2e-6`, `10^6` shell inflation, lower `q_s`, wrong exponent, invalid interval) and 13 source line-locks.

All scripts are pure Python 3 standard library, deterministic, exact `int`/`Fraction`; floats are display only. Reproduce with:

```
python3 certify.py             # 72 PASS / 0 FAIL; writes certificate.json/.sha256, certify.log
python3 verify_certificate.py  # 15 PASS / 0 FAIL; 12/12 corruptions rejected
python3 census_independent.py  # 12 PASS / 0 FAIL; independent cache and weight replay
```

## Remaining open items

The `F=20` seam-base sectors (bases with degree-4 links), multi-doubled `F=20` sectors, exact `F=22` enumeration (an independent rigorous upper-bound calculation shows one-doubled `F=22` embedded-base caps cannot kill this witness), the all-order weighted seam/multi-sheet tail majorant, crossover `2.2`, and every actual four-dimensional SU(2) Wilson positivity, mass-gap, continuum, existence, or Clay statement remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
