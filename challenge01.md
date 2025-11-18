
# 🟦 Part 0 — Warm-Up Concepts

Before starting the challenge, you should understand:

### Objects & Morphisms
- Types  
- Functions between types  

### Cospans & Spans
A **cospan** is a diagram:

```
A ──f──▶ C ◀──g── B
```

A **span** is the dual diagram:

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

### Universal Properties (informally)
- **Limit of a cospan** = the *most general* way to satisfy both legs of the cospan.  
- **Colimit of a span** = the *free* way to glue A and B together along S.

You will formalize these in code.

---

# 🟩 **Part 1 — The Pullback Challenge (Limit of a Cospan)**

## 1.1. Define Cones

For a fixed cospan:

```
A ──f──▶ C ◀──g── B
```

Define the type of **cones from a type X**:

A cone consists of:
- `u : X → A`
- `v : X → B`
- `h : ∀ x : X, Id_C (f(u x)) (g(v x))`

Formally:

```
Cone(X) :=
  Σ (u : X → A),
  Σ (v : X → B),
    (∀ x : X, Id (f (u x)) (g (v x)))
```

Create this in Narya.

---

## 1.2. Define the HoTT Pullback Type

Define:

```
Pullback(f, g) :=
  Σ (a : A),
  Σ (b : B),
    Id (f a) (g b)
```

With canonical projections:

- `πA : Pullback → A`
- `πB : Pullback → B`
- `πH : ∀ p : Pullback, Id (f (πA p)) (g (πB p))`

These form a *universal cone*.

---

## 1.3. 🎯 **Goal Theorem #1 — `pullback_universal`**

> **Theorem (pullback_universal).**  
> For every type `X`, functions `X → Pullback(f,g)` are equivalent to cones from `X` to the cospan.

Formally:

```
(X → Pullback(f,g))  ≃  Cone(X)
```

To prove this, construct:

1. **Forward map**  
   ```
   Φ : (X → Pullback) → Cone(X)
   ```
2. **Backward map**  
   ```
   Ψ : Cone(X) → (X → Pullback)
   ```
3. **Show Φ and Ψ are inverse equivalences** (up to path equality).

This completes the limit proof.

