import LeanVerify.Invariants
namespace LeanVerify
theorem entropy_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : entropy_lensMint st amt val = none := by
  simp [entropy_lensMint, hLock]

theorem entropy_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * entropy_lensUnitCostWei) : entropy_lensMint st amt val = none := by
  unfold entropy_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem entropy_lens_zero_owner_rejected (st : ContractState) :
    entropy_lensAcceptOwner st 0 = none := by
  simp [entropy_lensAcceptOwner]
end LeanVerify
