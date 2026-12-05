import LeanVerify.Invariants
namespace LeanVerify
theorem verifx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : verifxMint st amt val = none := by
  simp [verifxMint, hLock]

theorem verifx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * verifxUnitCostWei) : verifxMint st amt val = none := by
  unfold verifxMint
  simp [Nat.not_le_of_lt hUnder]

theorem verifx_zero_owner_rejected (st : ContractState) :
    verifxAcceptOwner st 0 = none := by
  simp [verifxAcceptOwner]
end LeanVerify
