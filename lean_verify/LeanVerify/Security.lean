import LeanVerify.Invariants
namespace LeanVerify
theorem breakerx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : breakerxMint st amt val = none := by
  simp [breakerxMint, hLock]

theorem breakerx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * breakerxUnitCostWei) : breakerxMint st amt val = none := by
  unfold breakerxMint
  simp [Nat.not_le_of_lt hUnder]

theorem breakerx_zero_owner_rejected (st : ContractState) :
    breakerxAcceptOwner st 0 = none := by
  simp [breakerxAcceptOwner]
end LeanVerify
