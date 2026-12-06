import LeanVerify.Transitions
namespace LeanVerify
def myoelectric_signal_decoderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= myoelectric_signal_decoderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
