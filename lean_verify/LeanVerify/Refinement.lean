import LeanVerify.Correctness
namespace LeanVerify
def saccopharynx_gulper_bufferInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (saccopharynx_gulper_bufferMint saccopharynx_gulper_bufferInit 2 (2 * saccopharynx_gulper_bufferUnitCostWei)).isSome = true := by decide
example : saccopharynx_gulper_bufferMint { saccopharynx_gulper_bufferInit with locked := 2 } 1 saccopharynx_gulper_bufferUnitCostWei = none := by decide
example : saccopharynx_gulper_bufferAcceptOwner saccopharynx_gulper_bufferInit 0 = none := by decide
end LeanVerify
