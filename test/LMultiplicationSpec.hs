module LMultiplicationSpec (spec) where

import Test.Hspec

import LMatrix

spec :: Spec
spec = do
  describe "multiplyScalarWithVector" $ do
    it "multiplies" $
      (2 :: Scalar) *^ ([1,2] :: Vector) `shouldBe` ([2,4] :: Vector)
      
  describe "multiplyVectorWithScalar" $ do
    it "multiplies" $
      (4 :: Scalar) *^ ([6,3] :: Vector) `shouldBe` ([24,12] :: Vector)

  describe "addDummyTest" $
    it "tests if the dummy add function can be called" $
      add 2 3 `shouldBe` (5 :: Int)
