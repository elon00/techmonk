import LeanVerify.Invariants
namespace LeanVerify
theorem techmonk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : techmonkMint st amt val = none := by
  simp [techmonkMint, hLock]

theorem techmonk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * techmonkUnitCostWei) : techmonkMint st amt val = none := by
  unfold techmonkMint
  simp [Nat.not_le_of_lt hUnder]

theorem techmonk_zero_owner_rejected (st : ContractState) :
    techmonkAcceptOwner st 0 = none := by
  simp [techmonkAcceptOwner]
end LeanVerify
