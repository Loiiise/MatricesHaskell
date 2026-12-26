module LMultiplicationSpec (spec) where

import Test.Hspec

import LMatrix

spec :: Spec
spec = do
  describe "multiplyScalarWithVector" $ do
    mapM_ test testScalarVectorCombinations
    
  describe "multiplyVectorWithScalar" $ do
    mapM_ (\(s,v,e) -> test (v,s,e)) testScalarVectorCombinations
  
  where 
    test ::(LMultiply a b e, Show a, Show b, Show e, Eq e) => (a,b,e) -> Spec
    test (a, b, expected) = it ("computes " ++ show a ++ " *^ " ++ show b) $
      a *^ b `shouldBe` expected
  
    testScalarVectorCombinations :: [(Scalar,Vector,Vector)]
    testScalarVectorCombinations = [
      (2, [1,2], [2,4]),
      (4, [6,3], [24,12])
      ]
