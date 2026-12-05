import LeanVerify.Correctness
namespace LeanVerify
def singxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (singxMint singxInit 2 (2 * singxUnitCostWei)).isSome = true := by decide
example : singxMint { singxInit with locked := 2 } 1 singxUnitCostWei = none := by decide
example : singxAcceptOwner singxInit 0 = none := by decide
end LeanVerify
