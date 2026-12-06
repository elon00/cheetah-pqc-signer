-- Grounded in cheetah-pqc-signer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cheetah_pqc_signerUnitCostWei : Nat := 100000
def cheetah_pqc_signerMaxCap : Nat := 10000
def cheetah_pqc_signerDecimals : Nat := 18
inductive CheetahPqcSignerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
