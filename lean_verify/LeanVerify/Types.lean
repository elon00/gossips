-- Grounded in gossips (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gossipsUnitCostWei : Nat := 100000
def gossipsMaxCap : Nat := 10000
def gossipsDecimals : Nat := 18
inductive GossipsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
