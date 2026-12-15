import Target

-- The inner exponent is reduced modulo p - 1. The four initial residues
-- correspond to n = 1, 2, 3, 4. Increasing n by five multiplies the inner
-- residue by 2 ^ 420. The checker below verifies containment of these seeds,
-- closure under that multiplication, and the resulting divisibility test.
private def WuThree.table : List (ℕ × List ℕ) := [
  (2, [0]),
  (3, [0]),
  (5, [0]),
  (7, [4]),
  (11, [4]),
  (13, [4]),
  (17, [0]),
  (19, [16]),
  (23, [12, 14, 16, 20]),
  (29, [16]),
  (31, [4]),
  (37, [16]),
  (41, [24]),
  (43, [16]),
  (47, [2, 4, 6, 8, 12, 16, 18, 24, 26, 32, 36]),
  (53, [36]),
  (59, [34]),
  (61, [4]),
  (67, [16, 34, 58, 64]),
  (71, [44]),
  (73, [16]),
  (79, [10]),
  (83, [40, 64, 66, 72]),
  (89, [16, 56, 64, 80]),
  (97, [64]),
  (101, [24, 44, 64, 84]),
  (103, [4, 64]),
  (107, [4, 6, 38, 40, 52, 60, 62, 64, 70, 78, 82, 90, 96]),
  (109, [16, 52, 88]),
  (113, [16]),
  (127, [16]),
  (131, [114]),
  (137, [64, 72]),
  (139, [4, 16, 52, 58, 64, 70, 82, 94, 100, 118, 124]),
  (149, [28, 132, 136]),
  (151, [34, 64, 94, 124]),
  (157, [88]),
  (163, [16, 34, 52, 70, 88, 106, 124, 142, 160]),
  (167, [4, 10, 12, 16, 26, 28, 30, 36, 38, 40, 44, 48, 64, 68, 70, 78, 84, 86, 90, 92, 94, 100,
    104, 106, 108, 110, 112, 114, 116, 120, 124, 132, 134, 142, 144, 146, 148, 152, 158, 160, 164]),
  (173, [84]),
  (179, [2, 4, 8, 16, 32, 64, 78, 90, 128, 134, 156]),
  (181, [124]),
  (191, [24, 54, 74]),
  (193, [64]),
  (197, [100]),
  (199, [16, 34, 124, 196]),
  (211, [184]),
  (223, [28, 58, 136]),
  (227, [196]),
  (229, [16, 100, 112]),
  (233, [208]),
  (239, [30, 72]),
  (241, [64]),
  (251, [14, 24, 34, 44, 64, 74, 84, 94, 114, 124, 134, 144, 164, 174, 184, 194, 214, 224, 234,
    244]),
  (257, [0]),
  (263, [12, 16, 20, 28, 34, 36, 38, 44, 46, 48, 52, 60, 62, 64, 80, 84, 94, 100, 102, 108, 112,
    114, 132, 136, 138, 140, 142, 144, 146, 152, 158, 164, 170, 172, 174, 176, 184, 192, 194, 196,
    206, 212, 220, 222, 230, 232, 236, 238, 244, 254, 256, 260]),
  (269, [16, 84, 104, 116, 132, 140, 144, 188, 220, 224, 240]),
  (271, [34, 124, 214]),
  (277, [4, 16, 52, 64, 100, 124, 196, 208, 220, 232, 256]),
  (281, [184]),
  (283, [4, 16, 28, 34, 64, 100, 106, 112, 118, 130, 136, 142, 148, 166, 178, 190, 196, 202, 220,
    238, 244, 256, 262]),
  (293, [16, 128, 148]),
  (307, [106, 268]),
  (311, [64, 94, 194, 264]),
  (313, [88]),
  (317, [16, 20, 36, 44, 76, 92, 104, 124, 128, 160, 200, 288, 292]),
  (331, [34, 64, 124, 214]),
  (337, [16]),
  (347, [4, 24, 34, 38, 40, 54, 56, 64, 78, 88, 90, 92, 116, 122, 126, 130, 144, 150, 172, 182, 186,
    188, 194, 198, 204, 206, 208, 210, 214, 222, 228, 240, 246, 250, 262, 286, 294, 310, 324, 330,
    332, 336, 340]),
  (349, [208]),
  (353, [64, 192, 256, 320]),
  (359, [4, 12, 14, 16, 20, 22, 36, 42, 46, 48, 52, 56, 60, 64, 66, 68, 70, 74, 76, 80, 82, 88, 100,
    106, 108, 110, 116, 124, 126, 138, 142, 144, 146, 156, 158, 168, 172, 180, 182, 184, 188, 192,
    194, 196, 198, 204, 206, 208, 210, 218, 222, 224, 226, 228, 230, 236, 238, 240, 244, 246, 254,
    256, 260, 262, 264, 266, 268, 272, 274, 280, 286, 296, 300, 304, 308, 314, 318, 320, 324, 326,
    328, 330, 332, 334, 340, 348, 350, 352, 356]),
  (367, [46, 100, 106, 292]),
  (373, [16, 64, 256, 280]),
  (379, [16, 142, 268]),
  (383, [2, 6, 8, 10, 12, 16, 18, 26, 30, 32, 34, 36, 40, 48, 50, 52, 54, 60, 64, 68, 72, 78, 80,
    86, 90, 92, 96, 98, 104, 108, 130, 134, 136, 138, 150, 154, 156, 158, 160, 170, 172, 180, 184,
    192, 194, 196, 200, 204, 206, 214, 216, 236, 240, 242, 250, 256, 260, 266, 268, 270, 272, 288,
    294, 298, 300, 306, 308, 312, 316, 320, 324, 340, 344, 354, 360, 368]),
  (389, [24, 140, 248, 364]),
  (397, [16, 124, 196, 232]),
  (401, [64, 144, 224, 384]),
  (409, [64, 208]),
  (419, [16, 36, 100, 130, 168, 188, 214, 302, 320, 328, 366, 416]),
  (421, [184]),
  (431, [84]),
  (433, [16, 160, 304]),
  (439, [16, 148, 274]),
  (443, [140, 166]),
  (449, [128]),
  (457, [16, 112, 328]),
  (461, [4, 24, 64, 104, 124, 144, 164, 284, 324, 384, 404]),
  (463, [16, 58, 100, 394]),
  (467, [2, 4, 8, 16, 32, 38, 46, 64, 74, 76, 92, 102, 126, 128, 142, 148, 152, 184, 204, 234, 252,
    256, 270, 284, 296, 304, 350, 368, 408]),
  (479, [2, 12, 44, 72, 80, 102, 134, 142, 150, 202, 256, 264, 326, 332, 374, 422, 432]),
  (487, [16, 34, 52, 70, 88, 106, 124, 142, 160, 178, 196, 214, 232, 250, 268, 286, 304, 322, 340,
    358, 376, 394, 412, 430, 448, 466, 484]),
  (491, [394]),
  (499, [4, 10, 16, 28, 40, 64, 70, 94, 100, 106, 112, 124, 142, 148, 160, 178, 196, 202, 214, 244,
    250, 256, 274, 280, 286, 298, 310, 358, 370, 376, 400, 418, 424, 436, 442, 448, 466, 478, 484,
    490, 496]),
  (503, [16, 20, 64, 100, 204, 252, 256, 276, 302, 314, 320, 342, 364, 376, 400, 462, 470, 492, 494,
    500]),
  (509, [256]),
  (521, [504]),
  (523, [34])]

private def WuThree.residues (p : ℕ) : List ℕ :=
  ((WuThree.table.find? fun entry => entry.1 == p).map Prod.snd).getD []

private def WuThree.check (p : ℕ) : Bool :=
  let residues := WuThree.residues p
  ([1, 2, 3, 4] : List ℕ).all (fun j => residues.contains (2 ^ (84 * j + 22) % (p - 1))) &&
  residues.all (fun r =>
    residues.contains ((2 ^ 420 * r) % (p - 1)) &&
    decide ((2 ^ (r + 2) + 3) % p = 0 ↔ p = 523))

private theorem WuThree.checked :
    ∀ p : Fin 524, p.val.Prime → WuThree.check p.val = true := by
  decide +kernel

private theorem WuThree.certificate (p : ℕ) (hp : p.Prime) (hp' : p ≤ 523) :
    (∀ j ∈ ([1, 2, 3, 4] : List ℕ),
      2 ^ (84 * j + 22) % (p - 1) ∈ WuThree.residues p) ∧
    (∀ r ∈ WuThree.residues p,
      ((2 ^ 420 * r) % (p - 1) ∈ WuThree.residues p) ∧
      ((2 ^ (r + 2) + 3) % p = 0 ↔ p = 523)) := by
  have h := WuThree.checked ⟨p, by omega⟩ hp
  simpa only [WuThree.check, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem,
    decide_eq_true_eq] using h

private theorem WuThree.innerResidue (p : ℕ) (hp : p.Prime) (hp' : p ≤ 523)
    (n : ℕ) (hn : n % 5 ≠ 0) :
    2 ^ (84 * n + 22) % (p - 1) ∈ WuThree.residues p := by
  have hcert := WuThree.certificate p hp hp'
  have orbit (q j : ℕ) (hj : j ∈ ([1, 2, 3, 4] : List ℕ)) :
      2 ^ (84 * (5 * q + j) + 22) % (p - 1) ∈ WuThree.residues p := by
    induction q with
    | zero => simpa only [Nat.mul_zero, Nat.zero_add] using hcert.1 j hj
    | succ q ih =>
      have h := (hcert.2 _ ih).1
      rw [show 84 * (5 * (q + 1) + j) + 22 = 420 + (84 * (5 * q + j) + 22) by omega,
        pow_add]
      simpa only [Nat.mul_mod_mod] using h
  have hj : n % 5 ∈ ([1, 2, 3, 4] : List ℕ) := by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    have hlt : n % 5 < 5 := Nat.mod_lt _ (by decide)
    omega
  simpa only [Nat.div_add_mod] using orbit (n / 5) (n % 5) hj

private theorem WuThree.reduceExponent {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (e : ℕ) :
    (2 ^ (e + 2) + 3) ≡ (2 ^ (e % (p - 1) + 2) + 3) [MOD p] := by
  have hc : Nat.Coprime 2 p := by
    apply Nat.Coprime.symm
    rw [hp.coprime_iff_not_dvd]
    intro hd
    exact hp2 (Nat.le_antisymm (Nat.le_of_dvd (by decide) hd) hp.two_le)
  have hf := Nat.ModEq.pow_card_sub_one_eq_one hp hc
  have hsplit : e + 2 = (p - 1) * (e / (p - 1)) + (e % (p - 1) + 2) := by
    have h := Nat.mod_add_div e (p - 1)
    omega
  calc
    (2 ^ (e + 2) + 3) = (2 ^ (p - 1)) ^ (e / (p - 1)) * 2 ^ (e % (p - 1) + 2) + 3 := by
      conv_lhs => rw [hsplit, pow_add, pow_mul]
    _ ≡ (1 ^ (e / (p - 1))) * 2 ^ (e % (p - 1) + 2) + 3 [MOD p] :=
      ((hf.pow (e / (p - 1))).mul (Nat.ModEq.refl _)).add (Nat.ModEq.refl _)
    _ = (2 ^ (e % (p - 1) + 2) + 3) := by simp

private theorem WuThree.smallPrime {p : ℕ} (hp : p.Prime) (hp' : p ≤ 523)
    (n : ℕ) (hn : n % 5 ≠ 0) :
    p ∣ (2 ^ (2 ^ (84 * n + 22) + 2) + 3) ↔ p = 523 := by
  by_cases htwo : p = 2
  · subst p
    have heven : 2 ∣ (2 : ℕ) ^ (2 ^ (84 * n + 22) + 2) := dvd_pow_self 2 (Nat.succ_ne_zero _)
    omega
  · have hr := WuThree.innerResidue p hp hp' n hn
    have h := ((WuThree.certificate p hp hp').2 _ hr).2
    rw [Nat.dvd_iff_mod_eq_zero, WuThree.reduceExponent hp htwo]
    exact h

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  let N := (2 : ℕ) ^ (2 ^ (84 * n + 22) + 2) + 3
  change N.minFac = 523
  have hN : N ≠ 1 := Nat.ne_of_gt (calc
    1 < 3 := by decide
    _ ≤ N := Nat.le_add_left 3 _)
  have hp : N.minFac.Prime := Nat.minFac_prime hN
  have hp523 : Nat.Prime 523 := by norm_num
  have h523 : 523 ∣ N := (WuThree.smallPrime hp523 (Nat.le_refl 523) n hn).2 rfl
  have hn523 : N.minFac ≤ 523 := Nat.minFac_le_of_dvd (by decide) h523
  exact (WuThree.smallPrime hp hn523 n hn).1 (Nat.minFac_dvd N)
