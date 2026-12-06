-- Grounded in saccopharynx-gulper-buffer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def saccopharynx_gulper_bufferUnitCostWei : Nat := 100000
def saccopharynx_gulper_bufferMaxCap : Nat := 10000
def saccopharynx_gulper_bufferDecimals : Nat := 18
inductive SaccopharynxGulperBufferErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
