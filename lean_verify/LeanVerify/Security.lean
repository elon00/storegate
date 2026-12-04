import LeanVerify.Invariants
namespace LeanVerify
theorem storegate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : storegateMint st amt val = none := by
  simp [storegateMint, hLock]

theorem storegate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * storegateUnitCostWei) : storegateMint st amt val = none := by
  unfold storegateMint
  simp [Nat.not_le_of_lt hUnder]

theorem storegate_zero_owner_rejected (st : ContractState) :
    storegateAcceptOwner st 0 = none := by
  simp [storegateAcceptOwner]
end LeanVerify
