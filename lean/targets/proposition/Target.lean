import Mathlib.Data.Set.Card
import Mathlib.Data.List.Range
import Mathlib.Data.List.GetD

/-- The entry at position `i` exceeds all entries to its left. -/
def ZhouYuArrowWilf.IsLtrMax (p : List ℕ) (i : ℕ) : Prop :=
  ∀ j < i, p.getD j 0 < p.getD i 0

instance (p : List ℕ) (i : ℕ) : Decidable (ZhouYuArrowWilf.IsLtrMax p i) := by
  unfold ZhouYuArrowWilf.IsLtrMax
  infer_instance

/-- The inverse Foata map cuts `p` before its left-to-right maxima.
Each entry maps to the next entry of its block, with wraparound within the block. -/
def ZhouYuArrowWilf.hat (p : List ℕ) (x : ℕ) : ℕ :=
  let i := p.idxOf x
  if i + 1 < p.length ∧ ¬ ZhouYuArrowWilf.IsLtrMax p (i + 1) then
    p.getD (i + 1) 0
  else
    p.getD (Nat.findGreatest (ZhouYuArrowWilf.IsLtrMax p) i) 0

/-- Select `k` increasing values from `p`. Their entries indexed by `ν` must occur in
the prescribed order in `p`, and all arrows in `H` must hold in the inverse Foata map. -/
def ZhouYuArrowWilf.Contains (ν : List ℕ) (H : List (ℕ × ℕ)) (k : ℕ)
    (p : List ℕ) : Prop :=
  ∃ x : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < k → x i < x (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ k → x i ∈ p) ∧
    (ν.map x).Sublist p ∧
    ∀ bc ∈ H, ZhouYuArrowWilf.hat p (x bc.1) = x bc.2

/-- Permutations of `1, …, n` that avoid the specified arrow pattern. -/
def ZhouYuArrowWilf.avoiders (n : ℕ) (ν : List ℕ) (H : List (ℕ × ℕ))
    (k : ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ ¬ ZhouYuArrowWilf.Contains ν H k p}

/-- Zhou and Yu's §7 question in arXiv:2609.29392v1, p. 17. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (ZhouYuArrowWilf.avoiders n [1, 2] [(3, 3)] 3).ncard =
      (ZhouYuArrowWilf.avoiders n [2, 3] [(1, 1)] 3).ncard
