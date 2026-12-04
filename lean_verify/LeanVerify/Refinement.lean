import LeanVerify.Correctness
namespace LeanVerify
def entropyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (entropyMint entropyInit 2 (2 * entropyUnitCostWei)).isSome = true := by decide
example : entropyMint { entropyInit with locked := 2 } 1 entropyUnitCostWei = none := by decide
example : entropyAcceptOwner entropyInit 0 = none := by decide
end LeanVerify
