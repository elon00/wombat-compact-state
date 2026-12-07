import LeanVerify.Invariants
namespace LeanVerify
theorem wombat_compact_state_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wombat_compact_stateMint st amt val = none := by
  simp [wombat_compact_stateMint, hLock]

theorem wombat_compact_state_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wombat_compact_stateUnitCostWei) : wombat_compact_stateMint st amt val = none := by
  unfold wombat_compact_stateMint
  simp [Nat.not_le_of_lt hUnder]

theorem wombat_compact_state_zero_owner_rejected (st : ContractState) :
    wombat_compact_stateAcceptOwner st 0 = none := by
  simp [wombat_compact_stateAcceptOwner]
end LeanVerify
