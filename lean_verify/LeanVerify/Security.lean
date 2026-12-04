import LeanVerify.Invariants
namespace LeanVerify
theorem sentinel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sentinelMint st amt val = none := by
  simp [sentinelMint, hLock]

theorem sentinel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sentinelUnitCostWei) : sentinelMint st amt val = none := by
  unfold sentinelMint
  simp [Nat.not_le_of_lt hUnder]

theorem sentinel_zero_owner_rejected (st : ContractState) :
    sentinelAcceptOwner st 0 = none := by
  simp [sentinelAcceptOwner]
end LeanVerify
