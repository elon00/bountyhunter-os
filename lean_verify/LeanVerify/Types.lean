-- Grounded in bountyhunter-os (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, app/src/main.js)
namespace LeanVerify
def bountyhunter_osUnitCostWei : Nat := 100000
def bountyhunter_osMaxCap : Nat := 10000
def bountyhunter_osDecimals : Nat := 18
inductive BountyhunterOsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
