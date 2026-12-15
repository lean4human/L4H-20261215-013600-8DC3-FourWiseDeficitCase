-- trureturing-ref: a4bd88d478547cabb208c27bd272eaf53cd53782
import Target
import D5.S3.Combinatorics.SetFamilies.FourWiseDeficit

theorem wishpool_solution : wishpool_target_prop := by
  intro n _ F hc hd hu h₂ h₃ hPair
  exact D5.S3.Combinatorics.SetFamilies.FourWiseDeficit.strict_minimum_degree F hc hd hu h₂ h₃ hPair
