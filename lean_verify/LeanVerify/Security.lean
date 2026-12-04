import LeanVerify.Invariants
namespace LeanVerify
theorem faction_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : factionMint st amt val = none := by
  simp [factionMint, hLock]

theorem faction_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * factionUnitCostWei) : factionMint st amt val = none := by
  unfold factionMint
  simp [Nat.not_le_of_lt hUnder]

theorem faction_zero_owner_rejected (st : ContractState) :
    factionAcceptOwner st 0 = none := by
  simp [factionAcceptOwner]
end LeanVerify
