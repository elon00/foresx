import LeanVerify.Invariants
namespace LeanVerify
theorem foresx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : foresxMint st amt val = none := by
  simp [foresxMint, hLock]

theorem foresx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * foresxUnitCostWei) : foresxMint st amt val = none := by
  unfold foresxMint
  simp [Nat.not_le_of_lt hUnder]

theorem foresx_zero_owner_rejected (st : ContractState) :
    foresxAcceptOwner st 0 = none := by
  simp [foresxAcceptOwner]
end LeanVerify
