module LTypes (Scalar,VectorElement,Vector, Matrix) where

{- Scalar is an integer now, but could later be extended to other numeric types -}
type Scalar = Int

{- VectorElement is a Scalar now, but could be a Vector or even a Matrix later -}
type VectorElement = Scalar

{- The most trivial type -}
type Vector = [VectorElement]

{- A Matrix is a list of Vectors. Note that that should be interpreted as a list of columns, not rows. -}
type Matrix = [Vector]