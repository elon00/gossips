import LeanVerify.Invariants
namespace LeanVerify
theorem gossips_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gossipsMint st amt val = none := by
  simp [gossipsMint, hLock]

theorem gossips_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gossipsUnitCostWei) : gossipsMint st amt val = none := by
  unfold gossipsMint
  simp [Nat.not_le_of_lt hUnder]

theorem gossips_zero_owner_rejected (st : ContractState) :
    gossipsAcceptOwner st 0 = none := by
  simp [gossipsAcceptOwner]
end LeanVerify
