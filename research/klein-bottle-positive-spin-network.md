# A Closed Cubical Klein Bottle in Z^4 with Positive Spin-Network Amplitude, and the Signed Genus-k Family

## Result card

- **Counterexample (closed nonorientable genus 2).** An explicit connected closed cubical square-plaquette surface `K50` embedded in `Z^4` and homeomorphic to the Klein bottle (`F=50`, `E=100`, `V=50`, `chi=0`, every link in exactly two plaquettes, every vertex link a single cycle, nonorientable) has exact all-fundamental SU(2) spin-network amplitude
  `Amp_{1/2}(K50) = +1/1125899906842624 = +2^{-50} = +2^{V-E} > 0`.
  This refutes the statement that every closed nonorientable edge-manifold lattice support has negative amplitude, and shows the sign is not determined by orientability alone.
- **Exact signed family (nonorientable genera 1-4 and orientable genera 1-2).** Ten explicit closed connected vertex-manifold cubical supports in `Z^4` satisfy `|Amp|=2^{C-E}=2^{V-E}` and `sign(Amp)=(-1)^chi`; for nonorientable genus `k=1,2,3,4` the exact amplitudes are `-2^{-23}`, `+2^{-50}`, `-2^{-77}`, `+2^{-104}`, and orientable genera 1 and 2 have `+2^{-32}` and `+2^{-68}`. Each is obtained from the area-24 cubical RP^2 (`S24`) and/or the area-32 cubical torus by an explicit 4-face-tube connected sum, obeying the exact gluing laws `Amp(A # B)=2^{-4} Amp(A) Amp(B)` and `chi(A # B)=chi(A)+chi(B)-2`.
- **Scope.** Exact finite SU(2) fundamental-character lattice integrals on closed square-plaquette supports in `Z^4` and their small-`beta` connected activity signs. No actual 4D SU(2) Wilson theorem is claimed; `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap and Clay remain open.

## 1. Construction of K50

A face `(x0,x1,x2,x3);(a,b)` denotes the unit square plaquette `x + [0,1]e_a + [0,1]e_b` in `Z^4`.

- `S24` is the mod-2 boundary of the six unit 3-cubes `(( -1,3,-2,-3),1)`, `((-1,3,-2,-2),1)`, `((0,3,-2,-3),1)`, `((0,3,-2,-3),2)`, `((0,3,-2,-2),0)`, `((0,3,-2,-2),2)` (cube listed as base vertex, missing coordinate). It has `F=24,E=48,V=25,chi=1`, every link degree 2, every vertex link one cycle, connected, nonorientable (RP^2), and exact amplitude `-2^{-23}`.
- `TORUS` is the mod-2 boundary of the eight unit 3-cubes at `(x,y,0,0)` with `(x,y) in {-1,0,1}^2 \ {(0,0)}` and missing coordinate `3` (a cubical solid ring). It has `F=32,E=64,V=32,chi=0`, every link degree 2, every vertex link one cycle, connected, orientable genus 1, exact amplitude `+2^{-32}`.

For the connected sum `A # B`, remove a face `f1=(x,a,b)` from `A` and a face `f2` from `B`, apply the lattice isometry `g(y)_i = y_{perm[i]} + t_i` mapping `f2` to the adjacent parallel square `f1 + e_c` (`c` normal to `f1`), and insert the four side faces of the unit box between `f1` and `f1+e_c`. For `K50 = S24 # S24`:

- remove `f1 = ((-1,3,-2,-3),2,3)` from the first `S24`;
- remove `f2 = ((-1,3,-2,-3),0,2)` from the second `S24`;
- tube axis `c=1`; isometry `perm=[1,3,0,2]`, `translation=[-4,7,-1,-1]` maps `f2` to `((-1,4,-2,-3),2,3) = f1 + e_1`;
- insert the four tube faces `((-1,3,-2,-3),1,2)`, `((-1,3,-2,-3),1,3)`, `((-1,3,-2,-2),1,2)`, `((-1,3,-1,-3),1,3)`.

The resulting 50 faces are listed in the accompanying certificate (`certificates.json`; flat list `klein_faces.txt`).

## 2. Certified topology and exact amplitudes

For `K50`: `F=50, E=100, V=50, chi=0`; link-degree histogram `{2:100}`; face-adjacency one component; every vertex link is a single cycle (50 cycles, one per vertex); orientation propagation is inconsistent (nonorientable); hence `K50` is a closed connected nonorientable surface of Euler characteristic 0, i.e. the Klein bottle (nonorientable genus `k=2-chi=2`). Its exact amplitude `+2^{-50}` is reproduced by three independent exact `Fraction` evaluators: a clean-room mod-4 constraint union-find evaluator and two archived evaluators (oriented-epsilon DSU and Gram/Weingarten projector). Face-order reversal and lattice translation preserve it. Since the 50 faces form one degree-2 spin patch, the all-fundamental term is the unique leading small-`beta` term and the connected closed activity is positive for all sufficiently small `beta>0`.

| name | construction | F | E | V | chi | surface | genus | Amp | sign | `(-1)^chi` |
|---|---|---:|---:|---:|---:|---|---:|---|---:|---:|
| `s24` | 6-cube boundary | 24 | 48 | 25 | 1 | nonorientable | k=1 | `-2^{-23}` | - | - |
| `torus` | 8-cube ring boundary | 32 | 64 | 32 | 0 | orientable | g=1 | `+2^{-32}` | + | + |
| `klein` | `s24 # s24` | 50 | 100 | 50 | 0 | nonorientable | k=2 | `+2^{-50}` | + | + |
| `genus3` | `klein # s24` | 76 | 152 | 75 | -1 | nonorientable | k=3 | `-2^{-77}` | - | - |
| `genus4` | `genus3 # s24` | 102 | 204 | 100 | -2 | nonorientable | k=4 | `+2^{-104}` | + | + |
| `torus_torus` | `torus # torus` | 66 | 132 | 64 | -2 | orientable | g=2 | `+2^{-68}` | + | + |
| `torus_S24` | `torus # s24` | 58 | 116 | 57 | -1 | nonorientable | k=3 | `-2^{-59}` | - | - |
| `torus_klein` | `torus # klein` | 84 | 168 | 82 | -2 | nonorientable | k=4 | `+2^{-86}` | + | + |
| `klein_klein` | `klein # klein` | 102 | 204 | 100 | -2 | nonorientable | k=4 | `+2^{-104}` | + | + |
| `s24_klein` | `s24 # klein` | 76 | 152 | 75 | -1 | nonorientable | k=3 | `-2^{-77}` | - | - |

All ten supports are closed, connected, edge-manifold and vertex-manifold. All satisfy `|Amp|=2^{C-E}=2^{V-E}`, and all satisfy `sign(Amp)=(-1)^chi` (nonorientable genus `k` gives `(-1)^k`; orientable gives `+1`). For all eight connected sums the reconstruction from stored faces, removed faces, isometry and tube verifies `Amp(A # B)=2^{-4} Amp(A) Amp(B)` and `chi(A # B)=chi(A)+chi(B)-2`. For `k` copies of `S24`: `Amp=(-1)^k 2^{-(27k-4)}`, `V=25k`, `E=52k-4`, `chi=2-k`.

## 3. Scope guards and open questions

- **Pinched supports.** The wedge of two `S24` copies sharing exactly one vertex (`translation=(-2,-1,0,-2)`) has `F=48,E=96,V=49,chi=1`, one vertex-pinched vertex (`c_v=2`), `C=50`, two face-adjacency components, and exact amplitude `+2^{-46}`. It is positive although `(-1)^chi=-1`, so the `(-1)^chi` law needs the vertex-manifold hypothesis (single vertex-link cycle); the general pinched sign rule is open.
- **Corruption checks.** Removing one face from `K50`, adding an isolated face, or mutating a face opens the boundary/gives integral 0.
- **Open frontier.** (i) A proof of `sign(Amp)=(-1)^chi` for every closed connected vertex-manifold square-plaquette surface in `Z^4` (a Frobenius-Schur/crosscap mechanism predicts it; verified here for `k=1..4` and proved previously for orientable supports). (ii) The global minimal area of a closed negative support (the inherited census within a 10-cube 3-chain has unique minimum 24 = `S24`; `K50` has area 50) and the minimal Klein-bottle area. (iii) Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, Clay remain open; no finite-lattice sign result is promoted to an actual-Wilson theorem.

## 4. Reproduction

Pure Python 3 standard library, deterministic exact `Fraction` arithmetic:

```
python3 build_certificates.py            # writes certificates.json (10 supports + provenance)
python3 checks.py > checks.log           # PASS=156 FAIL=0
python3 crosscheck.py > crosscheck.log   # PASS=30 FAIL=0 (two archived evaluators)
```

**Credits.** The area-24 cubical RP^2 `S24`, the magnitude law and the 10-cube negative census come from prior work in this program (with independent verification); the orientable edge-manifold positivity theorem and the area-30/32 closed negatives come from prior program reports; the failed naive Klein-bottle gluing and random `chi=2`/`chi=1` observations also come from prior reports. The connected-sum Klein-bottle construction, the signed genus-k family, the pinched scope guard and the clean-room exact verification are new here. No external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
