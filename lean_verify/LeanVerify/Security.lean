import LeanVerify.Invariants
namespace LeanVerify
theorem hubble_cosmic_reflector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hubble_cosmic_reflectorMint st amt val = none := by
  simp [hubble_cosmic_reflectorMint, hLock]

theorem hubble_cosmic_reflector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hubble_cosmic_reflectorUnitCostWei) : hubble_cosmic_reflectorMint st amt val = none := by
  unfold hubble_cosmic_reflectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem hubble_cosmic_reflector_zero_owner_rejected (st : ContractState) :
    hubble_cosmic_reflectorAcceptOwner st 0 = none := by
  simp [hubble_cosmic_reflectorAcceptOwner]
end LeanVerify
