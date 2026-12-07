-- Grounded in hubble-cosmic-reflector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hubble_cosmic_reflectorUnitCostWei : Nat := 100000
def hubble_cosmic_reflectorMaxCap : Nat := 10000
def hubble_cosmic_reflectorDecimals : Nat := 18
inductive HubbleCosmicReflectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
