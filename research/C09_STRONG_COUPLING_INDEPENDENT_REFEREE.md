# Independent Referee Report: Strong-Coupling Polymer Positivity and Crossover (Campaign C09)

## Integrator card

- **Exact claims / labels:**
  1. **Independent clean-room replication of the corrected fixed-coupling certificate - `PROVED` exact rational arithmetic / `PROVED-CONDITIONAL` on inherited finite-shell census and tail lemmas.** At `beta_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, outward rational Bessel enclosures give `total <= 0.014998992371723 < 0.015` and exact margin `F_s - total >= 1.007628277e-6 > 0` once all currently known shells are included (`N_p(12,16)=(80,2728)`, one-doubled cap shells through `F=18`, `R_n11=7.281583584e-6`, the complete `F=18` two-doubled shell, `R_caps16^(2)`, and `R_caps18^(3a,b)`). First wrapping is `T_0=11608`, and the lattice transfer-gap lower bound is `>= 5.835620465126e-5`. The four new shell terms sum to `<= 1.303401e-10`, about 7730x below the margin. **Scope: fixed-coupling finite SU(2) strong-coupling sheet/polymer arithmetic only; not an actual 4D SU(2) Wilson crossover, mass-gap, continuum or Clay theorem.**
  2. **ERRATUM confirmed against the inherited printed rows and resolved by the current corrected certificate.** The source-level reconciliation `total=0.014998990690`, margin `1.00931e-6` omitted `R_caps16+R_caps18 = 1.551396e-9` that were already in the consumer engine's corrected pre-`R_n11` row (`0.014991710658`). Adding `R_n11` alone gives `total=0.014998992241383`, margin `1.007758617e-6`. The intermediate two-doubled-only statement (~`1.00928e-6`) also omitted `R_caps16^(2)=9.813575e-11` and the triple terms `R_caps18^(3a,b)` (`1.100113e-12 + 1.938394e-12`). The full all-shell re-decision is `total=0.014998992371723`, margin `1.007628277e-6 > 0`; the witness survives, so the erratum is quantitative only. Residual open items remain: `k_p>=3`/mixed multi-cap sectors, `F<=16` multi-cap completeness, and the weighted all-order tail.
  3. **Independent replication of the finite-cutoff seam-link rank theorem - `PROVED` exact rational algebra.** `rank_Q L2^(K)=K`; the exact ranks of `L3^(K)` for `K=1..16` are `0,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16`; the explicit odd-row minor `L(2r-1,2m,1)` is lower bidiagonal with diagonal `2^(2r)/(2r+1)` and subdiagonal `2^(2r-1)/(2r)`, giving the general lower bound `2*floor(K/2)`. Consequently every rank-`D` link factorization fails by total sheet `<=2D+2` (degree 2) or `<=4*floor((D+2)/2)` (degree 3), even with signed or complex weights.
  4. **Independent replication of the local algebra, local ceiling, cap arithmetic, and boundary spot values - `PROVED` finite algebra / `CEILING` for local scalar criteria.** Seam tensor `T=P0⊗P0+(1/3)P1⊗P1` on all 256 tuples, pairing-basis rank 4 with coefficients `(1/3,1/3,-1/6,-1/6)` and negative mass `1/3`; exact `6j=-1/3`; twice-spin scan `363` nonzero / `180` negative; Temperley-Lieb traces `tr(J^q)=2(-1)^(q/2)` with `q=2` loop weight `-2`. Exact `P_78` coefficients, 8 simple positive roots of `P_78(-x)`, `r_min` inside `[0.024190252493510478,0.024190252493511366]` with no smaller root, `w_cube(2.2) in [0.040165819655187, ...]` and ratio to `r_min` `1.660413`, all five local threshold weights below `w_cube(2.2)` (max ratio `0.896332`), and certified threshold brackets below `2.2` for KP, Shearer, local-zero and regular-tree. `caps18` six-subgroup sum `11491264/27`, 24 anomalous caps with `conn_w=3` versus normal `260/27` at identical profile, and the `F=16/F=18` doubled/tripled sector aggregates `557600/81`, `646816/81`, `7362320/81`, `12938000/2187`, `275840/27` all reproduce. Boundary spot checks (`R_n11(0.600203)`, withdrawal of the `0.600203` crossing, `beta_*/12>0.05`, gap `0.055059750771`, `w_cube(14)/r_min>=84.943471`) reproduce.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling sheet/polymer algebra, finite local 78-cube graph/Sturm computation, finite cap/sector arithmetic, and a conditional fixed-coupling lattice-gap witness. No actual 4D SU(2) Wilson weak-coupling, crossover `2.2`, mass-gap, continuum, or Clay claim is made or accepted.
- **Constants:** `total <= 0.014998992371723`; `margin >= 1.007628277e-6`; `R_n11=7.281583584e-6`; `R_caps16+R_caps18=1.551396e-9`; new-shell sum `1.303401e-10`; `T_0=11608`; gap `>=5.835620465126e-5`; `R(t)^2 = 3, 720/49, 700/9, 8643600/20449, 392931/169, 1342989648/104329` (`t=1..6`); `L(2r,r,r)=2^(2r)/(2r+1)`; `caps18` aggregate `11491264/27`; `r_min` bracket `[0.024190252493510478,0.024190252493511366]`; `w_cube(2.2)=0.040165819655187...`; local ceiling `beta_tree<=2.144940249229<2.2`.
- **Files:** `CLAIM.md`, `referee.py`, `referee.log`, `REPORT.md`.
- **One-line public summary:** An independent clean-room referee reproduces the corrected fixed-coupling strong-coupling witness (margin `1.007628277e-6>0` after all known shells), confirms two historical shell-omission errata now corrected, and independently verifies the seam-link rank theorem, local ceiling ladder, cap arithmetic and scope wall.
- **Opening exploited:** source-level corrected strong-coupling witness (`R_n11` and the `F=16/F=18` cap shells); the two-doubled and multi-cap low-shell terms; infinite/increasing seam-link rank tensor algebra; exact 78-cube compatibility graph and Sturm ladder; `F=18` cap census and anomaly data; companion representation and computation results.
- **Ledger item moved:** independent replication/referee verdicts for the exact cube/link/graph polynomial/Sturm and certified tail-majorant target, the strong-coupling threshold-to-crossover witness, the local positivity ceiling, the finite-cutoff representation obstruction, and the multi-sheet enumeration inputs. Net status: corrected fixed-coupling witness margin confirmed positive at `1.007628277e-6`; historical printed-row errata confirmed and superseded; no actual-Wilson target moved (all remain `OPEN`).

---

## 1. Method and verdict table

`referee.py` is a pure-Python-3-standard-library clean-room implementation. It imports no sibling checker, uses exact `int`/`Fraction` arithmetic, and writes `referee.log`. The only file reads are read-only JSON data tables (`caps18.json`, `two_sector` inputs) used to check internal arithmetic and sector aggregates. Run result: internal checks `87 PASS / 0 FAIL`; claim verdicts `13 PASS / 2 FAIL`, where both FAIL verdicts are the historical printed-row errata recorded above (superseded by the current corrected certificate, whose verdict is PASS).

| Verdict | Claim checked | Result |
|---|---|---|
| V01 | Seam-link matching table `L(k,k), L(2,2,2), L(2^4), L(2^6), L(1,2,3), L(1,1,4)`; brute-force labelled-corner matchings for selected degrees; degree-2 closed form `2^k/(k+1)`; degree-3 closed form on all `1<=a,b,c<=8`; `L(a,b,a+b)` identity | PASS |
| V02 | `R(t)^2` exact fractions, `R(1)^2=3`, growth `R(t)^2>=3*4^(t-1)`, polynomial `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6>0`, ratio inequality, degree-4/6 ratios `798.8413` / `1.22913e6` | PASS |
| V04 | Infinite seam-link flattening rank: triangular minor zeros/diagonal, even parity, `rank M_6=6`, `det M_6=prod 2^(2r)/(2r+1)` | PASS |
| V05 | Seam tensor equality on all 256 tuples, pairing-basis rank 4, negative mass `1/3`, `6j=-1/3`, twice-spin scan `363/180`, TL `q=2` weight `-2` | PASS |
| V06 | 78-cube graph (78 vertices, 1062 edges, degree histogram), 12 link cliques, 356 maximal cliques, exact `P_78`, 8 simple roots, `r_min` bracket, `w_cube(2.2)`, five threshold weights below `w_cube(2.2)` | PASS |
| V07 | Threshold beta brackets below `2.2`: KP, Shearer, local-zero, regular-tree | PASS |
| V08 | `F=18` `caps18` arithmetic (`11491264/27`, 4,056 caps, 31,632 `k0`-sum), 24 anomalous caps same profile, `F=16/F=18` sector JSON aggregates | PASS |
| V09 | Consumer corrected pre-`R_n11` witness arithmetic (`0.014991710658`, margin `8.289342e-6`), legacy row, `T_0=11608`, gap bound | PASS |
| V10 | Historical printed row `total=0.014998990690`, margin `1.00931e-6` | FAIL - omitted `R_caps16+R_caps18=1.5514e-9`; exact full row with `R_n11` is `0.014998992241`, margin `1.007759e-6`; superseded |
| V11 | Historical two-doubled-only margin `~1.00928e-6` | FAIL - also omitted `R_caps16^(2)=9.813575e-11` and triple terms `3.0385e-12`; superseded |
| V12 | Full re-decision with all known shells | PASS - `total<=0.014998992371723<0.015`, margin `>=1.007628277e-6` |
| V13 | `R_caps18^two` Bessel bound at `beta=0.556` | PASS - `<=3.055953e-11` at `F_s=2/125` (`<=3.0560e-11`); `<=2.916580e-11` at the `F_s=3/200` witness |
| V14 | Current corrected certificate and boundary spot checks | PASS - independent match on total, margin, new terms, `0.600203` flip, tuning boundary, threshold gap |
| V15 | Finite-cutoff rank theorem and finite-order bounds | PASS - exact ranks `0,2..16`; odd bidiagonal minor; **R(t)^2 fractions match** |
| V16 | Local certificate overlap with computation lane | PASS - independent graph/Sturm/ladder/brackets; `beta=0.5568` witness point infeasible (`total=0.015341>0.015`) |

## 2. Independent certificate replication

Using outward rational Bessel series with a geometric tail bound (`M=24`), the witness components at `beta_W=0.55615` are:

| Component | Independent upper bound |
|---|---:|
| `S_emb` | `0.000521527713` |
| `R_base` | `3.079087e-7` |
| `R_caps12` | `8.980140e-8` |
| `R_caps16` | `1.352416e-9` |
| `R_caps18` | `1.989798e-10` |
| `R_n11` | `7.281583584e-6` |
| `R_tail` | `0.014469783683` |
| `R_caps16^(2)` | `<=9.813575e-11` |
| `R_caps18^(2a)` | `<=2.678852e-11` |
| `R_caps18^(2b)` | `<=2.377276e-12` |
| `R_caps18^(3a)` | `<=1.100113e-12` |
| `R_caps18^(3b)` | `<=1.938394e-12` |
| **Total** | **`<=0.014998992371723`** |
| **Margin `F_s-total`** | **`>=1.007628277e-6`** |

The legacy `0.014991719078` row, the consumer corrected `0.014991710658` row, the `R_n11`-only `0.014998992241383` row, and the current all-shell `0.014998992371723` row are reproduced from raw Bessel enclosures without using a sibling engine. `T_0=11608` holds and fails at `11607`; the gap bound evaluates to `5.835620465126e-5`. At `beta=0.556` with `F_s=2/125`, the two-doubled bound evaluates to `3.055953e-11`, matching the quoted `<=3.0560e-11`.

## 3. Errata and adjudication

1. **Historical shell-omission erratum (confirmed, resolved in the current certificate).** The source-level row `0.014998990690 / 1.00931e-6` omitted `R_caps16+R_caps18=1.551396e-9` already present in the consumer corrected row; that is why `0.014991710658 + R_n11` does not equal `0.014998990690`. The current all-shell correction `0.014998992371723 / 1.007628277e-6 > 0` supersedes it. No qualitative claim fails.
2. **Intermediate two-doubled-only erratum (confirmed, resolved).** Updating only `R_caps18^two` from the printed row omitted `R_caps16^(2) ~9.81e-11` and the triple terms `~3.04e-12`; including all four gives the full margin `1.007628277e-6`.
3. **Qualification on unnormalized degree-2 rank.** The unnormalized degree-2 kernel is already diagonal with infinite rank (rank `K` on `1..K`); the degree-3 triangular minor remains valid and adds the fixed-degree/parity-even and normalized-ratio obstructions. This is a qualification, not a failure of the degree-3 theorem.

## 4. Scope, limitations, and sibling snapshot

- **Scope wall upheld.** None of the replicated statements is an actual 4D SU(2) Wilson theorem. The fixed-coupling witness is conditional on inherited finite-shell completeness and the weighted all-order tail lemma; crossover `2.2`, actual-Wilson mass gap, continuum existence and Clay remain `OPEN`.
- **Limitations.** The referee did not re-enumerate the cap/support census or ray-evaluate all cap states from scratch; it verified the published `caps18`/sector JSON internal arithmetic, aggregates, anomaly profile labels, and independently bounded every shell's Bessel contribution. The companion computation's full certificate corpus and optional new occupancy criteria were not fully re-simulated here; its core graph/Sturm/threshold arithmetic overlaps our independent checks. Companion reports from the representation, computation, profile and adversarial threads were referenced at snapshot; where a report was not yet present, the referee checked the underlying shared constants directly.
- **Sibling consistency observed:** the corrected certificate constant, low-shell values, finite-cutoff rank sequence, local ceiling, cap aggregates and scope statements of the landed companion reports agree with this independent replication.

## 5. Reproduction

```
python3 referee.py
```

Pure Python 3 standard library; exact `int`/`Fraction` arithmetic; writes `referee.log`. Expected summary: internal checks `87 PASS / 0 FAIL`; claim verdicts `13 PASS / 2 FAIL` (the two FAIL verdicts are the documented historical errata superseded by the current corrected certificate).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
