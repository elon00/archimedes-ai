-- Grounded in archimedes-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def archimedes_aiUnitCostWei : Nat := 1
def archimedes_aiMaxCap : Nat := 10000
def archimedes_aiDecimals : Nat := 9
inductive ArchimedesAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
