import LeanVerify.Invariants
namespace LeanVerify
theorem craftx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : craftx_runMint st amt val = none := by
  simp [craftx_runMint, hLock]

theorem craftx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * craftx_runUnitCostWei) : craftx_runMint st amt val = none := by
  unfold craftx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem craftx_run_zero_owner_rejected (st : ContractState) :
    craftx_runAcceptOwner st 0 = none := by
  simp [craftx_runAcceptOwner]
end LeanVerify
