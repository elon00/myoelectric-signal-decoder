import LeanVerify.Invariants
namespace LeanVerify
theorem myoelectric_signal_decoder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : myoelectric_signal_decoderMint st amt val = none := by
  simp [myoelectric_signal_decoderMint, hLock]

theorem myoelectric_signal_decoder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * myoelectric_signal_decoderUnitCostWei) : myoelectric_signal_decoderMint st amt val = none := by
  unfold myoelectric_signal_decoderMint
  simp [Nat.not_le_of_lt hUnder]

theorem myoelectric_signal_decoder_zero_owner_rejected (st : ContractState) :
    myoelectric_signal_decoderAcceptOwner st 0 = none := by
  simp [myoelectric_signal_decoderAcceptOwner]
end LeanVerify
