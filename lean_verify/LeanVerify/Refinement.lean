import LeanVerify.Correctness
namespace LeanVerify
def ledgerx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ledgerx_lensMint ledgerx_lensInit 2 (2 * ledgerx_lensUnitCostWei)).isSome = true := by decide
example : ledgerx_lensMint { ledgerx_lensInit with locked := 2 } 1 ledgerx_lensUnitCostWei = none := by decide
example : ledgerx_lensAcceptOwner ledgerx_lensInit 0 = none := by decide
end LeanVerify
