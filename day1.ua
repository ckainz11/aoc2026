~ "util" ~ MeasureTime! ReadNumbers

NonZeroIndices  ← ⊚≠₀
SortByFrequency ← ⊏⊃(⍏⊏⊸NonZeroIndices|NonZeroIndices)
LeastCommon     ← ↙₃ SortByFrequency °⊚

Part₁ ← /×↙₃⍖°⊚
Part₂ ← /× LeastCommon

⍤ "Test Part 1.1" = 186276 Part₁ ReadNumbers "input/day1.example"
⍤ "Test Part 2.1" = 193050 Part₂ ReadNumbers "input/day1.example"

MeasureTime!Part₁ ReadNumbers "input/day1.in"
MeasureTime!Part₂ ReadNumbers "input/day1.in"
