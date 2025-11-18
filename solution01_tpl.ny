-- pullback_part1_solution_scaffold.ny
--
-- Part 1: Pullbacks in Narya, expressed as Σ-types, and their universal property.

-- We first define a generic Σ-type as a record, following the docs:
--   def Σ (A : Type) (B : A → Type) : Type ≔ sig ( fst : A, snd : B fst, )
--  See: "Record types and tuples" docs, which use exactly this example. 

def Σ (A : Type) (B : A → Type) : Type ≔ sig (
  fst : A,
  snd : B fst,
  )

-- For convenience, some small projection helpers (optional but nice).
def fst {A : Type} {B : A → Type} (p : Σ A B) : A ≔
  p .0

def snd {A : Type} {B : A → Type} (p : Σ A B) : B (fst p) ≔
  p .1

------------------------------------------------------------
-- Basic pullback data: a cospan A -f→ C ←g- B
------------------------------------------------------------

axiom A B C : Type
axiom f : A → C
axiom g : B → C

------------------------------------------------------------
-- 1. The "naive" pullback object as a dependent pair
--
--    Pullback(f,g) ≔ Σ a : A, Σ b : B, Id_C (f a) (g b)
------------------------------------------------------------

def Pullback : Type ≔
  Σ A (λ a → Σ B (λ b → Id C (f a) (g b)))

-- Projections π₁ : PB → A, π₂ : PB → B, and the witness square
def πA : Pullback → A ≔
  p ↦ fst p

def πB : Pullback → B ≔
  p ↦ fst (snd p)

def πH : (p : Pullback) → Id C (f (πA p)) (g (πB p)) ≔
  p ↦ snd (snd p)

------------------------------------------------------------
-- 2. Cones over (f,g) with vertex X
--
--    A cone consists of:
--      u : X → A
--      v : X → B
--      h : ∀ x, Id_C (f (u x)) (g (v x))
------------------------------------------------------------

def Cone (X : Type) : Type ≔ sig (
  u : X → A,
  v : X → B,
  h : (x : X) → Id C (f (u x)) (g (v x)),
  )

-- helper projections for convenience
def Cone.u {X : Type} (c : Cone X) : X → A ≔
  c .u

def Cone.v {X : Type} (c : Cone X) : X → B ≔
  c .v

def Cone.h {X : Type} (c : Cone X) : (x : X) → Id C (f (c .u x)) (g (c .v x)) ≔
  c .h

------------------------------------------------------------
-- 3. The pullback’s own limiting cone: vertex Pullback
------------------------------------------------------------

def pullback_cone : Cone Pullback ≔ (
  u ≔ πA,
  v ≔ πB,
  h ≔ πH,
  )

------------------------------------------------------------
-- 4. From maps into the pullback to cones
--
-- Given k : X → Pullback, we get:
--   u(x) ≔ πA (k x)
--   v(x) ≔ πB (k x)
--   h(x) ≔ πH (k x)
------------------------------------------------------------

def to_cone (X : Type) : (X → Pullback) → Cone X ≔
  k ↦ (
    u ≔ (x : X) ↦ πA (k x),
    v ≔ (x : X) ↦ πB (k x),
    h ≔ (x : X) ↦ πH (k x),
  )

------------------------------------------------------------
-- 5. From cones back to maps into the pullback
--
-- Given a cone (u,v,h) with vertex X, we define:
--
--   from_cone X (u,v,h) : X → Pullback
--   from_cone X c x ≔ ( u x , (v x , h x) )
------------------------------------------------------------

def from_cone (X : Type) : Cone X → (X → Pullback) ≔
  c ↦ (x : X) ↦ (
    -- first Σ component: an element of A
    c .u x,
    -- second Σ component: an element of Σ B (λ b → Id C (f (c.u x)) (g b))
    (
      c .v x,
      c .h x,
    ),
  )

------------------------------------------------------------
-- 6. Universal property: the equivalence
--
-- Part 1 goal (one standard formulation):
--   For each X : Type, the functions to_cone X and from_cone X
--   form an equivalence between (X → Pullback) and Cone X.
--
-- Here we scaffold that equivalence as two homotopies:
--   (a) from_cone X (to_cone X k)  =  k
--   (b) to_cone X (from_cone X c)  =  c
--
-- You can later package these into an explicit Equiv record if you like.
------------------------------------------------------------

-- (a) One direction of the equivalence:
--     Show that from_cone X ∘ to_cone X is homotopic to id.
def to_from (X : Type)
  (k : X → Pullback)
  : Id (X → Pullback) (from_cone X (to_cone X k)) k ≔
  ?  -- PROVE: pointwise path of functions; use function extensionality / paths as needed.

-- (b) The other direction:
--     Show that to_cone X ∘ from_cone X is homotopic to id.
def from_to (X : Type)
  (c : Cone X)
  : Id (Cone X) (to_cone X (from_cone X c)) c ≔
  ?  -- PROVE: equality of records; use η for records + path-over-fields reasoning.

------------------------------------------------------------
-- End of scaffold for Part 1
------------------------------------------------------------
