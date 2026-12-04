import LeanVerify.Invariants
namespace LeanVerify
theorem hiden_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hidenMint st amt val = none := by
  simp [hidenMint, hLock]

theorem hiden_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hidenUnitCostWei) : hidenMint st amt val = none := by
  unfold hidenMint
  simp [Nat.not_le_of_lt hUnder]

theorem hiden_zero_owner_rejected (st : ContractState) :
    hidenAcceptOwner st 0 = none := by
  simp [hidenAcceptOwner]
end LeanVerify
