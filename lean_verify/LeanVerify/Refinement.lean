import LeanVerify.Correctness
namespace LeanVerify
def factionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (factionMint factionInit 2 (2 * factionUnitCostWei)).isSome = true := by decide
example : factionMint { factionInit with locked := 2 } 1 factionUnitCostWei = none := by decide
example : factionAcceptOwner factionInit 0 = none := by decide
end LeanVerify
