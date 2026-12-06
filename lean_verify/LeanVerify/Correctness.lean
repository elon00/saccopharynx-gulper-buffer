import LeanVerify.Security
namespace LeanVerify
theorem saccopharynx_gulper_buffer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : saccopharynx_gulper_bufferMint st amt val = some st') :
    st'.totalSupply <= saccopharynx_gulper_bufferMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold saccopharynx_gulper_bufferMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem saccopharynx_gulper_buffer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : saccopharynx_gulper_bufferMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold saccopharynx_gulper_bufferMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
