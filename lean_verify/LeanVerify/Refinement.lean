import LeanVerify.Correctness
namespace LeanVerify
def mauritius_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (mauritius_sovereign_aiExecute mauritius_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : mauritius_sovereign_aiExecute mauritius_sovereign_aiInitNode 101 5 false = none := by decide
example : mauritius_sovereign_aiExecute { mauritius_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
