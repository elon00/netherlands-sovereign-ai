import LeanVerify.Transitions
namespace LeanVerify
def netherlands_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= netherlands_sovereign_aiQuotaCap
end LeanVerify
