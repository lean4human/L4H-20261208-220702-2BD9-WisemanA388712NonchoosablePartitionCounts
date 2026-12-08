import Mathlib.Combinatorics.Enumerative.Partition.Basic

/-- A choice of pairwise distinct representatives from the initial intervals. -/
def Wiseman388712.ChoosableInitial (parts : List ℕ) : Prop :=
  ∃ choose : Fin parts.length → ℕ, Function.Injective choose ∧
    ∀ i, 1 ≤ choose i ∧ choose i ≤ parts.get i

/-- A list is superdiagonal when each part is at least its one-based position. -/
def Wiseman388712.Superdiagonal (parts : List ℕ) : Prop :=
  ∀ i : Fin parts.length, (i : ℕ) + 1 ≤ parts.get i

open scoped Classical in
/-- Partitions of `n` into `k` parts whose initial intervals are not choosable. -/
noncomputable def Wiseman388712.nonchoosableCount (n k : ℕ) : ℕ :=
  ((Finset.univ : Finset (Nat.Partition n)).filter
    (fun p => p.parts.card = k ∧ ¬ ChoosableInitial (p.parts.sort (· ≥ ·)))).card

open scoped Classical in
/-- Partitions of `n` into `k` parts whose increasing lists are not superdiagonal. -/
noncomputable def Wiseman388712.nonsuperdiagonalCount (n k : ℕ) : ℕ :=
  ((Finset.univ : Finset (Nat.Partition n)).filter
    (fun p => p.parts.card = k ∧ ¬ Superdiagonal (p.parts.sort (· ≤ ·)))).card

/-- Gus Wiseman's conjecture in OEIS A388712. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, Wiseman388712.nonchoosableCount n k = Wiseman388712.nonsuperdiagonalCount n k
