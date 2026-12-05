import LeanVerify.Correctness
namespace LeanVerify
def c_v_raman_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (c_v_raman_aiDisburse c_v_raman_aiInitReserve 7 200).isSome = true := by decide
example : c_v_raman_aiDisburse c_v_raman_aiInitReserve 9 200 = none := by decide
example : c_v_raman_aiDisburse c_v_raman_aiInitReserve 7 600 = none := by decide
end LeanVerify
