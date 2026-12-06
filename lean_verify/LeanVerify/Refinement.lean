import LeanVerify.Correctness
namespace LeanVerify
def wombat_compact_stateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wombat_compact_stateMint wombat_compact_stateInit 2 (2 * wombat_compact_stateUnitCostWei)).isSome = true := by decide
example : wombat_compact_stateMint { wombat_compact_stateInit with locked := 2 } 1 wombat_compact_stateUnitCostWei = none := by decide
example : wombat_compact_stateAcceptOwner wombat_compact_stateInit 0 = none := by decide
end LeanVerify
