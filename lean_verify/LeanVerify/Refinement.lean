import LeanVerify.Correctness
namespace LeanVerify
def poisezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poisezMint poisezInit 2 (2 * poisezUnitCostWei)).isSome = true := by decide
example : poisezMint { poisezInit with locked := 2 } 1 poisezUnitCostWei = none := by decide
example : poisezAcceptOwner poisezInit 0 = none := by decide
end LeanVerify
