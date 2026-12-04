import LeanVerify.Correctness
namespace LeanVerify
def bountyhunter_osInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bountyhunter_osMint bountyhunter_osInit 2 (2 * bountyhunter_osUnitCostWei)).isSome = true := by decide
example : bountyhunter_osMint { bountyhunter_osInit with locked := 2 } 1 bountyhunter_osUnitCostWei = none := by decide
example : bountyhunter_osAcceptOwner bountyhunter_osInit 0 = none := by decide
end LeanVerify
