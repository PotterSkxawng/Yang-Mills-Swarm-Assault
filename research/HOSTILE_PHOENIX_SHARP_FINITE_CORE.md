# Sharp Finite Rational Core and Schur-Complement Obstruction for the Hostile Moonshot

**Scope label (once):** every result below is exact finite rational algebra, a finite rational matrix witness, a single-plaquette zero-coupling moment statement, or a finite combinatorial count, with Lean 4 kernel checking and an independent pure-stdlib exact-rational certificate. **Actual 4D SU(2) Wilson lattice gauge theory, its continuum limit, mass gap, and the Clay problem remain OPEN; no result below is an actual 4D Wilson existence or mass-gap proof or counterexample.**

## Summary

This package machine-checks the sharp finite-algebra core of the hostile proof/refutation campaign that was not covered by the earlier seed-only formalization:

1. A self-contained Lean 4.37.0-rc2 module (`Core.lean`, `import Init` only, no Mathlib) with **107 theorems**, zero warnings, zero `sorry`, zero custom axioms, zero unsafe or banned commands. `AxiomAudit.lean` prints axioms for all 107 theorems: 106 depend only on `[propext, Classical.choice, Quot.sound]` and one depends on no axioms.
2. An independent deterministic pure-Python standard-library certificate (`certify.py`) using exact `Fraction` arithmetic with **130 PASS / 0 FAIL**, including corruption checks and explicit statement-fidelity checks.
3. A statement-fidelity audit recording exact constants, the finite scope of every Lean theorem, and the inherited errata and caveats below.

## 1. Checked results and labels

| # | Result | Label | Scope |
|---:|---|---|---|
| 1 | **Sharp trace-dimension boundary.** Explicit strictly positive rational symmetric pairs of size `K+1` for `K=1,2,3`. K=1: matrices `[[3/2,1/2],[1/2,3/2]]` and `[[3/2,1],[1,3/2]]`, `Tr=3` both, `Tr^2=5` vs `13/2`, eigenvectors `(1,1),(1,-1)` give gaps `log 2` vs `log 5`. K=2: rational orthogonal `H2`, spectra `{1,2,3}` vs `{6/7,17/7,19/7}`; `Tr^1..3=(6,14,36)` vs `(6,14,11988/343)`, difference `360/343`; gap ratios `3/2` vs `19/17`. K=3: rational orthogonal `H3`, spectra `{1,5,8,12}` vs `{2,3,10,11}`; first three traces `(26,234,2366)` equal, `Tr^4=25458` vs `24738`, difference `720`; gap ratios `3/2` vs `11/10`. | `PROVED` (Lean-kernel-checked finite rational algebra for K=1,2,3; general all-K proof by Newton identities and perturbation is in the paper/certificate) | finite 1D/reflection-positive transfer-matrix class; not actual 4D Wilson. |
| 2 | **Sharp 3-atom loop-moment witness.** `nu_3=(1/4)(delta_{sqrt2}+delta_{-sqrt2})+(1/2)delta_0` has positive weights summing to 1, rational moments `m_0=1,m_2=1,m_4=2,m_6=4`, matches Haar Wilson-loop windings `W_1..W_5=(0,-1,0,0,0)`, and has `W_6(nu_3)-W_6(Haar)=-1`. | `PROVED` + Lean | single SU(2) plaquette at zero coupling only. |
| 3 | **Canonical Schur-complement counterexample.** `T=[[101/100,1/10],[1/10,1]]` has `det=1`, `tr=201/100`, discriminant `401/10000`, characteristic polynomial values `p(1)=-1/100`, `p(111/100)=1/1000`, `(111/100)^2=12321/10000<5/4`, certifying relative gap `<1/5<99/100 = epsilon*delta_S`. | `COUNTEREXAMPLE` + Lean-checked rational invariants (real-root bracketing in certificate/paper) | finite 2x2 linear algebra; kills the stated finite-dimensional gap-persistence lemma only. |
| 4 | **Explicit rational-eigenvalue Schur counterexample.** `c=1/8`, `S=1`, `D=9/8`, `B=3/8`, `C=B^2/D=1/8=(1-7/8)S`, `T=[[9/8,3/8],[3/8,9/8]]`; eigenvalues `3/2` and `3/4` with eigenvectors `(1,1),(1,-1)`, gap `1/2<7/8=epsilon*delta_S`. A second member at `c=1/24` has eigenvalues `5/4,5/6`, gap `1/3<23/24`. | `COUNTEREXAMPLE` + Lean | finite 2x2 rational algebra; derived explicit member of the sharp scalar family, not a printed constant of the earlier report. |
| 5 | **Sharp scalar cases.** Threshold `c=1/3`: `T=[[4/3,2/3],[2/3,4/3]]`, eigenvalues `2,2/3`, gap `2/3=1-c`. Extremal `c=9/16`: `T=[[25/16,15/16],[15/16,25/16]]`, eigenvalues `5/2,5/8`, gap `3/4`. Degenerate `I_2` has characteristic polynomial `(x-1)^2`. 3x3 witness `T_3` has block `T` plus eigenvalue `1/2` and determinant `1/2`. | `PROVED` / exact witnesses + Lean | finite matrices only. |
| 6 | **Unbounded Schur family and threshold algebra.** `T_m=[[1+1/m^2,1/m],[1/m,1]]` has `gap<5/m` for every `m>=10`, certified exactly for `m=10,20,100,1000`; sampled `epsilon` witnesses show failure for every tested `epsilon`; `4c(1+c)-(1+c)^2=(1+c)(3c-1)` gives the exact scalar threshold `c>=1/3`. | exact certificate + paper proof | finite linear algebra; Lean checks explicit members, Python checks family instances. |
| 7 | **Single-link fusion and torus incidence.** Leading pair-loop coefficient is `x^2/2=beta^2/8` with `x=beta/2`; Bessel series ratio `c_{1/2}/c_0=x-x^3/6+...`, pair-log coefficients `x^2/2-x^4/6`, Peter-Weyl `sum_j c_j^2=c_0(2x)` through degree 12. 4D `L=4` torus: `1536` plaquettes, `6` incident to a link, `15` pair loops, `1530` remaining; every pair loop uses six distinct remaining links and every remaining plaquette meets it in at most two links. | `PROVED` exact algebra + certificate; analytic Fourier-support no-go in source proof | finite combinatorics and formal series; not a Lean formalization of the analytic no-go. |
| 8 | **Auxiliary arithmetic identities.** Rational values of `2-6beta` at `beta=0,1/6,1/3,1/2,1,2` are `2,1,0,-1,-4,-10`; values of `2-30beta` at `1/16,1/15,1/14` are `1/8,0,-1/7`; `1/3=2*(1/6)`; `-6/100=-3/50`. | exact arithmetic only | **not** a formalization of a geometric curvature theorem; see caveat in Section 3. No headline claim relies on it. |
| 9 | **Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, Clay problem.** | `OPEN` | no claim here proves or refutes them. |

## 2. Lean formalization and axiom audit

- Toolchain: Lean `4.37.0-rc2`, `Core.lean` imports `Init` only.
- `Core.lean`: 107 theorems, direct compile exit 0 with zero output/warnings, module compile exit 0.
- `AxiomAudit.lean`: 107 `#print axioms` lines matching all 107 theorem names; 106 standard-axiom lines `[propext, Classical.choice, Quot.sound]`; `incidence_counts_L4` depends on no axioms; zero `sorryAx`.
- Banned-token scan on comment-stripped `Core.lean`: `sorry:0, axiom:0, admit:0, native_decide:0, implemented_by:0, extern:0, unsafe:0`.
- Key hashes: `Core.lean` `fad0d4f8516b3b7cf6394918b66e16498cec3ae6e4ec14288e4c2d49a3ea7425`; `AxiomAudit.lean` `627d0d71f0d0d430ca14e0ddc0ab66c2115f865702423b1086b492eaa49c75ca`; `certify.py` `a0a1fdea81480c872f0b9595860851d3d57db19a324e2f8227bcd64023ac2443`.

## 3. Statement-fidelity audit and errata

- **Trace-dimension erratum confirmed:** a source comparison sentence says the Thue-Morse seed uses dimension `2^(K+1)=4,8,16`; the actual construction has `|A_m|=|B_m|=2^(m-1)=2^K=2,4,8` for `K=1,2,3`. The sharp minimal dimension `K+1` ties at `K=1` and is strictly smaller for `K>=2`. The certificate checks this correction; no theorem depends on the erroneous comparison.
- **New rational-eigenvalue witness:** the `c=1/8` matrix is not printed as such in the source report; it is the `r=1/3` rational member of the source sharp scalar family `rho_min(c)=2sqrt(c(1+c))-2c`. It is labelled as a derived exact witness.
- **Quantifier fidelity:** Lean proves explicit finite certificates for K=1,2,3, the 3-atom moments, the listed matrix witnesses, and the auxiliary arithmetic. The general all-K perturbation theorem, all-`m` Schur family, Gauss `r=1..3` and minimal atom-count checks, formal power series, Peter-Weyl checks, and torus combinatorics are Python-certified or paper-proved as stated; Lean does not claim an all-`K`, all-`m`, or analytic Fourier-support formalization.
- **Curvature caveat:** external research notes flag the 4D single-plaquette local-min curvature witness and distinguish invariant vs all-function thresholds (`3/16` vs `1/8`). The Lean curvature items are arithmetic evaluations only and are not presented as a geometric theorem.
- No numerical mismatch with the source finite algebra was found; no unlicensed external material was copied.

## 4. Reproduce

With Python 3 and Lean 4.37.0-rc2 available:

```
python3 certify.py            # expect SUMMARY PASS=130 FAIL=0
python3 build.py              # runs certificate, Lean compile, axiom audit, banned scan; writes checks.txt
```

Package files: `Core.lean`, `AxiomAudit.lean`, `certify.py`, `build.py`, `checks.txt`, `axiom_audit.txt`, `compile_core.txt`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
