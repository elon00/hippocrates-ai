import LeanVerify.Correctness
namespace LeanVerify
def hippocrates_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (hippocrates_aiDisburse hippocrates_aiInitReserve 7 200).isSome = true := by decide
example : hippocrates_aiDisburse hippocrates_aiInitReserve 9 200 = none := by decide
example : hippocrates_aiDisburse hippocrates_aiInitReserve 7 600 = none := by decide
end LeanVerify
