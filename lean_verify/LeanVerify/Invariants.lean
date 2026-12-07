import LeanVerify.Transitions
namespace LeanVerify
def united_states_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= united_states_sovereign_aiQuotaCap
end LeanVerify
