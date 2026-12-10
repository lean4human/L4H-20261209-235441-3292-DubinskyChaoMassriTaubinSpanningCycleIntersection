-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Combinatorics.Graph.SpanningCycleIntersection.DubinskyChaoMassriTaubin

theorem wishpool_solution : wishpool_target_prop := by
  intro V W _ _ G H _ hG hH hn hm
  exact DubinskyChaoMassriTaubin.result G H hG hH hn hm
