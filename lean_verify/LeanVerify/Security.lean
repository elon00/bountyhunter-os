import LeanVerify.Invariants
namespace LeanVerify
theorem bountyhunter_os_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bountyhunter_osMint st amt val = none := by
  simp [bountyhunter_osMint, hLock]

theorem bountyhunter_os_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bountyhunter_osUnitCostWei) : bountyhunter_osMint st amt val = none := by
  unfold bountyhunter_osMint
  simp [Nat.not_le_of_lt hUnder]

theorem bountyhunter_os_zero_owner_rejected (st : ContractState) :
    bountyhunter_osAcceptOwner st 0 = none := by
  simp [bountyhunter_osAcceptOwner]
end LeanVerify
