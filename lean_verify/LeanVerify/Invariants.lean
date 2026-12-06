import LeanVerify.Transitions
namespace LeanVerify
def qatar_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qatar_sovereign_aiQuotaCap
end LeanVerify
