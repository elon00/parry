import LeanVerify.Invariants
namespace LeanVerify
theorem parry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parryMint st amt val = none := by
  simp [parryMint, hLock]

theorem parry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parryUnitCostWei) : parryMint st amt val = none := by
  unfold parryMint
  simp [Nat.not_le_of_lt hUnder]

theorem parry_zero_owner_rejected (st : ContractState) :
    parryAcceptOwner st 0 = none := by
  simp [parryAcceptOwner]
end LeanVerify
