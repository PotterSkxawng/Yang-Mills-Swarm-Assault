# Independent replication and referee verdict on constructive-RG finite/model-class results

## Summary

We independently re-derive, from definitions with pure standard-library exact arithmetic, the load-bearing finite, finite-group, and one-site model-class results used by the constructive-RG campaign, and we adjudicate the cross-report conflict over the weighted `(CF)_SN` threshold.

1. **Clean-room replication passes.** A 69-check referee suite (spectral envelope/terminal landing; wrapping and `n_0^crit`; Q8/D4/S3/Z3/Z4/Z2 character norms; certified rational `e`/`π`/`atanh` enclosures; SU(2) class-function `ℓ²` criterion; Bessel/coarse-action series and 2D torus series) passes 69/69. An 8-check replay of the area-18 orbit tables and an independent 19-check cross-check of the strongest newer claims pass 8/8 and 19/19. Read-only reruns of 11 prior check suites and 8 current sibling suites are byte-identical to their checked-in logs with zero failures.

2. **Activity versus log-density reading for `(CF)_SN`.** The shared specification defines `(CF)_SN` on connected polymer activities `w` of `e^{-W}=Σ_Γ ∏ w^c(P)`; on one site `w=f/g−1`. Under this official **activity reading** the sharp same-budget criterion is `C_G(w)≤1` (no `Ω`), so the published threshold `c*=1/C_unw` is correct and sharp, normalized uniform weights are safe for all six table groups (Z2 reaches the boundary `C=1` safely), and the normalized canonical SU(2) class profile `w_d∝1/d` is safe at `C≤1`. The alternative **log-density reading**, which bounds `W=−log(f/g)=−log(1+w)`, has the sharp criterion `Ω C_G(w)≤1` with `Ω=atanh(1/(4e))/(1/(4e))=1.002833881…` and thresholds `c*_RT=1/(Ω C_unw)`. The earlier claim that the published `c*` table is not a same-budget threshold, and that normalized Z2 fails, is valid only for the log-density norm and is not an official activity-`(CF)_SN` correction. The adapted Q8 witness `w_±=±(919/10000)h*` at `c*=4/7` satisfies the activity bound (`e·eta=0.249810<1/4`) and violates only the log-density bound (`e·atanh(eta)≥0.250513>1/4`).

3. **Scope of newer boundary claims.** The `Z_19` Legendre boundary (`Φ_norm=6√10/19<1` but `Ω Φ_norm>1`) and the Q8 full Peter-Weyl counterexample `C_PW(Q8,1/2)=7/8+√2/4=1.228553…>1` are correct for the log-density criterion; under the official activity criterion the `Z_19` lower bound does not establish failure (its exact class norm exceeds the bound only if actually `>√18`, not certified), while the Q8 full-basis amplification `C_full(Q8,1)=9/4>7/4` is an exact finite-basis fact. The full-basis `w_d∝d^{-2}` profile already has `Q=1` and `C_full≤1` in the activity reading; the `1/Ω` scaling is needed only for the log-density variant.

4. **Errata and finite sign checks.** Confirmed errata: Q8 class-function Plancherel value for `φ=(−1,1,−1,0,1)` is `6/8=3/4`, not `4/8=1/2`; a claim-card line writing `e^a‖W_+−W_-‖=2atanh(η)` is missing a factor `e` (the proof uses the unscaled norm correctly); the old `β^10+` one-step marginal coefficients are superseded by the connected-universe values (`β^10: 509/1105920 → 1153/2211840`, ..., sign flip at `β^16`), while the `β^8` mismatch `19/884736` is untouched; the earlier `Z_3` check-repair flag was stale (`PASS=107/0`, exact `max=16/9`); and a Q8 cumulant/activity crossing that includes the trivial character coefficient disappears when the connected (nontrivial) coefficient norm is used (`e(3/2)atanh(61/1000)≤0.249032<1/4`). The area-18 boundary-`B0` Möbius negatives (`-2^-18`, 4 orbits × 32 = 128 supports, `V=22,E=40,F=18,χ=0`, 8 boundary links, degree profile `{1:8,2:32}`) are independently re-verified, and the area-24 closed cubical RP² `S24` (`F=24,E=48,V=25,χ=1`, all links degree 2, 25 vertex cycles, pairing graph with 25 cycles: 9 negative and 16 positive traces, product sign negative) has exact amplitude `-2^-23`. Closed-support positivity is therefore false in the finite lattice-support class; global minimality and all actual four-dimensional Wilson statements remain open.

All results audited here are finite, finite-group, positive-transfer, or one-site model-class results. No actual four-dimensional `SU(2)` Wilson `(CF)_SN`, `(UCA*)`, `A_K`, terminal landing `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, or Clay statement is proved; those remain open.

## 1. Independent referee suite (69 checks)

The clean-room suite is pure Python standard library, reads no files, imports no sibling module, and uses exact `Fraction` interval arithmetic for `e`, `π`, `log`, and `atanh` together with 90-digit `Decimal` sanity checks.

- **Spectral envelope / terminal landing.** Exact rational certificate `2x − x²/(1−x/2)² − 1/4097 = 201277441/4504149265747968 > 0` at `x=1/8192`; direct rank-2 witness `ψ=g(1/8192)=2.4412572201979826e−4 > 1/4097`; unique root `x_*=1.2204796621382701e−4` of `g(x)=1/4097`; `m_*(1/8192)=0.2500915549<1`; `m_*(x_*)=1`; `g(1/8194)<1/4097`; sample spectra obey `g(X)≤ψ≤h_m(X)` with equal weights attaining `h_m`.
- **Wrapping and uniform-step control.** Sharp factor `16(1+u)`, `18>17` at `u=1/8`, `17` iff `u≤1/16`, `32` as non-attained supremum; all eight `n_0^crit` table rows (exact/17-route/32-route: `(1,1,1) → 19/19/20`, `(1,1,1/4) → 102/103/106`, `(1,1,1/5) → 133/134/137`, `(10^-4,1,1) → 1/3/5`, etc.) reproduced with exact rational exponential intervals; both scalar cumulant/activity counterexamples (`K=1/11`, `w=−1/11`); exact per-step tolerances `1/233529`, `1/3322667`, `1/233472`, `1/3321856`; product-class `λ=1/20000` with `1.66655e−5<|c|<1.66656e−5` and `14|c|<1/4097<15|c|`.
- **Finite groups.** Q8 multiplication and character orthogonality; `φ` coefficients `(0,−1/2,0,1/2,−1/2)`, `ℓ¹=3/2`, Plancherel `3/4`; dual norms `C_Q8(1)=7/4`, `C_D4=7/4`, `C_S3=4/3`, `C_Z3=4/3`, `C_Z4=3/2`, `C_Z2=1`; Q8 symmetric-weight formula `max(3α/2,5α/4+β/2)` over a 7×7 rational grid; `c*=4/7`, `C_Q8(1/2)=7/8`; independent 32 class-vertex max `7/4`; mean-zero polytope 18 vertices, max `3/2`; adapted references for all six groups; `Ω` inside `[1.002833881185,1.002833887595]`; `c*_RT` brackets; `e·eta<1/4` and `2atanh(eta)>1/(2e)` at `eta=919/10000`; exact `Z_3` max `16/9`.
- **SU(2) class functions.** `φ=sign(cos θ)` coefficient formula, divisibility bound `|a_2k|≥(2/π)/k`, first-2 and first-7 mode contradiction certificates (`R_7=268192/45045`), `Σ_{d≥2}1/d²=π²/6−1≈0.644934` vs odd-only `π²/8−1≈0.233701`, `Ω²(π²/6−1)<0.649<1`, one-weight `w_2=1` gives `C=8/(3π)=0.848826…` with `Ω C<0.851232<1` despite `‖w‖_2=1`, finite Khintchine sample, `I_d=4d²/(4d²−1)∈(1,4/3]`.
- **Series.** `r_1=I_2/I_1=β/4−β³/96+β⁵/1536−β⁷/23040`, `r_2=β²/24+…`; `2r_1^4+32r_1^8` coefficients through `β^10`; `e_1` old truncated series; `a_2=3r_2^4=β^8/110592`; Newton `β_eff=β^4/64−β^6/384+β^8/768`; Wilson `3r_2(β_eff)=β^8/32768`, mismatch `19/884736`, ratio `8/27`; bent residual `3β^10/524288`; 2D torus `Z_1=1+β/4+β²/6+5β³/192+β⁴/120+11β⁵/11520=(e^β−I_0)/β`.

## 2. Independent area-18 and area-24 support audit

Reading only the raw area-18 orbit tables and the six-cube `S24` JSON:

- The area≤18 table has 2197 rows and exactly 4 negative rows, all area 18, orbit size 32, amplitude `−1/262144`, totaling 128 supports.
- Decoding the four representative plaquette lists independently gives four connected nonorientable edge-manifold Möbius bands with `V=22,E=40,F=18,χ=0`, 8 boundary links equal to `B0`, degree profile `{1:8,2:32}`; the formula `−2^{V−E}=−2^-18` matches.
- Capping each with the flat coarse disk gives 18-face closed supports with `V−E=16` and amplitude `+1/65536`. All six pairwise XORs are closed connected orientable positive; five follow `+2^{V−E}` and the pair `(1766,2102)` is vertex-pinched with a factor 2 (`+2·2^{V−E}=2^-22=1/4194304`), consistent with the vertex-pinched caveat.
- The area-24 `S24` faces give `F=24,E=48,V=25,χ=1`, closed, all 48 links degree 2, nonorientable (8 conflicting undirected links, 16 directed conflicts), vertex-manifold with `c_v=1` at all 25 vertices and `C=25`. Building the 96-node 2-regular corner-pairing graph from the quaternion moment pairings yields exactly 25 cycles with traces `+2` (16 cycles) and `−2` (9 cycles); the sign/magnitude law gives `Amp=2^{-E}∏ tr = −2^{-23}=−1/8388608`.
- Exact Borel/count identities: area-18 `Q_0=−23662656`, negative-support lowering `4608`, totals `Q_0=−32035216`, `Q_1=−1531579704`, `Q_2=−17612915901`; descendant fractions `πC_log=−32035216/923339`, `πE_u=1170433177464/7821604669`.

## 3. Cross-report adjudications and errata

1. **Threshold reading split (confirmed).** Official activity reading: `C_G(w)≤1`, `c*=1/C_unw`, normalized uniform safe for Q8/D4/S3/Z3/Z4/Z2 (Z2 boundary safe). Log-density reading: `Ω C_G(w)≤1`, `c*_RT=1/(Ω C_unw)`, normalized Z2 fails. The adapted Q8 witness passes activity and fails log-density. Claims stated without the reading qualifier should be corrected.
2. **Q8 Plancherel erratum (confirmed).** The prior Q8 prose `mean(φ²)=4/8=1/2` is false; exact is `6/8=3/4=Σ|a_ρ|²`; `ℓ¹=3/2` and the counterexample are unaffected.
3. **Claim-card notation slip (confirmed).** A line writing `e^a‖W_+−W_-‖=2atanh(η)` should be `‖W_+−W_-‖=2atanh(η)`; the proof uses the correct unscaled inequality.
4. **Stale Z3 repair flag (confirmed).** The earlier suite reruns `PASS=107 FAIL=0` with empty stderr and byte-identical log; exact Z3 max is `16/9`, not `8/9`; report contains `PASS=107`, not `PASS=__`.
5. **Superseded `β^10+` marginal coefficients (confirmed).** Old coefficients `509/1105920, −165277/849346560, 1515833/11890851840` are replaced by `1153/2211840, −185797/849346560, 1692667/11890851840` and a `β^16` sign flip when the nine even-spin monomials are included; the `β^8` mismatch `19/884736` is unchanged.
6. **Full Peter-Weyl profile scaling.** The `w_d∝d^{-2}` profile with `Q=Σ d²w_d²=1` already satisfies `C_full≤1` under the activity reading; the `1/Ω` rescaling is required only for the log-density criterion.
7. **Q8 cumulant/activity crossing.** The quoted closed form including the trivial character gives `e‖K‖_1≈0.252832>1/4`; excluding the trivial/vacuum coefficient as in the connected `(CF)_SN` norm gives `e(3/2)atanh(61/1000)≤0.249032<1/4`, so no crossing is realized at that parameter. Scalar `K=1/11`, `w=−1/11` witnesses and the transfer-matrix/uniform-step results are unaffected.

## 4. Reproducibility and files

Commands from the repository root:

```
python3 referee.py          # 69 PASS / 0 FAIL
python3 table_audit.py      # 8 PASS / 0 FAIL
python3 w51_crosscheck.py   # 19 PASS / 0 FAIL
```

Logs and read-only rerun comparisons are stored alongside the scripts. No audited source file was modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
