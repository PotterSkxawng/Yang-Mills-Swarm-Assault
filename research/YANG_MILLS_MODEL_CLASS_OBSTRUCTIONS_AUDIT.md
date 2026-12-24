# Adversarial Audit of Exact-RG and Constructive-Route Obstructions for 4D SU(2) Wilson Yang-Mills

**Scope:** Independent exact audit of the exact-RG/tensor-network/block-spin and constructive-QFT/reflection-positivity model-class obstructions for 4D SU(2) Wilson lattice gauge theory. **Actual 4D SU(2) Wilson existence, continuum limit, mass gap, and the Clay problem remain OPEN.** All audited theorems below are exact finite-series, finite-dimensional, or abstract model-class statements, not actual-Wilson theorems.

## 1. Exact-RG model-class obstructions survive

**2D decimation non-closure (`PROVED`, 2D SU(2) model).** Integrating the shared link of two adjacent 2D SU(2) Wilson plaquettes gives a class weight whose character coefficients do not close on the single-coupling Wilson family. With `c_n(x)=(n+1)I_{n+1}(2x)/x` (`n=2j`, `d_n=n+1`) and `b_j=c_j^2/d_j`, matching the fundamental ratio fixes `y(x)` uniquely as a formal series, and the adjoint ratio disagrees first at order `x^4`:

- `b_{1/2}/b_0 = x^2/2 - x^4/6 + x^6/18 - 13x^8/720 + ...`
- `y(x) = x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + 241x^10/11520 - 2809x^12/241920 + ...`
- `b_1/b_0 - c_1(y)/c_0(y) = -x^4/24 + x^6/24 - 161x^8/5760 + 23x^10/1440 + ...`
- `b_{3/2}/b_0 - c_{3/2}(y)/c_0(y) = -x^6/72 + x^8/60 - 71x^10/5400 + ...`

The fusion identity `sum_n c_n(x)^2 = c_0(2x)` was independently verified through degree 24. The theorem is for real `y` and small `x>0`; it is not a 4D Wilson no-go.

**All-`N` single-plaquette exponential closure obstruction (`PROVED`, finite-`N` leading `t`-weight model class).** Let `C(z) = _0F_3(;2,2,2;z) = sum_k z^k/[k!((k+1)!)^3]` and `log C(z)=sum_{n>=1} mu_n z^n`. Then `mu_n != 0` for every `n>=1` with sign `(-1)^{n+1}`; the first values are

`mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`.

Consequently, for every finite `N>=1`, no positive single-plaquette exponential law `q ∝ exp(sum_{k=1}^N lambda_k chi_k)` reproduces the exact one-step blocked 4D SU(2) Wilson marginal through order `t^{4(N+1)}`; the leading mismatch is `-mu_{N+1}`. Independent checks confirmed the constants, the alternating signs through `n=40`, the analytic zero-isolation constants (`|P_10|` grid minimum `0.826109644`, Rouché lower bound `0.596270323`, Taylor tail `2.226042e-15`, tail-ratio bound `0.363413<1` at `n=3`). Scope: the theorem does not rule out nonlocal, growing-cutoff, or non-Wilson coarse laws, finite-beta landing, or actual-Wilson estimates.

## 2. Correction to a tensor-network cut-rank claim

For the one-step blocked single-plaquette marginal expanded in SU(2) characters normalized by `chi_n(I)=n+1` (spin `n/2`), the leading coefficient at order `t^{4n}` is `c_n=1/[n!((n+1)!)^3]>0`. Across a **contiguous** bipartition of the four boundary links (for example `{U1,U2}|{U3,U4}`), the exact matrix-coefficient rank of the `chi_n` block is `d_n^2=(n+1)^2`, not `(2n+1)^2` (which would use spin index `j=n` instead of `j=n/2`). Hence matching levels `0..N` forces the truncated boundary kernel to have rank

`S_N^* = sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6 = 1,5,14,30,55,91,140,...`

A claimed formula `(N+1)(2N+1)(2N+3)/3` (`1,10,35,84,...`) overcounts by `2(2N+1)/(N+2)` (2x at `N=1`, tending to 4x); the first discrepancy is `S_1=5` versus claimed 10. In the formal `t`-adic truncation modulo `t^{4N+2}`, any separable boundary representation with total cut dimension `D<S_N^*` cannot match the blocked marginal through level `N`, and exact all-order matching requires unbounded cut rank on this boundary kernel. Three precision points: the rank is `d_n^2` for a contiguous cut but `d_n^4` for a crossing cut `{U1,U3}|{U2,U4}` (the minimum of the two is `d_n^2`, so the lower bound survives and crossing cuts give a stronger bound); the rank statement is a truncated-series statement, since the full fixed-`t` kernel has nonzero coefficients at every level; and the character coefficient of a normalized class density is `m_n=c_n t^{4n}+...` itself, so introducing a factor `1/d_n` requires an explicit alternative normalization and is harmless to the nonzero/rank conclusion.

## 3. Local seam tensor: index-pairing erratum with surviving sign obstruction

For `T^{efgh}_{abcd} = ∫ U_ab U_cd U^{-1}_{ef} U^{-1}_{gh} dU` on SU(2), the displayed decomposition `T=P0⊗P0+(1/3)P1⊗P1` with `P0((a,c),(e,g))=1/2 eps_ac eps_eg` does not match the exact Haar integral as indexed: 36 of 256 entries disagree (for example `(a,b,c,d,e,f,g,h)=(0,0,0,1,0,0,0,1)` has exact value `0` but displayed value `1/6`). Since `U^{-1}_{ef}=conj(U_{fe})`, the exact identity pairs `(a,c)` with `(f,h)` and `(b,d)` with `(e,g)`, equivalently applying the swap `(e,f,g,h)->(f,e,h,g)`. With that correction all 256 entries match the exact SU(2) Haar integral (computed from `S^3` fourth moments), and the four δ/ε pairing coefficients remain

`(+1/3, +1/3, -1/6, -1/6)`, trace `4`, spin-channel spectrum `{1, 1/3}`.

Thus the class-qualified local sign obstruction survives: no nonnegative local δ/ε pairing/loop gas represents SU(2) Wilson at positive coupling. The K5 nonorientable square-complex amplitude `-1/256` (leading `-beta^5/8192`) and the finite lattice-embeddable positivity tables are unaffected. The original 256-entry certificate compared the δ/ε expression against itself; the exact Haar-integral check above closes that verification gap.

## 4. Constructive-route abstract obstructions and scope

For the reflection-positive generalized Gaussian family, the exact leakage at `rho=1/16`, `a=1` is

`kappa(1/16,1) = a^2(1-rho)^2(1+2a) / [(1+a(2-rho))(1+a(2-rho)+2a^2(1-rho))] = 675/3619 = 0.1865156...`,

which exceeds the sharp 1D product-Gaussian `n=2` value `1/71` by `13.2426x` and exceeds `1/(2n'^2)` for every `n>=2` (maximum at `n=2`: `1/32`). This is a counterexample only to proofs using abstract PSD/RP/block-form data, not to a local geometric Wilson inequality; actual-Wilson reflection positivity/constructive estimates are not refuted.

Independent audit script: pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, no file reads: **43 PASS / 0 FAIL**. Seed certificate reruns: **141, 12701, 30, 24, 84 PASS / 0 FAIL** respectively. **Labels:** exact-RG and constructive-route model-class obstructions `PROVED`; seam-tensor index pairing and character-rank normalization `ERRATUM` (conclusions survive corrected); actual 4D SU(2) Wilson / Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
