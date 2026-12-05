import LeanVerify.Correctness
namespace LeanVerify
def interledger_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (interledger_gateMint interledger_gateInit 2 (2 * interledger_gateUnitCostWei)).isSome = true := by decide
example : interledger_gateMint { interledger_gateInit with locked := 2 } 1 interledger_gateUnitCostWei = none := by decide
example : interledger_gateAcceptOwner interledger_gateInit 0 = none := by decide
end LeanVerify
