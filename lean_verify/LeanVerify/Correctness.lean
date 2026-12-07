import LeanVerify.Security
namespace LeanVerify
theorem hubble_cosmic_reflector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hubble_cosmic_reflectorMint st amt val = some st') :
    st'.totalSupply <= hubble_cosmic_reflectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hubble_cosmic_reflectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hubble_cosmic_reflector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hubble_cosmic_reflectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hubble_cosmic_reflectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
