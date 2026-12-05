import LeanVerify.Invariants
namespace LeanVerify
theorem ledgerx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ledgerx_lensMint st amt val = none := by
  simp [ledgerx_lensMint, hLock]

theorem ledgerx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ledgerx_lensUnitCostWei) : ledgerx_lensMint st amt val = none := by
  unfold ledgerx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem ledgerx_lens_zero_owner_rejected (st : ContractState) :
    ledgerx_lensAcceptOwner st 0 = none := by
  simp [ledgerx_lensAcceptOwner]
end LeanVerify
