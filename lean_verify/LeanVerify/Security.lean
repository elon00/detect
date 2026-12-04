import LeanVerify.Invariants
namespace LeanVerify
theorem detect_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : detectMint st amt val = none := by
  simp [detectMint, hLock]

theorem detect_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * detectUnitCostWei) : detectMint st amt val = none := by
  unfold detectMint
  simp [Nat.not_le_of_lt hUnder]

theorem detect_zero_owner_rejected (st : ContractState) :
    detectAcceptOwner st 0 = none := by
  simp [detectAcceptOwner]
end LeanVerify
