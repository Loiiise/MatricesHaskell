module LMultiplicationTests (main) where

import Test.Hspec

import LMatrix (add)

main :: IO ()
main = hspec $
  describe "add_dummy_test" $
    it "tests if the dummy add function can be called" $
      add 2 3 `shouldBe` (5 :: Int)
