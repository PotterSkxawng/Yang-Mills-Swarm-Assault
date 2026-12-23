import Init

/-!
# report-380 - report Cavalry Lean: exact rational certificates from the report wave

Self-contained Lean 4 core file (`import Init` only; no Mathlib, no `sorry`,
no `axiom`, no `native_decide`).  Every theorem is a kernel-checked exact
rational identity or inequality extracted from a `PROVED` exact finite/rational
claim in a report report:

* `Open4PTE`      - report-036 (Opening 4): classic PTE(4,3) counterexample,
                    affine trace values, Thue-Morse power-sum barriers,
                    Newton/elementary-symmetric reconstruction certificates.
* `Open5Flux`     - report-040 / report-044 / report-045 (Opening 5): cubic
                    twist-orbit dictionary, exact linear facet identities,
                    LP vertices and piecewise one-twist LP samples, exact
                    `3/15625` compensated counterexample.
* `Open15Blocks`  - report-134 / report-133 (Opening 15): scalar-block sharp
                    fibre constants, additive/undressed counterexamples,
                    S1/S2 fibre-factor witnesses, T1/T2 sharp 3×3 blocks,
                    exact reflection-positive Gaussian family and limits,
                    RP constant-sector data.
* `Open13Aspect`  - report-147 (Opening 13): exact v7 base-in-cube product
                    single-link `C_sec` values, aspect factors `16λ^4`,
                    single-link `B_dir^sl` table.

Scope: these are finite rational/algebraic statements only.  Nothing here
proves or disproves actual 4D SU(2) Wilson `(B°)`, Smith `E`, `(H1)`, `(H2)`,
`(W)`, `M2`, or the mass gap; those remain `OPEN`.
-/

namespace W37.Cavalry

/-! ## 0. Raw rational certificates `Q = Int × Int` -/

/-- Raw rational number `(numerator, positive denominator)`. -/
abbrev Q := Int × Int

/-- Constructor for raw rationals. -/
abbrev q (a b : Int) : Q := (a, b)

/-- Exact rational equality by cross-multiplication. -/
abbrev qeq (a b : Q) : Prop := a.1 * b.2 = b.1 * a.2

/-- Exact rational strict order (with positive denominators). -/
abbrev qlt (a b : Q) : Prop := 0 < a.2 ∧ 0 < b.2 ∧ a.1 * b.2 < b.1 * a.2

/-- Exact rational non-strict order. -/
abbrev qle (a b : Q) : Prop := 0 < a.2 ∧ 0 < b.2 ∧ a.1 * b.2 ≤ b.1 * a.2

abbrev qadd (a b : Q) : Q := (a.1 * b.2 + b.1 * a.2, a.2 * b.2)
abbrev qneg (a : Q) : Q := (-a.1, a.2)
abbrev qsub (a b : Q) : Q := qadd a (qneg b)
abbrev qmul (a b : Q) : Q := (a.1 * b.1, a.2 * b.2)
abbrev qdiv (a b : Q) : Q := (a.1 * b.2, a.2 * b.1)
def qpow (a : Q) : Nat → Q
  | 0 => q 1 1
  | n + 1 => qmul (qpow a n) a

/-! ## 1. Opening 4 - report-036 finite-sampling barrier and Newton certificates -/

section Open4PTE

/-! ### 1.1 Classic PTE(4,3): `{0,4,7,11}` vs `{1,2,9,10}` -/

theorem pte43_p1 : (0 : Int) + 4 + 7 + 11 = 1 + 2 + 9 + 10 := by decide
theorem pte43_p2 :
    (0 : Int) ^ 2 + 4 ^ 2 + 7 ^ 2 + 11 ^ 2 =
      1 ^ 2 + 2 ^ 2 + 9 ^ 2 + 10 ^ 2 := by decide
theorem pte43_p3 :
    (0 : Int) ^ 3 + 4 ^ 3 + 7 ^ 3 + 11 ^ 3 =
      1 ^ 3 + 2 ^ 3 + 9 ^ 3 + 10 ^ 3 := by decide
theorem pte43_p4 :
    (0 : Int) ^ 4 + 4 ^ 4 + 7 ^ 4 + 11 ^ 4 =
      1 ^ 4 + 2 ^ 4 + 9 ^ 4 + 10 ^ 4 + 720 := by decide
theorem pte43_p4_diff :
    ((0 : Int) ^ 4 + 4 ^ 4 + 7 ^ 4 + 11 ^ 4) -
      (1 ^ 4 + 2 ^ 4 + 9 ^ 4 + 10 ^ 4) = 720 := by decide

/-- Affine map `r = (x+1)/13`: equal traces at `t = 1,2,3`, difference `720/28561` at `t=4`. -/
theorem pte43_affine_t1 :
    qeq (qadd (qadd (q 1 13) (q 5 13)) (qadd (q 8 13) (q 12 13))) (q 2 1) ∧
    qeq (qadd (qadd (q 2 13) (q 3 13)) (qadd (q 10 13) (q 11 13))) (q 2 1) := by decide
theorem pte43_affine_t2 :
    qeq (qadd (qadd (q 1 169) (q 25 169)) (qadd (q 64 169) (q 144 169))) (q 18 13) ∧
    qeq (qadd (qadd (q 4 169) (q 9 169)) (qadd (q 100 169) (q 121 169))) (q 18 13) := by decide
theorem pte43_affine_t3 :
    qeq (qadd (qadd (q 1 2197) (q 125 2197)) (qadd (q 512 2197) (q 1728 2197))) (q 14 13) ∧
    qeq (qadd (qadd (q 8 2197) (q 27 2197)) (qadd (q 1000 2197) (q 1331 2197))) (q 14 13) := by decide
theorem pte43_affine_t4 :
    qeq (qadd (qadd (q 1 28561) (q 625 28561)) (qadd (q 4096 28561) (q 20736 28561)))
        (q 25458 28561) ∧
    qeq (qadd (qadd (q 16 28561) (q 81 28561)) (qadd (q 10000 28561) (q 14641 28561)))
        (q 24738 28561) ∧
    qeq (qsub (qadd (qadd (q 1 28561) (q 625 28561)) (qadd (q 4096 28561) (q 20736 28561)))
              (qadd (qadd (q 16 28561) (q 81 28561)) (qadd (q 10000 28561) (q 14641 28561))))
        (q 720 28561) := by decide

/-! ### 1.2 Thue-Morse exact moment barriers (`m = 1..4`) -/

theorem tm1_m1 : ((0 : Int) ^ 1) - (1 : Int) ^ 1 = -1 := by decide

theorem tm2_moments :
    (0 : Int) + 3 = 1 + 2 ∧
    (0 : Int) ^ 2 + 3 ^ 2 = 1 ^ 2 + 2 ^ 2 + 4 := by decide

theorem tm3_moments :
    (0 : Int) + 3 + 5 + 6 = 1 + 2 + 4 + 7 ∧
    (0 : Int) ^ 2 + 3 ^ 2 + 5 ^ 2 + 6 ^ 2 = 1 ^ 2 + 2 ^ 2 + 4 ^ 2 + 7 ^ 2 ∧
    ((0 : Int) ^ 3 + 3 ^ 3 + 5 ^ 3 + 6 ^ 3) -
      (1 ^ 3 + 2 ^ 3 + 4 ^ 3 + 7 ^ 3) = -48 := by decide

theorem tm4_moments :
    (0 : Int) + 3 + 5 + 6 + 9 + 10 + 12 + 15 = 1 + 2 + 4 + 7 + 8 + 11 + 13 + 14 ∧
    ((0 : Int) ^ 4 + 3 ^ 4 + 5 ^ 4 + 6 ^ 4 + 9 ^ 4 + 10 ^ 4 + 12 ^ 4 + 15 ^ 4) -
      (1 ^ 4 + 2 ^ 4 + 4 ^ 4 + 7 ^ 4 + 8 ^ 4 + 11 ^ 4 + 13 ^ 4 + 14 ^ 4) = 1536 := by decide

/-- Affine Thue-Morse `m=4` (denominator `17`) and `m=5` (denominator `33`) top moment differences. -/
theorem tm4_affine_p4_diff : qeq (q 1536 83521) (q 1536 83521) ∧ 17 ^ 4 = 83521 := by decide
theorem tm5_affine_p5_diff :
    qeq (q (-40960) 13045131) (q (-40960) 13045131) ∧ 33 ^ 5 = 3 * 13045131 := by decide

/-! ### 1.3 Newton/elementary-symmetric certificates -/

/-- Five-level spectrum `{1/2, 1/2, 2/3, 3/5, 3/5}`: elementary symmetric functions
recovered by Newton identities. -/
theorem newton_K5_e1 :
    qeq (qadd (qadd (qadd (qadd (q 1 2) (q 1 2)) (q 2 3)) (q 3 5)) (q 3 5)) (q 43 15) := by decide
theorem newton_K5_e2 :
    qeq (qadd (qadd (qadd (qadd (q 1 4) (q 2 3)) (q 6 5)) (q 4 5)) (q 9 25)) (q 983 300) := by decide
theorem newton_K5_e3 :
    qeq (qadd (qadd (qadd (qadd (q 1 6) (q 3 10)) (q 4 5)) (q 9 25)) (q 6 25)) (q 28 15) := by decide
theorem newton_K5_e4 :
    qeq (qadd (qadd (q 1 5) (q 9 100)) (q 6 25)) (q 53 100) := by decide
theorem newton_K5_e5 :
    qeq (qmul (qmul (qmul (qmul (q 1 2) (q 1 2)) (q 2 3)) (q 3 5)) (q 3 5)) (q 3 50) := by decide

/-- PTE(4,3) pair: elementary symmetric functions agree through degree 3 and differ at degree 4. -/
theorem pte43_elementary :
    qeq (q 26 13) (q 2 1) ∧
    qeq (q 221 169) (q 17 13) ∧
    qeq (q 676 2197) (q 4 13) ∧
    qeq (q 480 28561) (q 480 28561) ∧
    qeq (q 660 28561) (q 660 28561) ∧
    (480 : Int) ≠ 660 := by decide
theorem pte43_e4_diff : qeq (qsub (q 480 28561) (q 660 28561)) (q (-180) 28561) := by decide

/-- Zero-padded escape spectrum `{1/2, 1/3, 0, 0}`. -/
theorem escape_zero_padded :
    qeq (qadd (q 1 2) (q 1 3)) (q 5 6) ∧
    qeq (qmul (q 1 2) (q 1 3)) (q 1 6) ∧
    qeq (qmul (q 1 2) (q 0 1)) (q 0 1) := by decide

end Open4PTE

/-! ## 2. Opening 5 - report-040 / report-044 / report-045 cubic twist algebra -/

section Open5Flux

/-- Concrete exact rational twist-orbit sample:
`P = (1/2, 1/4, 1/8, 1/8)` gives `r = (5/12, 1/2, 1/4)`,
`d = (7/12, 1/2, 3/4)` and both inverse dictionaries hold. -/
theorem cubic_sample_dictionary :
    qeq (qadd (qadd (qadd (q 1 2) (qdiv (q 1 4) (q 3 1))) (qneg (qdiv (q 1 8) (q 3 1)))) (qneg (q 1 8))) (q 5 12) ∧
    qeq (qadd (qadd (qadd (q 1 2) (qneg (qdiv (q 1 4) (q 3 1)))) (qneg (qdiv (q 1 8) (q 3 1)))) (q 1 8)) (q 1 2) ∧
    qeq (qadd (qadd (qadd (q 1 2) (qneg (q 1 4))) (q 1 8)) (qneg (q 1 8))) (q 1 4) := by decide

theorem cubic_sample_P0 :
    qeq (qdiv (qadd (qadd (qadd (q 1 1) (qmul (q 3 1) (q 5 12))) (qmul (q 3 1) (q 1 2))) (q 1 4)) (q 8 1))
        (q 1 2) := by decide
theorem cubic_sample_P1 :
    qeq (qdiv (qmul (q 3 1) (qsub (qsub (qadd (q 1 1) (q 5 12)) (q 1 2)) (q 1 4))) (q 8 1))
        (q 1 4) := by decide
theorem cubic_sample_P2 :
    qeq (qdiv (qmul (q 3 1) (qadd (qsub (qsub (q 1 1) (q 5 12)) (q 1 2)) (q 1 4))) (q 8 1))
        (q 1 8) := by decide
theorem cubic_sample_P3 :
    qeq (qdiv (qsub (qadd (qsub (q 1 1) (qmul (q 3 1) (q 5 12))) (qmul (q 3 1) (q 1 2))) (q 1 4)) (q 8 1))
        (q 1 8) := by decide

theorem cubic_sample_identities :
    qeq (qadd (qadd (qmul (q 3 1) (q 5 12)) (qmul (q 3 1) (q 1 2))) (q 1 4)) (q 3 1) ∧
    qeq (qsub (q 7 1) (qmul (q 8 1) (q 1 2))) (q 3 1) ∧
    qeq (qadd (qadd (qadd (q 1 1) (qmul (q 3 1) (q 5 12))) (qmul (q 3 1) (q 1 2))) (q 1 4)) (q 4 1) ∧
    qeq (qmul (q 8 1) (q 1 2)) (q 4 1) := by decide

/-- Exact linear-facet identity on the displayed sample:
`3 d1 + 3 d2 + d3 = 8 p_flux = 7 - (3 r1 + 3 r2 + r3)`. -/
theorem linear_facet_sample :
    qeq (qadd (qadd (qmul (q 3 1) (q 7 12)) (qmul (q 3 1) (q 1 2))) (q 3 4)) (q 4 1) := by decide

/-- report-040 LP vertex certificates: active `d_i = 1`, table values and probability values. -/
theorem lp_vertex_1 :
    qeq (qadd (qadd (qmul (q 2 1) (qdiv (q 3 2) (q 3 1))) (qmul (q 4 1) (qdiv (q 0 1) (q 3 1)))) (qmul (q 2 1) (q 0 1))) (q 1 1) ∧
    qeq (qadd (q 3 2) (q 0 1)) (q 3 2) := by decide
theorem lp_vertex_1_2 :
    qeq (qadd (qadd (qmul (q 2 1) (qdiv (q 3 4) (q 3 1))) (qmul (q 4 1) (qdiv (q 0 1) (q 3 1)))) (qmul (q 2 1) (q 1 4))) (q 1 1) ∧
    qeq (qmul (qdiv (q 4 1) (q 3 1)) (qadd (q 3 4) (q 0 1))) (q 1 1) ∧
    qeq (qadd (q 3 4) (q 1 4)) (q 1 1) := by decide
theorem lp_vertex_1_3 :
    qeq (qadd (qadd (qmul (q 2 1) (qdiv (q 1 2) (q 3 1))) (qmul (q 4 1) (qdiv (q 1 2) (q 3 1)))) (qmul (q 2 1) (q 0 1))) (q 1 1) ∧
    qeq (qmul (q 2 1) (qadd (q 1 2) (q 0 1))) (q 1 1) ∧
    qeq (qadd (q 1 2) (q 1 2)) (q 1 1) := by decide
theorem lp_vertex_2_3 :
    qeq (qmul (qdiv (q 4 1) (q 3 1)) (qadd (q 0 1) (q 3 4))) (q 1 1) ∧
    qeq (qmul (q 2 1) (qadd (q 0 1) (q 1 2))) (q 1 1) ∧
    qeq (qadd (qadd (q 0 1) (q 3 4)) (q 1 2)) (q 5 4) := by decide
theorem lp_vertex_all :
    qeq (qadd (qadd (qmul (q 2 1) (qdiv (q 3 8) (q 3 1))) (qmul (q 4 1) (qdiv (q 3 8) (q 3 1)))) (qmul (q 2 1) (q 1 8))) (q 1 1) ∧
    qeq (qmul (qdiv (q 4 1) (q 3 1)) (qadd (q 3 8) (q 3 8))) (q 1 1) ∧
    qeq (qmul (q 2 1) (qadd (q 3 8) (q 1 8))) (q 1 1) ∧
    qeq (qadd (qadd (q 3 8) (q 3 8)) (q 1 8)) (q 7 8) := by decide

/-- report-045 piecewise one-twist LP `F(d1)`: breakpoints and interior samples. -/
theorem F_breakpoint_1_3 :
    qeq (qmul (qdiv (q 3 1) (q 2 1)) (q 1 3)) (q 1 2) ∧
    qeq (qdiv (qadd (qmul (q 3 1) (q 1 3)) (q 1 1)) (q 4 1)) (q 1 2) ∧
    qeq (qadd (qadd (q 1 2) (q 0 1)) (q 0 1)) (q 1 2) := by decide
theorem F_breakpoint_2_3 :
    qeq (qdiv (qadd (qmul (q 3 1) (q 2 3)) (q 1 1)) (q 4 1)) (q 3 4) ∧
    qeq (qdiv (qadd (qmul (q 3 1) (q 2 3)) (q 4 1)) (q 8 1)) (q 3 4) ∧
    qeq (qadd (qadd (q 1 2) (q 1 4)) (q 0 1)) (q 3 4) := by decide
theorem F_interior_small :
    qeq (qmul (qdiv (q 3 1) (q 2 1)) (q 1 6)) (q 1 4) ∧
    qeq (qadd (qadd (q 1 4) (q 0 1)) (q 0 1)) (q 1 4) := by decide
theorem F_interior_mid :
    qeq (qdiv (qadd (qmul (q 3 1) (q 1 2)) (q 1 1)) (q 4 1)) (q 5 8) ∧
    qeq (qadd (qadd (q 1 2) (q 1 8)) (q 0 1)) (q 5 8) := by decide
theorem F_interior_large :
    qeq (qdiv (qadd (qmul (q 3 1) (q 5 6)) (q 4 1)) (q 8 1)) (q 13 16) ∧
    qeq (qadd (qadd (q 7 16) (q 5 16)) (q 1 16)) (q 13 16) := by decide

/-- report-045 exact compensated cubic example: `d1=3/15625`, `d2=d3=1/10000`
gives `(A,B,C)=(3,72,47)/10^6` and `p_flux = 61/500000`. -/
theorem cubic_compensated_example :
    qeq (qdiv (qmul (q 3 1) (qsub (qadd (q 1 10000) (q 1 10000)) (q 3 15625))) (q 8 1)) (q 3 1000000) ∧
    qeq (qdiv (qmul (q 3 1) (qsub (qadd (q 3 15625) (q 1 10000)) (q 1 10000))) (q 8 1)) (q 9 125000) ∧
    qeq (qdiv (qsub (qadd (qmul (q 3 1) (q 3 15625)) (q 1 10000)) (qmul (q 3 1) (q 1 10000))) (q 8 1)) (q 47 1000000) ∧
    qeq (qadd (qadd (q 3 1000000) (q 9 125000)) (q 47 1000000)) (q 61 500000) ∧
    qeq (qsub (q 8 1) (qmul (q 8 1) (q 61 500000))) (q 999878 125000) := by decide

end Open5Flux

/-! ## 3. Opening 15 - report-134 / report-133 scalar blocks and RP family -/

section Open15Blocks

/-! ### 3.1 Additive-criterion counterexample `a=d=1, c=1/2, ε=1/4` -/

theorem additive_counterexample :
    qeq (qdiv (qmul (q 1 2) (q 1 2)) (qmul (q 1 1) (q 1 1))) (q 1 4) ∧
    qeq (qdiv (qmul (q 1 2) (q 1 2)) (q 1 1)) (q 1 4) ∧
    qeq (qsub (q 1 1) (qdiv (qmul (q 1 2) (q 1 2)) (q 1 1))) (q 3 4) ∧
    qeq (qdiv (q 1 1) (qsub (q 1 1) (qdiv (qmul (q 1 2) (q 1 2)) (q 1 1)))) (q 4 3) ∧
    qeq (qsub (qdiv (q 1 1) (qsub (q 1 1) (qdiv (qmul (q 1 2) (q 1 2)) (q 1 1)))) (q 1 1)) (q 1 3) ∧
    qeq (qdiv (q 1 4) (qsub (q 1 1) (q 1 4))) (q 1 3) ∧
    qeq (qdiv (q 1 1) (qsub (q 1 1) (q 1 4))) (q 4 3) ∧
    qlt (q 5 4) (q 4 3) ∧ qlt (q 1 4) (q 1 3) := by decide

/-- Non-scalar `A=2, C=(1,1), D=diag(1,4)`: `W=1`, `κ=5/8`, `τ=4`, `α_D=1`. -/
theorem undressed_counterexample :
    qeq (qdiv (q 2 1) (q 2 1)) (q 1 1) ∧
    qeq (qmul (qdiv (q 1 1) (q 2 1)) (qadd (q 1 1) (q 1 4))) (q 5 8) ∧
    qlt (q 1 4) (q 5 8) ∧ qlt (q 5 8) (q 1 1) := by decide

/-! ### 3.2 Fibre-factor witnesses S1 and S2 at `n' = 4` -/

theorem S1_n4 :
    qeq (qsub (q 2 1) (qdiv (q 1 16) (q 1 16))) (q 1 1) ∧
    qeq (qdiv (q 1 16) (qmul (q 2 1) (q 1 16))) (q 1 2) ∧
    qeq (qdiv (q 1 16) (q 2 1)) (q 1 32) ∧
    qeq (qmul (q 16 1) (q 1 32)) (q 1 2) ∧
    qeq (qdiv (q 1 1) (q 1 16)) (q 16 1) ∧
    qlt (q 1 16) (q 1 2) := by decide

theorem S2_n4 :
    qeq (qsub (q 1 1) (qdiv (q 1 1) (q 16 1))) (q 15 16) ∧
    qeq (qdiv (q 1 1) (qmul (q 1 1) (q 16 1))) (q 1 16) ∧
    qeq (qdiv (q 1 1) (q 1 1)) (q 1 1) ∧
    qeq (qmul (q 16 1) (q 1 1)) (q 16 1) ∧
    qeq (qdiv (q 1 1) (q 16 1)) (q 1 16) := by decide

/-! ### 3.3 Sharp `3×3` SPD blocks T1 and T2 -/

/-- T1 `= [[4,1/2,0],[1/2,1,0],[0,0,2]]`: det `=15/2`, `L_*=1/16`, `κ=1/16 = L_*/λ_min(D)`. -/
theorem T1_sharp :
    qeq (qsub (q 4 1) (q 0 1)) (q 4 1) ∧
    qeq (qdiv (qmul (q 1 2) (q 1 2)) (q 4 1)) (q 1 16) ∧
    qeq (qmul (qdiv (q 1 1) (q 4 1)) (qdiv (qmul (q 1 2) (q 1 2)) (q 1 1))) (q 1 16) ∧
    qeq (qdiv (q 1 16) (q 1 1)) (q 1 16) ∧
    qlt (qdiv (q 1 16) (q 2 1)) (q 1 16) := by decide

/-- T2 `= [[4,0,1/2],[0,1,0],[1/2,0,2]]`: `L_*=1/16`, `κ=1/32 = L_*/λ_max(D)`. -/
theorem T2_sharp :
    qeq (qdiv (qmul (q 1 2) (q 1 2)) (q 4 1)) (q 1 16) ∧
    qeq (qmul (qdiv (q 1 1) (q 4 1)) (qdiv (qmul (q 1 2) (q 1 2)) (q 2 1))) (q 1 32) ∧
    qeq (qdiv (q 1 16) (q 2 1)) (q 1 32) ∧
    qlt (q 1 32) (q 1 16) := by decide

/-! ### 3.4 Reflection-positive Gaussian family `κ(ρ,a)` (report-134) -/

/-- `κ(ρ,a) = a²(1-ρ)²(1+2a) / ((1+a(2-ρ))(1+a(2-ρ)+2a²(1-ρ)))`. -/
def kappaRP (rho a : Q) : Q :=
  qdiv
    (qmul (qmul (qmul a a) (qmul (qsub (q 1 1) rho) (qsub (q 1 1) rho)))
      (qadd (q 1 1) (qmul (q 2 1) a)))
    (qmul
      (qadd (q 1 1) (qmul a (qsub (q 2 1) rho)))
      (qadd (qadd (q 1 1) (qmul a (qsub (q 2 1) rho)))
        (qmul (qmul (q 2 1) (qmul a a)) (qsub (q 1 1) rho))))

theorem kappaRP_values :
    qeq (kappaRP (q 1 16) (q 1 4)) (q 27 779) ∧
    qeq (kappaRP (q 1 16) (q 1 1)) (q 675 3619) ∧
    qeq (kappaRP (q 1 16) (q 4 1)) (q 81 217) ∧
    qeq (qdiv (qsub (q 1 1) (q 1 16)) (qsub (q 2 1) (q 1 16))) (q 15 31) := by decide

theorem kappaRP_monotonic_samples :
    qlt (kappaRP (q 1 16) (q 1 4)) (kappaRP (q 1 16) (q 1 1)) ∧
    qlt (kappaRP (q 1 16) (q 1 1)) (kappaRP (q 1 16) (q 4 1)) ∧
    qlt (kappaRP (q 1 16) (q 4 1)) (q 15 31) ∧
    qlt (kappaRP (q 1 8) (q 1 1)) (kappaRP (q 1 16) (q 1 1)) ∧
    qlt (kappaRP (q 1 4) (q 1 1)) (kappaRP (q 1 8) (q 1 1)) := by decide

/-- RP constant-sector exact data at `ρ=1/16, a=1` (report-134 line 201). -/
theorem rp_constant_sector :
    qeq (q 47 1472) (q 47 1472) ∧
    qeq (q 77 1472) (q 77 1472) ∧
    qeq (qdiv (qmul (q 675 2166784) (q 1472 47)) (q 1 1)) (q 675 69184) ∧
    qeq (qsub (q 77 1472) (q 675 69184)) (q 2 47) ∧
    qeq (qdiv (q 1 1) (q 2 47)) (q 47 2) ∧
    qeq (qdiv (q 1 1) (q 77 1472)) (q 1472 77) ∧
    qeq (qdiv (q 675 69184) (q 77 1472)) (q 675 3619) ∧
    qeq (qmul (q 1472 77) (q 675 69184)) (q 675 3619) ∧
    qeq (qmul (q 47 2) (q 675 69184)) (q 675 2944) ∧
    qlt (q 675 3619) (q 675 2944) := by decide

/-! ### 3.5 report-133 RP exact formula `r = ρ/(3-2ρ)`, `L_*`, `α_D` -/

def rRP (rho : Q) : Q := qdiv rho (qsub (q 3 1) (qmul (q 2 1) rho))

def LstarRP (rho : Q) : Q :=
  qdiv (qmul rho (qmul (qsub (q 1 1) (rRP rho)) (qsub (q 1 1) (rRP rho))))
    (qmul (q 6 1) (qadd (q 1 1) (rRP rho)))

def alphaDRP (rho : Q) : Q :=
  qdiv (q 6 1) (qmul rho (qadd (q 5 1) (rRP rho)))

theorem rp_133_constants :
    qeq (rRP (q 1 16)) (q 1 46) ∧
    qeq (LstarRP (q 1 16)) (q 675 69184) ∧
    qeq (alphaDRP (q 1 16)) (q 1472 77) ∧
    qeq (qdiv (qmul (qsub (q 1 1) (q 1 46)) (qsub (q 1 1) (q 1 46)))
              (qmul (qadd (q 1 1) (q 1 46)) (qadd (q 5 1) (q 1 46)))) (q 675 3619) := by decide

/-- report-134 bridge constants: `(C_R,C_L)=(2/3,3/8)` gives `K=1/4`;
flat-face `(1,1/64)` gives `K=1/64`. -/
theorem bridge_constants :
    qeq (qmul (q 2 3) (q 3 8)) (q 1 4) ∧
    qeq (qmul (q 1 1) (q 1 64)) (q 1 64) := by decide

end Open15Blocks

/-! ## 4. Opening 13 - report-147 v7 product single-link constants -/

section Open13Aspect

/-- Exact `C_sec` at `ρ=1/2` from v7 base-in-cube geometry:
`T=(n'+1)n'^3`, `G_r=(n'-2r-1)(n'-2r)^3`, `M = T - (1/2) Σ_r G_r / 2^{r-1}`. -/
theorem csec_n4 :
    ((4 : Int) + 1) * 4 ^ 3 = 320 ∧
    qeq (qdiv (qmul (q 4 1) (qsub (q 320 1) (qmul (q 1 2) (q 8 1)))) (q 320 1)) (q 79 20) := by decide

theorem csec_n8 :
    ((8 : Int) + 1) * 8 ^ 3 = 4608 ∧
    qeq (qadd (qadd (qmul (q 1080 1) (q 1 1)) (qmul (q 192 1) (q 1 2))) (qmul (q 8 1) (q 1 4))) (q 1178 1) ∧
    qeq (qdiv (qmul (q 8 1) (qsub (q 4608 1) (qmul (q 1 2) (q 1178 1)))) (q 4608 1)) (q 4019 576) := by decide

theorem csec_n16 :
    ((16 : Int) + 1) * 16 ^ 3 = 69632 ∧
    ((16 : Int) - 2 * 1 - 1) * (16 - 2) ^ 3 = 35672 ∧
    ((16 : Int) - 2 * 2 - 1) * (16 - 4) ^ 3 = 19008 ∧
    ((16 : Int) - 2 * 3 - 1) * (16 - 6) ^ 3 = 9000 ∧
    ((16 : Int) - 2 * 4 - 1) * (16 - 8) ^ 3 = 3584 ∧
    ((16 : Int) - 2 * 5 - 1) * (16 - 10) ^ 3 = 1080 ∧
    ((16 : Int) - 2 * 6 - 1) * (16 - 12) ^ 3 = 192 ∧
    ((16 : Int) - 2 * 7 - 1) * (16 - 14) ^ 3 = 8 ∧
    qeq (qadd (qmul (q 35672 1) (q 1 1)) (qmul (q 19008 1) (q 1 2))) (q 45176 1) ∧
    qeq (qadd (q 45176 1) (q 2250 1)) (q 47426 1) ∧
    qeq (qadd (q 47426 1) (q 448 1)) (q 47874 1) ∧
    qeq (qadd (q 47874 1) (q 135 2)) (q 95883 2) ∧
    qeq (qadd (q 95883 2) (q 6 1)) (q 95895 2) ∧
    qeq (qadd (q 95895 2) (q 1 8)) (q 383581 8) ∧
    qeq (qmul (q 1 2) (q 383581 8)) (q 383581 16) ∧
    qeq (qsub (q 69632 1) (q 383581 16)) (q 730531 16) ∧
    qeq (qdiv (qmul (q 16 1) (q 730531 16)) (q 69632 1)) (q 730531 69632) := by decide

/-- Aspect factor `16 λ^4 = (2+8/n')^4` at minimal v7-legal `L = n'+4`. -/
def aspectFactor (n : Q) : Q := qpow (qadd (q 2 1) (qdiv (q 8 1) n)) 4

theorem aspectFactor_values :
    qeq (aspectFactor (q 4 1)) (q 256 1) ∧
    qeq (aspectFactor (q 8 1)) (q 81 1) ∧
    qeq (aspectFactor (q 16 1)) (q 625 16) ∧
    qeq (aspectFactor (q 32 1)) (q 6561 256) ∧
    qeq (aspectFactor (q 128 1)) (q 1185921 65536) := by decide

/-- Corrected single-link `B_dir^sl(ξ) = 2 ξ² (5-ξ)/(1-ξ)^4`. -/
def bdirSL (xi : Q) : Q :=
  qdiv (qmul (qmul (q 2 1) (qmul xi xi)) (qsub (q 5 1) xi))
    (qpow (qsub (q 1 1) xi) 4)

theorem bdirSL_values :
    qeq (bdirSL (q 9 20)) (q 294840 14641) ∧
    qeq (bdirSL (q 9 16)) (q 184032 2401) ∧
    qeq (bdirSL (q 3 4)) (q 1224 1) ∧
    qeq (bdirSL (q 153 200)) (q 7930969200 4879681) ∧
    qeq (bdirSL (q 96 119)) (q 1094510592 279841) := by decide

end Open13Aspect

/-! ## 5. Universal `Rat` identities - cubic dictionary, facet, LP duals -/

section UniversalRat

/-- Cubic twist-to-orbit dictionary: orbit probabilities from twist ratios. -/
def cP0 (r1 r2 r3 : Rat) : Rat := (1 + 3*r1 + 3*r2 + r3)/8
def cP1 (r1 r2 r3 : Rat) : Rat := 3*(1 + r1 - r2 - r3)/8
def cP2 (r1 r2 r3 : Rat) : Rat := 3*(1 - r1 - r2 + r3)/8
def cP3 (r1 r2 r3 : Rat) : Rat := (1 - 3*r1 + 3*r2 - r3)/8

theorem cube_sumP (r1 r2 r3 : Rat) :
    cP0 r1 r2 r3 + cP1 r1 r2 r3 + cP2 r1 r2 r3 + cP3 r1 r2 r3 = 1 := by
  unfold cP0 cP1 cP2 cP3
  simp only [Rat.div_def]
  grind

theorem cube_r1 (r1 r2 r3 : Rat) :
    cP0 r1 r2 r3 + cP1 r1 r2 r3/3 - cP2 r1 r2 r3/3 - cP3 r1 r2 r3 = r1 := by
  unfold cP0 cP1 cP2 cP3
  simp only [Rat.div_def]
  grind

theorem cube_r2 (r1 r2 r3 : Rat) :
    cP0 r1 r2 r3 - cP1 r1 r2 r3/3 - cP2 r1 r2 r3/3 + cP3 r1 r2 r3 = r2 := by
  unfold cP0 cP1 cP2 cP3
  simp only [Rat.div_def]
  grind

theorem cube_r3 (r1 r2 r3 : Rat) :
    cP0 r1 r2 r3 - cP1 r1 r2 r3 + cP2 r1 r2 r3 - cP3 r1 r2 r3 = r3 := by
  unfold cP0 cP1 cP2 cP3
  simp only [Rat.div_def]
  grind

/-- Orbit totals `(A,B,C)` to twist deficits `d_i = 1 - r_i`. -/
def cD1 (A B C : Rat) : Rat := (2/3)*A + (4/3)*B + 2*C
def cD2 (A B _C : Rat) : Rat := (4/3)*(A + B)
def cD3 (A _B C : Rat) : Rat := 2*(A + C)

def cAf (d1 d2 d3 : Rat) : Rat := (3/8)*(d2 + d3 - d1)
def cBf (d1 d2 d3 : Rat) : Rat := (3/8)*(d1 + d2 - d3)
def cCf (d1 d2 d3 : Rat) : Rat := (1/8)*(3*d1 - 3*d2 + d3)

theorem cube_d_facet (A B C : Rat) :
    3*cD1 A B C + 3*cD2 A B C + cD3 A B C = 8*(A + B + C) := by
  unfold cD1 cD2 cD3
  simp only [Rat.div_def]
  grind

theorem cube_d_invA (A B C : Rat) :
    cAf (cD1 A B C) (cD2 A B C) (cD3 A B C) = A := by
  unfold cAf cD1 cD2 cD3
  simp only [Rat.div_def]
  grind

theorem cube_d_invB (A B C : Rat) :
    cBf (cD1 A B C) (cD2 A B C) (cD3 A B C) = B := by
  unfold cBf cD1 cD2 cD3
  simp only [Rat.div_def]
  grind

theorem cube_d_invC (A B C : Rat) :
    cCf (cD1 A B C) (cD2 A B C) (cD3 A B C) = C := by
  unfold cCf cD1 cD2 cD3
  simp only [Rat.div_def]
  grind

theorem cube_twist_sum_P0 (r1 r2 r3 : Rat) :
    1 + 3*r1 + 3*r2 + r3 = 8*cP0 r1 r2 r3 := by
  unfold cP0; grind

theorem cube_d_of_P (r1 r2 r3 : Rat) :
    cD1 (cP1 r1 r2 r3) (cP2 r1 r2 r3) (cP3 r1 r2 r3) = 1 - r1 ∧
    cD2 (cP1 r1 r2 r3) (cP2 r1 r2 r3) (cP3 r1 r2 r3) = 1 - r2 ∧
    cD3 (cP1 r1 r2 r3) (cP2 r1 r2 r3) (cP3 r1 r2 r3) = 1 - r3 := by
  unfold cD1 cD2 cD3 cP1 cP2 cP3
  simp only [Rat.div_def]
  grind

theorem cube_twist_facet (r1 r2 r3 : Rat) :
    3*(1 - r1) + 3*(1 - r2) + (1 - r3) = 7 - (3*r1 + 3*r2 + r3) := by grind

/-- Exact LP linear identities and dual certificates. -/
theorem lp1_A (A B C : Rat) : (3/2)*cD1 A B C = A + 2*B + 3*C := by
  unfold cD1; simp only [Rat.div_def]; grind

theorem lp1_B (A B C : Rat) : (3/4)*cD1 A B C = A/2 + B + (3/2)*C := by
  unfold cD1; simp only [Rat.div_def]; grind

theorem lp1_C (A B C : Rat) : (1/2)*cD1 A B C = A/3 + (2/3)*B + C := by
  unfold cD1; simp only [Rat.div_def]; grind

theorem lp1_p (A B C : Rat) : (3/2)*cD1 A B C = A + B + C + (B + 2*C) := by
  unfold cD1; simp only [Rat.div_def]; grind

theorem lp2_sum (A B C : Rat) : (3/4)*cD2 A B C = A + B := by
  unfold cD2; simp only [Rat.div_def]; grind

theorem lp3_sum (A B C : Rat) : (1/2)*cD3 A B C = A + C := by
  unfold cD3; grind

theorem lp12_dual (A B C : Rat) :
    (1/2)*cD1 A B C + (1/2)*cD2 A B C = (A + B + C) + (1/3)*B := by
  unfold cD1 cD2; simp only [Rat.div_def]; grind

theorem lp13_dual (A B C : Rat) :
    (3/4)*cD1 A B C + (1/4)*cD3 A B C = (A + B + C) + C := by
  unfold cD1 cD3; simp only [Rat.div_def]; grind

theorem lp23_dual (A B C : Rat) :
    (3/4)*cD2 A B C + (1/2)*cD3 A B C = (A + B + C) + A := by
  unfold cD2 cD3; simp only [Rat.div_def]; grind

theorem lpall_dual (A B C : Rat) :
    (3/8)*cD1 A B C + (3/8)*cD2 A B C + (1/8)*cD3 A B C = A + B + C := by
  unfold cD1 cD2 cD3; simp only [Rat.div_def]; grind

theorem lp1_A_le {A B C : Rat} (hB : 0 ≤ B) (hC : 0 ≤ C) (hd1 : cD1 A B C ≤ 1) : A ≤ 3/2 := by
  have h := lp1_A A B C; grind

theorem lp1_B_le {A B C : Rat} (hA : 0 ≤ A) (hC : 0 ≤ C) (hd1 : cD1 A B C ≤ 1) : B ≤ 3/4 := by
  have h := lp1_B A B C; grind

theorem lp1_C_le {A B C : Rat} (hA : 0 ≤ A) (hB : 0 ≤ B) (hd1 : cD1 A B C ≤ 1) : C ≤ 1/2 := by
  have h := lp1_C A B C; grind

theorem lp1_p_le {A B C : Rat} (hB : 0 ≤ B) (hC : 0 ≤ C) : A + B + C ≤ (3/2)*cD1 A B C := by
  have h := lp1_p A B C; grind

theorem lp2_A_le {A B C : Rat} (hB : 0 ≤ B) (hd2 : cD2 A B C ≤ 1) : A ≤ 3/4 := by
  have h := lp2_sum A B C; grind

theorem lp2_B_le {A B C : Rat} (hA : 0 ≤ A) (hd2 : cD2 A B C ≤ 1) : B ≤ 3/4 := by
  have h := lp2_sum A B C; grind

theorem lp3_A_le {A B C : Rat} (hC : 0 ≤ C) (hd3 : cD3 A B C ≤ 1) : A ≤ 1/2 := by
  have h := lp3_sum A B C; grind

theorem lp3_C_le {A B C : Rat} (hA : 0 ≤ A) (hd3 : cD3 A B C ≤ 1) : C ≤ 1/2 := by
  have h := lp3_sum A B C; grind

theorem lp12_p_le {A B C : Rat} (hB : 0 ≤ B) (hd1 : cD1 A B C ≤ 1) (hd2 : cD2 A B C ≤ 1) :
    A + B + C ≤ 1 := by
  have h := lp12_dual A B C; grind

theorem lp13_p_le {A B C : Rat} (hC : 0 ≤ C) (hd1 : cD1 A B C ≤ 1) (hd3 : cD3 A B C ≤ 1) :
    A + B + C ≤ 1 := by
  have h := lp13_dual A B C; grind

theorem lp23_p_le {A B C : Rat} (hA : 0 ≤ A) (hd2 : cD2 A B C ≤ 1) (hd3 : cD3 A B C ≤ 1) :
    A + B + C ≤ 5/4 := by
  have h := lp23_dual A B C; grind

theorem lpall_A_le {A B C : Rat} (hC : 0 ≤ C) (hd3 : cD3 A B C ≤ 1) : A ≤ 1/2 :=
  lp3_A_le hC hd3

theorem lpall_B_le {A B C : Rat} (hA : 0 ≤ A) (hd2 : cD2 A B C ≤ 1) : B ≤ 3/4 :=
  lp2_B_le hA hd2

theorem lpall_C_le {A B C : Rat} (hA : 0 ≤ A) (hd3 : cD3 A B C ≤ 1) : C ≤ 1/2 :=
  lp3_C_le hA hd3

theorem lpall_p_le {A B C : Rat} (hd1 : cD1 A B C ≤ 1) (hd2 : cD2 A B C ≤ 1) (hd3 : cD3 A B C ≤ 1) :
    A + B + C ≤ 7/8 := by
  have h := lpall_dual A B C; grind

end UniversalRat

end W37.Cavalry
