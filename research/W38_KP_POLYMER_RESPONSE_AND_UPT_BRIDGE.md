# Uniform Polymer Response, the Rigorous `(UPT)⇒(R₀)⇒E` Bridge, and Exact Endpoint Certificates

**Label policy:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. Everything about actual 4D SU(2) Wilson lattice Yang-Mills - `(R_p)` for `p<4`, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, and the mass gap - remains **`OPEN`**. No Clay or breakthrough claim is made.

## 0. Summary

1. **Uniform Polymer Response Theorem (`PROVED`).** For translation-invariant intersecting-polymer gases on four-tori in a Kotecký-Preiss (KP) ball \(\|w\|_a\le\theta\le a/2\), the finite-size excess \(G_S(w)=\log Z_{\Lambda_S}(w)-S^4f(w)\) obeys
   \[
   |G_S(w)|\le C_{\mathrm{fin}}(a,\theta)S^4e^{-aS/4},
   \qquad
   |G_S(w_1)-G_S(w_0)|\le C_{\mathrm{resp}}(a,\theta)\,\|w_1-w_0\|_a,
   \]
   uniformly in the torus side \(S\ge2\), with explicit \(C_{\mathrm{resp}}=K(a,\theta)\sup_{S\ge2}S^4e^{-aS/4}\) and \(\sup_{S\ge2}S^4e^{-aS/4}\le\max(16e^{-a/2},(16/a)^4e^{-4})\). This fills the wrapping-polymer Lipschitz step left as a proof sketch in earlier bridge audits.
2. **Bridge theorem (`PROVED-CONDITIONAL`).** A uniform all-torus polymer-tail hypothesis `(UPT)` with KP constants \(a,\theta\le a/2\), activity perturbation norm \(\le C_{\mathrm{act}}x_K\), and \(x_K\le A_0L^{-\gamma K}\) implies `(R_0)` with explicit \(C_0=C_{\mathrm{resp}}C_{\mathrm{act}}A_0\), defect bound \(|D_N-D_K|\le17C_0L^{-\gamma K}\), all-\(s\) transfer at growing boxes, and the seed `E` directly from KP finite-size decay in the coarse side \(M_0=\ell_0L^K\). Actual Wilson `(UPT)` is `OPEN`.
3. **Exact curved-log constants (`PROVED`).** For \(a\ge1,c>0\) and \(w_{a,c}(S)=S^4 2^{-c(\log_2S)^a}\),
   \[
   R(w_{a,c})=2^{4-c},\qquad \|T\|=16+2^{4-c},\qquad
   K(w_{a,c})=\frac1{16}\sum_{i=0}^{\infty}2^{-ci^a}<\infty,
   \]
   attained at \(S=1\); for \(a=1\) this is the power weight \(S^{4-c}\) with \(K=1/(16-2^{4-c})\). For \(0<a<1\), \(K=\infty\). This sharpens the previously known loose upper bound to an equality.
4. **Norm-reading obstruction (`COUNTEREXAMPLE`, abstract positive polymer class).** If the perturbation norm omits the exponential size weight \(e^{a|P|}\), the bridge is false: on \(\Lambda_S\), \(S^3\) disjoint straight-line wrapping polymers of length \(S\) with activity \(S^{-3}\) have \(\sup_x\sum_{P\ni x}|w(P)|=S^{-3}\to0\) yet \(G_S=S^3\log(1+S^{-3})\to1\). The exponential factor in the KP norm is load-bearing.

## 1. Identities and weighted operator background

For \(D_r(S)=16\log Z_r(S)-\log Z_r(2S)\), canonical \(G_r=\log Z_r-F_rS^4=o(S^4)\), and \(\rho_{N,K}=G_N-G_K\),
\[
D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S)=:(T\rho_{N,K})(S).
\]
For positive \(w=(w_j)\) on a dyadic orbit, \(X_w=\{f:\|f\|_w=\sup_j|f_j|/w_j<\infty\}\),
\[
R(w)=\sup_j\frac{w_{j+1}}{w_j},\qquad
K(w)=\sup_j\sum_{m\ge0}16^{-(m+1)}\frac{w_{j+m}}{w_j}.
\]
Then `T` is bounded on \(X_w\) with exact norm \(16+R(w)\) iff \(R(w)<\infty\), and is a bounded bijection iff \(K(w)<\infty\), with exact inverse \(f_j=\sum_{m\ge0}16^{-(m+1)}g_{j+m}\) and norm \(K(w)\) attained at \(g=w\). For \(w_j=2^{pj}\), \(p<4\): \(K=1/(16-2^p)\) and forward/inverse norms \((16+2^p,\,1/(16-2^p))\): \((17,1/15),(18,1/14),(20,1/12),(24,1/8)\). At \(p=4\), the quartic kernel \(cS^4\) is present and a logarithmic loss occurs; no slowly varying or log-power weight restores bounded invertibility. At \(p=4\) the exact log-cross norm is \(\zeta(b)/16\) from \(X_{w^{(b)}}\) to \(X_{w^{(b-1)}}\) for \(b>1\).

## 2. Uniform Polymer Response Theorem

Let \(\Lambda_S=(\mathbb Z/S\mathbb Z)^4\), \(S\ge2\); polymers are nonempty finite connected site sets, incompatible if they intersect. For a compatible activity \(w\), put \(Z_{\Lambda_S}(w)=\sum_{\mathcal C\text{ compatible}}\prod_{P\in\mathcal C}w(P)\), \(f(w)=\lim_{S\to\infty}S^{-4}\log Z_{\Lambda_S}(w)\), \(G_S(w)=\log Z_{\Lambda_S}(w)-S^4f(w)\), and
\[
\|w\|_a=\sup_{x\in\Lambda_S}\sum_{P\ni x}|w(P)|e^{a|P|}.
\]

**KP Cluster Lemma (`PROVED`, standard Kotecký-Preiss expansion with quantitative form).** If \(\|w\|_a\le\theta\le a/2\), the cluster expansion converges absolutely, and there is a finite \(K(a,\theta)\) (explicit convergent rooted tree-graph series) such that for all translation-invariant \(w\) in the ball:
\[
\sum_{\mathcal C\ni P_0}|\Phi(\mathcal C)|\prod_{Q\in\mathcal C\setminus\{P_0\}}|w(Q)|e^{a|Q|}
\le K(a,\theta)e^{a|P_0|},
\qquad
|G_S(w)|\le K(a,\theta)S^4e^{-aS/4}.
\]
*Proof.* Apply KP with parameter \(b=a/2\) to \(\hat w(P)=|w(P)|e^{b|P|}\). For every \(P\),
\[
\sum_{Q\nsim P}\hat w(Q)e^{b|Q|}
=\sum_{Q\nsim P}|w(Q)|e^{a|Q|}
\le |P|\|w\|_a\le\theta|P|\le b|P|.
\]
Hence the tree-graph expansion converges absolutely and yields the anchored bound. A wrapping cluster has total size at least \(S/2\); factoring \(e^{-b\sum|Q|}\le e^{-bS/2}=e^{-aS/4}\) leaves the anchored sum, giving the tail bound. Nonwrapping clusters lift to \(\mathbb Z^4\) and sum to the infinite-volume pressure \(f(w)\). \(\square\)

**Theorem 1 (`PROVED`).** Let \(w_0,w_1\) be translation-invariant activities on \(\Lambda_S\) with \(\|w_t\|_a\le\theta\le a/2\) for \(w_t=(1-t)w_0+tw_1\) and \(\|w_1-w_0\|_a\le\eta\). Then for all \(S\ge2\),
\[
|G_S(w_1)-G_S(w_0)|\le C_{\mathrm{resp}}(a,\theta)\,\eta,
\qquad
C_{\mathrm{resp}}(a,\theta)=K(a,\theta)\max\!\Bigl(16e^{-a/2},\Bigl(\frac{16}{a}\Bigr)^4e^{-4}\Bigr).
\]
*Proof.* Differentiating \(G_S(w_t)\) and using the cluster expansion, each cluster derivative marks one polymer \(P_0\) with \(\delta w(P_0)=w_1(P_0)-w_0(P_0)\). Factoring \(e^{-a(\text{total size})/2}\le e^{-aS/4}\) for wrapping clusters and applying the anchored bound, summing over marked polymers and torus anchors gives
\[
\Bigl|\frac{d}{dt}G_S(w_t)\Bigr|\le |\Lambda_S|\,\|\delta w\|_a\,K(a,\theta)e^{-aS/4}
=K(a,\theta)\eta\,S^4e^{-aS/4}.
\]
Integrate \(t\in[0,1]\) and use \(\sup_{S\ge2}S^4e^{-aS/4}\le\max(16e^{-a/2},(16/a)^4e^{-4})\). \(\square\)

**Action-to-activity bound (`PROVED`).** If potentials \(V,W\) satisfy \(\|V\|_a\le\theta_V\), \(\|W\|_a\le\eta\le1\), and activities are \(w_V(P)=e^{-V(P)}-1\), then \(|V(P)|,|W(P)|\le\theta_V,\eta\) for \(P\ni x\), so
\[
\|w_{V+W}-w_V\|_a\le e^{\theta_V+1}\eta,
\qquad
\|w_{V+W}\|_a,\|w_V\|_a\le e^{\theta_V}\theta_V.
\]
Thus action-norm perturbations convert to activity-norm perturbations with explicit \(C_{\mathrm{act}}=e^{\theta_V+1}\).

## 3. Theorem 2 - Rigorous `(UPT)⇒(R₀)⇒E` quantifiers and constants

Assume `(UPT)` in activity form on every admissible coarse torus \(M=SL^K\): there are \(a>0,\theta\le a/2\) independent of cutoff \(K\), fine depth \(N\ge K\), side \(S\), and tuning, and translation-invariant activities \(w^i_{K,N}\) (\(i=0,1\)) for \(A_K^W\) and \(A_K^W+W_{N,K}\) with \(\|w^i_{K,N}\|_a\le\theta\) and \(\|\delta w_{K,N}\|_a\le C_{\mathrm{act}}x_K\), \(x_K\le A_0L^{-\gamma K}\), \(\gamma=a-\upsilon>0\). Then, with \(C_0=C_{\mathrm{resp}}(a,\theta)C_{\mathrm{act}}A_0\):
1. **`(R₀)`:**
   \[
   \sup_{S,N\ge K}|G_{K,W_{N,K}}(S)-G_K(S)|\le C_{\mathrm{resp}}C_{\mathrm{act}}x_K\le C_0L^{-\gamma K}.
   \]
2. **Defect and all-`s` transfer:** for all \(S\) and \(N\ge K\),
   \[
   |D_N(S)-D_K(S)|\le17C_0L^{-\gamma K},
   \qquad
   |D_N(S_K)-D_K(S_K)|\le17C_0L^{-\gamma K}\quad\text{for every }s\in\mathbb R,
   \]
   on admissible subsequences \(S_K=L^{(s-1)K}\) (no upper bound on \(s\)). Canonical residual follows by the sharp \(p=0\) inverse constant \(1/15\): \(|\rho_{N,K}|\le(17/15)C_0L^{-\gamma K}\).
3. **Seed `E` directly:** fix an admissible \(\ell_0\) and let \(M_0=\ell_0L^K\). Then \(D_K(h;\ell_0)=16G_{M_0}(w_K)-G_{2M_0}(w_K)\) and
   \[
   |D_K(h;\ell_0)|\le17K(a,\theta)M_0^4e^{-aM_0/4}\longrightarrow0\quad(K\to\infty),
   \]
   so \(|D_K(h;\ell_0)|\le2/137\) for all sufficiently large \(K\). Thus `(UPT)⇒E` without `(R₀)`-transfer.
4. **Chain:** `(UPT)⇒(R₀)⇔(R₀^D)⇒transfer⇒E` (and directly `(UPT)⇒E`); `(UPT)` is strictly stronger than fixed-box `(CB0)/(CB1)/(UCA)`.

All statements are `PROVED-CONDITIONAL` on `(UPT)`. For actual 4D SU(2) Wilson, `(UPT)`, `(CB0)/(CB1)`, `(R₀)`, and `E` remain `OPEN`; the proof closes the abstract wrapping-polymer Lipschitz lemma but does not prove `(UPT)`.

## 4. Exact curved-log weights and density-norm counterexample

**Theorem 3 (`PROVED`).** Let \(a\ge1,c>0\), \(w_{a,c}(S)=S^4 2^{-c(\log_2S)^a}\), \(\ell=\log_2S\). Then
\[
R(w_{a,c})=2^{4-c},\qquad \|T\|=16+2^{4-c},\qquad
K(w_{a,c})=\frac1{16}\sum_{i=0}^{\infty}2^{-ci^a}<\infty,
\]
the supremum being attained at \(\ell=0\). *Proof:* convexity/subadditivity of powers gives \((\ell+i)^a-\ell^a\ge i^a\) for \(a\ge1\), with equality at \(\ell=0\), so \(K_S\le\frac1{16}\sum_i2^{-ci^a}\), with equality at \(S=1\); the ratio \(w(2S)/w(S)=16\cdot2^{-c[(\ell+1)^a-\ell^a]}\) is maximized at \(\ell=0\), giving \(R=2^{4-c}\). For \(a=1\), this recovers \(w=S^{4-c}\) and \(K=1/(16-2^{4-c})\). For \(0<a<1\), taking \(\ell=m^2\) gives \((m^2+i)^a-m^{2a}\le1\) for \(0\le i\le m\), hence \(K_\ell\ge(m+1)2^{-c}/16\to\infty\), so \(K=\infty\). Combined with the weighted criterion: \(w_{a,c}\) has bijective, bounded-inverse \(T\) exactly when \(a\ge1\); for \(a>1\) it is super-polynomially below \(S^4\) yet still invertible.

**Proposition 4 (`COUNTEREXAMPLE`, abstract positive polymer class).** On \(\Lambda_S\), take the \(S^3\) disjoint straight-line wrapping polymers \(P_y=\{(x,y):x\in\mathbb Z_S\}\), \(y\in\mathbb Z_S^3\), of size \(S\), with activity \(w(P_y)=z_S=S^{-3}\) and all others zero. Then \(Z=(1+S^{-3})^{S^3}\), \(f=0\), \(G_S=S^3\log(1+S^{-3})\to1\), while the nonexponential density norm \(\sup_x\sum_{P\ni x}|w(P)|=z_S\to0\). The exponential KP norm is \(z_Se^{aS}=S^{-3}e^{aS}\to\infty\) for every \(a>0\), so this example lies outside Theorem 1. Any bridge using only a nonexponential density norm is therefore false.

## 5. Reproducible exact checks

`checks.py` (pure Python 3 stdlib: `fractions`, `decimal`, `math`; deterministic; no file reads) runs **966 PASS / 0 FAIL** and certifies:
- finite-window \(T_J^{-1}\) entries/row sums, quartic kernel, canonical \(p=4\) resonance; exact constants \((17,1/15),\ldots,(24,1/8)\), products \(17/15,9/7,5/3,3\); exact enclosure of \(K(16^j/j!)=e/16\);
- exact curved-log enclosure \(K(w_{2,1})=\frac1{16}\sum 2^{-i^2}\in(0.0977,0.0979)\), superadditivity certificate, \(R=8\), \(a=1\) identity, sqrt-exponent divergence certificate;
- 70-digit certificates for \(\Delta(1)=\log\cosh1-1\in(-0.5662192,-0.5662191)\), \(15|\Delta|\in(8.4932,8.4934)\), \(16|\Delta|\in(9.0594,9.0596)<10\), \(s_{\max}(1..4)=(29/10,39/20,49/30,59/40)\), coexistence/tent minimal constants and endpoint profiles;
- solvable hard-core independent-set gas on cycles \(C_M\) (\(M=3..30\)): transfer-matrix finite-size excess, response and Lipschitz bounds;
- the wrapping-line density-norm counterexample: \(z_S\to0\), \(G_S\to1\), exponential norm blow-up;
- inherited consumer arithmetic: \(2/137=30/2055<\log2\), \(2x-3x^2-1/4097=4093/274945015808>0\) at \(x=1/8192\), \(1/4097<1/4096\), and tower exponents.

## 6. Credits and open status

**Prior internal work integrated:** dilation-defect operator and weighted inverse theorem; \(p=4\) log-loss and canonical resonance; coexistence/tent endpoint towers; terminal-landing consumer audits. External context only (no 4D input): Clay problem unsolved; October 2026 `yang-mills-group/YM` Lean package commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit or mass gap); Alpöge-Sussman (cite only, no licence); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; KITP statements 3-4; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0) and Francescato 3D SU(2) (CC-BY-4.0) are 3D comparators only; rStation preprints (AI-generated, unrefereed, no explicit licence; cite only) and Smith Zenodo 24094979 (CC-BY-4.0) are strong-coupling/conditional comparators only.

**Status:** Theorem 1, action-to-activity bound, Theorem 3, and weighted operator statements are `PROVED`; Theorem 2 is `PROVED-CONDITIONAL` on `(UPT)`; Proposition 4 is `COUNTEREXAMPLE` in the abstract positive polymer class. Actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap: **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
