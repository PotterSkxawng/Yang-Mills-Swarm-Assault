# report - R1 Red-Team: Opening 37 (R11 Bessel recurrence and intermediate-law invariants)

**Slot:** report (R1 Red-Team, Opening 37) · **Wave:** report · **Date:** 2026-12-23
**Scope:** adversarial audit of Opening 37 / R11: Wilson-curve rigidity `W_n(r)=0` for all `n`, finite truncation non-Wilson solutions, blocking action on `W_n`, U(1)/Villain/cyclic separation, quantifiers, constants, and code.

---

## 0. Verdict at a glance

1. **Unconditional Wilson-curve rigidity is `COUNTEREXAMPLE` (positive class measures).** The equations `W_n(r)=0` for every `n≥1` do **not** force the Wilson law if the single-plaquette law is allowed to be a general conjugation-invariant probability measure: for every `x∈[-1,1]`,
   \[
   r_{2k}=1,\qquad r_{2k+1}=x\qquad(k\ge0)
   \]
   solves `W_n(r)=0` for all `n≥1` exactly and is realised by the positive mixture
   \(\mu_x=\frac{1+x}{2}\delta_1+\frac{1-x}{2}\delta_{-1}\) of the two `β=±∞` Wilson endpoints. For `0<|x|<1` this is not a finite-`β` Wilson law and is not even a convex mixture of a single finite-`β` Wilson law. `COUNTEREXAMPLE`.
2. **The algebraic solution set is 2-dimensional, not the Wilson curve.** For every `c≠0` and real `r_1`, the Bessel recurrence `r_{n-1}-r_{n+1}=c(n+1)r_n` generates a sequence satisfying `W_n=0` for all `n≥1` (e.g. `c=1,r_1=1` gives `1,1,-1,4,-17,89,…`, exact rational, unbounded). `W_n=0` alone leaves the two parameters `(c,r_1)`; the Wilson curve is the unique bounded/decaying member for each `c` (plus the singular `c=0` branch above). `PROVED`.
3. **Zero-free bounded rigidity is `PROVED`.** If `(r_n)` are the character ratios of a probability measure on `SU(2)` (so `|r_n|≤1`, `r_0=1`) and `r_n≠0` for all `n≥1`, then `W_n(r)=0` for all `n≥1` iff `r_n=I_{n+1}(β)/I_1(β)` for some real `β` (Wilson law, including `β<0`). Proof by recurrence + `I`/`K` asymptotics, §2.3.
4. **Density/positivity with zeros is `OPEN`.** Restricting to an absolutely continuous class density (`L¹`, so `r_n→0`) removes the `c=0` singular mixtures, but the remaining zero-containing branch (`r_m=0` for some minimal `m≥2`) is not fully classified here: the sparse bounded branch `r_{2k}=0, r_{2k+1}=x` is excluded by heat-kernel positivity (`COUNTEREXAMPLE` to positivity for `x≠0`), and no positive candidate was found in a 420-point `m=2` grid scan, but a proof excluding all zero branches is `OPEN`.
5. **Finite truncations are never rigid (`PROVED`).** For every `N≥1`, the explicit strictly positive density
   `q(θ)=1+\frac{1}{2(M+1)}χ_M(θ)` with `M=N+2` has `r_M=1/(2(M+1)^2)>0`, `r_j=0` for `1≤j≤N+1`, `j≠M`, satisfies `W_1=…=W_N=0` and has `W_{N+1}>0`; it is non-Wilson. Generic full-rank check gives local 2-parameter families of formal solutions near Wilson, so infinite order is necessary (`NUMERICAL` rank; `PROVED` explicit family).
6. **Blocking action on `W_n` (`PROVED` formal germ + `NUMERICAL` finite-β).** Under the 2D single-plaquette convolution map `r_n↦r_n^4`, Wilson (`W_n=0`) maps to `W_n(r^4)≠0`: `W_n(r^4)` has leading order `β^{8n}` with positive coefficient (normalised formula in §4). Numerically `W_n(r^4)>0` for `n=1..7` on `β∈{0.2,0.5,1,2,5,10}` and vanishes as `β→0,∞`. The 4D exact blocked law is not a single-plaquette law (it has pair/multi-plaquette couplings), so `W_n` is only a diagnostic on its one-plaquette marginal, not a pinning invariant of the full block law (`OPEN`).
7. **Errata found in report (`PROVED` arithmetic).** (i) Eq. (2.2) defines `W_n` with `W_1` equal to **twice** the displayed `W_1=r_1(r_1-r_3)-\frac32r_2(1-r_2)`; the zero locus is unchanged but every `W_1` series constant differs by factor 2. (ii) The 4D `β_eff` coefficients `11β^{10}/2211840 - 6419β^{12}/849346560` in §0(2)/§2.2 are exactly the inversion of report's **stale** `E_{c1}` series (earlier working reports erratum R1); using corrected `E_{c1}` gives `509β^{10}/552960 - 330419β^{12}/849346560 + 3030721β^{14}/11890851840`. The qualitative “agree through `β⁶`, differ at `β⁸`” survives. §2.2's 2D `β_eff` series and the `8/27`, `1/27` mismatch ratios are independently confirmed exactly.

**Actual 4D SU(2) Wilson status:** all actual-Wilson claims of Opening 37 remain `OPEN`; the `W_n` invariant concerns single-plaquette marginal character ratios only and supplies no actual-Wilson `(H2)_diag`, pinning, or mass-gap input. an earlier working report confirms no external 4D weak-coupling input; adjacent 3D/large-N results (Francescato 3D SU(2), Misumi `R²×T²`, Shen anisotropic, Nissim U(N)) do not imply 4D `W_n` rigidity or a 4D gap.

---

## 1. Audit of report / R11 opening claims

| Claim / item | Audit result | Label |
|---|---|---|
| Bessel recurrence `I_{ν-1}-I_{ν+1}=(2ν/β)I_ν` gives `r_{n-1}-r_{n+1}=2(n+1)β^{-1}r_n`, hence `W_n=0` for every Wilson single-plaquette law | Verified directly; independent exact rational re-derivation through `β^{24}` for `W_1..W_5` (both normalisations) | `PROVED` |
| Eq. (2.2) `W_n=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})` versus displayed `W_1=r_1(r_1-r_3)-\frac32r_2(1-r_2)` | Inconsistent at `n=1` by factor 2: `W_1^{\rm raw}=2W_1^{\rm shown}`. Zero set unaffected; leading `W_1(r^4)=19β^8/1769472+…` belongs to `W_1^{\rm shown}`. Repair: define `\widehat W_n=r_n(r_n-r_{n+2})-\frac{n+2}{n+1}r_{n+1}(r_{n-1}-r_{n+1})` so `\widehat W_1=W_1^{\rm shown}` and `\widehat W_n=0⇔W_n^{\rm raw}=0` | `PROVED` (erratum) |
| `W_1^{\rm shown}(r^4)=\frac{19}{1769472}β^8-\frac{7}{1769472}β^{10}+\frac{373}{424673280}β^{12}-\frac{155}{1019215872}β^{14}+O(β^{16})` and `=(19/27)(r_1^{(1)})^2+…` | Confirmed exactly (our `W_1^{\rm raw}` is exactly twice these coefficients; leading relation holds for shown `W_1`) | `PROVED` |
| 2D `β_eff`: `β^4/64-β^6/384+β^8/3072-79β^{10}/2211840+3211β^{12}/849346560-\dots` | Confirmed exactly through `β^{12}` by independent series reversion; next coefficient `-5081β^{14}/11890851840` | `PROVED` |
| 4D `β_eff`: `β^4/64-β^6/384+β^8/768+11β^{10}/2211840-6419β^{12}/849346560` | `β^4..β^8` confirmed; `β^{10},β^{12}` are **stale**: exact inversion of report stale `E_{c1}` (`11/4423680`, `-3277/849346560`) reproduces them identically. Corrected from earlier working reports exact `E_{c1}`: `509β^{10}/552960-330419β^{12}/849346560+3030721β^{14}/11890851840` | `PROVED` (erratum, arithmetic) |
| 2D vs 4D `β_eff` agree through `β^6`, first differ at `β^8` (`1/3072` vs `1/768`) | Confirmed exactly | `PROVED` |
| `χ_2,χ_3` mismatch ratios `8/27`, `1/27` at matched `r_1` | Independently re-derived from leading Bessel series (`r_2/r_1²`: `2/3→16/81`; `r_3/r_1³`: `1/3→1/81`); 4D one-step value is `QUOTE` report as recorded in report | `PROVED` (2D) / `QUOTE` (4D) |
| U(1) Wilson recurrence `R_1=r_0-r_2-(2/κ)r_1=0`; U(1) Villain/cyclic `Z_q` violate it | Verified algebraically and table values reproduce (`R_1` Villain `κ=1`: `1-e^{-2}-2e^{-1/2}=-0.3484`) | `PROVED` (identity) + `NUMERICAL` (table) |
| “Wilson-specific separation” wording | Identities are single-plaquette **Wilson/Bessel** properties shared by U(1) Wilson and other compact-group Wilson laws; they separate Wilson heat-kernel laws from non-Wilson single-plaquette laws (Villain/cyclic/blocked), not SU(2) from U(1) Wilson | `PROVED` (scope repair) |
| 2D character-RG tower `r_n→r_n^4` positivity-preserving, non-Wilson at rung `j≥1` | Map is exact 4-fold central convolution of a positive class measure (single-plaquette toy model, not full 2D lattice YM blocking: no spatial link coupling is retained) | `PROVED` (convolution) + scope note |
| `W_1(r^4)>0` for all `0.05≤β≤20` | Reproduced numerically; near `β=0` positivity follows from the positive `β^8` germ; global finite-`β` positivity remains `NUMERICAL` (not proved all `β`) | `NUMERICAL` (+ germ `PROVED`) |
| Fixed-`N` positivity fails for every `N`; `β_fail(N)` table; `N=32` threshold | Odd `N`: exact `D_N(π)=-m(2m+1)<0`; even `N`: numerical witnesses `2≤N≤200` plus asymptotic; `N=32` strict crossing `≈15.09` vs tolerance-level `17.0988` (matches earlier working reports/report caveat in report) | `PROVED` (odd) / `NUMERICAL` (even) |
| report trial H2/M1/BL/X_avg passes | Model/trial-sector only (`Φ_s` region projection, `M=1` single-mode); earlier working reports report `M≥2` overturns the LC4D trial pass (`K_high` unbounded); not all-`f`, no actual-Wilson implication | `NUMERICAL`/`PROVED-CONDITIONAL` (toy), actual `OPEN` |
| U(1) Villain diagonal `(H2)` arithmetic recheck `L_{0,k}≤L_max` `k=18..30` | report script logic and numbers reproduce; conditional on report `(PT)_diag` as recorded in report | `QUOTE` + `PROVED` arithmetic |

---

## 2. Rigidity and counterexamples

### 2.1 Algebraic solution set (`PROVED`)

Let `r_0=1` and `W_n` be the raw form of §1. Whenever `r_n,r_{n+1}≠0`, `W_n=0` is equivalent to
`q_n/(n+1)=q_{n+1}/(n+2)` with `q_n=(r_{n-1}-r_{n+1})/r_n`. Hence on a zero-free sequence `W_n=0` for all `n≥1` iff there is a constant `c` with
\[
r_{n-1}-r_{n+1}=c(n+1)r_n\qquad(n\ge1). \tag{2.1}
\]
The recurrence is second order: `r_0=1` and `r_1` are free, and `c` is a second parameter (with `c=(1-r_2)/(2r_1)`). Thus the solution variety has two parameters.

### 2.2 Singular positive counterexample (`COUNTEREXAMPLE`)

For `x∈[-1,1]`, set `r_{2k}=1`, `r_{2k+1}=x`. Direct substitution gives `W_n=0` for every `n≥1` exactly (even `n`: `r_n=r_{n+2}=1`, `r_{n-1}=r_{n+1}=x`; odd `n`: `r_n=r_{n+2}=x`, `r_{n-1}=r_{n+1}=1`). It is realised by the conjugation-invariant probability measure
\[
\mu_x=\frac{1+x}{2}\delta_1+\frac{1-x}{2}\delta_{-1},\qquad
\mathbb E_{\mu_x}[\chi_n]=(n+1)r_n,
\]
because `χ_n(±1)=(±1)^n(n+1)`. For `-1<x<1` this is not a finite-`β` Wilson law and is not a finite convex mixture of finite-`β` Wilson laws (its `r_{2k}≡1`, whereas finite-`β` Wilson has `r_n→0`). The endpoints `x=±1` are the weak limits `β→±∞`. **Thus `W_n=0 ∀n` does not characterise the Wilson curve over all positive single-plaquette class measures.**

### 2.3 Zero-free bounded rigidity (`PROVED`)

**Theorem.** Let `(r_n)_{n≥0}` with `r_0=1` come from a probability measure on `SU(2)` (so `|r_n|≤1`), and suppose `r_n≠0` for all `n≥1` and `W_n(r)=0` for all `n≥1`. Then there is real `β≠0` with `r_n=I_{n+1}(β)/I_1(β)` (the Wilson law with coupling `β`, including `β<0`).

*Proof.* `r_1=0` is excluded by zero-free; separately, if `r_1=0` without zero-free, `W_1` gives `r_2∈{0,1}`; `r_2=0` forces all `r_n=0` by induction (Haar), while `r_2=1` is the singular `c=0` branch of §2.2/2.4. For `r_1≠0` and zero-free, `r_n` satisfies (2.1) with `c=(1-r_2)/(2r_1)`; `c=0` would give `r_2=1`, which forces the singular even/odd branch and is excluded by zero-free. For `c>0` put `x=2/c>0`; the two independent solutions of (2.1) are `I_{n+1}(x)` and `(-1)^nK_{n+1}(x)` (standard modified-Bessel recurrence). Since `I_{n+1}(x)` decays superexponentially while `K_{n+1}(x)` grows factorially, `|r_n|≤1` forces the `K` coefficient to vanish; `r_0=1` fixes `r_n=I_{n+1}(x)/I_1(x)` with `β=x=2/c`. For `c<0` the decaying solution is `(-1)^nI_{n+1}(2/|c|)`, equal to `I_{n+1}(β)/I_1(β)` with `β=2/c<0`. ∎

Consequently, under a **density** hypothesis `r_n→0` plus zero-free, rigidity holds; the singular mixture and sparse branch are excluded by decay/positivity. The only remaining gap is zero-containing positive sequences.

### 2.4 Sparse branch and zero-branch scan

- `r_{2k}=0`, `r_{2k+1}=x` satisfies `W_n=0` for all `n≥1` exactly for every real `x`. It is bounded, but positivity excludes `x≠0`: if `μ` is positive, its heat-smoothed density `q_t(θ)=Σ d_n r_n e^{-λ_n t}χ_n(θ)` satisfies `q_t(π)=-xΣ_{k≥0}d_{2k+1}²e^{-λ_{2k+1}t}<0` for `x>0`, and `q_t(0)<0` for `x<0`; only `x=0` (Haar) survives. `PROVED`.
- For minimal zero `m=2` (`r_1≠0,r_2=0,r_3=r_1`, free `r_4`, propagated by `W_3,W_4,…`), a 420-point grid scan over `(r_1,r_4)` found no bounded sequence with nonnegative heat-smoothed density. This is evidence only (`NUMERICAL`); exclusion of general zero branches is `OPEN`.

---

## 3. Finite truncation non-Wilson solutions (`PROVED`)

For every `N≥1` let `M=N+2` and define the class density
\[
q_M(θ)=1+\frac{1}{2(M+1)}\,\chi_M(θ)
      =1+\frac{1}{2(M+1)}\frac{\sin((M+1)θ)}{\sin θ}.
\]
Since `|χ_M(θ)|≤M+1`, `q_M(θ)≥1/2>0` for all `θ`, and `∫q_M\,dU=1` (mean zero of `χ_M` for `M≥1`). Its character ratios are `r_j=0` for `1≤j≤M-1` and `r_M=1/(2(M+1)^2)>0`. Hence:
- `W_n=0` for `1≤n≤M-2=N` (for `n≤N`: `r_n=0=n+1?` carefully: for `n≤N-1`, `r_n=r_{n+1}=0`; for `n=N=M-2`, `r_N=0` and `r_{N+1}=r_{M-1}=0`; all terms vanish);
- `W_{N+1}^{raw}=W_{M-1}^{raw}=(M+1)r_M^2>0` and normalized `\widehat W_{N+1}=\frac{M+1}{M}r_M^2>0`; indeed at `n=M-1` the first term vanishes (`r_{M-1}=0`) and the second is `-(M+1)r_M(0-r_M)`.
Good catch; our earlier B4 log confirms.
- The finite-truncation solution space dimension: `W_1,…,W_N` are `N` equations in `N+2` unknowns `(r_1,…,r_{N+2})`; the numerical Jacobian at Wilson `β∈{0.5,1,2}` has full row rank `N` for tested `N≤8` (except one conditioning-limited `N=8,β=0.5` case), so local 2-parameter families exist (`NUMERICAL`). `PROVED` explicit non-Wilson positive family suffices for the `P2/O` opening kill: **no finite-order truncation of `W` can characterise Wilson**.

---

## 4. Blocking action on `W_n`

**(a) 2D single-plaquette convolution `r_n↦r_n^4` (`PROVED` formal germ).** With normalized `\widehat W_n=r_n(r_n-r_{n+2})-\frac{n+2}{n+1}r_{n+1}(r_{n-1}-r_{n+1})`, substituting Wilson leading ratios `r_n=a_nβ^n+O(β^{n+2})`, `a_n=1/(2^n(n+1)!)`, gives
\[
\widehat W_n(r^4)=c_n β^{8n}+O(β^{8n+2}),\qquad
c_n=a_n^8\,\frac{3n^2+9n+7}{(n+2)^3}>0.
\]
For `n=1`: `c_1=19/1769472`; raw `W_n` coefficients are `(n+1)c_n` (`19/884736`, `37/2348273369088`, `61/57711166318706688000`, `91/7977991631898012549120000000` for `n=1..4`), matching independent exact series (`tables`/`logs/audit.log`). Since `\widehat W_n` vanishes to order `8n` in `β` at the Wilson point, the 2D blocked rung leaves the Wilson curve immediately (`W_1` at `β^8`). Numerically `W_n(r^4)>0` for `n=1..7` at `β=0.2,0.5,1,2,5,10`, and `W_n(r^4)→0` as `β→0` or `β→∞` (`r_k→1` for fixed `k`). `NUMERICAL` for finite-`β` sign; `PROVED` for germ and leading coefficient.

**(b) 4D exact blocking.** The exact one-step 4D blocked law is not a single-plaquette law: it carries multi-plaquette/pair interactions, and its one-plaquette marginal has `χ_2/χ_3` mismatch `8/27`, `1/27` at matched `r_1` (`QUOTE` earlier working reports). Hence `W_n` of its single-plaquette marginal leaves zero at order `β^8` too (same leading `c_1`), but `W_n` cannot measure or control the full blocked density; “blocking transformation of `W_n`” is only closed within the 2D convolution toy. Controlling `W_1` on marginal ratios is not a pinning theorem for intermediate laws (`OPEN`).

---

## 5. External context (verified via report snapshot 2026-12-23 04:20Z)

Per `the working archive` and `external_research/HANDOFF.md`: Clay status remains **Unsolved**; no external 4D weak-coupling estimate closes `E/H1/H2/P`. Adjacent results are not usable as 4D `W_n` rigidity or gap inputs:
- **A. Francescato, 3D SU(2) Wilson at all couplings**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; AI-generated, unrefereed): transfer gap/unique periodic limit in dyadic windows for `0<β≤1.80` conditional on arithmetic/implementation certificates; 3D, not 4D. `CLAIMED`.
- **T. Misumi**, arXiv:2612.00849: SU(2) on `R²×T²` with 't Hooft flux, fixed compact `N`, weak coupling; not `R⁴`. `CLAIMED`.
- **H. Shen** arXiv:2611.39042 (anisotropic semi-strong 3D+); **J. Piazza & H. Shen** arXiv:2610.35286 (2D SU(N) LSI all couplings); **R. Nissim** arXiv:2510.22788 (U(N) 't Hooft large-N). None supplies 4D SU(2) weak-coupling input; `CLAIMED`.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) proves existence (per committee) with no unique infinite-volume limit and no mass gap; **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy) is SU(2), subsequential, one observable, no gap; **Shoal** `shoal/yang-mills-mass-gap` issues #8/#11 record reruns and limits. None relates to `W_n`.
- **rStation** AI-generated preprints, **arhancanli** WIP conditional reduction, **Yi Yu** Zenodo 25530047, full-claim flood hubs: `CLAIMED`/unrefereed, no bearing; do not use as input. Credit all URLs/commits/licences as in an earlier working report.

---

## 6. Files, reproducibility, and public submission

All files under `the working archive`, pure Python 3 stdlib, deterministic, no reads outside slot except none:
- `REPORT.md` - this audit.
- `src/audit_open37.py` - sections A-E: independent exact rational series (Wilson identities through `β^{24}`, `W_1(r^4)` through `β^{24}`, 2D `β_eff` reversion, mismatch ratios, counterexamples, finite truncation family, zero-branch scan, blocking action, 4D stale/corrected `β_eff`).
- `src/run_section.py` - section runner (`python3 src/run_section.py A|B|C|D|E`).
- `src/rank_check.py` - numerical Jacobian-rank check for finite truncations (`logs/rank_check.log`).
- `src/explore.py` - quick exact counterexample verification.
- `logs/audit.log` - full run ending `ALL report CHECKS COMPLETED`.
- `logs/rank_check.log` - rank table.

Reproduce from slot directory:
```sh
cd [redacted]/yang-mills/the working archive
python3 src/audit_open37.py        # writes logs/audit.log
python3 src/rank_check.py          # writes stdout; redirect to logs/rank_check.log
```
All arithmetic checks are exact `Fraction` where labelled `PROVED`; Bessel-based finite-`β` tables and grid scans are `NUMERICAL`; no interval-certification is claimed for floats.

**Public submission:** prepared via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/report.md` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`; do not edit `the public repository`).

**Open items.** (1) Exclude/classify zero-containing positive character sequences with `W_n=0` all `n` (zero-free bounded case is proved; zero-free over all probability measures is proved; singular `c=0` mixtures are genuine counterexamples; sparse/`m=2` branches excluded so far). (2) Decide whether `W_n` of single-plaquette marginals has any uniform control along 4D dyadic towers (likely no without multi-plaquette couplings). (3) Translate any rigidity statement into a useful actual-Wilson input-currently none; actual 4D SU(2) targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
