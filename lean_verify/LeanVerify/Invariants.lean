import LeanVerify.Transitions
namespace LeanVerify
def cheetah_pqc_signerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cheetah_pqc_signerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
