import LeanVerify.Correctness
namespace LeanVerify
def verifxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (verifxMint verifxInit 2 (2 * verifxUnitCostWei)).isSome = true := by decide
example : verifxMint { verifxInit with locked := 2 } 1 verifxUnitCostWei = none := by decide
example : verifxAcceptOwner verifxInit 0 = none := by decide
end LeanVerify
