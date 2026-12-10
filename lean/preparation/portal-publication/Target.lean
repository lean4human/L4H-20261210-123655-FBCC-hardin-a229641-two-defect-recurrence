import Mathlib

/-- A row of width k with colors in Fin q. -/
abbrev Hardin229641Target.Row (q k : ℕ) := Fin k → Fin q

/-- Count equal colors on the indicated pairs between two rows. -/
def Hardin229641Target.bondDefects {q k : ℕ} (E : Finset (Fin k × Fin k))
    (r t : Hardin229641Target.Row q k) : ℕ :=
  (E.filter fun e => r e.1 = t e.2).card

/-- Count the bonds from the current row through the remaining rows. -/
def Hardin229641Target.tailDefects {q k : ℕ} (H V : Finset (Fin k × Fin k)) :
    Hardin229641Target.Row q k → List (Hardin229641Target.Row q k) → ℕ
  | _, [] => 0
  | r, t :: ts => Hardin229641Target.bondDefects V r t +
      Hardin229641Target.bondDefects H t t + Hardin229641Target.tailDefects H V t ts

def Hardin229641Target.defects {q k : ℕ} (H V : Finset (Fin k × Fin k)) :
    List (Hardin229641Target.Row q k) → ℕ
  | [] => 0
  | r :: rs => Hardin229641Target.bondDefects H r r + Hardin229641Target.tailDefects H V r rs

/-- The horizontal bonds inside each row. -/
def Hardin229641Target.horiz (k : ℕ) : Finset (Fin k × Fin k) :=
  Finset.univ.filter fun e => e.2.val = e.1.val + 1

/-- The diagonal and antidiagonal bonds between consecutive rows. -/
def Hardin229641Target.betw (k : ℕ) : Finset (Fin k × Fin k) :=
  Finset.univ.filter fun e => e.2.val = e.1.val + 1 ∨ e.1.val = e.2.val + 1

/-- Every smaller color has occurred earlier in the chosen order. -/
def Hardin229641Target.Canonical {C : Type*} [LT C] {k : ℕ} (P : C → Fin k) : Prop :=
  ∀ i b, b < P i → ∃ j, j < i ∧ P j = b

instance Hardin229641Target.arrayCanonicalDecidable {n k : ℕ} :
    DecidablePred fun A : Fin n × Fin k → Fin 3 =>
      @Hardin229641Target.Canonical (Fin n × Fin k)
        (LinearOrder.lift' finProdFinEquiv finProdFinEquiv.injective).toLT 3 A :=
  fun _ => by
    unfold Hardin229641Target.Canonical
    infer_instance

/-- Count arrays with exactly two defects and the original row-major ordering of colors. -/
def Hardin229641Target.table (n k : ℕ) : ℕ :=
  (Finset.univ.filter fun A : Fin n × Fin k → Fin 3 =>
    Hardin229641Target.defects (Hardin229641Target.horiz k) (Hardin229641Target.betw k)
        (List.ofFn fun i j => A (i, j)) = 2 ∧
    (@Hardin229641Target.Canonical (Fin n × Fin k)
      (LinearOrder.lift' finProdFinEquiv finProdFinEquiv.injective).toLT 3 A)).card

/-- The five-row count used in A229641. -/
def Hardin229641Target.a (n : ℕ) : ℕ := Hardin229641Target.table 5 n

/-- The empirical recurrence in A229641 for widths 34 and above. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (Hardin229641Target.a (n + 34) : ℤ) =
      18 * (Hardin229641Target.a (n + 33) : ℤ) - 15 * (Hardin229641Target.a (n + 32) : ℤ) - 1191 * (Hardin229641Target.a (n + 31) : ℤ) +
      3468 * (Hardin229641Target.a (n + 30) : ℤ) + 31983 * (Hardin229641Target.a (n + 29) : ℤ) - 108707 * (Hardin229641Target.a (n + 28) : ℤ) -
      424479 * (Hardin229641Target.a (n + 27) : ℤ) + 1614489 * (Hardin229641Target.a (n + 26) : ℤ) + 2851598 * (Hardin229641Target.a (n + 25) : ℤ) -
      13478352 * (Hardin229641Target.a (n + 24) : ℤ) - 7797810 * (Hardin229641Target.a (n + 23) : ℤ) + 66347438 * (Hardin229641Target.a (n + 22) : ℤ) -
      12632640 * (Hardin229641Target.a (n + 21) : ℤ) - 190067859 * (Hardin229641Target.a (n + 20) : ℤ) + 147888798 * (Hardin229641Target.a (n + 19) : ℤ) +
      287096430 * (Hardin229641Target.a (n + 18) : ℤ) - 412178619 * (Hardin229641Target.a (n + 17) : ℤ) - 138135927 * (Hardin229641Target.a (n + 16) : ℤ) +
      522690894 * (Hardin229641Target.a (n + 15) : ℤ) - 168525432 * (Hardin229641Target.a (n + 14) : ℤ) - 273411640 * (Hardin229641Target.a (n + 13) : ℤ) +
      227616084 * (Hardin229641Target.a (n + 12) : ℤ) + 9610272 * (Hardin229641Target.a (n + 11) : ℤ) - 73617984 * (Hardin229641Target.a (n + 10) : ℤ) +
      21460464 * (Hardin229641Target.a (n + 9) : ℤ) + 7359984 * (Hardin229641Target.a (n + 8) : ℤ) - 4611168 * (Hardin229641Target.a (n + 7) : ℤ) +
      186624 * (Hardin229641Target.a (n + 6) : ℤ) + 279936 * (Hardin229641Target.a (n + 5) : ℤ) - 46656 * (Hardin229641Target.a (n + 4) : ℤ)
