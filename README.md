# Coproduct Injections of Heyting Algebras Need Have Neither Left Nor Right Adjoints

Universe-polymorphic Lean 4 formalization and companion paper giving a simultaneous negative
resolution of both halves of [MathOverflow 462061](https://mathoverflow.net/questions/462061)
(asked by `user713327` on January 12, 2024): whether, for arbitrary Heyting algebras $A$ and $B$
with binary coproduct $A + B$ in $\mathbf{HeytAlg}$, the canonical injection $A \to A + B$ always
has a left adjoint and a right adjoint (and whether its dual projection of Esakia spaces is always
open).

In every universe `u`, we construct countable, two-generated Heyting algebras `A, B : HeytAlg.{u}`
together with a surjective Heyting algebra homomorphism `q : A ⟶ B` such that `A` and `B` admit a
colimit binary cofan in `HeytAlg.{u}` and, for every colimit binary cofan `c` of `A` and `B`, the
first injection `c.inl : A ⟶ c.pt` admits neither a left adjoint nor a right adjoint as a Galois
connection. In particular, the first projection of the dual categorical product of Esakia spaces
fails to be open. The construction attaches an isolated maximal marker `c`, an infinite antichain
of isolated minimal points `z_k` above the shifted Rieger-Nishimura cones `w_{k+3}`, and a limit
minimal point `z_∞` to the one-generator Rieger-Nishimura frame, takes `B` from the closed non-open
upset deleting all even-indexed `z_{2t}`, and combines explicit two-variable Rieger-Nishimura
separation terms `θ_k` with the universal property of the coproduct.

## Contents

- `Mathoverflow462061.lean` — standalone self-contained proof (1,749 lines, two Mathlib imports,
  no custom public definitions, no `sorry`, `decide`, `native_decide`, or custom axioms).
- `Challenge.lean` — target theorem specifications for kernel-level verification.
- `Solution.lean` — entry point re-exporting `Mathoverflow462061`.
- `comparator.json` — configuration for `comparator` verification using only `propext`,
  `Quot.sound`, and `Classical.choice`.
- `paper/mathoverflow_462061.tex`, `paper/mathoverflow_462061.pdf` — companion mathematical paper.
- `formalization.yaml` — machine-readable formalization metadata.

## Main Theorems

Both public declarations live in namespace `Mathoverflow462061` and quantify over an arbitrary
universe `u`:

| Declaration | Paper | Statement |
| :--- | :--- | :--- |
| `exists_two_generated_coproduct_inl_no_left_no_right_adjoint` | Theorem 1.2 | Existence of countable, two-generated `A, B : HeytAlg.{u}` with a surjection `q : A ⟶ B` and a binary coproduct whose first injection has neither a left adjoint nor a right adjoint |
| `mathoverflow_462061` | Corollary 1.3 | Negation of universal existence of both left and right adjoints for `c.inl : A ⟶ c.pt` across all colimit binary cofans in `HeytAlg.{u}` |

## Building

Requires Lean `v4.35.0-rc2` (specified in `lean-toolchain`) and Mathlib `v4.35.0-rc2`:

```bash
lake exe cache get
lake build
```

## Authors and License

Shubham Milind Phal and Gemini (Google DeepMind). Licensed under Apache-2.0 (`LICENSE`).
