import LeanVerify.Correctness
namespace LeanVerify
def sentinelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sentinelMint sentinelInit 2 (2 * sentinelUnitCostWei)).isSome = true := by decide
example : sentinelMint { sentinelInit with locked := 2 } 1 sentinelUnitCostWei = none := by decide
example : sentinelAcceptOwner sentinelInit 0 = none := by decide
end LeanVerify
