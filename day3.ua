~ "util" ~ MeasureTime! ReadLines

ReadLines ← ⊜□ ≠@\n⊸∘ &fras
Parse     ← =@# ≡◇∘

Input   ← Parse ReadLines "input/day3.in"
Example ← Parse ReadLines "input/day3.example"

Diagonal  ← ×⊃(/=)(/×≠0)/-
Corners   ← ⍉⍜(⊡₁)⇌⍉
Exists    ← /×⊡
Pairs     ← ⧅< 2 ⊚
Diagonals ← ▽⊸≡Diagonal

Part₁ ← /+≡(Exists Corners)⊙¤ ⊸(Diagonals Pairs)

Rot₉₀  ← ×(¯1)_1 ⇌
Rot₂₇₀ ← ×1_(¯1) ⇌

Corners₉₀  ← ≡+⊙¤ ⊃∘(Rot₉₀ /-)
Corners₂₇₀ ← ≡+⊙¤ ⊃∘(Rot₂₇₀ /-)

Exists₂ ← /×∊:
Pairs₂  ← ⧅< 2

Check₉₀  ← Exists₂ Corners₉₀
Check₂₇₀ ← Exists₂ Corners₂₇₀

CheckSquare ← +⊃Check₉₀ Check₂₇₀

Part₂ ← ÷4 /+ ≡CheckSquare ⊙¤ ⊸Pairs₂ ⊚

# Tests
⍤ "Valid diagonal" = 1 Diagonal [2_2 5_5]
⍤ "Invalid diagonal" = 0 Diagonal [2_2 5_6]
⍤ "Other diagonal" = 0 Diagonal [2_5 5_2]
⍤ "Missing corners" ≍ [2_5 5_2] Corners [2_2 5_5]
⍤ "Test Part 1.1" = 2 Part₁ Example

Rotated ← Parse {
  "..#.."
  "....."
  "#...#"
  "....."
  "..#.."
}

⍤ "Rotation" ≍ (¯3)_2 Rot₉₀ 2_3

⍤ "Corners 90" ≍ [¯2_4 0_6] Corners₉₀ [0_2 2_4]
⍤ "Corners 270" ≍ [2_0 4_2] Corners₂₇₀ [0_2 2_4]

⍤ "Membership" = 1 Exists₂ [2_0 4_2] ⊚ Rotated

⍤ "Rotated square" = 1 Part₂ Rotated

# Solution
Part₁ Input
Part₂ Input
