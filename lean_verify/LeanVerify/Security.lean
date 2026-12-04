import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_crosschain_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_crosschain_sdkMint st amt val = none := by
  simp [qmoosa_crosschain_sdkMint, hLock]

theorem qmoosa_crosschain_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_crosschain_sdkUnitCostWei) : qmoosa_crosschain_sdkMint st amt val = none := by
  unfold qmoosa_crosschain_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_crosschain_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_crosschain_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_crosschain_sdkAcceptOwner]
end LeanVerify
