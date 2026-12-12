-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.CrossedStripDefectsWide.P5a.HardinA229641Strip

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  have count_eq (k : ℕ) :
      Hardin229641Target.a k = D5.S3.StatisticalMechanics.Potts.CrossedStripDefectsWide.P5a.HardinA229641Strip.a k := rfl
  simpa only [count_eq] using D5.S3.StatisticalMechanics.Potts.CrossedStripDefectsWide.P5a.HardinA229641Strip.result n
