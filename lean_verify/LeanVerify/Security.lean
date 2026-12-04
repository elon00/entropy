import LeanVerify.Invariants
namespace LeanVerify
theorem entropy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : entropyMint st amt val = none := by
  simp [entropyMint, hLock]

theorem entropy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * entropyUnitCostWei) : entropyMint st amt val = none := by
  unfold entropyMint
  simp [Nat.not_le_of_lt hUnder]

theorem entropy_zero_owner_rejected (st : ContractState) :
    entropyAcceptOwner st 0 = none := by
  simp [entropyAcceptOwner]
end LeanVerify
