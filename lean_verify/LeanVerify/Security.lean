import LeanVerify.Invariants
namespace LeanVerify
theorem interledger_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : interledger_gateMint st amt val = none := by
  simp [interledger_gateMint, hLock]

theorem interledger_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * interledger_gateUnitCostWei) : interledger_gateMint st amt val = none := by
  unfold interledger_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem interledger_gate_zero_owner_rejected (st : ContractState) :
    interledger_gateAcceptOwner st 0 = none := by
  simp [interledger_gateAcceptOwner]
end LeanVerify
