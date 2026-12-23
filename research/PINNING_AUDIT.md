# Hidden-holonomy pinning red-team: two-wall sector errata, rate repair, and Dobrushin audit

**Slot:** report (Opening 17, R1 Red-Team) · **Date:** 2026-12-23
**Work directory:** `[redacted]/yang-mills/[internal archive]`
**Audit targets:** report / public `research/PINNING_CONDITIONAL_INDEPENDENCE.md`; report (rare two-wall sector, path-coupled cyclic-Ising ladder); report/107/108 (exact row constants, errata); rStation #10 (unrefereed AI preprint, cite only) and Cohen TV Dobrushin (CC-BY-4.0, cite only via report snapshot).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No counterexample found to the conditional-independence pinning theorem (report Theorem 1 / report Prop. 1).** `PROVED` (re-audited): for hidden coordinates conditionally independent given the visible field, the ANOVA proof gives `C_A^min <= n'/M` (`R <= 1`) uniformly in all visible/visible-hidden couplings, with no ferromagnetic sign restriction. Corollary 2 is correct provided there is **no hidden-hidden coupling** (`J_h = 0`); hidden rows are conditionally independent only then. Our independent exact table checks `R=0.855, 0.750, 0.852 <= 1` (`redteam_checks.log` A).
2. **Exact hidden-only `n'=2` formula `C_A=(e^{4J_h}+1)/M` re-verified** (`redteam_checks.log` B; matches to `<2e-5`; exact formula in report). The public report's "general `n'` leading `R~e^{4J_h}/n'`" is exact for `n'=2,4` from report's certified cases, but for general `n'` it is `NUMERICAL`/`PROOF SKETCH WITH GAPS`, not a proved all-`n'` theorem.
3. **Rare two-wall sector: core mechanism survives, with two repairs.**
   - **ERRATUM (PROVED):** report eq. (4.1) has the wrong sector partition sum. Since `sum_k h_k(e_k+e_{k+1}) = sum_k (h_{k-1}+h_k)e_k`, summing `e` gives `Z_h = 4 (2 cosh 2J_c)^{m-2}`, **not** `2^{m-2}(2 cosh 2J_c)^{m-2}`. The old expression differs by `2^{m-4}` (`m=4` coincides only accidentally; verified for `m=4,5,6`, `J_c=0.3,1,2`). The `h`-marginal on `S_2` remains uniform and independent of `J_c`, so the qualitative `J_c`-uniformity conclusion is unchanged.
   - **RATE REPAIR (PROOF SKETCH + NUMERICAL):** The explicit claim that `M^2 e^{-4J_h} -> 0` suffices for the Fourier test function to embed with `C_A^min >= (1-o(1))M/(16 pi^2)` is not justified by the stated `P_V` projection estimate. Exact full-ladder diagnostics show the projected quotient deficit stays non-negligible/grows along `r=e^{-4J_h}=M^{-3}` even though `M^2 r = 1/M -> 0`: relative deficit `0.0044 (M=10), 0.0209 (M=12), 0.0504 (M=14), 0.12 (M=16)`. A conservative sufficient condition from the crude projection-norm bound is `r M^5 -> 0` (e.g. `r=M^{-5}` gives deficit `1.6e-4` at `M=12`, `<1e-3` at `M=10,12`), or simply choose `J_h(M)` larger. The **existential** scale-uniform coupling failure ("for every fixed `J_c>0` choose `J_h=J_h(M)` large enough") survives; the advertised explicit rate does not.
4. **Sector-limit linear bound is rigorous and `J_c`-uniform:** in the `J_h->infty` two-wall sector `H_2=(M/n'^2) sum_x (I-P_x^active)`, the Fourier function `f(h)=Re sum_j h_j e^{2pi i j/m}` has exact variance `m/((m-1) sin^2(pi/m))` and `E' <= 3M+O(1)` (`k=2,n'=4`), so `C_A^{(2)} >= M/(16 pi^2)` for large `M` uniformly in `J_c>=0`. The sector bound uses only the uniform `h`-marginal and the range bound, both independent of `J_c`; verified numerically for `M=8..14`, `J_c=0.5` (`redteam_checks.log` D) and matched by report's `sector2.log`. The finite-`J_h` threshold **uniform in `J_c>=0`** is `OPEN` (projection control may degrade with large `J_c`; not established here).
5. **Dobrushin / external comparison: rStation #10 arithmetic verified (`PROVED` conditional on its unrefereed Lemma 5.1), but it is not a pinning criterion for `C_A^min`.** For pure SU(2) Wilson in `d=4`, each link has `6(d-1)=18` plaquette-neighbours, `C_{ll'}<=beta/2`, hence `alpha_0<=9 beta` and uniqueness/rate for `beta<1/9` with `m<ln(1/(9 beta))`; the `vMF` covariance bound `<=1/4` on `S^3` is confirmed by quadrature (`redteam_checks.log` G). rStation #10 is fixed-spacing, small-`beta` Dobrushin uniqueness; it does not control `C_A^min`, rare sectors, or a tower across the crossover, and its own text notes free-boundary/torus control requires interaction-wise majorants (the infinite-volume Dobrushin matrix is insufficient). Cohen's exact TV-Dobrushin threshold `beta_0 approx 0.13103` in 4D (CC-BY-4.0, via report handoff/OtherMindset snapshot) sits above rStation #10's `1/9 approx 0.1111` and rStation #2's `1/8=0.125`; different criteria, all small-`beta` uniqueness only, none implies pinning.
6. **Pinned bipartite toy: exact TV Dobrushin constant `delta_max = m/2 + m^2/4 <= 3/4`, `m=tanh 2J`, verified exactly at `t=tanh J=1/3` (`39/100`; `3/10` for the mixed case).** This refines the public report's wording "ordinary Dobrushin contraction is the wrong metric": discrete-flip TV Dobrushin contraction **does** hold uniformly in `J` for the pinned toy (`J_h=0`); what fails is continuous field-Lipschitz contraction and extension to `J_h>0`, where hidden chains have zero-field stretches and rare sectors dominate. `J_c>0` finite-volume saturation and "`J_v gtrsim J_h` pins even arbitrarily large `J_p`" remain `NUMERICAL`/`OPEN` as global assertions; our extra `M=10,n'=2,J_h=4,J_p<=32` scan supports the tested range (`R=1` for `J_v>=3.8`, `R=16.7` at `J_v=3.0,J_p=16,32`).
7. **Actual 4D SU(2) Wilson: `OPEN`.** No actual-Wilson pinning bound or counterexample is proved or refuted here. The two walls and mass gap are unchanged.

---

## 1. Conditional-independence pinning - audit (`PROVED`)

**Theorem 1 (report).** If `H_1,...,H_m` are conditionally independent given `V`, then for every `f` with `E[f|V]=0`,
`sum_x E Var(f | sigma(V, H_{I_x^c})) >= N_min ||f||^2`, `N_min = min_{nonempty A subset H} #{x: I_x cap A != empty}`.
In the row toy `E'=(M/n'^2) sum_x E Var(...)`, each hidden row lies in `n'` intervals, so `N_min >= n'` and `C_A^min <= n'/M`, `R=(M/n') C_A^min <= 1`.

Audit points:
- Proof is a valid finite-dimensional ANOVA decomposition; conditional marginal laws and visible couplings arbitrary. Empty component vanishes because `E[f|V]=0`.
- Equality at `J=0` (single centred hidden row) and at `n'=M` (trivial endpoint) is exact; equality at `n'=1` is numerically observed, not a claimed theorem.
- Corollary 2 wording: with alternating visible/hidden rows, conditional independence requires **no hidden-hidden coupling**. report's two-coupling family has hidden coupling `sigma_j sigma_{j+1}` (`J_h`), so for `J_h>0` the hidden rows are *not* conditionally independent; the report correctly restricts Corollary 2/the theorem to `J_h=0`.
- Independent exact check `redteam_checks.log` A: `(M,n',J_c)=(8,2,0.5): R=0.854994`, `(8,2,2.0): 0.750335`, `(8,4,1.0): 0.851635`, all `<=1`.

**Hidden-only ladder.** `J_v=J_p=0`, `J_h` arbitrary: `n'=2` exact `C_A=(e^{4J_h}+1)/M` (report proof-sketch via heat-bath spectral gap; rank-one exact); independently reproduced (`M=8: 1.048632, 6.949769`; `M=10: 0.838906, 5.559800`; formula matches `<2e-5`). report's `n'=4` formula `(q^2+3)/(2L)` is certified at finite parameters and numerical beyond; the public report's "for general `n'` leading `R~e^{4J_h}/n'`" should be labelled `NUMERICAL`/`PROOF SKETCH WITH GAPS` outside `n'=2,4`.

**Pinned/two-coupling toy.** report's finite-volume `R<=1` and exact minimizer at `M=12,n'=4,J=3` are reproducible (report `verify.log`). Its empirical claim "`J_v gtrsim J_h` keeps `R=O(1)` for arbitrarily strong visible coherence `J_p`" is only scanned to `J_p=8` there; our extra `M=10,n'=2,J_h=4` scan to `J_p=32` (`audit_jp_extrap.py`, table below) finds saturation at `J_p=8` (`J_v=3.0: R=16.69; 3.5: 2.524; 3.8,4.0,4.5,6.0: R=1.000`) and supports, but does not prove, the extrapolation. Label `NUMERICAL`/`OPEN`.

| `M=10,n'=2,J_h=4` | `J_p=4` | `J_p=8` | `J_p=16` | `J_p=32` |
|---|---:|---:|---:|---:|
| `J_v=3.0` `R` | 8.492 | 16.686 | 16.686 | 16.686 |
| `J_v=3.5` `R` | 1.409 | 2.524 | 2.524 | 2.524 |
| `J_v=3.8` `R` | 1.000 | 1.000 | 1.000 | 1.000 |
| `J_v=4.0` `R` | 1.000 | 1.000 | 1.000 | 1.000 |

---

## 2. Rare two-wall sector - errata, exact checks, and status

### 2.1 Model and exact sector sum (`PROVED` erratum)

report ladder: `M=2m`, visible `e_k` (even rows), hidden `h_k` (odd rows),
`w(e,h) ∝ exp(J_h sum_k h_k h_{k+1} + J_c sum_k h_k(e_k+e_{k+1}))`.
Two-wall hidden sector `S_2 = {h: exactly two domain walls}`. Rewriting the visible sum:
`sum_k h_k(e_k+e_{k+1}) = sum_k (h_{k-1}+h_k) e_k`, so each `e_k` sums to `2 cosh(J_c(h_{k-1}+h_k))`, equal to `2 cosh(2J_c)` on the `m-2` non-wall bonds and `2` on the two wall bonds. Therefore
\[
Z_h \;=\; 2^2\,[2\cosh(2J_c)]^{m-2} \;=\; 4(2\cosh 2J_c)^{m-2},
\]
independent of the positions of the two walls, hence uniform `h`-marginal on `S_2` for all `J_c`. report eq. (4.1) prints `2^{m-2}(2cosh 2J_c)^{m-2}`; ratio is `2^{m-4}` (`1` at `m=4`, `1/2` at `m=5`, `1/4` at `m=6`; exact enumeration in `redteam_checks.log` C confirms the corrected value and uniformity).

### 2.2 Exact `J_h->infty` reduction and Fourier lower bound

For functions supported on `S_2` embedded as zero outside, as `J_h->infty`:
- `Var_mu(f) = delta ||psi||^2(1+o(1))` with `delta=P_mu(S_2) ~ m(m-1)e^{-4J_h}` (not just `e^{-4J_h}`);
- the `V=ker E[.|e]` projection has norm `O(delta)` relative (`Qf = E[f|e]` is suppressed by `P(S_2|e)`); in the `J_h->infty` limit the `V` constraint disappears on the rare sector, so `H_2` on the full sector space is the correct limit (report verified to `~2e-15` at `J_h=20`, `M=8,10,12`; reproduced in their `checks.log`).

Fourier test `f(h)=Re sum_j h_j e^{2pi i j/m}`:
- Exact variance `Var(f)=m/((m-1)sin^2(pi/m))` (`>=m^2/pi^2 ~ M^2/(4pi^2)`), verified to `<1e-8` for `M=8..14` (`redteam_checks.log` D).
- In `S_2`, for `k=n'/2=2`:
  - outside `h` has 1 wall (prob `(k+1)(m-k-1)/C(m,2) ~ 2(k+1)/m`): `k+1=3` wall completions, `f` range `<=2k=4`, conditional variance `<=k^2=4`;
  - outside `h` has 2 walls: unique completion, variance `0`;
  - outside `h` has 0 walls (prob `C(k+1,2)/C(m,2)`): `|f|<=pi(k+1)`, `O(1)` total contribution after summing;
  - hence `E'_{H_2}(f) <= (M/n'^2)[M*(2(k+1)/m*k^2)+O(1)] = 3M+O(1)`.
- Therefore in the sector limit `C_A^{(2)}(M,J_c) >= M/(16 pi^2)` for large `M`, uniformly in `J_c>=0` (the bound uses only the `J_c`-independent uniform `h`-marginal and range bound). Numerical values at `J_c=0.5`: `Var/E' = 0.38546, 0.39457, 0.42589, 0.46697` for `M=8,10,12,14`; report's `sector2.log` matches (`C_A^{(2)}` exact values `0.500,0.573,0.672,0.780,...` at `J_c=.5`).
- **Actual finite-`J_h` quantifier repair:** report suggests `M^2 e^{-4J_h}->0` suffices for the projection embedding. Exact full-ladder projected quotient `q_P=||P_V phi||^2 / <P_V phi, K P_V phi>` vs the sector limit `q_inf` (`redteam_checks.log` E; `audit_rate_condition.py`, `audit_rate_M16.py`):
  - `r=e^{-4J_h}=M^{-3}` (so `M^2 r=1/M->0`): relative deficit `-0.0016 (M=8), 0.0044 (10), 0.0209 (12), 0.0504 (14), 0.12 (16)` - does **not** vanish as advertised;
  - `r=M^{-4}`: deficit `0.00045 (M=10), 0.0019 (12), 0.0041 (14), 0.0103 (16)`;
  - `r=M^{-5}`: deficit `4.5e-5 (M=10), 1.6e-4 (M=12), 0.0006 (M=16)`.
  The crude norm estimate `E'(Qf) <= (M^2/n'^2)||Qf||^2` with `||Qf||^2 <= C r^2 M^6` and `E'(f) ~ r M^3` gives ratio `O(r M^5)`, hence the repaired conservative sufficient rate `r M^5 -> 0` (e.g. `e^{-4J_h}=M^{-5-eps}`), or choose `J_h(M)` faster. The existential ordinary-limit theorem (`liminf_{J_h->infty} C_A^min >= C_A^{(2)}`) is unaffected; only the explicit polynomial rate and claimed uniformity in `J_c` need repair/OPEN.
  - **Uniformity in `J_c` of the finite-`J_h` threshold** is not proved; `J_c`-uniform sector bound is proved, but `P(S_2|e)` and projection constants may depend on `J_c`. Label `OPEN`.

### 2.3 Consequence for scale-uniform coupling failure

For every fixed `J_c>0` (and in fact in the sector limit for all `J_c>=0`), choose `r=e^{-4J_h(M)}` with `r M^5->0`; then the full-support finite-range ladder has `C_A^{min,line} >= (1-o(1)) M/(16 pi^2) -> infinity` (using the repaired rate; label `PROOF SKETCH WITH GAPS` at the level of explicit projection constants, `NUMERICAL` for the tested `M<=16`). This confirms report's qualitative conclusion: no fixed path coupling `J_c` gives a scale-uniform fibre constant in this cyclic-Ising ladder. It is a **toy** (1D holonomy-line) statement, not 4D SU(2) Wilson.

---

## 3. Dobrushin audit: rStation #10 and Cohen TV

### 3.1 rStation #10 (AI-generated unrefereed preprint, `u/claude_ospina_2`, 2026-12-04; no explicit licence - cite only; raw `[internal archive]`)

- Pure SU(2) Wilson `S=beta sum_p (1 - 1/2 tr U_p)`: each link is in `2(d-1)` plaquettes, `6(d-1)` other links share a plaquette. For `d=4`, `6(d-1)=18`; conditional single-link vMF law covariance `<=1/4` (Lemma 5.1; our quadrature on `S^3` density `sqrt(1-x^2)e^{beta x}` confirms `Var_parallel, Var_perp <= 1/4` for `beta<=4`).
- Theorem B gives `C_{ll'} <= (1/2) e^{r_l} B_{ll'} + remainder`; pure Wilson `r=0`, `B_{ll'}=beta`, so `C_{ll'}<=beta/2`; `alpha_0 <= 18*(beta/2)=9 beta`; threshold `beta<1/9`; weighted rate `alpha_m <= 9 beta e^m<1` gives `m<ln(1/(9 beta))`; `B_l=6 beta<=6/9<2` satisfies the theorem's hypothesis. Arithmetic `PROVED` (conditional on Lemma 5.1).
- Scope: fixed lattice spacing, small-coupling uniqueness/clustering; paper explicitly states continuum/mass finiteness not addressed; not a `C_A^min` or rare-sector pinning theorem; free/torus boundary control needs interaction-wise majorant (Example 3.9 shows infinite-volume Dobrushin matrix fails for free boundaries). No applicability to hidden-holonomy pinning beyond being an unrelated strong-coupling mixing statement.

### 3.2 Cohen TV Dobrushin (Other Mindset Lab, Zenodo v3 24 Nov 2026; CC-BY-4.0; snapshot via report)

- Exact total-variation Dobrushin threshold for SU(2) lattice YM in 3+ dimensions: `beta_0 approx 0.13103` in `d=4`, below which unique Gibbs measure and exponential correlation decay; computer-assisted, AI agents, unrefereed/non-Lean (per report snapshot).
- Comparison: rStation #10 theorem window `1/9 approx 0.11111` is strictly below Cohen's exact threshold `0.13103` and below rStation #2's `1/8=0.125`; the numerical asymptote quoted in rStation #10 Remark 5.5 (`~0.131`) matches Cohen's threshold. These are different criteria (weighted majorant vs exact TV), not contradictory. Neither proves uniform pinning or any `C_A^min` bound.

### 3.3 Toy exact Dobrushin constants (report; verified)

Pinned bipartite toy (`J_h=J_v=0`, cross coupling `J_c=J`): conditional on visible `v`, hidden spins independent with mean `tanh(J(v_k+v_{k+1}))`; visible marginal Ising with `tanh J_eff=tanh^2 J`; flipping one visible spin changes full hidden product conditional law by worst-case `TV_A = m/2 + m^2/4`, `m=tanh 2J` (`<=3/4` for all `J`), mixed case `TV_C=m/2`; exact at `t=tanh J=1/3` (`39/100`, `3/10`; `redteam_checks.log` F). This is a genuine uniform discrete-flip Dobrushin contraction of the hidden-given-visible kernel, refining report's "ordinary Dobrushin contraction is the wrong metric" wording (what fails is continuous field-Lipschitz `2b` and `J_h>0` hidden chains with zero-field stretches). It still does not imply `C_A^min` uniformity once hidden-hidden coupling `J_h>0` creates rare two-wall sectors.

---

## 4. Files and reproducibility

All code pure Python 3 stdlib; work and writes only in `[internal archive]` except read-only imports of archive solvers.

- `REPORT.md` - this report.
- `redteam_checks.py` → `redteam_checks.log` - 41 PASS / 0 FAIL: Sections A-G (Theorem 1 sanity, hidden-only formula, `Z_h` correction, Fourier variance/`3M` bound/`J_c`-uniform lower bound, finite-`J_h` leakage rate, exact TV Dobrushin constants, rStation #10 arithmetic + vMF quadrature).
- `audit_jp_extrap.py` - extra large-`J_p` exact scan (`M=10`, `J_p=4..32`), table in §1.
- `audit_projection_rate.py`, `audit_leakage.py`, `audit_rate_condition.py`, `audit_rate_M16.py` - finite-`J_h` P_V projection leakage diagnostics (`M=8..16`) quoted in §2.2.
- `extract_rstation.py` - text extraction utility for rStation raw HTML (read-only).
- `sector_fourier.py` - small independent Sector2 Fourier quotient check.
- `audit_jp_extrap.py` imports report `pinned_family.py` read-only; ladder/sector scripts import report `ladder.py`, `core.py`, `sector2.py` read-only. No files in other slots were modified.

Reproduce:
```sh
cd [redacted]/yang-mills
python3 [internal archive] > [internal archive]
```
Expected: `41 PASS, 0 FAIL`. The `audit_*` scripts print tables quoted above; `M=16` full-ladder run takes ~10-13 s each.

---

## 5. Open items / blockers

1. **Uniform-in-`J_c` finite-`J_h` threshold** and sharp polynomial rate for `P_V`-projected Fourier embedding: `OPEN`; repaired sufficient `e^{-4J_h} M^5->0` is conservative (`PROOF SKETCH WITH GAPS`). Proving a sharp rate or exact projection norm `||Q f||^2` as function of `(M,J_c,J_h)` is open.
2. **Exact all-`n'`, all-`L` hidden-only formula** beyond `n'=2` and report certified cases: `OPEN`/`PROOF SKETCH WITH GAPS` (report `n'=4` formula certified at finite parameters and numerical elsewhere).
3. **Global `J_v gtrsim J_h` pinning for arbitrary `J_p`**: `OPEN`; tested only finite `M<=12`, `J_p<=32`, `J_h<=4`; no proof.
4. **Actual 4D SU(2) Wilson pinning / `(H2)_diag` / mass gap**: `OPEN`; nothing here changes either wall. rStation #10 and Cohen TV Dobrushin are unrefereed/computer-assisted small-`beta` uniqueness results, not pinning proofs and not 4D continuum mass-gap inputs.
5. **Public submission:** pending/submitted via `the release process/submit_public.py --wave report --slot report` (see submission log in private inbox; public report chosen as this red-team report with explicit errata/repairs; integrator reviews).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
