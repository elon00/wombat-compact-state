-- Grounded in wombat-compact-state (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wombat_compact_stateUnitCostWei : Nat := 100000
def wombat_compact_stateMaxCap : Nat := 10000
def wombat_compact_stateDecimals : Nat := 18
inductive WombatCompactStateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
