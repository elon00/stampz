import LeanVerify.Security
namespace LeanVerify
theorem stampz_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : stampzMint st amt val = some st') :
    st'.totalSupply <= stampzMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold stampzMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem stampz_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : stampzMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold stampzMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
