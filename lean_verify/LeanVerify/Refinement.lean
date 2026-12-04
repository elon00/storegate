import LeanVerify.Correctness
namespace LeanVerify
def storegateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (storegateMint storegateInit 2 (2 * storegateUnitCostWei)).isSome = true := by decide
example : storegateMint { storegateInit with locked := 2 } 1 storegateUnitCostWei = none := by decide
example : storegateAcceptOwner storegateInit 0 = none := by decide
end LeanVerify
