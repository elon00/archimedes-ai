import LeanVerify.Correctness
namespace LeanVerify
def archimedes_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (archimedes_aiMint archimedes_aiInit 2 (2 * archimedes_aiUnitCostWei)).isSome = true := by decide
example : archimedes_aiMint { archimedes_aiInit with locked := 2 } 1 archimedes_aiUnitCostWei = none := by decide
example : archimedes_aiAcceptOwner archimedes_aiInit 0 = none := by decide
end LeanVerify
