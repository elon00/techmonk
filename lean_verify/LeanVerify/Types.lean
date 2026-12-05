-- Grounded in techmonk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, agents/multimodel_agent_orchestrator.py)
namespace LeanVerify
def techmonkUnitCostWei : Nat := 100000
def techmonkMaxCap : Nat := 10000
def techmonkDecimals : Nat := 18
inductive TechmonkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
