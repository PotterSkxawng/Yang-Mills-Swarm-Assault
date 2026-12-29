# Kernel-checked rational core and corrected Borel-Stokes jet for the connected-odd coarse activity

**Public report - principal theme.** For the finite `8^4`-lattice one-step `b=2` strong-coupling coarse activity `E_c1(beta)`, including the even-spin faces with nonzero mod-2 boundary omitted by the older boundary-support expansion, we certify the corrected series through `beta^18`, the full cost≤18 formal `t=2` Borel-Stokes jet through `u^3 log u`, and the finite singleton-face cube-parity obstruction. The exact rational arithmetic is checked by a self-contained Lean 4 module (core `Init` only, no unfinished proofs, no extra assumptions) and independently re-derived by a pure Python standard-library certificate with 54 passing checks, 0 failures, and 23/23 rejected corruption controls. All statements are finite rational spin-network/formal Borel algebra and finite cubical incidence; genuine 4D `SU(2)` Wilson existence, mass gap, `H2`, `O4c`, Wall-II, and continuum statements remain open.

## 1. Corrected series through `beta^18`

With `rho_{n/2}(beta)=(n+1)I_{n+1}(beta)/I_1(beta)`, the Lean module computes the Bessel-ratio power series from `J_m(y)=sum_k y^k/(2^{m+2k}k!(m+k)!)` (`y=beta^2`) and sums the 23-term connected-odd ledger: 9 old-support terms, 9 missing even-spin monomials of cost≤16, and 5 cost-18 connected-odd monomials. The kernel-checked corrected coefficients are

```
beta^4  = 1/128                         beta^6  = -1/768
beta^8  = 1/1536                        beta^10 = 1153/2211840
beta^12 = -185797/849346560             beta^14 = 1692667/11890851840
beta^16 = 51396613/11415217766400       beta^18 = -7963164917/547930452787200
```

Supporting kernel identities: old boundary-support `beta^16=-3427667/11415217766400`, old `beta^18=-5694677477/547930452787200`, cost≤16 missing tail at `beta^18=-12025021/2283043553280`, new cost-18 leading contribution `36757/32614907904`. The connected-only partial and the full `beta^18` differ by exactly `1/(216*2^22)=36/32614907904`.

## 2. Full corrected cost≤18 Borel-Stokes jet at `t=2`

Write `z=1/beta`, `u=1-t/2`, and `B E(t)=sum_{N>=0} A_N u^N log u + analytic`, with `Q_N=pi A_N`. From `S_nu(z)=sum_k (nu+1/2)_k(1/2-nu)_k/(k! 2^k) z^k`, `rho_{n/2}=(n+1)S_{n+1}/S_1`, the hypergeometric log coefficients, and the exact product rule

```
Q_N^{fg} = (1/N!) sum_{n+m=N} (-1)^m 2^m n! (Q_n^f a_m^g + Q_n^g a_m^f),
```

the full corrected cost≤18 jet is

```
Q0 = -38,000,400          Q1 = -1,831,151,992
Q2 = -21,234,143,413      Q3 = -629,276,828,575 / 6
G0 = 1,124,746            G1 = -29,498,956
```

All four `Q0..Q3` are strictly negative: no finite-order cancellation occurs. The Stokes ratio is `E_u/(2 C_log)=Q1/(2Q0)=228,893,999/9,500,100=24.0938515384...` and the leading lateral magnitude is `2|Q0|=76,000,800`. The Lean module checks the aggregate sums, signs, ratio, magnitude, and the leading-log identity `Q0=-2 C prod_f (n_f+1)^{m_f} N_odd` for the ledger. The independent exact verifier reproduces old-support, cost≤16 missing, corrected-cost≤16, corrected-partial-cost≤18, and full cost≤18 values term by term. With `c_*=3 pi^2/11 in (2.69,2.70)` certified by exact Machin-series rational bounds, `t=2<c_*`; this is a finite termwise jet obstruction only, not an all-order or Wilson theorem.

## 3. Finite cube-cochain parity

Let `oddOn b0(x)=1` if `x=b0` and `0` otherwise, and let a cube boundary row list its six distinct incident plaquettes. A kernel theorem proves that if every cube boundary carries an even number of odd faces, then a singleton odd-face support cannot be a 2-cocycle on any noduplicate cube row containing `b0`. The checker verifies the actual 4D torus incidence for `L=2,3,4`: `4L^4` cubes, `6L^4` faces, six distinct faces per cube, each face in four cubes. Hence the single `-I` plaquette action-2 all-central real channel is forbidden on every torus `L>=2`. This finite parity statement does not decide general noncentral/complex saddles.

## 4. Findings and scope

- **Statement-fidelity erratum:** a published corrected-partial jet table printed `Q1=-3526272, Q2=-45886080, Q3=-309276000` for the monomial `rho_{1/2}^3 rho_1^5 rho_{3/2}`; its own exact log and the independent engine give `Q1=-102144, Q2=-1629792, Q3=-10992080` (`Q0=-1536`). The missing-sector aggregate totals `(-2104704, -96880704, -1064856696, -4940162796)` are unaffected. Old-support and corrected-partial jet tables remain valid only in their narrower scopes; the full corrected values are those in §2.
- **Inherited finite constants reconciled:** area sums `1/8,1/8,21/32,77/512,89/64,15007/4096,41081/16384`; support counts `20,413` (area≤16) and `122,029` (area≤18); area-18 `128` Möbius supports at amplitude `-1/262144`; edge-manifold scan `576=572+4`; capped Möbius amplitude `+1/65536` with six positive pair XORs. These are arithmetic reconciliations of previously enumerated finite data, not new enumerations.
- **Formal audit:** the Lean module compiles with exit code 0 and zero unfinished-proof/extra-assumption markers; `#print axioms` reports no axioms for every rational theorem, and only `propext` for the abstract parity theorem. The Python verifier reports 54 checks passed, 0 failed, and rejects all 23 deterministic corruptions.
- **Open:** actual 4D `SU(2)` Wilson existence, mass gap, `H2`, `O4c`, Wall-II, continuum limits; higher jet orders; general noncentral `SU(2)/SL(2,C)` legal-torus curvature and complex saddles; all-area closed-support sign classification; independent re-enumeration of amplitude counts.

## 5. Reproducibility

The Lean module imports only `Init` and is self-contained. The Python verifier uses only the standard library (`fractions`, `json`, `math`, `os`, `sys`), derives every rational value from the defining series and product rule, writes a machine-readable certificate, and has no network or external dependencies.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
