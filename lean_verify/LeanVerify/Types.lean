-- Grounded in entropy (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def entropyUnitCostWei : Nat := 100000
def entropyMaxCap : Nat := 10000
def entropyDecimals : Nat := 18
inductive EntropyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
