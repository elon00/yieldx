import LeanVerify.Invariants
namespace LeanVerify
theorem yieldx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldxMint st amt val = none := by
  simp [yieldxMint, hLock]

theorem yieldx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldxUnitCostWei) : yieldxMint st amt val = none := by
  unfold yieldxMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldx_zero_owner_rejected (st : ContractState) :
    yieldxAcceptOwner st 0 = none := by
  simp [yieldxAcceptOwner]
end LeanVerify
