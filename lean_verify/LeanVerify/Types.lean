-- Grounded in myoelectric-signal-decoder (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def myoelectric_signal_decoderUnitCostWei : Nat := 100000
def myoelectric_signal_decoderMaxCap : Nat := 10000
def myoelectric_signal_decoderDecimals : Nat := 18
inductive MyoelectricSignalDecoderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
