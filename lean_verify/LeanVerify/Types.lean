-- Grounded in interledger-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def interledger_gateUnitCostWei : Nat := 100000
def interledger_gateMaxCap : Nat := 10000
def interledger_gateDecimals : Nat := 18
inductive InterledgerGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
