import LeanVerify.Correctness
namespace LeanVerify
def tpmguard_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tpmguard_runMint tpmguard_runInit 2 (2 * tpmguard_runUnitCostWei)).isSome = true := by decide
example : tpmguard_runMint { tpmguard_runInit with locked := 2 } 1 tpmguard_runUnitCostWei = none := by decide
example : tpmguard_runAcceptOwner tpmguard_runInit 0 = none := by decide
end LeanVerify
