import LeanVerify.Invariants
namespace LeanVerify
theorem stampz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stampzMint st amt val = none := by
  simp [stampzMint, hLock]

theorem stampz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stampzUnitCostWei) : stampzMint st amt val = none := by
  unfold stampzMint
  simp [Nat.not_le_of_lt hUnder]

theorem stampz_zero_owner_rejected (st : ContractState) :
    stampzAcceptOwner st 0 = none := by
  simp [stampzAcceptOwner]
end LeanVerify
