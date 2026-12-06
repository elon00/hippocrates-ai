import LeanVerify.Invariants
namespace LeanVerify
theorem hippocrates_ai_curve_price_nonzero (supply : Nat) :
    hippocrates_aiCurvePrice supply > 0 := by
  unfold hippocrates_aiCurvePrice hippocrates_aiInitialPrice
  omega

theorem hippocrates_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hippocrates_aiDisburse st caller amt = none := by
  simp [hippocrates_aiDisburse, hAuth]

theorem hippocrates_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hippocrates_aiDisburse st caller amt = none := by
  unfold hippocrates_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
