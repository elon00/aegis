import LeanVerify.Invariants
namespace LeanVerify
theorem aegis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aegisMint st amt val = none := by
  simp [aegisMint, hLock]

theorem aegis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aegisUnitCostWei) : aegisMint st amt val = none := by
  unfold aegisMint
  simp [Nat.not_le_of_lt hUnder]

theorem aegis_zero_owner_rejected (st : ContractState) :
    aegisAcceptOwner st 0 = none := by
  simp [aegisAcceptOwner]
end LeanVerify
