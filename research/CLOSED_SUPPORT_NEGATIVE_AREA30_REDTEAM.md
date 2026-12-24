# Adversarial red-team: a closed lattice-embeddable negative spin-network support at area 30, with Q8/weighted-norm and recoupling audits

## Integrator card

- **Exact claims and labels.**
  1. **`COUNTEREXAMPLE` (closed-support positivity refuted).** There exist closed, connected, edge-manifold (every link has face-degree exactly 2), lattice-embeddable all-fundamental spin-network supports in `Z^4` with negative exact amplitude at **area 30** (30 distinct unit plaquettes). Four explicit supports are constructed as an area-18 nonorientable Möbius band with boundary `B0` (the four negative orbits of the prior area-18 enumeration) glued face-disjointly along `B0` to a 12-face “bumped” disk bounding `B0` that lies in the `x_2 in [-1,0]` slab:
     `V = 31, E = 60, F = 30, chi = 1`, connected, nonorientable (`RP^2`), exact all-fundamental amplitude
     `Amp = -1/536870912 = -2^{-29} = -2^{V-E}`,
     verified by two independent exact evaluators. The all-fundamental term is the leading small-`beta` term with negative coefficient, so the fixed-support activity is negative for all sufficiently small `beta > 0`. This supersedes the seed status “closed lattice-embeddable negativity remains `OPEN`”.
  2. **`PROVED` finite exact (seed survival).** Independent replay of the prior area-18 claims: all four negative Möbius orbits have `V=22, E=40, F=18, chi=0`, boundary `B0`, link profile `{1:8, 2:32}`, nonorientable, `Amp=-1/262144`; their flat-disk caps have `Amp=+1/65536` (two caps contain one degree-4 pinch link and are not edge-manifold; two are edge-manifold spheres); all six orbit-representative pair XORs are closed and positive (`1/262144, 1/4194304, 1/65536, 1/16777216, 1/16777216, 1/1024`); and the area `<=18` edge-manifold audit reproduces exactly: 2,197 orbit rows, 576 edge-manifold, 572 orientable/positive, 4 nonorientable/negative, 0 sign mismatches, 3 orientable vertex-pinched exceptions of amplitude `2*2^{V-E}=1/131072`.
  3. **`PROVED` finite exact / `COUNTEREXAMPLE` / errata (weighted-norm and recoupling target).** The Q8 single-site counterexample `(UCA*) =/=> unweighted character-basis (CF)_SN` survives exact replication (`l^1` norm of `phi` is `3/2`, exact rational feasibility and contradiction bounds). Three corrections: (i) the prior Q8 report's Plancherel line printed `mean(phi^2)=4/8=1/2`; the exact value is `6/8=3/4 = sum |a_rho|^2` (its executable check already used the correct identity); (ii) “exact contraction constant 1” for normalized weights `w_rho=(m-1)^{-1/2}` is a valid upper bound but not sharp: the exact Q8 constant is `C(Q8,w)=7/8` (attained by a class sign function; `phi` attains only `3/4`); (iii) “any weights with `sum w_rho^2 <= 1` give `(UCA*) =>` weighted `(CF)_SN` at the same KP budget” is false at the boundary: the exact Q8 one-hot example `w_chi=1`, `eta=919/10000`, `a=1`, `theta*=1/4` satisfies `(UCA*)` (`e*eta<1/4`) but forces `2 atanh(eta) <= 1/(2e)`, contradicted by the rational certificate `4*(27182/10000)*(919/10000+(919/10000)^3/3) > 1`. The Q8 normalized-weight `phi` example itself fits the same budget with slack (`e^a ||W_+||_{CF,w} <= 0.4639 < 5/8 = theta*`).
  4. **`PROVED` finite exact (recoupling signs).** Independent exact Racah evaluation gives `{1/2 1/2 1; 1 1 1/2} = {1/2 1/2 1; 1/2 3/2 1} = -1/3`, `{1/2 1/2 0; 1/2 1/2 0} = -1/2`, positive control `{1/2 1/2 1; 1/2 1/2 1} = +1/6`, and `180/363` negative among nonzero twice-spin `1..4` 6j symbols. Local coefficient positivity in a standard recoupling basis is false; operator positivity of the link tensor is unaffected.
  5. **`OPEN`.** Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, and mass gap remain `OPEN`. Closed-support positivity is now `COUNTEREXAMPLE` (not `OPEN`) as a lattice spin-network sign statement; it does not by itself change any actual-Wilson estimate.
- **Scope.** Exact finite 4D lattice spin-network supports in `Z^4`; finite-group `Q8` single-site model class (0-dimensional terminal-density model); exact finite recoupling. No finite-model or lattice-support result is presented as an actual 4D SU(2) Wilson theorem.
- **Constants.** Area-30 counterexample: `F=30, V=31, E=60, chi=1, Amp=-1/536870912=-2^{-29}`; disk: `F=12, V=17, E=28, chi=1`, boundary amplitude `+1/2048`; band: `F=18, V=22, E=40, chi=0, Amp=-1/262144`; flat cap `+1/65536`; Q8 `l^1(phi)=3/2`, coefficients `(0,-1/2,0,1/2,-1/2)`, Plancherel `3/4`, sharp normalized `C=7/8`, `phi` value `3/4`, `eta=919/10000`, `4*(27182/10000)*(eta+eta^3/3)>1`, `L=log(21/19)>1/10`; 6j values `-1/3,-1/3,-1/2,+1/6`, scan `180/363`.
- **Files.** `REPORT.md`; `CLAIM.md`; `redteam_checks.py` (primary pure-stdlib exact checker, 90 PASS / 0 FAIL); `rt_spin.py` (independent exact fundamental spin-network evaluator); `closed_negative_supports.json` (explicit 30-face certificates for all four supports); `logs/redteam_checks.log`.
- **One-line public summary.** A closed edge-manifold 30-face lattice spin-network support is shown to have exact negative amplitude `-2^{-29}`, refuting closed-support positivity, while the Q8/weighted-norm and recoupling claims are independently certified with three explicit errata.
- **Opening exploited.** Prior area-18 Möbius negative-amplitude supports (four size-32 negative orbits, boundary `B0`, `-1/262144`), their flat-disk caps and pairwise XORs, the unproved “closed lattice-embeddable negativity” frontier, the Q8 nonabelian `(UCA*) =/=> (CF)_SN` counterexample, the finite-group weighted character-norm contraction theorem, and the exact recoupling sign ledger.
- **Ledger item moved.** Spin-network sign/global positivity; Möbius negative amplitudes and closed-support positivity: moved from `OPEN` closed-support frontier to `COUNTEREXAMPLE` at area 30 edge-manifold. Weighted spin-network norms and recoupling positivity: Q8 counterexample and weighted-norm repairs audited; three errata recorded; exact negative 6j signs independently confirmed.

---

## 1. Closed lattice-embeddable negative support at area 30 (`COUNTEREXAMPLE`)

### 1.1 Construction

Work on `Z^4` with unit plaquettes `(x; (a,b))`, `x in Z^4`, `0 <= a < b <= 3`, and oriented boundary loop
`U_{x,a} U_{x+e_a,b} U_{x+e_b,a}^{-1} U_{x,b}^{-1}`. The all-fundamental spin-network amplitude of a finite face set `F` is
`Amp(F) = integral_{SU(2)^E} prod_{p in F} chi_{1/2}(U_p) dU`, computed with the `SU(2)` 2-point integrals
`int U_{ab} U_{cd} = (1/2) eps_{ac} eps_{bd}` and `int U_{ab} bar U_{cd} = (1/2) delta_{ac} delta_{bd}`.

Let `S` be any of the four area-18 negative Möbius-band supports (representatives `1766, 1853, 2102, 2103` of the prior area-18 enumeration; each has 18 faces, `V=22, E=40, F=18`, boundary equal to the straight `b=2` loop `B0` on `[0,2]x[0,2]` in the `(0,1)` plane at `x_2=x_3=0`, link profile `{1:8, 2:32}`, nonorientable, `Amp(S with boundary B0) = -1/262144`). All band faces have `x_2, x_3 in {0,1}`.

Define the 12-face disk `D` (the boundary minus the top face of the box `[0,2]x[0,2]x[-1,0]x{0}`):
```
bottom:  ((i,j,-1,0),(0,1))   for i,j in {0,1}
sides:   ((i,0,-1,0),(0,2)), ((i,2,-1,0),(0,2))  for i in {0,1}
         ((0,j,-1,0),(1,2)), ((2,j,-1,0),(1,2))  for j in {0,1}
```
`D` is a connected orientable disk (`V=17, E=28, F=12, chi=1`) whose mod-2 boundary is exactly `B0`; its faces are disjoint from all band faces, and its only edge intersection with `S` is the 8-edge boundary `B0` (all other `D` edges lie at `x_2 in [-1,0]`, while the band has `x_2 >= 0`). Hence `S union D` is a closed 2-chain with every link occurring exactly twice.

**Exemplar 30-face support (`S_1766 union D`), in the compact notation `x;pair`:**
```
(0,0,0,0);(0,1)   (0,1,0,0);(0,1)   (1,0,0,0);(0,3)   (1,0,0,0);(1,2)   (1,0,0,0);(2,3)
(1,0,0,1);(0,1)   (1,0,0,1);(1,2)   (1,0,1,0);(1,3)   (1,1,0,0);(0,2)   (1,1,0,0);(0,3)
(1,1,0,0);(1,3)   (1,1,0,1);(1,2)   (1,1,1,0);(0,1)   (1,1,1,0);(1,3)   (1,2,0,0);(0,2)
(1,2,0,0);(2,3)   (2,0,0,0);(1,3)   (2,1,0,0);(1,2)
(0,0,-1,0);(0,1)  (0,1,-1,0);(0,1)  (1,0,-1,0);(0,1)  (1,1,-1,0);(0,1)
(0,0,-1,0);(0,2)  (0,2,-1,0);(0,2)  (1,0,-1,0);(0,2)  (1,2,-1,0);(0,2)
(0,0,-1,0);(1,2)  (2,0,-1,0);(1,2)  (0,1,-1,0);(1,2)  (2,1,-1,0);(1,2)
```
(the first 18 faces are the band, the last 12 are `D`). The other three supports are the same `D` adjoined to representatives `1853, 2102, 2103`; all 30-face lists and integer encodings are in `closed_negative_supports.json`. Translating the whole support by `+1` in `x_2` gives an equivalent support with all coordinates nonnegative.

### 1.2 Exact certified result

For every one of the four supports `T = S union D`:

```
F = 30 (30 distinct plaquettes)
link degrees: 60 links, every link degree exactly 2 (edge-manifold, nonmanifold = false)
V = 31, E = 60, chi = V - E + F = 1
connected through shared links; orientation propagation inconsistent => nonorientable (RP^2)
Amp(T) = -1/536870912 = -2^{-29} = -2^{V-E}
```

`Amp(T)` is verified by (a) an independent pure-stdlib exact tensor-network evaluator (`rt_spin.py`: link 2-point rules above, 2-regular constraint graph of `delta`/`eps` matrices contracted by traces; self-tested on `int chi^2=1`, `int chi chi^{-1}=1`, cube `=1/16`, flat 4-disk `=1/8`), and (b) the seed orientation-aware epsilon evaluator (`exact_eval.fund_integral_dsu`), both returning `-1/536870912`. Consistency check: the band with `B0` has `-1/262144` and the disk with `B0` has `+1/2048`; gluing along the common boundary multiplies to `-1/262144 * 1/2048 = -1/536870912`. The flat coarse disk used in the seed report overlaps the band in 2 faces and produces an orientable sphere of amplitude `+1/65536`; choosing a bounding disk disjoint from the band interior (`D`) instead produces the nonorientable closed surface and the negative sign.

### 1.3 Consequence for the spin-network sign question

In the character expansion of a fixed-support weight, the all-fundamental assignment (spin `1/2` on each of the 30 faces) contributes
`Amp(T) * rho_{1/2}(beta)^{30} = -2^{-29} rho_{1/2}(beta)^{30} < 0` for every `beta > 0`, with `rho_{1/2}(beta) = 2 I_2(beta)/I_1(beta) > 0`. Every other spin assignment has total spin-index cost at least `31` (replacing one fundamental face by a spin-1 face raises the cost by 1), so the series in `beta` is analytic at `beta = 0` and has negative leading coefficient; hence the fixed-support activity is strictly negative for all sufficiently small `beta > 0`. This refutes the general statement that closed lattice-embeddable connected spin-network supports have nonnegative all-fundamental amplitude/small-`beta` activity. Because these supports have empty mod-2 boundary, they live in the closed/vacuum sector and are not terms of a fixed-boundary-`B0` expansion such as the perturbative Wilson-loop defect; the seed report's “closed lattice-embeddable negativity remains `OPEN`” is corrected to `COUNTEREXAMPLE`, while actual 4D Wilson targets are unchanged. A parallel computation reported elsewhere in this wave also finds closed negative pair-XOR supports at area 32 carrying a degree-4 pinch link (`-2^{-31}`); the area-30 supports here are edge-manifold (no pinch links) and smaller.

---

## 2. Independent replay of the area-18 Möbius claims (`PROVED` finite exact)

All primary computations use `rt_spin.py` (no seed code) on the seed orbit table; the seed evaluator is used only as a secondary cross-check where a support has a degree-4 link.

1. **Four negative Möbius orbits.** For indices `1766, 1853, 2102, 2103`: 18 distinct faces; boundary has 8 edges equal to `B0`; link degree profile `{1:8, 2:32}`; `V=22, E=40, F=18, chi=0`; connected, nonorientable, nonmanifold=false; flat-disk face overlap = 2; exact amplitude with `B0` = `-1/262144`. All pass.
2. **Flat-disk caps.** `S XOR FLAT` has 18 faces, empty boundary, `chi=2`; amplitude `+1/65536` for all four. Two caps (orbits `1766, 1853`) contain one degree-4 link (`V=19, E=35, nonmanifold=true`) and are not edge-manifold; the other two are edge-manifold spheres (`V=20, E=36`). Their positivity and amplitude are confirmed (the 1766/1853 cap values by the seed evaluator; the other two independently).
3. **Representative pair XORs.** All six pairs of orbit representatives are closed and positive, with exact amplitudes `1/262144` (20 faces, `chi=2`), `1/4194304` (24 faces, `chi=1`, orientable vertex-pinched), `1/65536` (18 faces, `chi=2`), `1/16777216` (26 faces, `chi=2`), `1/16777216` (26 faces, `chi=2`), `1/1024` (12 faces, `chi=2`). All computed independently.
4. **Area `<=18` edge-manifold sign audit.** Recomputing orientability and formula `±2^{V-E}` from the 2,197-row area-18 orbit table: 576 edge-manifold rows; 572 orientable/positive, 4 nonorientable/negative; sign mismatches = 0; formula mismatches = 3 (the three orientable vertex-pinched rows with `V=22, E=40, Amp=1/131072=2*2^{V-E}`); all 4 negative rows are at area 18. Reproduced exactly.

No sign or topology claim in the seed area-18 ledger failed; the only correction is the closed-support status, settled by §1.

---

## 3. Q8 / weighted norm and recoupling audit

### 3.1 Q8 counterexample survives exact replication (`COUNTEREXAMPLE`, finite-group class)

With `Q8` class sizes `(1,1,2,2,2)`, four 1D characters `chi_{a,b}` and the 2D character `chi_2=(2,-2,0,0,0)`, all orthogonality/norm relations hold exactly. For `phi=(-1,1,-1,0,1)` on the classes `({1},{-1},{+-i},{+-j},{+-k})`:
- `sup|phi|=1`, `mean phi=0`;
- exact character coefficients: `a_{++}=0`, `a_{+-}=-1/2`, `a_{-+}=0`, `a_{--}=+1/2`, `a_2=-1/2`; unweighted `l^1(phi)=3/2`;
- `Plancherel: sum |a_rho|^2 = mean(phi^2) = 6/8 = 3/4`.

For `f_pm = 1 ± (1/20) phi`, `a=5/2`, `theta*=5/8=a/4`: `f_pm > 0`, normalized, `sup|w_pm|=1/20`, `e^{5/2}/20 <= 5/8` (certified by `e<2.72`, `(2.72)^5<625/4`). With `L=log(21/19)>1/10`, `W_+ - W_- = -L phi`, and any fixed reference cancels:
`3/20 < L*(3/2) <= e^{-a}(|W_+|_1+|W_-|_1) <= (a/2)e^{-a} = (5/4)e^{-5/2} < 3/20`
(certified by `e^{5/2}>25/3` via `(2.7)^5>625/9`). Contradiction. Verdict: survival confirmed in the finite-group single-site model class; no actual-Wilson claim.

### 3.2 Three explicit errata/repairs

1. **Plancherel misprint (prior Q8 report).** The prose printed `mean(phi^2)=4/8=1/2`; exact value is `6/8=3/4`. Its executable check compared the two exact sides and passes; only the printed fraction is wrong. The counterexample proof uses only `l^1(phi)=3/2` and is unaffected.
2. **“Exact contraction constant 1” is not sharp.** The weighted Cauchy-Schwarz inequality `sum w_rho |a_rho| <= (sum w_rho^2)^{1/2} ||f||_2 <= (sum w_rho^2)^{1/2} ||f||_inf` is valid. But for finite groups the sharp constant is the finite maximum over class sign vertices. For `Q8` normalized weights `w_rho=1/2` on the four nontrivial irreps, exact enumeration gives `C(Q8,w)=7/8`, not 1; `phi` attains only `3/4`. The constant 1 is valid as a bound but has `1/8` slack and is unattained.
3. **“Any `sum w_rho^2 <= 1` gives `(UCA*) =>` weighted `(CF)_SN` at the same KP budget” is false at the boundary.** Take `Q8`, weights `w_chi=1` on one nontrivial 1D character and 0 on the rest (`sum w^2=1`), `eta=919/10000`, `f_pm=1±eta*chi`, `a=1`, `theta*=1/4`. Then `(UCA*)` holds (`e*eta < 2.72*0.0919 = 0.249968 < 1/4`), but for every fixed reference `g` and admissible budget the weighted CF bound forces `2 atanh(eta) <= (a/2)e^{-a} <= 1/(2e)`, whereas `2 atanh(eta) > 2(eta+eta^3/3)` and the exact certificate `4*(27182/10000)*(eta+eta^3/3)>1` gives the contradiction. The repair is the log-factor threshold `Omega*C(G,w) <= 1` (`Omega = atanh(1/(4e))/(1/(4e)) ~ 1.00283388`), or `sum w_rho^2 <= 1/Omega^2 ~ 0.994356`. For `Q8` normalized weights and the `phi` example, the weighted norm fits the same budget: exact rational enclosures give `e^{5/2} ||W_+||_{CF,w} in [0.44871, 0.46390] < 5/8`.

### 3.3 Exact recoupling signs (`PROVED` finite exact)

Independent exact Racah evaluation (doubled-spin integer arithmetic, no seed code):

- `{1/2 1/2 1; 1 1 1/2} = {1/2 1/2 1; 1/2 3/2 1} = -1/3`;
- `{1/2 1/2 0; 1/2 1/2 0} = -1/2`;
- positive control `{1/2 1/2 1; 1/2 1/2 1} = +1/6`;
- scanning all `4^6` twice-spin tuples in `{1,2,3,4}^6`: `180/363` nonzero 6j symbols are negative.

Thus any “recoupling positivity” claim in a standard orthonormal recoupling basis is false already at the lowest spins; the local link tensor remains operator-positive (`P_0⊗P_0+(1/3)P_1⊗P_1 >= 0`) but not coefficient-positive in the pairing basis. The `SU(2)` one-site `phi=sign(cos theta)` coefficient formula `a_{2k}=(8/pi)(-1)^{k-1} k/(4k^2-1)` and its divergence `|a_{2k}| >= (2/pi)/k` were also re-derived analytically and agree; no error found.

---

## 4. Ledger status change and consumer consequences

- **Opening -> result -> ledger change.**
  - Opening: area-18 Möbius negative boundary-`B0` amplitudes (`-1/262144`), flat-disk caps (`+1/65536`), pair XORs, edge-manifold sign audit; status `OPEN` for closed lattice-embeddable negativity.
  - Result: explicit closed, connected, edge-manifold 30-face lattice support with exact amplitude `-2^{-29}`, plus independent certification of the area-18 and recoupling ledgers and exact Q8/weighted-norm errata.
  - Ledger change: **closed-support positivity: `OPEN` -> `COUNTEREXAMPLE`** (lattice spin-network sign class, not actual-Wilson); area-18 boundary-`B0` negativity and edge-manifold sign audit `PROVED` finite exact; weighted-norm claim survives with `C(Q8,w)=7/8` and `Omega*C<=1` threshold; three errata recorded; recoupling positivity refuted by exact negative 6j.
- **Consumers.** Any consumer using “closed-support positivity” as a hypothesis must drop it: positive connected-support gas / coefficient-positivity arguments fail on `Z^4` closed supports. The fixed-boundary-`B0` `E_{c1}` expansion is not directly altered (the counterexample has empty boundary), but it shows that sign positivity of closed spin-network weights is false and that absolute values/signed recoupling amplitudes are unavoidable in `(CF)_SN`. For actual Wilson, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, and mass gap remain `OPEN`; no actual-Wilson threshold moves.
- **Next decisive tests.** Find the minimal-area closed negative support (area 30 here; pinched area 32 elsewhere); classify all-area edge-manifold signs; decide whether fixed-boundary-`B0` connected supports can be negative beyond the known boundary-band class; prove a uniform weighted (`l^2`/Hilbert-Schmidt) `(CF)_SN` bound for the actual RG-evolved Wilson terminal density with the `Omega`-corrected budget.

---

## 5. Reproduction and files

Pure Python 3 standard library, deterministic, exact `Fraction` arithmetic (floating point used only in printed diagnostics). From the package root:
```
python3 -B redteam_checks.py > logs/redteam_checks.log
```
(script resolves its two read-only seed tables relative to the working package; all primary checks use `rt_spin.py` only). Last run: `SUMMARY: PASS=90 FAIL=0`.

- `redteam_checks.py` - Sections A (spin-network sign / closed-support target: area-18 replay, caps, pair XORs, 2,197-row edge-manifold audit, area-30 closed negative supports, coordinate-shift check) and B (weighted-norm / recoupling target: Q8 replication, sharp weighted constant `7/8`, same-budget enclosures, exact boundary counterexample, exact 6j values and 180/363 scan).
- `rt_spin.py` - independent exact `SU(2)` fundamental spin-network evaluator (2-point Haar integrals, `delta`/`eps` constraint cycles).
- `closed_negative_supports.json` - explicit face lists and integer encodings for all four area-30 supports, the 12-face disk, structure data and amplitudes.
- `logs/redteam_checks.log` - full deterministic PASS/FAIL log (90 PASS / 0 FAIL).

**Final labels.** Closed area-30 edge-manifold negative support `-2^{-29}`: `COUNTEREXAMPLE` (lattice spin-network class). Area-18 Möbius amplitudes, caps, pair XORs, edge-manifold sign audit, Q8 `l^1=3/2` counterexample, sharp `C(Q8,w)=7/8`, `Omega` boundary counterexample, exact 6j signs, Plancherel `3/4`: `PROVED` finite/exact. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
