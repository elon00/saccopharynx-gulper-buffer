import LeanVerify.Invariants
namespace LeanVerify
theorem saccopharynx_gulper_buffer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : saccopharynx_gulper_bufferMint st amt val = none := by
  simp [saccopharynx_gulper_bufferMint, hLock]

theorem saccopharynx_gulper_buffer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * saccopharynx_gulper_bufferUnitCostWei) : saccopharynx_gulper_bufferMint st amt val = none := by
  unfold saccopharynx_gulper_bufferMint
  simp [Nat.not_le_of_lt hUnder]

theorem saccopharynx_gulper_buffer_zero_owner_rejected (st : ContractState) :
    saccopharynx_gulper_bufferAcceptOwner st 0 = none := by
  simp [saccopharynx_gulper_bufferAcceptOwner]
end LeanVerify
