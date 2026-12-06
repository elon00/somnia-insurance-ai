-- Grounded in somnia-insurance-ai (contracts/SomniaDeFiInsuranceVault.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_insurance_aiUnitCostWei : Nat := 100000
def somnia_insurance_aiMaxCap : Nat := 10000
def somnia_insurance_aiDecimals : Nat := 9
inductive SomniaInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
