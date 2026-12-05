import LeanVerify.Correctness
namespace LeanVerify
def educredential_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (educredential_aiExecute educredential_aiInitNode 101 5 true).isSome = true := by decide
example : educredential_aiExecute educredential_aiInitNode 101 5 false = none := by decide
example : educredential_aiExecute { educredential_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
