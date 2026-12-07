import LeanVerify.Correctness
namespace LeanVerify
def cheetah_pqc_signerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cheetah_pqc_signerMint cheetah_pqc_signerInit 2 (2 * cheetah_pqc_signerUnitCostWei)).isSome = true := by decide
example : cheetah_pqc_signerMint { cheetah_pqc_signerInit with locked := 2 } 1 cheetah_pqc_signerUnitCostWei = none := by decide
example : cheetah_pqc_signerAcceptOwner cheetah_pqc_signerInit 0 = none := by decide
end LeanVerify
