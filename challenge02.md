---

# 🟥 **Part 2 — The Pushout Challenge (Colimit of a Span)**

## 2.1. Define Cocones

For a fixed span:

```
   A
   ▲
 f │
   │
   S
   │
 g │
   ▼
   B
```

Define the type of **cocones with vertex X**:

```
Cocone(X) :=
  Σ (iA : A → X),
  Σ (iB : B → X),
    (∀ s : S, Id (iA (f s)) (iB (g s)))
```

---

## 2.2. Define the Pushout as a Higher Inductive Type

Create a HIT:

```
data Pushout(f,g)
| inl  : A → Pushout
| inr  : B → Pushout
| glue : ∀ s : S, Id (inl (f s)) (inr (g s))
```

Use Narya’s HIT syntax.

This encodes:  
*Glue A and B along the identifications coming from S.*

---

## 2.3. 🎯 **Goal Theorem #2 — `pushout_universal`**

> **Theorem (pushout_universal).**  
> For any type `X`, functions `Pushout f g → X` are equivalent to cocones under the span.

Formally:

```
(Pushout f g → X)  ≃  Cocone(X)
```

Prove it by constructing:

1. **Forward map**
   ```
   Φ' : (Pushout f g → X) → Cocone(X)
   ```
2. **Backward map**
   ```
   Ψ' : Cocone(X) → (Pushout f g → X)
   ```
   (Use the HIT recursion principle.)
3. **Prove they are inverse equivalences**.

This completes the colimit proof.

---

# 🧪 **Verification Checklist**

Your proof is correct when:

- [ ] `Cone(X)` and `Cocone(X)` are defined for arbitrary `X`
- [ ] `Pullback(f,g)` is defined as a Σ-type
- [ ] `Pushout(f,g)` is defined as a HIT
- [ ] You built the forward maps Φ and Φ'
- [ ] You built the backward maps Ψ and Ψ'
- [ ] Each direction forms part of an equivalence
- [ ] You proved they’re inverses (up to homotopy)
- [ ] The theorems are parametrically polymorphic in all types `A, B, C, S, X`

When both theorems are proven, you have constructed:

- the **limit of a cospan**, and  
- the **colimit of a span**,  

in homotopy type theory inside Narya.

This is a very “real” result—this is exactly how HoTT textbooks define pullbacks and pushouts.

---

# 🎁 **Bonus Challenges (Optional)**

If you want to extend the repo:

### 1. Build the Circle  
Construct:

```
S¹  :=  Pushout( unit ⊔ unit ← 2 → unit ⊔ unit )
```

### 2. Build the Torus  
Describe `T²` as a colimit of a square with edge identifications.

### 3. Dualize everything  
Derive equalizers & coequalizers from the same patterns.

---

# 🏁 **You’re Done!**

When you finish both goal theorems:

- You understand **limits**, **colimits**, **cones**, **cocones**,  
- You have mastered **pullbacks** and **pushouts**,  
- You have practiced **Σ-types**, **paths**, **HITs**, and **universal properties**,  
- You have constructed *one of the standard core results of homotopy type theory*.

If you'd like, I can also generate:

✔ a `README.md`  
✔ starter Narya code skeletons  
✔ test cases  
✔ diagrams in SVG or Mermaid  

Just ask.
