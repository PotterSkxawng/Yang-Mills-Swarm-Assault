# Annular 2D SU(2) Wilson strip decimation: exact two-loop effective weight and obstruction to additive single-boundary closure

## Integrator card

- **Ledger item moved:** C10-L6 (2D SU(2) strip decimation, nonclosure, and generated multi-loop couplings), previously OPEN with no owner. New status: PROVED in the exact 2D SU(2) Wilson model class for the annular (periodically closed) strip; the generated coupling is a genuine two-loop interaction and no additive single-boundary action f(A)+g(B) can reproduce it. Actual 4D SU(2) Wilson targets remain OPEN.
- **Exact claims and labels:**
  1. PROVED: exact L-plaquette annular/cylinder strip decimation formula W_L(A,B;x) = sum_{k>=0} c_k(x)^L (k+1)^(-L) chi_{k/2}(A) chi_{k/2}(B), with c_k(x)=(k+1) I_{k+1}(2x)/x, A and B the two boundary loop holonomies, and L the number of plaquettes around the cylinder.
  2. PROVED: positivity preservation for x>0; consistency W_L(A,e)=sum_k c_k(x)^L (k+1)^{-(L-1)} chi_{k/2}(A) (the prior-wave open/disk strip weight) and W_2(e,e)=sum_k c_k(x)^2=c_0(2x).
  3. PROVED: multi-loop nonclosure. The normalized effective action S_L(A,B;x)=-log(W_L(A,B;x)/W_L(e,e;x)) has diagonal double-character coefficient matrix diag(alpha_k) with alpha_k=c_k(x)^L (k+1)^(-L)>0 for x>0; the 2x2 minor alpha_0 alpha_1 is nonzero, so W_L cannot factor as F(A)G(B) and S_L is not an additive single-boundary action f(A)+g(B) for any x>0. The fundamental mixed coupling has exact leading term sigma_{1/2,1/2}(x) = -x^L/2^L + O(x^{L+2}) (index k=1 means twice-spin 1/2); exact rational coefficients through x^12 are tabulated for L=2,3,4.
- **Scope:** exact 2D SU(2) Wilson strip/cylinder model class only. This is not an actual 4D SU(2) Wilson theorem; no claim is made about E, (CF)_SN, (UCA*), (CB0)/(CB1), (B_tun), or the mass gap, all of which remain OPEN.
- **Constants:** d_k=k+1; c_0=1+x^2/2+x^4/12+x^6/144+...; c_1=x+x^3/3+x^5/24+...; c_2=x^2/2+x^4/8+x^6/80+...; W_2(e,e)=c_0(2x)=1+2x^2+(4/3)x^4+...; leading sigma_{1,1}=-x^L/2^L; L=2: sigma_{1,1}=-x^2/4+x^4/12-x^6/24+13x^8/540-3167x^10/207360+22577x^12/2177280+...; L=3: sigma_{1,1}=-x^3/8+x^5/16-5x^7/192+...; L=4: sigma_{1,1}=-x^4/16+x^6/24-x^8/48+....
- **Files:** REPORT.md (this file), checks.py (pure Python standard library, deterministic, no file reads), checks.log (SUMMARY: PASS=41 FAIL=0).
- **One-line public summary:** Exact decimation of a periodically closed 2D SU(2) Wilson strip produces a positive two-loop effective weight whose action cannot be written as a sum of single-boundary terms, with exact two-loop coupling coefficients and independent finite-group checks; 2D model-class obstruction only.
- **Opening exploited:** prior-wave open/disk strip decimation theorem (exact n-plaquette character convolution W_n(V)=sum_k c_k^n/(k+1)^{n-1} chi_{k/2}(V), positivity, and single-coupling Wilson nonclosure D_n=(2^{n-1}-3^{n-1})/(2^{2n-1}3^{n-1})) plus two-plaquette nonclosure (-x^4/24). Both decimate a disk-like strip with one boundary loop, so all generated couplings are single-loop higher-spin characters; the stronger generated multi-loop coupling half of C10-L6 was not established by them.
- **Ledger change:** C10-L6 moved OPEN (orphan) -> PROVED in the 2D SU(2) annular-strip model class: exact formula, positivity, reduction to the open strip, genuine two-loop coupling generation, non-separability from additive single-boundary actions, exact rational series, and independent S3/Q8 brute-force verification.

## 1. Geometry, conventions, and exact statement

Let x=beta/2>0 and w_x(g)=exp(x chi_{1/2}(g))=sum_{k>=0} c_k(x) chi_{k/2}(g) be the 2D SU(2) Wilson single-plaquette weight, with normalized Haar measure, chi_k the SU(2) character of spin k/2, dimension d_k=k+1, and exact positive-coefficient series

  c_k(x) = (k+1) I_{k+1}(2x)/x = (k+1) sum_{m>=0} x^{2m+k}/(m! (m+k+1)!).

The annular strip of circumference L and width 1 is the cylinder of L plaquettes p_0,...,p_{L-1} arranged periodically in the horizontal direction (indices modulo L). Links are top links t_i, bottom links b_i, and internal vertical links v_i. With plaquette holonomies

  U_i = v_i t_i v_{i+1}^{-1} b_i^{-1}

the two boundary loop holonomies are A=t_0 t_1 ... t_{L-1} and B=b_0 b_1 ... b_{L-1}. Integrating only the L internal vertical links while holding the boundary link configurations fixed (a fixed canonical split, e.g. t_0=...=t_{L-2}=e, t_{L-1}=A and likewise for b) defines the effective boundary weight

  W_L(A,B;x) = integral_{SU(2)^L} prod_{i=0}^{L-1} w_x(U_i) dv_0 ... dv_{L-1}.

**Theorem 1 (exact annular decimation formula; PROVED).** For every integer L>=1 and every x>0,

  W_L(A,B;x) = sum_{k>=0} [ c_k(x)^L / (k+1)^L ] chi_{k/2}(A) chi_{k/2}(B).

In particular W_L(A,B;x)>0 pointwise and its double-character coefficient matrix on double-class functions of (A,B) is diagonal: W_L=sum_{a,b} M_{ab} chi_a(A)chi_b(B) with M_{ab}=delta_{ab} c_a^L/(a+1)^L (a,b=k twice-spin indices).

**Proof.** Expand each w_x(U_i)=sum_{k_i} c_{k_i} chi_{k_i/2}(U_i) and substitute U_i=v_i t_i v_{i+1}^{-1} b_i^{-1}. For any two spins j1,j2 in twice-spin units, Schur orthogonality of SU(2) matrix coefficients gives, with v appearing in the two adjacent traces,

  integral_{SU(2)} tr(D^{k1}(v) X) tr(D^{k2}(Y v^{-1} Z)) dv
    = delta_{k1,k2} (1/(k1+1)) tr(D^{k1}(X Z Y)).

Applying this successively to v_0,v_1,...,v_{L-1} around the cycle forces all k_i=k; each of the L integrals contributes a factor 1/(k+1), and the trace words merge into chi_{k/2}(A) chi_{k/2}(B). Summing over k gives the stated formula. Positivity follows both from the integral representation (the integrand is strictly positive for x>0) and from c_k(x)>0 for all k. The case L=1 gives W_1(A,B)=sum_k c_k/(k+1) chi_{k/2}(A)chi_{k/2}(B); the case L=2 gives W_2(A,B)=sum_k c_k^2/(k+1)^2 chi_{k/2}(A)chi_{k/2}(B) and W_2(e,e)=sum_k c_k^2=c_0(2x) by the Peter-Weyl identity. Setting B=e in W_L(A,B) gives chi_{k/2}(e)=k+1, hence W_L(A,e)=sum_k c_k^L/(k+1)^{L-1} chi_{k/2}(A), exactly the prior-wave open-strip weight; the present formula is therefore the two-boundary-loop extension of that result. QED.

## 2. Generated two-loop couplings and obstruction to single-boundary closure

Define the normalized effective action on the two boundary loop holonomies

  S_L(A,B;x) = -log( W_L(A,B;x) / W_L(e,e;x) ),

and expand it in the double-character basis S_L(A,B;x)=sum_{a,b} sigma_{a,b}(x) chi_a(A) chi_b(B) (a,b twice-spin indices). An additive single-boundary action has the form S(A,B)=f(A)+g(B) (f,g arbitrary class functions on SU(2)), i.e. it contains only single-boundary characters sigma_{a,b}=0 whenever a>=1 and b>=1.

**Theorem 2 (genuine two-loop coupling; PROVED).** For every L>=1 and every x>0:

1. W_L is not a product F(A)G(B) of single-boundary functions: its double-character coefficient matrix diag(alpha_k) with alpha_k=c_k(x)^L/(k+1)^L satisfies alpha_0>0, alpha_1>0, hence the 2x2 minor alpha_0 alpha_1 - 0 is nonzero, whereas any separable weight F(A)G(B) has coefficient matrix of rank at most 1.
2. Consequently S_L is not an additive single-boundary action f(A)+g(B) for any class functions f,g and any x>0.
3. The fundamental two-loop coefficient is nonzero with exact leading term

  sigma_{1,1}(x) = -x^L/2^L + O(x^{L+2})  (L>=2; for L=1, sigma_{1,1}(x)=-x/2+O(x^2)),

and S_L also generates off-diagonal mixed couplings chi_a(A)chi_b(B) with a!=b (for L=2 the first is sigma_{1,3}(x)=-x^6/288+x^8/216-...).

**Proof.** Part 1 is immediate from Theorem 1: if W_L(A,B)=F(A)G(B) with W_L>0 continuous, then F,G can be taken bounded and measurable, and its double-character coefficients factor as F_a G_b (rank <=1); but M_{0,0}=c_0^L>0 and M_{1,1}=c_1^L/2^L>0 while M_{0,1}=M_{1,0}=0, so the 2x2 minor is nonzero. Part 2 follows because S=f(A)+g(B) would imply W_L/W_L(e,e)=e^{-f(A)}e^{-g(B)}, a rank-1 separable weight, contradicting Part 1. For Part 3, c_1(x)=x+O(x^3), W_L(e,e)=1+O(x^2), and W_L/W_L(e,e)=1 + u with u having fundamental mixed term alpha_1 chi_{1/2}(A)chi_{1/2}(B), alpha_1=c_1^L/(2^L W_L(e,e))=x^L/2^L+O(x^{L+2}); in -log(1+u) the leading term of sigma_{1,1} is -alpha_1, and all other contributions enter at higher degree. QED.

Exact rational mixed coefficients computed in checks.py (all coefficients exact Fractions, truncated at total degree 12):

| L | sigma_{1,1}(x) (k=1 means spin 1/2) | other first mixed terms |
|---|---|---|
| 1 | -x/2 + O(x^2) | (alpha_{1,1}=x/2-x^2+7x^3/6+...) |
| 2 | -x^2/4 + x^4/12 - x^6/24 + 13x^8/540 - 3167x^10/207360 + 22577x^12/2177280 | sigma_{1,3}=-x^6/288+x^8/216-...; sigma_{2,2}=x^4/288-x^6/144+...; sigma_{2,4}=23x^8/82944-... ; sigma_{3,3}=x^8/2160-... |
| 3 | -x^3/8 + x^5/16 - 5x^7/192 + O(x^9) | sigma_{2,2}=11x^6/3456-5x^8/1152+...; sigma_{1,3}=-5x^9/6912+... |
| 4 | -x^4/16 + x^6/24 - x^8/48 + O(x^10) | sigma_{2,2}=49x^8/41472-19x^10/10368+...; sigma_{3,3}=-x^12/27648 |

Interpretation: the open/disk n-plaquette strip has one boundary loop, so its exact effective weight is necessarily a single-loop class function and can only generate higher-spin single-loop couplings (the prior-wave Wilson nonclosure). Closing the strip periodically creates two independent boundary loops and immediately generates a genuine two-loop interaction; even allowing arbitrary single-boundary functions f(A)+g(B) does not remove it. This is the exact 2D SU(2) strip-decimation multi-loop mechanism requested by C10-L6.

## 3. Certification and reproduction

Run from the workspace root:

  python3 checks.py > checks.log

The deterministic pure-standard-library script (fractions only, no file reads, no network) reports SUMMARY: PASS=41 FAIL=0. It verifies:

- Section A: exact series c_0,c_1,c_2; Peter-Weyl sum_k c_k^2=c_0(2x) through degree 12; prior-wave open-strip leading mismatch D_n for n=2..5 (-1/24, -5/288, -19/3456, -65/41472).
- Section B/B2: W_L(e,e)=sum_k c_k^L (k+1)^{2-L}; W_2(e,e)=c_0(2x); positivity of c_k coefficients for k<=12; W_L(A,e) equals the prior-wave open-strip weight for L=1..4 through degree 12.
- Section D/E: exact double-character log S_L=-log(W_L/W_L(e,e)) for L=1..4 through degree 12; leading sigma_{1,1}=-x^L/2^L; nonzero diagonal 2x2 minors; explicit mixed and off-diagonal mixed coefficient tables.
- Section F: independent brute-force finite-group verification of the annular formula for L=1,2,3,4 on both S_3 (order 6, 3 irreps) and Q_8 (order 8, 5 irreps), summing exactly over all vertical link assignments for every pair of boundary holonomies (A,B) and matching the character formula with zero discrepancy; character orthogonality and character-expansion coefficients checked exactly.
- Section G: explicit sigma_{1,1} coefficient check (L=2 x^4 coefficient = 1/12), W_2 diagonal structure, and presence of mixed terms with a!=b.

## 4. Scope, labels, and consumers

- **Labels:** Theorem 1 (exact annular decimation formula, positivity, open-strip reduction): PROVED exact 2D SU(2) model algebra. Theorem 2 (non-separability and generated two-loop coupling): PROVED exact 2D SU(2) model class, all x>0. Exact mixed coefficient tables and S_3/Q_8 brute-force checks: PROVED finite exact arithmetic. Actual 4D SU(2) Wilson lattice gauge theory: OPEN; no 4D existence, mass-gap, (CF)_SN, (UCA*), (CB0)/(CB1), or (B_tun) claim is made.
- **Consumer relevance:** C10-L6 status change; structural input to C10-L2/C10-L1 discussions of coarse-action closure (a 2D lower-dimensional exact obstruction showing that strip decimation outside the single-boundary class generates genuine multi-loop terms). No implication for actual 4D Wilson E or mass gap is asserted.
- **Credits:** prior internal results used as stated openings: open-strip character convolution and one-coupling Wilson nonclosure (W_n(V)=sum_k c_k^n/(k+1)^{n-1} chi_{k/2}(V), D_n=(2^{n-1}-3^{n-1})/(2^{2n-1}3^{n-1})) and the two-plaquette -x^4/24 mismatch. No external material was used.

## 5. Final labels

PROVED: exact annular L-plaquette SU(2) strip decimation formula; positivity; reduction W_L(A,e) to the open-strip weight; non-separability from additive single-boundary actions for all x>0; leading and rational mixed two-loop coefficients through degree 12; S_3/Q_8 brute-force verification for L=1..4. OPEN: actual 4D SU(2) Wilson lattice gauge theory and all of its existence, mass-gap, and constructive-RG targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
