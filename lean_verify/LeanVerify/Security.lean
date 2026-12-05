import LeanVerify.Invariants
namespace LeanVerify
theorem archimedes_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : archimedes_aiMint st amt val = none := by
  simp [archimedes_aiMint, hLock]

theorem archimedes_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * archimedes_aiUnitCostWei) : archimedes_aiMint st amt val = none := by
  unfold archimedes_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem archimedes_ai_zero_owner_rejected (st : ContractState) :
    archimedes_aiAcceptOwner st 0 = none := by
  simp [archimedes_aiAcceptOwner]
end LeanVerify
