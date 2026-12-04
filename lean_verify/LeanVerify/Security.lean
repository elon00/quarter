import LeanVerify.Invariants
namespace LeanVerify
theorem quarter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quarterMint st amt val = none := by
  simp [quarterMint, hLock]

theorem quarter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quarterUnitCostWei) : quarterMint st amt val = none := by
  unfold quarterMint
  simp [Nat.not_le_of_lt hUnder]

theorem quarter_zero_owner_rejected (st : ContractState) :
    quarterAcceptOwner st 0 = none := by
  simp [quarterAcceptOwner]
end LeanVerify
