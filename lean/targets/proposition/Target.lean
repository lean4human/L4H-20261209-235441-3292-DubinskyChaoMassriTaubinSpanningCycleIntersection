import Mathlib

open SimpleGraph Finset
open scoped Classical

universe u v

noncomputable local instance (priority := 2000) dubinskyChaoMassriTaubinEdgeFintype
    {V : Type u} [Fintype V] (G : SimpleGraph V) : Fintype G.edgeSet :=
  Fintype.ofFinite _

/-- A tree on the whole vertex type with all its edges in the ambient graph. -/
def DubinskyChaoMassriTaubinTarget.SpanningTree {V : Type u} (G : SimpleGraph V) :=
  {T : SimpleGraph V // T ≤ G ∧ T.IsTree}

/-- The edges of the ambient graph outside the spanning tree. -/
noncomputable def DubinskyChaoMassriTaubinTarget.chords {V : Type u} [Fintype V]
    (G T : SimpleGraph V) : Finset (Sym2 V) :=
  G.edgeFinset \ T.edgeFinset

/-- A chord together with the unique tree path between its endpoints. -/
noncomputable def DubinskyChaoMassriTaubinTarget.fundamentalCycle
    {V : Type u} {T : SimpleGraph V} (hT : T.IsTree) (c : Sym2 V) : Finset (Sym2 V) :=
  let p := (hT.existsUnique_path c.out.1 c.out.2).exists.choose
  insert c p.edges.toFinset

/-- Unordered pairs of distinct chords whose fundamental cycles share a tree edge. -/
noncomputable def DubinskyChaoMassriTaubinTarget.intersectingPairs
    {V : Type u} [Fintype V] (G T : SimpleGraph V) (hT : T.IsTree) :
    Finset (Finset (Sym2 V)) :=
  ((DubinskyChaoMassriTaubinTarget.chords G T).powersetCard 2).filter fun pair =>
    ∃ e ∈ T.edgeFinset, ∀ c ∈ pair,
      e ∈ DubinskyChaoMassriTaubinTarget.fundamentalCycle hT c

/-- The number of intersecting unordered pairs for a spanning tree. -/
noncomputable def DubinskyChaoMassriTaubinTarget.score
    {V : Type u} [Fintype V] (G : SimpleGraph V)
    (T : DubinskyChaoMassriTaubinTarget.SpanningTree G) : ℕ :=
  (DubinskyChaoMassriTaubinTarget.intersectingPairs G T.1 T.2.2).card

/-- The least score attained by a spanning tree, with a zero default if there is none. -/
noncomputable def DubinskyChaoMassriTaubinTarget.mstci
    {V : Type u} [Fintype V] (G : SimpleGraph V) : ℕ :=
  if h : ∃ j, ∃ T : DubinskyChaoMassriTaubinTarget.SpanningTree G,
    DubinskyChaoMassriTaubinTarget.score G T = j then Nat.find h else 0

/-- A universal vertex and balanced degrees on the other vertices, as in Definition 14. -/
def DubinskyChaoMassriTaubinTarget.NuRegular {V : Type u} [Fintype V]
    (G : SimpleGraph V) : Prop :=
  let q := 2 * (G.edgeFinset.card - (Fintype.card V - 1)) / (Fintype.card V - 1)
  ∃ a : V, G.IsUniversal a ∧ ∀ x ≠ a, G.degree x = q + 1 ∨ G.degree x = q + 2

/-- Conjecture 17 of arXiv:2404.17428v1, on the domain of its Euclidean division. -/
def wishpool_target_prop : Prop :=
  ∀ {V : Type u} {W : Type v} [Fintype V] [Fintype W]
    (G : SimpleGraph V) (H : SimpleGraph W),
    2 ≤ Fintype.card V →
    DubinskyChaoMassriTaubinTarget.NuRegular G →
    H.Connected →
    Fintype.card V = Fintype.card W →
    G.edgeSet.ncard = H.edgeSet.ncard →
    DubinskyChaoMassriTaubinTarget.mstci G ≤ DubinskyChaoMassriTaubinTarget.mstci H
