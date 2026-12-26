module LMultiplicationSpec (spec) where

import Test.Hspec

import LMatrix (add)

spec :: Spec
spec =
    describe "add_dummy_test" $
        it "tests if the dummy add function can be called" $
            add 2 3 `shouldBe` (5 :: Int)
