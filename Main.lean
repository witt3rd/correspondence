import Correspondence
import Correspondence.Certificate

open Correspondence

private def showResult {X : Type} [Repr X] (label : String) (result : Option (X × X)) : IO Unit :=
  match result with
  | none => IO.println s!"{label}: no conflict on listed cases"
  | some pair => IO.println s!"{label}: lost distinction between {repr pair.1} and {repr pair.2}"

open Correspondence.Certificate Correspondence.Reflexivity in
def main : IO Unit := do
  showResult "Threshold → actual compliance" (check casesToReview Sample.limit compliant)
  showResult "Threshold → justified release" (check casesToReview Sample.limit justified)
  showResult "Nondetection alone → justified release" (check casesToReview (fun _ => ()) justified)
  showResult "Summary → pass status" (check reports passed passed)
  showResult "Summary → specific failure witness" (check reports passed identifiesOne)
