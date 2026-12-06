import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_insurance_aiMint st amt val = none := by
  simp [somnia_insurance_aiMint, hLock]

theorem somnia_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_insurance_aiUnitCostWei) : somnia_insurance_aiMint st amt val = none := by
  unfold somnia_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_insurance_ai_zero_owner_rejected (st : ContractState) :
    somnia_insurance_aiAcceptOwner st 0 = none := by
  simp [somnia_insurance_aiAcceptOwner]
end LeanVerify
