import LeanVerify.Correctness
namespace LeanVerify
def parryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parryMint parryInit 2 (2 * parryUnitCostWei)).isSome = true := by decide
example : parryMint { parryInit with locked := 2 } 1 parryUnitCostWei = none := by decide
example : parryAcceptOwner parryInit 0 = none := by decide
end LeanVerify
