import LeanVerify.Invariants
namespace LeanVerify
theorem c_v_raman_ai_curve_price_nonzero (supply : Nat) :
    c_v_raman_aiCurvePrice supply > 0 := by
  unfold c_v_raman_aiCurvePrice c_v_raman_aiInitialPrice
  omega

theorem c_v_raman_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : c_v_raman_aiDisburse st caller amt = none := by
  simp [c_v_raman_aiDisburse, hAuth]

theorem c_v_raman_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : c_v_raman_aiDisburse st caller amt = none := by
  unfold c_v_raman_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
