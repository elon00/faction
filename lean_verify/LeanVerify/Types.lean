-- Grounded in faction (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def factionUnitCostWei : Nat := 1
def factionMaxCap : Nat := 10000
def factionDecimals : Nat := 9
inductive FactionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
