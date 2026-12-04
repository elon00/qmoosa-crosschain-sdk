import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_crosschain_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_crosschain_sdkMint qmoosa_crosschain_sdkInit 2 (2 * qmoosa_crosschain_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_crosschain_sdkMint { qmoosa_crosschain_sdkInit with locked := 2 } 1 qmoosa_crosschain_sdkUnitCostWei = none := by decide
example : qmoosa_crosschain_sdkAcceptOwner qmoosa_crosschain_sdkInit 0 = none := by decide
end LeanVerify
