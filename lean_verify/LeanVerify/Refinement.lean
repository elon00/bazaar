import LeanVerify.Correctness
namespace LeanVerify
def bazaarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bazaarMint bazaarInit 2 (2 * bazaarUnitCostWei)).isSome = true := by decide
example : bazaarMint { bazaarInit with locked := 2 } 1 bazaarUnitCostWei = none := by decide
example : bazaarAcceptOwner bazaarInit 0 = none := by decide
end LeanVerify
