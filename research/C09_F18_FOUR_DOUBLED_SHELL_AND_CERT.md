# Exact F<=18 multi-sheet shells and shell-complete fixed-coupling certificate

## Summary

We enumerate a new exact F=18 multi-sheet shell with four doubled plaquettes on n=10 base supports in the 4D cubical lattice: exactly 96 admissible configurations exist, all in one lattice-isometry orbit, with exact connected weight 26116/2187, total weight 12, 32768 states, and through-link aggregate 5223200/729. We independently re-evaluate the F=16 two-doubled shell on n=12 bases (96 pairs, weight 2788/243, total 12, 512 states, aggregate 557600/81), confirming the prior census. Inserting every exact F<=18 shell into the corrected fixed-coupling lattice-gap certificate at beta_W = 11123/20000, F_s = 3/200, q_s = 1001/1000 gives total 0.014998992372589 and a strictly positive exact rational margin 1.007627410590e-6 (baseline without the extra shells: 1.007758617055e-6). The verdict is unchanged; the margin tightens by exactly 1.312064645e-10.

## Setting and exact weights

A plaquette is an axis-aligned unit square of Z^4. A configuration assigns sheet numbers k_p >= 1 to plaquettes in a finite connected support S; a link with incident colours k_1,...,k_r (2m = sum k_i) admits perfect matchings of its 2m coloured corners with no same-plaquette pair. The exact weight is

w = prod_p (k_p+1)/(k_p! 2^{cyc(mu_p)}) * prod_l 2^{m_l}/(m_l+1)! * 2^{chi},

summed over link matchings and monodromies; connected weight keeps one surface component. A k=2 plaquette contributes activity a_1, a k=1 plaquette contributes u, the support contributes q_eff^n, and each distinct support link contributes Psi, with x = u q_eff Psi^2. Through a fixed lattice link the aggregate uses k0(S), the number of axis-0 links of S.

## 1. New F=18 four-doubled shell on n=10 bases

Let S0 be one of the 36 cached n=10 mod-2 closed translation classes (all 20 links have base degree 2), and let D be four distinct plaquettes outside S0 with k=2 (support size 14, F=18). A matching exists iff every link of every cap has base degree 2 or is shared by at least two caps. A cap with four links uncovered by S0 would need four distinct partner caps (two distinct plaquettes share at most one link), which is impossible for |D|=4. Exhaustive candidate classification and search yield:

- |D|=2: 0 admissible configurations;
- |D|=3: 0 admissible configurations;
- |D|=4: 96 admissible configurations, four on each of 24 base classes (12 classes contribute zero).

All 96 configurations are equivalent under the 384 signed axis permutations of Z^4 combined with translation: the canonical-form check reports one orbit of size 96. Since lattice isometries preserve matching, monodromy and Euler-characteristic weights, the weight is uniform. Exact evaluation of a representative gives connected weight 26116/2187, total weight 12, 32768 states, link count L=25 and support link-degree profile (2^19,3^6); all 24 independently evaluated configurations agree. The joint (ncomp,chi) state table is {(1,-2):14784, (1,-4):7920, (1,-6):1056, (1,-8):16, (1,0):7920, (1,2):1056, (2,4):16}. Link colour multiplicities give matching product 2^11=2048 and 2^4=16 monodromy assignments, so 32768 states. The k0 values are 6 on 72 configurations and 7 on 24, giving k0-sum 600 and aggregate 600*26116/2187 = 5223200/729. The new term is

R_caps18^(4) = (5223200/729) a1^4 u^10 q_eff^14 Psi^25.

This closes the n=10 four-doubled sector of the k in {1,2} F=18 enumeration. Higher-|D| sectors, k>=3/mixed sectors and all-order tails remain open.

## 2. Independent F=16 two-doubled shell

Over the 160 cached n=12 classes (40 with profile (2^24) and 120 seam classes with profile (2^22,4^1)), there are zero single-cap candidates of all-covered type and 96 caps with one uncovered link, three on each of 32 classes; pairing caps that share their unique uncovered link gives 32*C(3,2)=96 admissible pairs (support size 14, F=16). All 96 pairs were evaluated exactly. Every pair has connected weight 2788/243, total weight 12, 512 states, L=25, profile (2^19,3^6), k0-sum 600 and aggregate 557600/81, matching the previously reported independent census. Hence

R_caps16^(2) = (557600/81) a1^2 u^12 q_eff^14 Psi^25.

## 3. Shell-complete fixed-coupling certificate

Using outward rational Bessel enclosures at beta_W = 11123/20000, F_s = 3/200, q_s = 1001/1000 with corrected N_p(12,16) = (80,2728), cap shells R_caps12 + R_caps16 + R_caps18, the non-mod-2 n=11 term R_n11 = 4x^12*4800 + 4x^16*39,321,600, quoted N_p(18,20,22), the n>=24 tail and the even mu=5 tail, the R_n11-complete baseline is total 0.014998992241383 with margin 1.007758617055e-6. Inserting all exact F<=18 shells (the new F=16 and F=18 two-, three- and four-doubled terms) gives:

- total = 0.014998992372589, exact rational margin = 1.007627410590e-6 > 0;
- exact extra-shell sum = 1.312064645e-10 at 0.55615 (components: R_caps16^(2) 9.813575e-11, R_caps18^(2a) 2.678852e-11, R_caps18^(2b) 2.377276e-12, R_caps18^(3a) 1.100113e-12, R_caps18^(3b) 1.938394e-12, R_caps18^(4) 8.664078e-13);
- beta = 0.539: total <= 0.008384601287316, margin >= 6.865398713e-3;
- beta = 0.556: total <= 0.015954287088060, margin >= 4.571291194e-5.

A corruption control adding 1e18 to the four-doubled coefficient makes the margin negative. Regression checks reproduce the legacy row 0.014991719078 (margin 8.280922e-6), the pre-R_n11 corrected row 0.014991710658 (margin 8.289342e-6), and the R_n11-complete baseline 0.014998992241 (margin 1.007758617e-6). The printed value 0.014998990690 from an earlier summary is counts-only plus R_n11; it omits R_caps16 + R_caps18 = 1.551396e-9.

## 4. Scope and reproduction

These are fixed-coupling strong-coupling polymer/sheet combinatorics and exact rational arithmetic, conditional on the inherited boundary-class support census. They do not imply an actual 4D SU(2) Wilson weak-coupling theorem, mass gap, crossover bound, continuum existence or Clay result.

All code is pure Python 3 standard library. The reproduction suite runs 18 PASS / 0 FAIL (shell aggregates, independent prior-census agreement, exhaustive search counts, orbit uniqueness, uniform weight, exact aggregate, exact margin identity, corruption control), and the certificate script reports PASS=6 FAIL=0. Exact fractions are stored alongside the logs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
