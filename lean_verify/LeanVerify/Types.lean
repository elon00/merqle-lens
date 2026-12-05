-- Grounded in merqle-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def merqle_lensUnitCostWei : Nat := 100000
def merqle_lensMaxCap : Nat := 10000
def merqle_lensDecimals : Nat := 18
inductive MerqleLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
