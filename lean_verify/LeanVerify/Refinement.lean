import LeanVerify.Correctness
namespace LeanVerify
def somnia_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_insurance_aiMint somnia_insurance_aiInit 2 (2 * somnia_insurance_aiUnitCostWei)).isSome = true := by decide
example : somnia_insurance_aiMint { somnia_insurance_aiInit with locked := 2 } 1 somnia_insurance_aiUnitCostWei = none := by decide
example : somnia_insurance_aiAcceptOwner somnia_insurance_aiInit 0 = none := by decide
end LeanVerify
