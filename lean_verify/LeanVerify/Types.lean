-- Grounded in educredential-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def educredential_aiQuotaCap : Nat := 10000
def educredential_aiEpochUnit : Nat := 100000
inductive EducredentialAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
