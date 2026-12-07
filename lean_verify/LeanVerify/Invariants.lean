import LeanVerify.Transitions
namespace LeanVerify
def mauritius_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mauritius_sovereign_aiQuotaCap
end LeanVerify
