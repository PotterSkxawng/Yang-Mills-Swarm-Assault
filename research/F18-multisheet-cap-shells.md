# Exact F=18 multi-sheet cap shells in the strong-coupling SU(2) polymer expansion

## Abstract

We enumerate the finite F=18 multi-sheet cap sectors of the fixed-coupling SU(2) strong-coupling sheet expansion on the inherited boundary-class census (mod-2 closed plaquette supports of size at most 16). The complete two-doubled-plaquette shell over all 468 size-14 base classes has exactly 540 pairs: 444 full pairs (336 sharing one link, 108 sharing none) and 96 near pairs in which two deficient k=2 plaquettes share one base-zero link. Its exact aggregate connected coefficient through a fixed lattice link is 889904/9. We also find a nonzero single-tripled (k=3) shell of 24 isometric configurations with exact weight 2170/81 and aggregate 121520/27, and a nonzero three-doubled shell of 32 isometric configurations on size-12 bases with weight 64690/2187 and aggregate 12938000/2187. The single-k=4 and k=3+k=2 F=18 shells on bases of size at most 14 are proved empty by exact matching obstructions. Certified Bessel-enclosure upper bounds for all these new shells are at most about 10^-10 at the strong-coupling window and leave the endpoint margin strictly positive. All results are exact finite polymer/sheet combinatorics at fixed coupling; no actual four-dimensional SU(2) Wilson mass-gap or continuum claim is made.

## 1. Setting and conventions

Plaquettes are unit axis-aligned squares in Z^4. A sheet configuration assigns a positive integer k_p to each plaquette p in a finite connected support S; F = sum_p k_p is the total sheet number. At a lattice link with incident sheet multiplicities k_1,...,k_r (total 2m = sum_i k_i), the exact link weight is L(k_1,...,k_r) = 2^m/(m+1)! times the number of perfect matchings of the 2m labelled link corners with no pair of equal plaquette colour. Monodromies at each plaquette are permutations of its k_p sheets; k=1 has the identity, k=2 has both permutations, k=3 has all six S_3 permutations. For a link pairing pi and monodromy assignment mu, the unfolded surface Sigma(pi,mu) has Euler characteristic chi and ncomp connected components. The state weight is

  w(pi,mu) = prod_p (k_p+1)/(k_p! 2^{cyc(mu_p)}) * prod_l 2^{m_l}/(m_l+1)! * 2^{chi(Sigma)},

and the connected weight keeps states with ncomp = 1. The corresponding Bessel factor is u=I2/I1 per single plaquette, a1=I3/I1 per doubled plaquette, and a4=I4/I1 per tripled plaquette. Through a fixed lattice link, a class with n0 single plaquettes, n plaquettes in total and L links contributes c_L * u^{n0} q_eff^n Psi^L (with a1/a4 factors for doubled/tripled plaquettes), where q_eff = q_s/(1-F_s)^2, Psi = 1/(1-(2/3)F_s), and c_L = sum k0*conn_w over supports with k0 direction-0 links.

## 2. Complete F=18 two-doubled-plaquette shell

The size-14 mod-2 closed census has 468 classes, all with 28 links of degree 2. On 444 classes there are two admissible k=2 caps (all four cap links already have base degree 2); 24 classes have no such full cap. Pairing two full caps gives 444 full pairs. In addition, 32 classes carry deficient caps (three links of base degree 2, one base-zero link); pairs of deficient caps sharing the same base-zero link give 96 further near pairs. The total is 540 pairs.

Under Z^4 lattice isometries the shell has eight orbits and three exact weight classes:

| class | orbit sizes | count | k0 sum | conn_w | tot_w | states | L | link-degree profile |
|---|---|---:|---:|---:|---:|---:|---:|---|
| full, shared link | 192, 96, 48 | 336 | 2352 | 7580/243 | 124/3 | 2560 | 28 | ((2,21),(3,6),(4,1)) |
| full, no shared link | 48, 24, 24, 12 | 108 | 756 | 16900/729 | 36 | 1024 | 28 | ((2,20),(3,8)) |
| near, shared base-zero link | 96 | 96 | 696 | 2788/243 | 12 | 512 | 29 | ((2,23),(3,6)) |

The exact aggregate connected coefficient through a fixed link is:

- full shared: 2352 * 7580/243 = 5942720/81;
- full no-share: 756 * 16900/729 = 473200/27 = 1419600/81;
- C28 = 7362320/81 (equal to the independently obtained 444-full-pair total);
- near: C29 = 696 * 2788/243 = 646816/81;
- total two-doubled: C28 + C29 = 889904/9 = 98878.222...

Every orbit representative was evaluated exactly with a clean-room evaluator; weights were checked to be constant on each canonical orbit, and the three class weights independently reproduce previously computed representatives (16900/729, 7580/243, 2788/243).

## 3. Single-tripled and three-doubled shells

**Single-tripled (k=3).** A k=3 plaquette whose base link degree is d contributes three corners at that link while the base contributes d-1 corners, giving d+2 corners in total. An admissible matching without same-plaquette pairs requires 3 <= (d+2)/2, hence d >= 4 at every one of the four links. Among all 4119 size-16 classes (3927 from the boundary cache plus 192 five-cube completion classes), exactly 24 plaquettes satisfy this condition, one on each of the 24 classes with profile ((2,24),(4,4)). All 24 configurations are isometric: count 24, k0 sum 168, L=28. Exact evaluation over all six monodromies and 6^4 link matchings gives conn_w = 2170/81, tot_w = 32, 7776 states, aggregate 168 * 2170/81 = 121520/27 = 4500.74...

**Three-doubled (k=2,2,2).** The size-12 census has 40 embedded classes (profile ((2,24),)) and 120 seam classes (profile ((2,22),(4,1))). Exactly 32 size-12 classes carry three deficient caps sharing one base-zero link; these give 32 three-doubled configurations, all isometric: count 32, k0 sum 200, L=25, profile ((2,15),(3,10)). Exact evaluation over 2^3 monodromies and 4096 link pairings gives conn_w = 64690/2187, tot_w = 98/3, 32768 states (32400 connected states), aggregate 200 * 64690/2187 = 12938000/2187 = 5915.87...

## 4. Empty sectors and scope

**Single k=4 (support size 15).** A k=4 plaquette outside a mod-2 closed base contributes four corners at a q-link where the base degree is d in {0,2} for size-14 bases (or at most one degree-4 link on size-12 bases). Matching requires 4 <= (d+4)/2, i.e. d >= 4 at every q-link, which no base satisfies: the sector is empty.

**k=3 + k=2 (support size 15).** The odd-support is a mod-2 closed size-14 base with all link degrees 2. At each tripled-plaquette link, without the doubled plaquette there are three corners from the tripled plaquette and one from another single plaquette, admitting no admissible matching. Thus the doubled plaquette would need to contain all four links of the tripled plaquette; two distinct unit plaquettes in Z^4 share at most one link, a contradiction. The sector is empty.

Sectors with four or more extra sheets (support size at most 14, such as four-doubled or k=3+k=3 configurations) are not enumerated here and remain open. The uniform tripled-cube family belongs to the previously treated weighted cube family, not to this cap census.

## 5. Certified Bessel upper bounds

With a1=I3/I1, a4=I4/I1 and the Bessel enclosure intervals above, the new shell terms are

- R_2d = a1^2 u^14 q_eff^16 [ (7362320/81) Psi^28 + (646816/81) Psi^29 ];
- R_trip = a4 u^15 q_eff^16 (121520/27) Psi^28;
- R_3d = a1^3 u^12 q_eff^15 (12938000/2187) Psi^25.

Outward-rounded upper bounds at the standard points:

| beta | R_2d | R_trip | R_3d | new total | with inherited one-doubled term |
|---|---:|---:|---:|---:|---:|
| 0.539 | 1.703092e-11 | 5.823220e-13 | 6.414927e-13 | 1.825473e-11 | 1.346077e-10 |
| 0.55 | 2.914188e-11 | 9.964772e-13 | 1.084802e-12 | 3.122316e-11 | 2.326706e-10 |
| 0.554 | 2.681468e-11 | 9.169844e-13 | 1.012393e-12 | 2.874406e-11 | 2.115099e-10 |
| 0.556 | 3.055953e-11 | 1.045009e-12 | 1.147955e-12 | 3.275250e-11 | 2.420894e-10 |
| 0.600203 endpoint | 9.165271e-11 | 3.136207e-12 | 3.513113e-12 | 9.830203e-11 | 7.137210e-10 |

At the endpoint (beta=600203/1000000, F_s=1157/100000, q_s=1000001/1000000) the old margin 3.2453050596e-6 minus 7.137210e-10 leaves the strictly positive exact margin 3.244591e-6 (ratio about 4547). These tiny finite-shell bounds do not prove an all-order tail, do not change any profile ceiling, and do not constitute an actual four-dimensional SU(2) Wilson theorem.

## 6. Reproduction and validation

All computations are pure Python 3 standard library and exact rational arithmetic. The certification script recomputes the support-census profiles in parallel, replays the F<=16 cap census (36 caps at n=10 with aggregate 5200/3; none at n=12; 888 caps at n=14 with aggregate 538720/9, each weight 260/27 with 12 total weight and 32 states), verifies all 540-pair/two-doubled, 24-config/single-tripled and 32-config/three-doubled totals, checks the empty-sector obstructions, evaluates the exact Bessel bounds, and includes three corruption controls that detect mutated weights or counts. All checks pass.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
