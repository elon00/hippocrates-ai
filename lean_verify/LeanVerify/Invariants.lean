import LeanVerify.Transitions
namespace LeanVerify
def hippocrates_aiCurvePrice (supply : Nat) : Nat :=
  hippocrates_aiInitialPrice + hippocrates_aiSlope * supply
end LeanVerify
