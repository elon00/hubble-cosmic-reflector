import LeanVerify.Correctness
namespace LeanVerify
def hubble_cosmic_reflectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hubble_cosmic_reflectorMint hubble_cosmic_reflectorInit 2 (2 * hubble_cosmic_reflectorUnitCostWei)).isSome = true := by decide
example : hubble_cosmic_reflectorMint { hubble_cosmic_reflectorInit with locked := 2 } 1 hubble_cosmic_reflectorUnitCostWei = none := by decide
example : hubble_cosmic_reflectorAcceptOwner hubble_cosmic_reflectorInit 0 = none := by decide
end LeanVerify
