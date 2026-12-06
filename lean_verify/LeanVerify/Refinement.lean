import LeanVerify.Correctness
namespace LeanVerify
def un_unep_carbon_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (un_unep_carbon_aiExecute un_unep_carbon_aiInitNode 101 5 true).isSome = true := by decide
example : un_unep_carbon_aiExecute un_unep_carbon_aiInitNode 101 5 false = none := by decide
example : un_unep_carbon_aiExecute { un_unep_carbon_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
