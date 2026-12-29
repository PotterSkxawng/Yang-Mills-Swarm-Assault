# Trace identities and an explicit positive perturbation for finite truncations of lattice loop equations

## Summary

We record two exact results about Wilson-loop trace observables in four-dimensional lattice gauge theory.

First, distinct cyclic single-trace words are **not** linearly independent as functions on `SL(2)^m` or `SU(2)^E`. For all `A,B in SL(2,C)`,
\[
\operatorname{tr}(ABA^{-1}B^{-1})+\operatorname{tr}(ABAB^{-1})-\operatorname{tr}(A^2)-\operatorname{tr}(I)=0.
\]
The four cyclic words `ABA^{-1}B^{-1}`, `ABAB^{-1}`, `A^2`, `I` are distinct. This identity follows from Cayley-Hamilton and the trace product identity `tr(X)tr(Y)=tr(XY)+tr(XY^{-1})`; it is verified exactly on rational matrices and rational unit quaternions representing `SU(2)`. Consequently any argument that treats distinct single-trace words as linearly independent is invalid, including the "maximal word length" step in a previously proposed proof that no finite set of single-trace Wilson loops is closed under the colour-marked lattice loop equations. In particular, using `tr(M)tr(N)=tr(MN)+tr(M^{-1}N)` with `M=UA=W(C)` and `N=UB_P=W(P)` shows that the length-`L+4` double-staple trace equals `W(C)W(P)-tr(A^{-1}B_P)`, a product of traces minus the length-`L+2` split trace; the `L+4` single-trace boundary argument is therefore reducible, while the length-`L+2` split/reroute single-trace boundary remains. The literal invariant-subspace statement based only on L+4 terms is unproved; on a periodic `2^4` torus (`V=16,E=64,P=96,F=49,N=2^49`) at loop length `2` a modular-rank check finds the six length-6 double-staple words independent modulo all 33 closed loop words of length at most 2.

Second, we give an explicit positive perturbation that preserves every finite loop/Schwinger-Dyson truncation on the actual finite-volume 4D `SU(2)` Wilson lattice and changes a physical Wilson loop. Let `mu_beta` be the finite-volume Wilson Gibbs measure on any periodic torus of side `L>=2` and any real `beta`. Let `F` be any finite-dimensional space of bounded continuous gauge-invariant observables containing `1` - for example all loop observables in finite loop data and in all terms of any finite length-truncated colour-marked loop equation. Choose a Wilson loop `f* = tr(hol(gamma)^n)` not in `F` (take a noncontractible cycle `gamma` and `n` larger than the maximum word length; the traces `tr(g^n)` are linearly independent Chebyshev polynomials in `tr g`). With the `L^2(mu_beta)` projection `P_F`, set `r=f*-P_F f*` and `eps=1/(2||r||_infty)`. Then
\[
d\mu'=(1+\eps r)\,d\mu_\beta
\]
is a strictly positive probability measure, preserves every expectation in `F` exactly (hence every truncated loop data and Schwinger-Dyson/IBP row), and changes the physical loop by
\[
E_{\mu'}[f^*]-E_\mu[f^*]=\eps\,||r||_{L^2(\mu)}^2>0.
\]
The perturbation is non-Gibbs and is a counterexample to identifiability of every finite truncation, not to the full infinite hierarchy.

## Scope

The trace identity is an exact polynomial identity for `SL(2)`/`SU(2)` matrices. The perturbation theorem is exact finite-volume 4D `SU(2)` lattice algebra (finite truncations, any finite torus side `>=2`, any real coupling). No continuum limit, existence, mass gap, Wightman/OS reconstruction or Clay claim is made. A separate source audit notes that the two-frame Schwinger-Dyson source condition for frame fields in a continuum reconstruction programme is assumed rather than derived from the single-frame verification; actual-Wilson status remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
