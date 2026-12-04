import LeanVerify.Security
namespace LeanVerify
theorem entropy_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : entropyMint st amt val = some st') :
    st'.totalSupply <= entropyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold entropyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem entropy_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : entropyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold entropyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
