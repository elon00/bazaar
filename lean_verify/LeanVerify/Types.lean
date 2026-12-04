-- Grounded in bazaar (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bazaarUnitCostWei : Nat := 1
def bazaarMaxCap : Nat := 10000
def bazaarDecimals : Nat := 9
inductive BazaarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
