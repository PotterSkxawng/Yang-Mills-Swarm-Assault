# Exact weight-6 channel multiplicity, explicit first-order stress-channel witness, and corrected floor boundary for the Yang-Mills increment-birth input

**One-line summary.** Exact finite-tensor, polynomial-jet and rational-sum computations certify the actual weight-6 Yang-Mills dictionary (`dim V_6=500`) with first-order dimension-6 channel multiplicity `889=36+473+380>0` and an explicit nonzero channel witness (`240`), while exact rational sums fix the full-source boundary at `sigma_fixed(kappa,theta)=max(1,kappa)-theta`, threshold `kappa<2` at `theta=0` (the older `sigma=1+kappa, kappa<1` reading is refuted), show that removing only the `d_C=6` channel is power-neutral, and leave the actual 4D SU(2) Wilson increment-birth input open.

## Scope

All non-open statements below are exact finite representation theory over the 384-element hyperoctahedral group `B_4`, exact integer polynomial-jet calculus on linear `su(2)` connections, and exact rational channel algebra. No actual 4D SU(2) Wilson OPE coefficient, coincident subtraction, density floor, Ward identity, reconstruction, mass gap, or Clay problem is proved or refuted. `(I2)`/`(IB)` of Smith's conditional existence theorem (manuscript Zenodo `24094979`, CC-BY-4.0) remains **OPEN**; finite, kinematic or conditional results do not discharge it. `L` is a fixed structural parameter; constants are uniform only in the step index, depth and lattice volume.

## 1. Actual weight-6 dictionary and first-order multiplicity

The actual gauge-invariant weight-6 local-polynomial dictionary is

`V_6 = Λ³(L₂) ⊕ (L₂ ⊗ J₄) ⊕ Sym²(DF)`,  `L₂=Λ²R⁴`, `DF=(R⁴⊗L₂)/Λ³R⁴`, `J₄=(Sym²R⁴⊗L₂)/R`,

with dimensions `20 + 6·45 + 210 = 500` (`dim DF=20`, `dim J₄=45`). The Bianchi subspace has exact rational rank `4` in `R⁴⊗L₂`, and the differentiated-Bianchi relation subspace `R` has exact rational rank `15` in `Sym²R⁴⊗L₂`; both are verified invariant under all 384 signed permutation matrices. Exact character sums over all 384 elements give the character histogram `{500:2, 20:42, 12:32, 8:24, 2:64, 0:208, −20:12}` and the exact multiplicities, with `S_m = Sym^m R⁴ ⊗ R⁴ ⊗ V₄` and `V₄=Sym²(L₂)`,

`Hom_{B4}(S_m,V_6) = (0, 889, 0, 4413, 0, 12326, 0, 26374, 0)` for `m=0..8`.

In particular the first-order `m=1, w=6, d_C=6` channel space has dimension **`889 = 36 + 473 + 380 > 0`** across `Λ³(L₂)`, `L₂⊗J₄`, and `Sym²(DF)`. The ambient `1373 = 36+632+705` and the bosonic/reduced ambient `1048 = 36+632+380` are **not** the actual multiplicity. Refined continuous-group multiplicities are `234` for `SO(4)` and `120` for `O(4)` (`120 ≤ 234 ≤ 889`). Controls: `Hom(S₁,1)=3`, `Hom(S₁,V₄)=40`, `Hom(S₁,L₂)=11`, `Hom(S₁,V₅)=0`, order-zero `Hom(R⁴⊗V₄,V₆)=0`, `Hom(R⁴⊗V₄,V₅)=53`, `Hom(1,V₆)=6`.

## 2. Explicit first-order stress-channel witness

For `O_{μν}=Σ_{ρσ}⟨F_{μρ}, D_ν D_σ F_{ρσ}⟩` and `A_{μν}=O_{μν}−O_{νμ}`, exact integer polynomial-jet calculus on the linear `su(2)` connection `A_μ(x)=Σ_i M_{μ i} x_i` with

```
M = [[(-1, 3, 0), (-2, -3, -2), (-3, 0, -2), (-3, -2, 1)],
     [(-3, -2, 2), (1, -2, -3), (2, 2, -3), (1, 1, 1)],
     [(-2, 0, -1), (3, -2, 1), (-1, -1, 1), (-2, -3, -2)],
     [(2, 1, -1), (-3, -2, -1), (-3, 3, 3), (0, 1, 0)]]
```

gives

`(A_{01}, A_{02}, A_{03}, A_{12}, A_{13}, A_{23}) = (40, -399, -251, -61, 106, 124) ≠ 0`.

The zero connection gives zero, and a one-entry perturbation changes the output. The map `A: Λ²R⁴ → V_6` is `B4`-equivariant, verified on all 384 signed permutations. For `T_w` with `(T_w)_{01}=1` and the invariant metric `g=Σ_A e_A⊗e_A`, the explicit channel map `Φ(T_w⊗g)=ℓ(g)Σ_{α<ν}((T_w)_{αν}−(T_w)_{να})A_{αν}=6A_{01}=240` is nonzero. On the constant-curvature witness `F_{01}=(1,0,0)`, `F_{12}=(0,1,0)`, `F_{02}=(0,0,-1)`, the scalar words are `A₄=Σ⟨F,F⟩=3`, `C₆=Σ⟨[F,F],F⟩=6`, and `B=6`; hence explicit nonzero even-weight first-order channels exist at every even `d≥6`.

## 3. Exact channel theorem and adjudication of the boundary

With `a=L^{-N}`, `s_j=aL^j`, Taylor order `m`, residual weight `w`, channel dimension `d`, floor exponent `kappa ≥ 0`, damping `theta ≥ 0` and log power `P`,

`Raw_m(w,d;kappa,theta,P) = C_d a^{w−7+theta} L^m Σ_{j=0}^{N−1} s_j^{m+d−w−kappa}(1+log(1/s_j))^P`.

For `P=0` and `p=m+d−w−kappa`, the exact sum is `(1−a^p)/(L^p−1)` for `p≠0` and `N` for `p=0`; hence

`sigma_m(w,d;kappa,theta) = max(7−w−theta, 7−m−d+kappa−theta)`,

with a critical logarithm iff `m+d=w+kappa`. The `m=0`-dropped formula `max(7−w−theta,7−d+kappa−theta)` overstates first-order channels by one power. The exact per-step `(IB_eta)` tolerance is `kappa+eta ≤ m+d−5+theta` (some `eta∈(0,1)` exists iff `kappa < m+d−5+theta`; endpoint log closed iff net log power `≤0`).

For the full parity-truncated Ward source (`m=0,1,2`, weights `w=7,6,7`, allowed dimensions `{0}∪{d≥4}` with `d≡m+1 (mod 2)`) after exact removal of `{0,4,5}`, the retained worst exponent is

`sigma_fixed(kappa,theta) = max(1,kappa) − theta`;   at `theta=0`, `sigma_fixed(kappa) = max(1,kappa)`.

Thus the exact threshold is **`kappa<2`** and **`eta_max = min(1, 2−max(1,kappa))`**; `kappa<1` is only a sufficient subrange. The worst channels at `theta=0` are `(m=1,w=6,d=6)` and `(m=0,w=7,d=7)`, both with tolerance `kappa+eta≤2`.

**Refutation of the stale `sigma=1+kappa, kappa<1` boundary.** At `kappa=3/2`, `m=1,w=6,d=6`, `L=16`, exact summation gives `Raw_1=(64/3)(a^{−3/2}−a^{−1})`; `a^{3/2}Raw_1=(64/3)(1−a^{1/2})` is bounded nonzero (true `sigma=3/2<2`), while `a^{5/2}Raw_1→0` (the stale `m=0`-dropped formula gives `5/2`). With `eta=1/4`, `kappa+eta=7/4≤2` and the per-step factor `Q_j=16·2^{j−N}` has exact supremum `8=L^{3/4}` for every `N`; the stale `kappa<1` criterion wrongly rejects this admissible point.

**Role of `d_C=6` and whole `m=1`.** Removing only `(m=1,d=6)` is power-neutral: `sigma_fixed=max(1,kappa)−theta` is unchanged because first-order even `d≥8` supplies `1−theta` and `(m=0,d=7)` supplies `kappa−theta`. Removing the whole `m=1` order lowers the raw exponent to `kappa−theta` (critical logarithm at `kappa=0,theta=0`), but the threshold stays `kappa<2` through `(m=0,d=7)`. At `kappa=2`, `eta_max=0`; the boundary is genuinely excluded (e.g. `R_0(eta=1/10,L=2,N=2000,K=5)>10^{40}` by exact integer bounds). Unique inclusion-minimal subtraction within `{0,4,5}` is `{0,4,5}` (connected `{4,5}`), dimensions `142` (`141` connected). The exact first-order `d_C=6` raw factor is `Raw_1=a^{−1}L(1−a)/(L−1)`; after the `a²` Ward prefactor, `a·Raw_1=L(1−a)/(L−1)→L/(L−1)` is log-free (`sigma=1`).

## 4. Kill-test adjudication

The channel-vanishing/Hom-mis-multiplication branch does not fire: the actual multiplicity is `889>0` and the explicit channel witness `A=(40,−399,−251,−61,106,124)`, `Φ=240`, `C₆=6` are nonzero; `d_C=6` removal alone is power-neutral. No proof of the actual-Wilson Ward/increment-birth identity is obtained; the minimal missing lemma remains the residual `R_ν`-frame OPE with uniform remainder, exact coincident subtraction of all `d_C≤5` channels (`{0,4,5}`, dimension `142`/`141`), and post-subtraction `sigma<2` (equivalently floor `kappa_eff<2` with net-log endpoint rule). The stale `sigma=1+kappa, kappa<1` boundary is deleted as a spurious requirement rather than converted into a closure claim. Actual 4D SU(2) Wilson `(I2)` remains **OPEN**.

## 5. Reproducibility

The exact certificate runs in pure Python 3 standard library, is deterministic and offline, completes in about two seconds, and reports **49/49 checks passed, 0 failed**, with **69/69 deliberate semantic corruptions rejected** (ambient/bosonic multiplicity swaps, zeroed witness components, old threshold/sigma strings, promoted-scope flags, and related mutations) and certificate core SHA-256 `e8f7b25043a46d53eef7748ed5da895acd4e8f937c29771e2b30a283dc4cc77f`. The computation reconstructs `B4` from the defining signed permutations, builds the dictionary representations, Bianchi and differentiated-Bianchi quotient traces from tensor bases, evaluates the polynomial-jet witness, and verifies the channel-sum algebra on exact rational grids. Independent checks are finite/exact; they do not claim actual-Wilson analytic estimates.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
