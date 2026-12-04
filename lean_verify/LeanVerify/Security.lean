import LeanVerify.Invariants
namespace LeanVerify
theorem singx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : singxMint st amt val = none := by
  simp [singxMint, hLock]

theorem singx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * singxUnitCostWei) : singxMint st amt val = none := by
  unfold singxMint
  simp [Nat.not_le_of_lt hUnder]

theorem singx_zero_owner_rejected (st : ContractState) :
    singxAcceptOwner st 0 = none := by
  simp [singxAcceptOwner]
end LeanVerify
