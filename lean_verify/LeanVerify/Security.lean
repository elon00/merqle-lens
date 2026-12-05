import LeanVerify.Invariants
namespace LeanVerify
theorem merqle_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : merqle_lensMint st amt val = none := by
  simp [merqle_lensMint, hLock]

theorem merqle_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * merqle_lensUnitCostWei) : merqle_lensMint st amt val = none := by
  unfold merqle_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem merqle_lens_zero_owner_rejected (st : ContractState) :
    merqle_lensAcceptOwner st 0 = none := by
  simp [merqle_lensAcceptOwner]
end LeanVerify
