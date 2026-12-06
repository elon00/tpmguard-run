-- Grounded in tpmguard-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tpmguard_runUnitCostWei : Nat := 100000
def tpmguard_runMaxCap : Nat := 10000
def tpmguard_runDecimals : Nat := 18
inductive TpmguardRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
