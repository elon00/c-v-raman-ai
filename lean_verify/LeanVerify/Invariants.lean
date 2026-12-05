import LeanVerify.Transitions
namespace LeanVerify
def c_v_raman_aiCurvePrice (supply : Nat) : Nat :=
  c_v_raman_aiInitialPrice + c_v_raman_aiSlope * supply
end LeanVerify
