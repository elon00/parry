-- Grounded in parry (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def parryUnitCostWei : Nat := 1
def parryMaxCap : Nat := 10000
def parryDecimals : Nat := 9
inductive ParryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
