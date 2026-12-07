import LeanVerify.Transitions
namespace LeanVerify
def france_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= france_sovereign_aiQuotaCap
end LeanVerify
