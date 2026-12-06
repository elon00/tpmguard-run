import LeanVerify.Invariants
namespace LeanVerify
theorem tpmguard_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tpmguard_runMint st amt val = none := by
  simp [tpmguard_runMint, hLock]

theorem tpmguard_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tpmguard_runUnitCostWei) : tpmguard_runMint st amt val = none := by
  unfold tpmguard_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem tpmguard_run_zero_owner_rejected (st : ContractState) :
    tpmguard_runAcceptOwner st 0 = none := by
  simp [tpmguard_runAcceptOwner]
end LeanVerify
