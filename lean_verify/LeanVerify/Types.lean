-- Grounded in rlvault-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rlvault_gateUnitCostWei : Nat := 100000
def rlvault_gateMaxCap : Nat := 10000
def rlvault_gateDecimals : Nat := 18
inductive RlvaultGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
