-- Grounded in ledgerx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ledgerx_lensUnitCostWei : Nat := 100000
def ledgerx_lensMaxCap : Nat := 10000
def ledgerx_lensDecimals : Nat := 18
inductive LedgerxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
