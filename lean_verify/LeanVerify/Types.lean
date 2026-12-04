-- Grounded in qmoosa-crosschain-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_crosschain_sdkUnitCostWei : Nat := 100000
def qmoosa_crosschain_sdkMaxCap : Nat := 10000
def qmoosa_crosschain_sdkDecimals : Nat := 18
inductive QmoosaCrosschainSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
