import LeanVerify.Correctness
namespace LeanVerify
def qatar_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qatar_sovereign_aiExecute qatar_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : qatar_sovereign_aiExecute qatar_sovereign_aiInitNode 101 5 false = none := by decide
example : qatar_sovereign_aiExecute { qatar_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
