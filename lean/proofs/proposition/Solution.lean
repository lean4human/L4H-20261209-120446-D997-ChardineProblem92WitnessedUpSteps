-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Games.ChardineThreeHalves

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨(3 : ℝ) / 2, by norm_num, ?_⟩
  intro u N hu
  have hCount : chardineWitnessedUps u N =
      D5.S3.Combinatorics.Games.ChardineThreeHalves.W u N := by
    classical
    unfold chardineWitnessedUps D5.S3.Combinatorics.Games.ChardineThreeHalves.W
    apply congrArg Finset.card
    exact @Finset.filter_congr_decidable ℕ _ _ _ _
  have h : 2 * chardineWitnessedUps u N ≤ 3 * chardineDowns u N := by
    rw [hCount]
    exact D5.S3.Combinatorics.Games.ChardineThreeHalves.result u N hu
  have hReal : (2 : ℝ) * (chardineWitnessedUps u N : ℝ) ≤
      3 * (chardineDowns u N : ℝ) := by
    exact_mod_cast h
  linarith only [hReal]
