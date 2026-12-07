import LeanVerify.Correctness
namespace LeanVerify
def myoelectric_signal_decoderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (myoelectric_signal_decoderMint myoelectric_signal_decoderInit 2 (2 * myoelectric_signal_decoderUnitCostWei)).isSome = true := by decide
example : myoelectric_signal_decoderMint { myoelectric_signal_decoderInit with locked := 2 } 1 myoelectric_signal_decoderUnitCostWei = none := by decide
example : myoelectric_signal_decoderAcceptOwner myoelectric_signal_decoderInit 0 = none := by decide
end LeanVerify
