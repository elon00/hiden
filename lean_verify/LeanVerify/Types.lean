-- Grounded in hiden (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hidenUnitCostWei : Nat := 1
def hidenMaxCap : Nat := 10000
def hidenDecimals : Nat := 9
inductive HidenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
