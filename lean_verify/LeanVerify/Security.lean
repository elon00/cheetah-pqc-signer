import LeanVerify.Invariants
namespace LeanVerify
theorem cheetah_pqc_signer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cheetah_pqc_signerMint st amt val = none := by
  simp [cheetah_pqc_signerMint, hLock]

theorem cheetah_pqc_signer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cheetah_pqc_signerUnitCostWei) : cheetah_pqc_signerMint st amt val = none := by
  unfold cheetah_pqc_signerMint
  simp [Nat.not_le_of_lt hUnder]

theorem cheetah_pqc_signer_zero_owner_rejected (st : ContractState) :
    cheetah_pqc_signerAcceptOwner st 0 = none := by
  simp [cheetah_pqc_signerAcceptOwner]
end LeanVerify
