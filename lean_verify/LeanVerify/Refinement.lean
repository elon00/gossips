import LeanVerify.Correctness
namespace LeanVerify
def gossipsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gossipsMint gossipsInit 2 (2 * gossipsUnitCostWei)).isSome = true := by decide
example : gossipsMint { gossipsInit with locked := 2 } 1 gossipsUnitCostWei = none := by decide
example : gossipsAcceptOwner gossipsInit 0 = none := by decide
end LeanVerify
