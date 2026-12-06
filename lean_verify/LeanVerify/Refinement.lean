import LeanVerify.Correctness
namespace LeanVerify
def rlvault_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rlvault_gateMint rlvault_gateInit 2 (2 * rlvault_gateUnitCostWei)).isSome = true := by decide
example : rlvault_gateMint { rlvault_gateInit with locked := 2 } 1 rlvault_gateUnitCostWei = none := by decide
example : rlvault_gateAcceptOwner rlvault_gateInit 0 = none := by decide
end LeanVerify
