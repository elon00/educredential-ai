import LeanVerify.Transitions
namespace LeanVerify
def educredential_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= educredential_aiQuotaCap
end LeanVerify
