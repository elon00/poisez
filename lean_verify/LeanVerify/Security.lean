import LeanVerify.Invariants
namespace LeanVerify
theorem poisez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poisezMint st amt val = none := by
  simp [poisezMint, hLock]

theorem poisez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poisezUnitCostWei) : poisezMint st amt val = none := by
  unfold poisezMint
  simp [Nat.not_le_of_lt hUnder]

theorem poisez_zero_owner_rejected (st : ContractState) :
    poisezAcceptOwner st 0 = none := by
  simp [poisezAcceptOwner]
end LeanVerify
