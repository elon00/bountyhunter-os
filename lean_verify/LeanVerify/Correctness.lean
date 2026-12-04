import LeanVerify.Security
namespace LeanVerify
theorem bountyhunter_os_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bountyhunter_osMint st amt val = some st') :
    st'.totalSupply <= bountyhunter_osMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bountyhunter_osMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bountyhunter_os_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bountyhunter_osMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bountyhunter_osMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
