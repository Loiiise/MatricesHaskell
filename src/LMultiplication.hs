{-# LANGUAGE FunctionalDependencies #-}
{-# LANGUAGE FlexibleInstances #-}

{- Description
The default Haskell `*` operator has type `a -> a -> a`.
This works fine for matrix multiplication, but I wanted a singular operator that can be used to
mulitply matrices with eachother, aswell as a scalar with a vector or a matrix, or a vector 
and a matrix with each other.
-}

module LMultiplication (Scalar,VectorElement,Vector,(*^)) where

import LTypes

infixr 7 *^

class LMultiply a b c | a b -> c where
  (*^) :: a -> b -> c

instance LMultiply Scalar Vector Vector where
  s *^ v = map (s *) v
  
instance LMultiply Vector Scalar Vector where
  v *^ s = s *^ v