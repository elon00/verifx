-- Grounded in verifx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def verifxUnitCostWei : Nat := 1
def verifxMaxCap : Nat := 10000
def verifxDecimals : Nat := 9
inductive VerifxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
