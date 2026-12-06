import LeanVerify.Invariants
namespace LeanVerify
theorem rlvault_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rlvault_gateMint st amt val = none := by
  simp [rlvault_gateMint, hLock]

theorem rlvault_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rlvault_gateUnitCostWei) : rlvault_gateMint st amt val = none := by
  unfold rlvault_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rlvault_gate_zero_owner_rejected (st : ContractState) :
    rlvault_gateAcceptOwner st 0 = none := by
  simp [rlvault_gateAcceptOwner]
end LeanVerify
