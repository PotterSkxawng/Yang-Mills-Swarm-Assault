import Init

/-!
# YM.W38C23.SeriesCore

Self-contained Lean 4 rational core for the report-380 independent audit of the
coarse-activity beta^18 coefficient and the cost<=18 Borel t=2 ledger.

* `import Init` only; no Mathlib, no `sorry`, no custom `axiom`,
  no `native_decide`.
* `B1..B4` are the exact beta-series coefficients of `I_k(beta)/beta`:
  coefficient at degree `d = 2m+k-1` is `1 / (2^(2m+k) m! (m+k)!)`.
* `T1,T2,T3` are the exact series of `(n+1) I_{n+1}(beta)/I_1(beta)` through beta^18.
  Theorems `R*` check `B1 * Tn = (n+1) B_{n+1}` coefficientwise, which together
  with `B1(0) = 1/2 != 0` certifies the ratio series through the truncated order.
* `P*`, `Q*`, `M*` are intermediate convolution powers; theorems `P*_d` etc.
  check each convolution coefficient.
* `beta18_exact` assembles the completed beta^18 coefficient from the exact
  area amplitudes (checked in `area18_distribution`) and mixed cost-16 terms.
* `borel_cost18_exact` checks the integer leading-log numerator 32,035,216.

Scope: exact finite rational arithmetic only; no actual 4D SU(2) Wilson
mass-gap or Clay claim is formalized here.
-/

namespace YM.W38C23

def sumRange : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n + 1, f => sumRange n f + f n

def coeff (p : List Rat) (i : Nat) : Rat := p.getD i 0

/-- Coefficient of `beta^d` in the product of two truncated series. -/
def mulCoeff (a b : List Rat) (d : Nat) : Rat :=
  sumRange (d + 1) (fun i => coeff a i * coeff b (d - i))

theorem sumRange_add (n : Nat) (f g : Nat → Rat) :
    sumRange n (fun i => f i + g i) = sumRange n f + sumRange n g := by
  induction n with
  | zero => simp [sumRange]; grind
  | succ k ih => simp [sumRange, ih]; grind

theorem sumRange_congr (n : Nat) (f g : Nat → Rat) (h : ∀ i, f i = g i) :
    sumRange n f = sumRange n g := by
  induction n with
  | zero => simp [sumRange]
  | succ k ih => simp [sumRange, ih, h]

def B1 : List Rat :=
  [(1 / 2), 0, (1 / 16), 0, (1 / 384), 0, (1 / 18432), 0, (1 / 1474560), 0, (1 / 176947200), 0, (1 / 29727129600), 0, (1 / 6658877030400), 0, (1 / 1917756584755200), 0, (1 / 690392370511872000)]

def B2 : List Rat :=
  [0, (1 / 8), 0, (1 / 96), 0, (1 / 3072), 0, (1 / 184320), 0, (1 / 17694720), 0, (1 / 2477260800), 0, (1 / 475634073600), 0, (1 / 119859786547200), 0, (1 / 38355131695104000), 0]

def B3 : List Rat :=
  [0, 0, (1 / 48), 0, (1 / 768), 0, (1 / 30720), 0, (1 / 2211840), 0, (1 / 247726080), 0, (1 / 39636172800), 0, (1 / 8561413324800), 0, (1 / 2397195730944000), 0, (1 / 843812897292288000)]

def B4 : List Rat :=
  [0, 0, 0, (1 / 384), 0, (1 / 7680), 0, (1 / 368640), 0, (1 / 30965760), 0, (1 / 3963617280), 0, (1 / 713451110400), 0, (1 / 171228266496000), 0, (1 / 52738306080768000), 0]

def T1 : List Rat :=
  [0, (1 / 2), 0, (-(1 / 48)), 0, (1 / 768), 0, (-(1 / 11520)), 0, (13 / 2211840), 0, (-(11 / 27525120)), 0, (647 / 23781703680), 0, (-(1133 / 611529523200)), 0, (43213 / 342456532992000), 0]

def T2 : List Rat :=
  [0, 0, (1 / 8), 0, (-(1 / 128)), 0, (1 / 1920), 0, (-(13 / 368640)), 0, (11 / 4587520), 0, (-(647 / 3963617280)), 0, (1133 / 101921587200), 0, (-(43213 / 57076088832000)), 0, (777013 / 15068087451648000)]

def T3 : List Rat :=
  [0, 0, 0, (1 / 48), 0, (-(1 / 640)), 0, (1 / 9216), 0, (-(23 / 3096576)), 0, (251 / 495452160), 0, (-(6157 / 178362777600)), 0, (50329 / 21403533312000), 0, (-(30167 / 188351093145600)), 0]

def P2 : List Rat :=
  [0, 0, (1 / 4), 0, (-(1 / 48)), 0, (1 / 576), 0, (-(13 / 92160)), 0, (11 / 983040), 0, (-(647 / 743178240)), 0, (1133 / 16986931200), 0, (-(43213 / 8561413324800)), 0, (777013 / 2054739197952000)]

def P4 : List Rat :=
  [0, 0, 0, 0, (1 / 16), 0, (-(1 / 96)), 0, (1 / 768), 0, (-(79 / 552960)), 0, (769 / 53084160), 0, (-(517 / 371589120)), 0, (91589 / 713451110400), 0, (-(196613 / 17122826649600))]

def P6 : List Rat :=
  [0, 0, 0, 0, 0, 0, (1 / 64), 0, (-(1 / 256)), 0, (1 / 1536), 0, (-(397 / 4423680)), 0, (1561 / 141557760), 0, (-(14891 / 11890851840)), 0, (459541 / 3424565329920)]

def P8 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, (1 / 256), 0, (-(1 / 768)), 0, (5 / 18432), 0, (-(199 / 4423680)), 0, (2753 / 424673280), 0, (-(15121 / 17836277760))]

def P10 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 1024), 0, (-(5 / 12288)), 0, (5 / 49152), 0, (-(31 / 1572864)), 0, (1475 / 452984832)]

def P12 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 4096), 0, (-(1 / 8192)), 0, (7 / 196608), 0, (-(1117 / 141557760))]

def P13 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 8192), 0, (-(13 / 196608)), 0, (65 / 3145728), 0]

def P14 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 16384), 0, (-(7 / 196608)), 0, (7 / 589824)]

def P16 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 65536), 0, (-(1 / 98304))]

def P18 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 262144)]

def Q2 : List Rat :=
  [0, 0, 0, 0, (1 / 64), 0, (-(1 / 512)), 0, (47 / 245760), 0, (-(5 / 294912)), 0, (587 / 412876800), 0, (-(1013 / 8808038400)), 0, (103547 / 11415217766400), 0, (-(80149 / 114152177664000))]

def Q4 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, (1 / 4096), 0, (-(1 / 16384)), 0, (77 / 7864320), 0, (-(241 / 188743680)), 0, (20749 / 140928614400), 0, (-(1133 / 72477573120))]

def Q6 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 262144), 0, (-(3 / 2097152)), 0, (107 / 335544320), 0, (-(221 / 4026531840))]

def M1 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 4194304), 0, (-(13 / 100663296))]

def M2 : List Rat :=
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, (1 / 393216), 0, (-(37 / 23592960))]

/-! ## Bessel-ratio coefficient certificates through beta^18 -/

theorem RT1_1 : mulCoeff B1 T1 1 = 2 * coeff B2 1 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_3 : mulCoeff B1 T1 3 = 2 * coeff B2 3 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_5 : mulCoeff B1 T1 5 = 2 * coeff B2 5 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_7 : mulCoeff B1 T1 7 = 2 * coeff B2 7 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_9 : mulCoeff B1 T1 9 = 2 * coeff B2 9 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_11 : mulCoeff B1 T1 11 = 2 * coeff B2 11 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_13 : mulCoeff B1 T1 13 = 2 * coeff B2 13 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_15 : mulCoeff B1 T1 15 = 2 * coeff B2 15 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT1_17 : mulCoeff B1 T1 17 = 2 * coeff B2 17 := by
  simp [mulCoeff, sumRange, coeff, B1, T1, B2]
  grind

theorem RT2_2 : mulCoeff B1 T2 2 = 3 * coeff B3 2 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_4 : mulCoeff B1 T2 4 = 3 * coeff B3 4 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_6 : mulCoeff B1 T2 6 = 3 * coeff B3 6 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_8 : mulCoeff B1 T2 8 = 3 * coeff B3 8 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_10 : mulCoeff B1 T2 10 = 3 * coeff B3 10 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_12 : mulCoeff B1 T2 12 = 3 * coeff B3 12 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_14 : mulCoeff B1 T2 14 = 3 * coeff B3 14 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_16 : mulCoeff B1 T2 16 = 3 * coeff B3 16 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT2_18 : mulCoeff B1 T2 18 = 3 * coeff B3 18 := by
  simp [mulCoeff, sumRange, coeff, B1, T2, B3]
  grind

theorem RT3_3 : mulCoeff B1 T3 3 = 4 * coeff B4 3 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_5 : mulCoeff B1 T3 5 = 4 * coeff B4 5 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_7 : mulCoeff B1 T3 7 = 4 * coeff B4 7 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_9 : mulCoeff B1 T3 9 = 4 * coeff B4 9 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_11 : mulCoeff B1 T3 11 = 4 * coeff B4 11 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_13 : mulCoeff B1 T3 13 = 4 * coeff B4 13 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_15 : mulCoeff B1 T3 15 = 4 * coeff B4 15 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

theorem RT3_17 : mulCoeff B1 T3 17 = 4 * coeff B4 17 := by
  simp [mulCoeff, sumRange, coeff, B1, T3, B4]
  grind

/-! ## Convolution-power coefficient certificates through beta^18 -/

theorem conv_P2_2 : mulCoeff T1 T1 2 = coeff P2 2 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_4 : mulCoeff T1 T1 4 = coeff P2 4 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_6 : mulCoeff T1 T1 6 = coeff P2 6 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_8 : mulCoeff T1 T1 8 = coeff P2 8 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_10 : mulCoeff T1 T1 10 = coeff P2 10 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_12 : mulCoeff T1 T1 12 = coeff P2 12 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_14 : mulCoeff T1 T1 14 = coeff P2 14 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_16 : mulCoeff T1 T1 16 = coeff P2 16 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P2_18 : mulCoeff T1 T1 18 = coeff P2 18 := by
  simp [mulCoeff, sumRange, coeff, T1, T1, P2]
  grind

theorem conv_P4_4 : mulCoeff P2 P2 4 = coeff P4 4 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_6 : mulCoeff P2 P2 6 = coeff P4 6 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_8 : mulCoeff P2 P2 8 = coeff P4 8 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_10 : mulCoeff P2 P2 10 = coeff P4 10 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_12 : mulCoeff P2 P2 12 = coeff P4 12 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_14 : mulCoeff P2 P2 14 = coeff P4 14 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_16 : mulCoeff P2 P2 16 = coeff P4 16 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P4_18 : mulCoeff P2 P2 18 = coeff P4 18 := by
  simp [mulCoeff, sumRange, coeff, P2, P2, P4]
  grind

theorem conv_P8_8 : mulCoeff P4 P4 8 = coeff P8 8 := by
  simp [mulCoeff, sumRange, coeff, P4, P4, P8]
  grind

theorem conv_P8_10 : mulCoeff P4 P4 10 = coeff P8 10 := by
  simp [mulCoeff, sumRange, coeff, P4, P4, P8]
  grind

theorem conv_P8_12 : mulCoeff P4 P4 12 = coeff P8 12 := by
  simp [mulCoeff, sumRange, coeff, P4, P4, P8]
  grind

theorem conv_P8_14 : mulCoeff P4 P4 14 = coeff P8 14 := by
  simp [mulCoeff, sumRange, coeff, P4, P4, P8]
  grind

theorem conv_P8_16 : mulCoeff P4 P4 16 = coeff P8 16 := by
  simp [mulCoeff, sumRange, coeff, P4, P4, P8]
  grind

theorem conv_P8_18 : mulCoeff P4 P4 18 = coeff P8 18 := by
  simp [mulCoeff, sumRange, coeff, P4, P4, P8]
  grind

theorem conv_P10_10 : mulCoeff P8 P2 10 = coeff P10 10 := by
  simp [mulCoeff, sumRange, coeff, P8, P2, P10]
  grind

theorem conv_P10_12 : mulCoeff P8 P2 12 = coeff P10 12 := by
  simp [mulCoeff, sumRange, coeff, P8, P2, P10]
  grind

theorem conv_P10_14 : mulCoeff P8 P2 14 = coeff P10 14 := by
  simp [mulCoeff, sumRange, coeff, P8, P2, P10]
  grind

theorem conv_P10_16 : mulCoeff P8 P2 16 = coeff P10 16 := by
  simp [mulCoeff, sumRange, coeff, P8, P2, P10]
  grind

theorem conv_P10_18 : mulCoeff P8 P2 18 = coeff P10 18 := by
  simp [mulCoeff, sumRange, coeff, P8, P2, P10]
  grind

theorem conv_P12_12 : mulCoeff P8 P4 12 = coeff P12 12 := by
  simp [mulCoeff, sumRange, coeff, P8, P4, P12]
  grind

theorem conv_P12_14 : mulCoeff P8 P4 14 = coeff P12 14 := by
  simp [mulCoeff, sumRange, coeff, P8, P4, P12]
  grind

theorem conv_P12_16 : mulCoeff P8 P4 16 = coeff P12 16 := by
  simp [mulCoeff, sumRange, coeff, P8, P4, P12]
  grind

theorem conv_P12_18 : mulCoeff P8 P4 18 = coeff P12 18 := by
  simp [mulCoeff, sumRange, coeff, P8, P4, P12]
  grind

theorem conv_P6_6 : mulCoeff P4 P2 6 = coeff P6 6 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P6_8 : mulCoeff P4 P2 8 = coeff P6 8 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P6_10 : mulCoeff P4 P2 10 = coeff P6 10 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P6_12 : mulCoeff P4 P2 12 = coeff P6 12 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P6_14 : mulCoeff P4 P2 14 = coeff P6 14 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P6_16 : mulCoeff P4 P2 16 = coeff P6 16 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P6_18 : mulCoeff P4 P2 18 = coeff P6 18 := by
  simp [mulCoeff, sumRange, coeff, P4, P2, P6]
  grind

theorem conv_P14_14 : mulCoeff P8 P6 14 = coeff P14 14 := by
  simp [mulCoeff, sumRange, coeff, P8, P6, P14]
  grind

theorem conv_P14_16 : mulCoeff P8 P6 16 = coeff P14 16 := by
  simp [mulCoeff, sumRange, coeff, P8, P6, P14]
  grind

theorem conv_P14_18 : mulCoeff P8 P6 18 = coeff P14 18 := by
  simp [mulCoeff, sumRange, coeff, P8, P6, P14]
  grind

theorem conv_P16_16 : mulCoeff P8 P8 16 = coeff P16 16 := by
  simp [mulCoeff, sumRange, coeff, P8, P8, P16]
  grind

theorem conv_P16_18 : mulCoeff P8 P8 18 = coeff P16 18 := by
  simp [mulCoeff, sumRange, coeff, P8, P8, P16]
  grind

theorem conv_P18_18 : mulCoeff P16 P2 18 = coeff P18 18 := by
  simp [mulCoeff, sumRange, coeff, P16, P2, P18]
  grind

theorem conv_P13_13 : mulCoeff P12 T1 13 = coeff P13 13 := by
  simp [mulCoeff, sumRange, coeff, P12, T1, P13]
  grind

theorem conv_P13_15 : mulCoeff P12 T1 15 = coeff P13 15 := by
  simp [mulCoeff, sumRange, coeff, P12, T1, P13]
  grind

theorem conv_Q2_4 : mulCoeff T2 T2 4 = coeff Q2 4 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_6 : mulCoeff T2 T2 6 = coeff Q2 6 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_8 : mulCoeff T2 T2 8 = coeff Q2 8 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_10 : mulCoeff T2 T2 10 = coeff Q2 10 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_12 : mulCoeff T2 T2 12 = coeff Q2 12 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_14 : mulCoeff T2 T2 14 = coeff Q2 14 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_16 : mulCoeff T2 T2 16 = coeff Q2 16 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q2_18 : mulCoeff T2 T2 18 = coeff Q2 18 := by
  simp [mulCoeff, sumRange, coeff, T2, T2, Q2]
  grind

theorem conv_Q4_8 : mulCoeff Q2 Q2 8 = coeff Q4 8 := by
  simp [mulCoeff, sumRange, coeff, Q2, Q2, Q4]
  grind

theorem conv_Q4_10 : mulCoeff Q2 Q2 10 = coeff Q4 10 := by
  simp [mulCoeff, sumRange, coeff, Q2, Q2, Q4]
  grind

theorem conv_Q4_12 : mulCoeff Q2 Q2 12 = coeff Q4 12 := by
  simp [mulCoeff, sumRange, coeff, Q2, Q2, Q4]
  grind

theorem conv_Q4_14 : mulCoeff Q2 Q2 14 = coeff Q4 14 := by
  simp [mulCoeff, sumRange, coeff, Q2, Q2, Q4]
  grind

theorem conv_Q4_16 : mulCoeff Q2 Q2 16 = coeff Q4 16 := by
  simp [mulCoeff, sumRange, coeff, Q2, Q2, Q4]
  grind

theorem conv_Q4_18 : mulCoeff Q2 Q2 18 = coeff Q4 18 := by
  simp [mulCoeff, sumRange, coeff, Q2, Q2, Q4]
  grind

theorem conv_Q6_6 : mulCoeff Q4 Q2 6 = coeff Q6 6 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_Q6_8 : mulCoeff Q4 Q2 8 = coeff Q6 8 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_Q6_10 : mulCoeff Q4 Q2 10 = coeff Q6 10 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_Q6_12 : mulCoeff Q4 Q2 12 = coeff Q6 12 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_Q6_14 : mulCoeff Q4 Q2 14 = coeff Q6 14 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_Q6_16 : mulCoeff Q4 Q2 16 = coeff Q6 16 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_Q6_18 : mulCoeff Q4 Q2 18 = coeff Q6 18 := by
  simp [mulCoeff, sumRange, coeff, Q4, Q2, Q6]
  grind

theorem conv_M1_18 : mulCoeff P4 Q6 18 = coeff M1 18 := by
  simp [mulCoeff, sumRange, coeff, P4, Q6, M1]
  grind

theorem conv_M2_18 : mulCoeff P13 T3 18 = coeff M2 18 := by
  simp [mulCoeff, sumRange, coeff, P13, T3, M2]
  grind

/-! ## Final beta^18 and Borel ledger -/

theorem beta18_exact :
    (1 / 8) * coeff P4 18 + (1 / 8) * coeff P8 18 + (21 / 32) * coeff P10 18 + (77 / 512) * coeff P12 18 + (89 / 64) * coeff P14 18 + (15007 / 4096) * coeff P16 18 + (41081 / 16384) * coeff P18 18 + (10 / 81) * coeff M1 18 + (3 / 256) * coeff M2 18
      = (-(5694677477 / 547930452787200)) := by
  simp [coeff, P4, P8, P10, P12, P14, P16, P18, M1, M2]
  grind

theorem beta18_half_mixed_decomposition :
    ((1 / 8) * coeff P4 18 + (1 / 8) * coeff P8 18 + (21 / 32) * coeff P10 18 + (77 / 512) * coeff P12 18 + (89 / 64) * coeff P14 18 + (15007 / 4096) * coeff P16 18 + (41081 / 16384) * coeff P18 18 = (-(5675871557 / 547930452787200))) ∧ ((10 / 81) * coeff M1 18 + (3 / 256) * coeff M2 18 = (-(5597 / 163074539520))) := by
  constructor <;> { simp [coeff, P4, P8, P10, P12, P14, P16, P18, M1, M2]; grind }

theorem area18_distribution :
    (128 : Rat) * (-(1 / 262144)) + (32 : Rat) * (1 / 524288) + (26880 : Rat) * (1 / 131072)
      + (73696 : Rat) * (1 / 32768) + (880 : Rat) * (1 / 16384) = (41081 : Rat) / 16384 := by
  grind

theorem borel_cost18_exact :
    16 + 512 + 13440 + 14784 + 637952 + 7683584 + 23662656 + 11520 + 10752 = (32035216 : Rat) := by
  grind

theorem borel_cost16_exact :
    16 + 512 + 13440 + 14784 + 637952 + 7683584 + 11520 + 10752 = (8372560 : Rat) := by
  grind

end YM.W38C23
