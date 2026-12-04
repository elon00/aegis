-- Grounded in aegis (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aegisUnitCostWei : Nat := 100000
def aegisMaxCap : Nat := 10000
def aegisDecimals : Nat := 18
inductive AegisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
