# Exact toron zero modes and the failure of isolated-saddle one-loop weak-coupling expansions for finite-volume 4D SU(2) Wilson theory

## Summary

On the actual finite periodic four-dimensional SU(2) Wilson lattice torus `Λ_L=(Z/LZ)^4` (`L≥2`), we establish three exact finite-lattice theorems and one method-class obstruction:

1. **Flat-connection/toron manifold.** Zero-action configurations are exactly flat connections. Every flat configuration is gauge-equivalent to a constant commuting quadruple `(h_0,h_1,h_2,h_3)∈SU(2)^4`; modulo gauge the toron moduli space is `T^4/Z_2` (simultaneous angle inversion). Through every flat configuration passes a four-real-parameter family of zero-action configurations, so no zero-action configuration is isolated.
2. **Exact Hessian.** At the trivial connection the Hessian of the Wilson action on the `12L^4` real link directions has exact positive spectrum `λ_k=4Σ_{μ=1}^4 sin²(π k_μ/L)` with multiplicity `9` over nonzero Fourier modes `k∈(Z/LZ)^4\{0}`. Hence there are `9(L^4−1)` positive modes and exact nullity `3L^4+9=(3L^4−3)_{\text{gauge}}+12_{\text{harmonic constant}}`. The exact positive-mode determinant is `D_L=∏_{k≠0}λ_k^9`, with `D_2=2^{342}3^{36}`, `D_3=2^{504}3^{1008}`, `D_4=2^{4086}3^{756}5^{504}7^{72}`. At a generic constant commuting toron the nullity is exactly `3L^4+3` (`3L^4−1` gauge orbit plus `4` toron moduli), so six previously extra-zero constant modes acquire positive quadratic curvature.
3. **Exact quartic normal form on constant links.** On the 12-dimensional constant-link slice,
   `E_const=L^4Σ_{μ<ν}(1−½Re tr[U_μ,U_ν])`. With `U_μ=exp(i a_μ·σ)`,
   `E_const=2L^4Σ_{μ<ν}|a_μ×a_ν|²+O(|a|^6)`.
   The quadratic term vanishes identically; the leading quartic form is nonnegative and vanishes exactly on the 6-dimensional collinear/commuting cone `a_μ=θ_μ n` (`θ∈R^4`, `n∈S²`) and is strictly positive on the 6-dimensional transverse complement. At the trivial connection the six non-collinear constant directions are lifted only quartically, not quadratically.
4. **Obstruction to isolated-saddle one-loop weak-coupling expansions.** The gauge-fixed Hessian at the trivial connection is singular (`det' H=0`; 12 extra zero modes beyond gauge). The four toron moduli are exactly flat and unsuppressed by any power of `β`. In the constant-link slice the six transverse coordinates around the trivial connection have quartic local measure scaling `β^{-6/4}=β^{-3/2}`, not the Gaussian `β^{-6/2}=β^{-3}`. Thus a valid semiclassical/toron treatment must integrate toron collective coordinates and a non-Gaussian quartic constant-mode sector; the textbook isolated-saddle one-loop formula does not exist.

**Scope.** Theorems 1-3 are exact statements about the actual finite-volume 4D SU(2) Wilson action. The last item is a method-class obstruction to isolated-saddle one-loop weak-coupling expansions, not a no-go for toron-improved nonperturbative methods and not a statement about the continuum limit, mass gap, confinement, or the Clay problem. Those remain open.

---

## 1. Setting and flat-connection classification

Let `Λ_L=(Z/LZ)^4`, `L≥2`, links `U_μ(x)∈SU(2)` with normalized Haar measure. Plaquette holonomy:
\[
U_{x,\mu\nu}=U_\mu(x)U_\nu(x+\hat\mu)U_\mu(x+\hat\nu)^{-1}U_\nu(x)^{-1}.
\]
The Wilson action and Gibbs measure are
\[
E(U)=\sum_x\sum_{\mu<\nu}\Bigl(1-\frac12\operatorname{Re}\operatorname{tr}U_{x,\mu\nu}\Bigr)\ge0,
\qquad d\mu_{L,\beta}(U)=Z_{L,\beta}^{-1}e^{-\beta E(U)}\prod_e dU_e .
\tag{1.1}
\]
For `U∈SU(2)`, `1−½Re tr U=1−cos θ_U∈[0,2]`, zero iff `U=I`.

**Theorem 1.** (i) `E(U)=0` iff every plaquette holonomy equals `I`. (ii) Every zero-action configuration is gauge-equivalent to constant links `U_μ(x)=h_μ` with pairwise commuting `h_0,h_1,h_2,h_3∈SU(2)`. (iii) Every constant commuting tuple has zero action; all such tuples lie in a common maximal torus `T≅U(1)`, and modulo conjugation and Weyl inversion `θ↦−θ` the toron moduli space is `T^4/Z_2`. (iv) Multiplication by arbitrary commuting torus holonomies gives a four-real-parameter zero-action family through every flat configuration; hence no flat configuration is isolated.

*Proof.* (i) Each summand in (1.1) is nonnegative and vanishes iff its plaquette holonomy is `I`. (ii) Zero curvature makes parallel transport along contractible paths path-independent, so on the universal cover there are `g(x)∈SU(2)` and constant `h_μ` with `U_μ(x)=g(x)^{-1}h_μ g(x+\hat\mu)`; flatness around the fundamental cycles gives `[h_μ,h_ν]=I`. (iii) Conversely a gauge transform of constant commuting holonomies is flat. A noncentral `h_0` has centralizer equal to a maximal torus, forcing all `h_ν` into that torus; if `h_0=±I`, use the first noncentral `h_ν` or note all `h_μ∈{±I}` lie in every torus. Angles are modulo the Weyl group `Z_2`, giving `T^4/Z_2`. (iv) The common torus is closed under multiplication. ∎

Exact checks use rational Pythagorean toron quaternions `(cos θ, sin θ n)` on a common axis: all six pairwise commutators are exactly identity; the noncommuting rational pair `(3/5,4/5,0,0)` and `(3/5,0,4/5,0)` has exact commutator action density `512/625>0`; toron products stay unit-norm and commute.

---

## 2. Exact Hessian spectrum

Expand links near the identity: `U_e=exp(iA_e)`, `A_e=a_e·σ`, `a_e∈R^3`. The quadratic Wilson action is
\[
E^{(2)}(A)=\frac12\sum_{x,\mu<\nu}|(\delta A)_{x,\mu\nu}|^2,
\qquad
(\delta A)_{x,\mu\nu}=A_\mu(x)+A_\nu(x+\hat\mu)-A_\mu(x+\hat\nu)-A_\nu(x).
\tag{2.1}
\]
For a Fourier mode `A_μ(x)=a_μ e^{ik·x}`, `k_μ=2π m_μ/L`, set `z_μ=1−e^{ik_\mu}`. Then `(\delta A)_{\mu\nu}=e^{ik·x}(z_ν a_μ−z_μ a_ν)` and
\[
\sum_{\mu<\nu}|z_\nu a_\mu-z_\mu a_\nu|^2=|z|^2|a|^2-|z^*\cdot a|^2,
\qquad
\lambda_k=|z|^2=4\sum_{\mu=1}^4\sin^2\frac{\pi m_\mu}{L}.
\tag{2.2}
\]
Thus on each complexified nonzero mode,
\[
E_k^{(2)}(a)=\frac12\bigl(\lambda_k|a|^2-|z^*\cdot a|^2\bigr).
\tag{2.3}
\]
For `k≠0`, `λ_k>0` and `z≠0`: one longitudinal direction per color is pure gauge; the three transverse polarizations per color give `9` Hessian eigenvalues `λ_k`. On the real link space `R^{12L^4}` this gives `9(L^4−1)` positive eigenvalues and nullity
\[
12L^4-9(L^4-1)=3L^4+9=(3L^4-3)_{\text{gauge}}+12_{\text{constant Lie-algebra 1-cochains}}.
\tag{2.4}
\]
The exact positive determinant is
\[
D_L=\prod_{k\ne0}\lambda_k^9
=\prod_{m\in(\mathbb Z/L\mathbb Z)^4\setminus\{0\}}
\left(4\sum_{\mu=1}^4\sin^2\frac{\pi m_\mu}{L}\right)^9.
\tag{2.5}
\]

Exact table:

| `L` | `λ_k` multiplicities (including multiplicity 9) | nullity `3L^4+9` | `D_L` prime factorization |
|---:|---|---:|---|
| 2 | `4:36, 8:54, 12:36, 16:9` | 57 | `2^{342} 3^{36}` |
| 3 | `3:72, 6:216, 9:288, 12:144` | 252 | `2^{504} 3^{1008}` |
| 4 | `2:72, 4:252, 6:504, 8:630, 10:504, 12:252, 14:72, 16:9` | 777 | `2^{4086} 3^{756} 5^{504} 7^{72}` |
| 6 | `1:72, 2:216, …, 15:72, 16:9` | 3897 | `2^{10710} 3^{5004} 5^{2376} 7^{1584} 11^{1080} 13^{360}` |

For `L=2`, `D_2=2^{342}3^{36}` equals `1344694680942195391105047687524590055118280789785745900184129872885976300066318859622603106995865806464608757611268931584`. For `L=3`, `D_3=2^{504}3^{1008}`. Exact integer `D_4` is printed by the check script.

Independent exact verification on `L=2`: for a sparse 8-link integer perturbation, direct truncated-quaternion expansion of all 96 plaquettes gives `[t^2]E=177`, equal to `½Σ_p|F_p|²=177`; for `k=(0,0,0,1)`, `z=(0,0,0,2)`, transverse `a=(1,2,3,0)`, `Σ_{μ<ν}|z_ν a_μ−z_μ a_ν|²=56=4·|a|²`, while longitudinal `a=z` gives `0`.

### Generic torons

At a constant toron `U_μ(x)=h_μ=exp(iθ_μσ_3)` with generic angles, the kernel of the linearized curvature operator is the pure-gauge orbit plus twisted cohomology: `ker d_1=im d_0⊕H^1(T^4;ad P_h)`. Generic holonomy fixes only the Cartan subalgebra (dimension `1`), so `dim im d_0=3L^4−1`. The trivial Cartan line bundle contributes `4` harmonic 1-forms; for generic angles the two charged eigenbundles have no unit-modulus holonomy around any cycle and contribute no harmonic twisted 1-forms. Hence `dim ker d_1=3L^4+3`: `3L^4−1` gauge plus `4` physical toron moduli, leaving `9L^4−3` positive directions. Exactly six of the twelve harmonic constant modes present at the trivial connection acquire positive quadratic curvature.

---

## 3. Constant-link action and quartic normal form

On the constant-link subspace `U_μ(x)=U_μ` for all `x`, every pair `μ<ν` contributes the same commutator holonomy at all `L^4` sites:
\[
E_{\mathrm{const}}(U_0,\dots,U_3)
=L^4\sum_{0\le\mu<\nu\le3}\left(1-\frac12\operatorname{Re}\operatorname{tr}[U_\mu,U_\nu]\right).
\tag{3.1}
\]

**Lemma 3.1.** For `U=e^{ia·σ}`, `V=e^{ib·σ}`,
\[
1-\frac12\operatorname{Re}\operatorname{tr}[U,V]=2\,|a\times b|^2+O(|a,b|^6).
\tag{3.2}
\]

*Proof.* By Baker-Campbell-Hausdorff, `UVU^{-1}V^{-1}=exp(iC)` with `C=−[A,B]+O(3)`, `A=a·σ`, `B=b·σ`. Since `[a·σ,b·σ]=2i(a×b)·σ`, `|C|=2|a×b|+O(3)`. As `½tr exp(iC)=cos|C|`, `1−cos|C|=½|C|²+O(|C|^4)=2|a×b|²+O(|a,b|^6)`. The expansion along `(ta,tb)` is even in `t`, so no odd powers occur. ∎

**Theorem 3.** With `U_μ=exp(i a_μ·σ)` and `a=(a_0,a_1,a_2,a_3)∈(R^3)^4`,
\[
E_{\mathrm{const}}(a)=2L^4\sum_{0\le\mu<\nu\le3}|a_\mu\times a_\nu|^2+O(|a|^6)=:Q(a)+O(|a|^6).
\tag{3.3}
\]
The quartic form `Q` is nonnegative and
\[
Q(a)=0\iff a_0,a_1,a_2,a_3\text{ are pairwise collinear}
\iff a_\mu=\theta_\mu n,\quad \theta_\mu\in\mathbb R,\ n\in S^2,
\tag{3.4}
\]
a 6-dimensional cone in `R^{12}` (four lengths plus direction on `S²`, apex included). The complement has dimension `6`, and `Q` is positive and homogeneous of degree 4 there. At the trivial connection all 12 constant link modes have zero quadratic action: the six collinear-cone directions are flat to leading quartic order (four physical toron moduli and two common-direction/gauge orientations), while the other six transverse constant directions are lifted only quartically.

*Proof.* Insert (3.2) into (3.1). A cross product vanishes iff the vectors are collinear; if all six cross products vanish, all four vectors lie on a single line through the origin. The set `{θ_μ n}` has dimension `4+2=6`. Homogeneity and positivity on the complement are immediate. ∎

Exact checks: truncated quaternion series for several rational vector pairs confirm zero constant and quadratic terms and exact quartic coefficient `2|a×b|²`. For `a=(1,0,0)`, `b=(0,1,0)`, the series is `2t^4−(4/3)t^6+(2/5)t^8+O(t^{10})`. Collinear `(3,4,0),(6,8,0)` has zero action series through order 8; noncommuting rational torons have exact action `512/625`. Exact checks confirm `Q=0` on a collinear four-tuple, `Q>0` on a noncollinear four-tuple, and quartic homogeneity.

---

## 4. Obstruction to isolated-saddle one-loop weak-coupling expansions

1. **Singular gauge-fixed Hessian.** After removing the `3L^4−3` pure-gauge directions at `U=I`, the Hessian still has `12` zero eigenvalues, so `det' H=0`. The textbook nondegenerate one-loop formula `Z^{(1)}∝β^{-N_+/2}(\det'H)^{-1/2}` does not exist; the positive-mode determinant `D_L=∏_{k≠0}λ_k^9` is finite only after discarding the 12 extra zero modes.
2. **Unsuppressed toron moduli.** Four of the zero directions extend to exact zero-action toron families for all angles (Theorem 1). The toron moduli space `T^4/Z_2` has finite nonzero volume and is not localized by any power of `β`; these collective coordinates must be integrated exactly, not treated as Gaussian `β^{-1/2}` fluctuations.
3. **Non-Gaussian quartic sector.** In the 12-dimensional constant-link slice, the action on the six transverse directions to the collinear cone begins at quartic order. Under `a=β^{-1/4}x`, `βQ(a)=Q(x)` is `β`-independent and the local measure scales as `d^6a=β^{-6/4}d^6x=β^{-3/2}d^6x`, whereas six Gaussian zero modes would give `β^{-6/2}=β^{-3}`.

**Conclusion.** Any weak-coupling/toron derivation that linearizes the Wilson action around the trivial connection and applies a nondegenerate one-loop determinant is invalid on a finite four-torus for two independent exact reasons: 12 extra harmonic constant zero modes after gauge fixing, and a non-Gaussian constant-mode sector with four exactly flat toron coordinates and six quartically lifted transverse coordinates. A valid toron route must keep the four toron collective coordinates exactly, perform the quartic constant-mode integral, and couple them to the `9(L^4−1)` positive lattice modes at the trivial connection (or `9L^4−3` around a generic toron). This does not rule out a correctly implemented toron-improved semiclassical expansion, instanton/dual methods, or resummed weak-coupling methods; it identifies the exact collective-coordinate/non-Gaussian problem they must solve.

---

## 5. Scope and open problems

The lattice theorems concern the actual finite-volume 4D SU(2) Wilson action. Theorem 3 restricts to the constant-link subspace, an exact subset of actual link configurations; the Hessian theorems concern flat configurations. The obstruction is method-class for isolated-saddle one-loop expansions only. It does not prove or refute a mass gap, continuum limit, confinement, or the Clay problem. Open: full finite-volume `β→∞` asymptotic including toron collective coordinates and nonzero modes; the nonperturbative toron effective potential; continuum limit along `β→∞` with growing volume; actual 4D SU(2) Wilson existence, mass gap, uniqueness, and confinement.

---

## 6. Exact checks and reproducibility

The companion script `checks.py` uses only Python 3 standard library exact `Fraction`/integer arithmetic, is deterministic, reads no files and uses no network. Running `python3 checks.py > checks.log` gives `TOTAL PASS=77 FAIL=0` across:

- exact truncated quaternion commutator-action series on five rational vector pairs (21 checks);
- rational Pythagorean toron commutators, exact noncommuting action `512/625`, product closure (10 checks);
- exact `sin²` tables, mode counts, nullities, total dimensions, determinant products and exact prime factorizations for `L=2,3,4,6` (28 checks);
- direct exact `L=2` quadratic-form and Fourier-symbol checks (4 checks);
- generic-toron nullity arithmetic, quartic scaling exponents, homogeneity, collinear/noncollinear positivity, dimension count (14 checks).

Files: this report, `checks.py`, `checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
