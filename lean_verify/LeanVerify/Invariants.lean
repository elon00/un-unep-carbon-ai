import LeanVerify.Transitions
namespace LeanVerify
def un_unep_carbon_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= un_unep_carbon_aiQuotaCap
end LeanVerify
