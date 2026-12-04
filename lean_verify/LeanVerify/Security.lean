import LeanVerify.Invariants
namespace LeanVerify
theorem nanox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanoxMint st amt val = none := by
  simp [nanoxMint, hLock]

theorem nanox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanoxUnitCostWei) : nanoxMint st amt val = none := by
  unfold nanoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanox_zero_owner_rejected (st : ContractState) :
    nanoxAcceptOwner st 0 = none := by
  simp [nanoxAcceptOwner]
end LeanVerify
