module Main where

-- ============================================
-- HC2T1 - Task 1: Checking Types in GHCi
-- ============================================
-- Expected types (you can verify in GHCi using :t)
-- :t 42            → 42 :: Int
-- :t 3.14          → 3.14 :: Fractional (commonly Double)
-- :t "Haskell"     → "Haskell" :: String
-- :t 'Z'           → 'Z' :: Char
-- :t True && False → True && False :: Bool

-- We'll print the expressions and describe their expected types
showTypes :: IO ()
showTypes = do
  putStrLn "=== HC2T1: Checking Types ==="
  putStrLn "42 :: Int"
  print (42 :: Int)
  putStrLn "3.14 :: Double"
  print (3.14 :: Double)
  putStrLn "\"Haskell\" :: String"
  print ("Haskell" :: String)
  putStrLn "'Z' :: Char"
  print ('Z' :: Char)
  putStrLn "True && False :: Bool"
  print (True && False)

-- ============================================
-- HC2T2 - Task 2: Function Type Signatures
-- ============================================
add :: Int -> Int -> Int
add x y = x + y

isEven :: Int -> Bool
isEven n = n `mod` 2 == 0

concatStrings :: String -> String -> String
concatStrings s1 s2 = s1 ++ s2

-- ============================================
-- HC2T3 - Task 3: Immutable Variables
-- ============================================
myAge :: Int
myAge = 21

piValue :: Double
piValue = 3.14159

greeting :: String
greeting = "Hello, Haskell!"

isHaskellFun :: Bool
isHaskellFun = True

-- ============================================
-- HC2T4 - Task 4: Converting Between Infix and Prefix Notations
-- ============================================
prefixExamples :: [String]
prefixExamples =
  [ "5 + 3  →  (+) 5 3"
  , "10 * 4 →  (*) 10 4"
  , "True && False → (&&) True False"
  ]

infixExamples :: [String]
infixExamples =
  [ "(+) 7 2 → 7 + 2"
  , "(*) 6 5 → 6 * 5"
  , "(&&) True False → True && False"
  ]

-- ============================================
-- HC2T5 - Task 5: Defining and Using Functions
-- ============================================
circleArea :: Float -> Float
circleArea r = pi * r * r

maxOfThree :: Int -> Int -> Int -> Int
maxOfThree a b c = max a (max b c)

-- ============================================
-- HC2T6 - Task 6: Understanding Int vs Integer
-- ============================================
smallNumber :: Int
smallNumber = 262

bigNumber :: Integer
bigNumber = 2127

-- ============================================
-- HC2T7 - Task 7: Boolean Expressions
-- ============================================
boolExpressions :: [Bool]
boolExpressions =
  [ True && True        -- True using &&
  , False || False      -- False using ||
  , not False           -- True using not
  , 10 < 5              -- Comparison that returns False
  ]

-- ============================================
-- MAIN FUNCTION
-- ============================================
main :: IO ()
main = do
  showTypes

  putStrLn "\n=== HC2T2 Function Tests ==="
  print (add 5 3)
  print (isEven 4)
  print (concatStrings "Hello, " "World!")

  putStrLn "\n=== HC2T3 Immutable Variables ==="
  print myAge
  print piValue
  print greeting
  print isHaskellFun

  putStrLn "\n=== HC2T4 Notation Conversion ==="
  mapM_ putStrLn prefixExamples
  mapM_ putStrLn infixExamples

  putStrLn "\n=== HC2T5 Function Tests ==="
  print (circleArea 5)
  print (maxOfThree 10 25 15)

  putStrLn "\n=== HC2T6 Int vs Integer ==="
  print smallNumber
  print bigNumber

  putStrLn "\n=== HC2T7 Boolean Expressions ==="
  print boolExpressions
