# Clean-room reproducibility audit of the frame-list Ward-identity hypothesis: source pins, premise separation and corruption controls

## Summary

This note reports an independent clean-room reproducibility audit of the frame-list Ward-identity hypothesis used in the 4D SU(2) Wilson reconstruction chain. The hypothesis is the Ward identity with a local contact on lists consisting of one curvature-frame insertion and copies of the scalar curvature density; it appears as an explicit assumption of the printed Euclidean-covariance theorem (clause (iii)), not as a standalone theorem, and the scalar-sector Ward theorem covers scalar-sector probes only. The hypothesis remains **open** for actual 4D SU(2) Wilson theory. The audit locks exact source lines and printed hypotheses, separates the identity's premises from the finite-lattice increment-birth increment-stress input (showing none of the 13 premises is supplied by that input alone), replays the finite consumer graph exactly, certifies exact finite-lattice Ward/integration-by-parts identities on periodic tori and a 4096-configuration nonabelian finite-group check in exact arithmetic, and verifies that 29 deliberately corrupted inputs are all rejected. No finite, toy, model-class or conditional check in this audit is an actual-Wilson proof.

## 1. Source pins and formalization status

Fifteen source and seed files are pinned by SHA-256, including the frozen opening ledger (`923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`), the primary TeX sections defining the frame-list Ward identity, the annular condition, the Ward annulus theorem, the Euclidean-covariance theorem and the scalar Ward/stress theorem, the Lean ledger and status files, three Lean source files, and key seed reports. Twelve exact line spans and nine claim anchors are locked by literal semantic tokens; the campaign row is validated field-by-field. Result: **183 checks passed, 0 failed**.

The Lean ledger marks the Euclidean-covariance theorem, the scalar Ward theorem and the frame-transport verification proposition as `bridge` entries. There are **no** Lean ledger or status entries for the frame-list Ward definition, annular condition, annulus theorem, spin-form corollary, derivative-field lemma, orbit representation, hypercubic frame facts, rigidity, normalized-frame covariance, all-lists proposition, or nonzero-insertion proposition. Raw scans of the three Lean files find zero `sorry`/`admit`/`axiom` lines. Thus clause (iii) of the Euclidean-covariance theorem is not formalized in Lean; the Lean bridge covers clause (i) only.

## 2. Exact frame-list identity and separation from the increment-birth input

The exact identity is recorded with its quantifiers and test functions: for every `n ≥ 1`, every `χ ∈ C_c^∞(R⁴;R⁴)` and every `f ∈ C_c^∞(D_n; V^{⊗n} ⊗ C)` with `D_n = E_n \ Δ_n`,

```
S_{1+n}((∇χ)^T ⊗ f)
  = − Σ_i S_n(div_{x_i}[χ(x_i) f])
    + Σ_i S_n(K(Skew ∇χ(x_i))_{[i]} f)
    + Σ_i S_n(Q_i(χ, f)).
```

Here the left side is `Σ_{μν} S_{1+n}(T_{μν}(∂_μ χ_ν) ⊗ f)`, `K: so(4) → End(V)` is linear with `K^{(n)}(X) = Σ_i K(X)_{[i]}`, and the `Q_i` collect `N(Sym ∇χ)_i(∂^γ f)` and higher-derivative `(∂^β χ_ν) M_i(∂^γ f)` terms with `|β| ≥ 2`. The decomposition `(∇χ)^T = Sym ∇χ − Skew ∇χ` shows that a `gl(4)` contact evaluated on `(∇χ)^T` reduces to `K = −K_cal|_{so(4)}` with the symmetric first-order part absorbed into `Q`. There is no numerical constant in the hypothesis; the only rate is the quartic annulus rate `R⁴` in the annular condition.

Thirteen premises of the identity and its reconstruction transfer are itemized with source anchors; **none** is supplied by the finite-lattice increment-birth input alone. That input is the marked-law covariance bound

```
|Cov_{μ_a}(F_π, D_j)| ≤ C_{π,η} ‖χ‖_{C^3} L^{(1+η)(j−N)} ‖I_j‖_j / ‖χ‖_∞,   0 ≤ j < N,
```

for some `η ∈ (0,1)`, assumed with two-frame and local-field conditions; it is one input to the scalar-sector Ward theorem, whose scope is probes of scalar-sector lists only. It contains no frame insertion, no contact `K`, no two-frame condition, no frame annular condition, no frame-probe transport lemma beyond the unmarked bound, no stress tensor in the span of the frame and no continuum frame-list limit. Every one of the 13 premises is tagged as not supplied by this input alone; the companion premise check passes **54 checks, 0 failed**.

## 3. Finite consumer-graph replay

The repaired AND-rule consumer graph was reimplemented independently from the printed rule lists. In the coarse graph the unique minimal existence/Clay bundle over open leaves has **8** leaves (seven construction, stress, Wilson-wall and frame/sharp-time leaves plus the frame-list Ward leaf; the constructible UV-feasibility node is treated outside the open leaves and the joining-scale OPE input is off the path), with **8** singleton minimal cuts; the unique frame-E1 bundle has 7 open leaves. The closure of the increment-birth stress input alone is exactly that single leaf; the closure of that input together with the four refined alternative roots also lacks the frame-list Ward leaf; the frame-list Ward leaf has no derivation rule and is a singleton cut for the frame-E1 and Clay targets. Deleting it blocks exactly the frame-E1, all-field Wightman, existence, Clay and all-groups targets while preserving the OS base, stress, OPE-word, scalar-E1 and Wall-I gap targets. In the refined graph the Clay target has two minimal bundles (open-leaf sizes 8 and 11) and 11 minimal cuts; the frame-list Ward leaf lies in every bundle and remains a singleton cut.

## 4. Exact finite-lattice Ward/integration-by-parts certificates and algebra

**Periodic U(1) tori.** On 2×2 (8 links) and 2×3 (12 links) periodic tori, links are represented by exact Laurent monomials; the positive gauge-invariant weight is `W = ∏_p (2 + x_p + x_p^{-1})` over plaquette holonomies `x_p`; the source operator is `R = Σ_e B_e x_e ∂_{x_e}` with closed-loop neutral `B_e` independent of `x_e`. Exact torus integration returns the constant Laurent coefficient. The identities `∫R(FW) = 0`, `∫(RF)W = −∫F(RW)` (the Ward identity `μ(RF) = μ(F R S_a)` with `W = e^{−S_a}`) and `∫R(W) = 0` hold for four gauge-invariant holonomy observables on both tori, and all four Ward values are nonzero on each torus (non-vacuous). `W` and the holonomy observables have zero discrete divergence at every site. Sensitivity checks reject `B_e` depending on `x_e`, a gauge-breaking weight and a non-gauge-invariant single-link observable.

**Nonabelian Q8 single plaquette.** Enumerating all 4096 configurations in `Q8^4`, the product `P = U1 U2 U3 U4` is uniform with 512 configurations per group element; `ReTr(P)` has histogram `{2: 512, 0: 3072, −2: 512}`; with exact weights 49/7/1 the partition function is `Z = 47104`. Local gauge invariance is verified on all 4096 configurations against 16 deterministic gauge maps, and a corrupted orientation `a b c d^{-1}` produces an explicit gauge-breaking witness. Total for this finite-lattice/finite-group certificate: **55 checks passed, 0 failed**.

**Exact rational divergence/contact algebra.** Exact rational arithmetic verifies `(∇χ)^T = Sym ∇χ − Skew ∇χ` on all 16 matrix units and 40 seeded rational 4×4 matrices, the contact identity `K_cal(A^T) = K_cal(Sym A) + K_cal(−Skew A)` with `K = −K_cal|_{so(4)}` on 20 seeded matrices, the exact symbolic four-variable polynomial divergence identity `div(χf) = (div χ)f + χ·∇f` for a nontrivial compact-support-type profile and test, a nonzero wrong-contraction witness, and symmetric/skew coefficient checks. Total: **264 checks passed, 0 failed**.

## 5. Corruption controls and rerun manifest

Twenty-nine deterministic mutations were injected into disposable corpus copies or in-memory objects and all **29 of 29** were rejected for the intended reason: 14 source-pin mutations (byte changes, phrase changes such as one to two frame insertions, deletion of the contact clause, input-label changes, scalar-to-vector scope edit, kill-predicate edit, bundle/rule edits, fake Lean entry, Lean bridge-to-built edit, `sorry` injection, anchor and verdict edits), 2 premise-source mutations, 4 premise-closure logic mutations, 5 lattice/group mutations, 2 rational-algebra mutations, 1 manifest-hash tamper, and 1 frozen lane-snapshot tamper. Original files are never modified and temporary copies are deleted.

In addition, 45 stable accepted lane reports, logs, errata, JSON/Lean support files and manifest artifacts were frozen as SHA-256-pinned snapshots (size and hash checked, reports token-checked); the campaign lead's live narrative draft is explicitly informational and unpinned, and a tampered snapshot copy is rejected by the corruption control.

The whole audit is pure Python 3 standard library, deterministic, local and network-free. A single runner repeats the four core stages for a deterministic hash comparison, verifies the frozen lane pin set, runs the corruption controls, and writes a manifest pinning all scripts, outputs, logs, frozen snapshots and the 15 source files. Final totals across stages: **770 checks passed, 0 failed**, plus 29/29 corruption detections; final manifest SHA-256 `f0afb4131d1f89aa288c42a50148f7a55e24f90a610b7cd686d757cfb51af4e2`.

## 6. Scope and open status

The audited statement is the printed assumption of clause (iii): for every `n ≥ 1`, every compactly supported vector field `χ` and every compactly supported test `f` on non-coinciding configurations, the Ward identity holds with the non-coinciding domain and the contact of the stress-tensor theorem in the frame slot, on lists of one frame insertion and copies of the scalar curvature density. All source pins, graph replays, finite-lattice/group certificates, algebra checks and corruption controls support source fidelity and reproducibility only. The frame-list Ward hypothesis itself, together with the two-frame Schwinger-Dyson condition, the annular condition on frame lists and the remaining construction inputs, remains **open** for actual 4D SU(2) Wilson theory, as do existence, mass gap and the Clay problem.

## 7. One-line summary

A clean-room reproducibility audit pins the exact source lines and printed hypotheses of the frame-list Ward-identity assumption, shows that none of its 13 premises follows from the increment-birth input alone, certifies exact finite-lattice Ward/integration-by-parts and finite-group checks with exact arithmetic, and verifies that 29 deliberately corrupted inputs are all rejected, while the actual 4D SU(2) Wilson Ward identity remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
