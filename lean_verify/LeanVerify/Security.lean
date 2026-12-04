import LeanVerify.Invariants
namespace LeanVerify
theorem bazaar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bazaarMint st amt val = none := by
  simp [bazaarMint, hLock]

theorem bazaar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bazaarUnitCostWei) : bazaarMint st amt val = none := by
  unfold bazaarMint
  simp [Nat.not_le_of_lt hUnder]

theorem bazaar_zero_owner_rejected (st : ContractState) :
    bazaarAcceptOwner st 0 = none := by
  simp [bazaarAcceptOwner]
end LeanVerify
