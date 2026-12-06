import LeanVerify.Security
namespace LeanVerify
theorem myoelectric_signal_decoder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : myoelectric_signal_decoderMint st amt val = some st') :
    st'.totalSupply <= myoelectric_signal_decoderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold myoelectric_signal_decoderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem myoelectric_signal_decoder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : myoelectric_signal_decoderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold myoelectric_signal_decoderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
