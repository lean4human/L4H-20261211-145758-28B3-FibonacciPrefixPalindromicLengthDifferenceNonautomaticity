import Mathlib

/-- The substitution uses false for a and true for b. -/
def fibonacciWordSubstitution (letter : Bool) : List Bool :=
  if letter then [false] else [false, true]

/-- Each iterate is a prefix of the fixed point. Its length is at least one more
than the iteration number, since the initial letter is always a. -/
def fibonacciWordIterate : ℕ → List Bool
  | 0 => [false]
  | n + 1 => (fibonacciWordIterate n).flatMap fibonacciWordSubstitution

/-- A factorization of a finite word into exactly k nonempty palindromes. -/
def fibonacciPalFactors (word : List Bool) (k : ℕ) : Prop :=
  ∃ pieces : List (List Bool), pieces.flatten = word ∧ pieces.length = k ∧
    ∀ piece ∈ pieces, piece ≠ [] ∧ List.Palindrome piece

/-- Every word has a factorization into its individual letters. -/
noncomputable def fibonacciPalLength (word : List Bool) : ℕ := by
  classical
  have existsFactorization : ∃ k, fibonacciPalFactors word k := by
    refine ⟨word.length, word.map (fun a => [a]), ?_, by simp, ?_⟩
    · induction word with
      | nil => rfl
      | cons a rest ih => simpa using congrArg (List.cons a) ih
    · intro piece hpiece
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hpiece
      exact ⟨by simp, List.Palindrome.singleton a⟩
  exact Nat.find existsFactorization

/-- Evaluate digits from least significant to most significant, starting at
the place whose weight is the Fibonacci number with index i plus two. -/
def fibonacciPlaceValue : ℕ → List Bool → ℕ
  | _, [] => 0
  | i, digit :: rest =>
      (if digit then Nat.fib (i + 2) else 0) + fibonacciPlaceValue (i + 1) rest

/-- The canonical Fibonacci digits are written from most to least significant. -/
def fibonacciRepresentation (n : ℕ) (digits : List Bool) : Prop :=
  (n = 0 ∧ digits = [false]) ∨
    (0 < n ∧ (∃ rest : List Bool, digits = true :: rest) ∧
      (∀ left right : List Bool, digits ≠ left ++ [true, true] ++ right) ∧
      fibonacciPlaceValue 0 digits.reverse = n)

/-- Select all indices whose canonical representation has the given suffix. -/
def fibonacciSuffixIndices (tailDigits : List Bool) : Set ℕ :=
  {n | ∃ left : List Bool, fibonacciRepresentation n (left ++ tailDigits)}

/-- Each nonempty suffix class is infinite and is enumerated in increasing order. -/
def fibonacciSuffixKernel {A : Type*} (sequence : ℕ → A) : Set (ℕ → A) :=
  {subsequence | ∃ tailDigits : List Bool, ∃ indices : ℕ → ℕ,
    StrictMono indices ∧ Set.range indices = fibonacciSuffixIndices tailDigits ∧
      subsequence = fun n => sequence (indices n)}

/-- A Fibonacci-regular sequence has a finite integer linear representation.
Folding from the right computes the digit-matrix product applied to the
terminal vector. -/
def fibonacciRegularSequence (sequence : ℕ → ℤ) : Prop :=
  ∃ dimension : ℕ, ∃ initialVector terminalVector : Fin dimension → ℤ,
    ∃ transition : Bool → Fin dimension → Fin dimension → ℤ,
      ∀ (n : ℕ) (digits : List Bool), fibonacciRepresentation n digits →
        let column := digits.foldr
          (fun digit (vector : Fin dimension → ℤ) i =>
            Finset.univ.sum (fun j : Fin dimension => transition digit i j * vector j))
          terminalVector
        sequence n = Finset.univ.sum (fun i : Fin dimension => initialVector i * column i)

/-- Conjecture Eighteen of Frid, Laborde, and Peltomäki, with its stated consequence. -/
def wishpool_target_prop : Prop :=
  let P : ℕ → ℕ := fun n => fibonacciPalLength ((fibonacciWordIterate n).take n)
  let difference : ℕ → ℤ := fun n => (P (n + 1) : ℤ) - (P n : ℤ)
  ¬ (fibonacciSuffixKernel difference).Finite ∧
    ¬ fibonacciRegularSequence (fun n => (P n : ℤ))
