import YM.W25A.Core
import YM.W25A.TraceCriterion
import YM.W25A.SplitFVC
import YM.W25A.Sharpness

/-!
# W25A.Main - import capstone and axiom audit

Imports the four W25A modules and prints the kernel axiom sets of the
main deterministic FVC/spectral-criterion theorems.
-/

#print axioms YM.W25A.Dstar
#print axioms YM.W25A.etaStar
#print axioms YM.W25A.thirty_log_etaStar
#print axioms YM.W25A.Copt_lt_2055
#print axioms YM.W25A.uniform_singleTime_iff
#print axioms YM.W25A.fullGap_optimal_iff
#print axioms YM.W25A.old2055_implies_optimal
#print axioms YM.W25A.tSharp_eq
#print axioms YM.W25A.fPurity_le_iff_tSharp
#print axioms YM.W25A.rMin_eq_sqrt
#print axioms YM.W20A.FourTorusSpectrum.E_iff_twoTime
#print axioms YM.W20A.FourTorusSpectrum.singleTime_sufficient
#print axioms YM.W20A.FourTorusSpectrum.necessary_fPurity
#print axioms YM.W20A.FourTorusSpectrum.uniform_singleTime_sufficient
#print axioms YM.W20A.FourTorusSpectrum.E_theta_le_tSharp
#print axioms YM.W20A.FourTorusSpectrum.E_eig_le_exp_gap
#print axioms YM.W25A.SplitFourTorus.E_iff_twoTime
#print axioms YM.W25A.SplitFourTorus.FVC_flux_sufficient
#print axioms YM.W25A.SplitFourTorus.FVC_twist_sufficient
#print axioms YM.W25A.SplitFourTorus.FVC_fullGap_sufficient
#print axioms YM.W25A.SplitFourTorus.FVC_fullGap_optimalThreshold
#print axioms YM.W25A.SplitFourTorus.FVC_fullGap_old2055
#print axioms YM.W25A.SplitFourTorus.FVC_uniformFlux_sufficient
#print axioms YM.W25A.SplitFourTorus.FVC_twist_uniform_sufficient
#print axioms YM.W25A.SplitFourTorus.E_thetaTot_le_tSharp
#print axioms YM.W25A.SplitFourTorus.E_flux_le_exp_gap
#print axioms YM.W25A.singleTime_boundary_sharp
