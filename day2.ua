~ "util" ~ MeasureTime! ReadFile

Input ← ↘¯1 ReadFile "input/day2.in"
Dist  ← +₁◿₆-₁ - ⊙⊗⤚⊗ "roygbv"

Part₁ ← /+ ⧈Dist ⊂ "r"
Part₂ ← -₅×₆ ⧻

⍤ "Test Part 1.1" = 16 Part₁ "obbvb"
⍤ "Test Part 1.2" = 11 Part₁ "roygbv"
⍤ "Test Part 1.3" = 30 Part₁ "vbgyor"
⍤ "Test Part 1.4" = 35 Part₁ "vvvvvv"

MeasureTime!Part₁ Input
MeasureTime!Part₂ Input
