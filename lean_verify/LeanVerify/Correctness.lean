import LeanVerify.Security
namespace LeanVerify
theorem wombat_compact_state_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wombat_compact_stateMint st amt val = some st') :
    st'.totalSupply <= wombat_compact_stateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wombat_compact_stateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wombat_compact_state_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wombat_compact_stateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wombat_compact_stateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
