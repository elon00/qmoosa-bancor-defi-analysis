-- Grounded in qmoosa-bancor-defi-analysis (contracts/CarbonStrategyVault.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_bancor_defi_analysisUnitCostWei : Nat := 100000
def qmoosa_bancor_defi_analysisMaxCap : Nat := 10000
def qmoosa_bancor_defi_analysisDecimals : Nat := 18
inductive QmoosaBancorDefiAnalysisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
