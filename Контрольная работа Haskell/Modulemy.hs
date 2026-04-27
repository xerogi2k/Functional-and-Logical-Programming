module Modulemy (ex1, ex2, ex3, ex4) where

import Control.Exception (IOException, catch)
import Data.Char (isSpace)
import Data.List (groupBy, nub, sortBy)

-- 1
ex1 :: Int -> [a] -> [[a]]
ex1 n _
    | n <= 0 = error "error"
ex1 _ [] = []
ex1 n xs = firstPart : ex1 n otherParts
  where
    firstPart = take n xs
    otherParts = drop n xs


-- 2
ex2 :: [[Int]]
ex2 =
    concat [group | group <- groupedTriples, length group > 1]
  where
    groupedTriples = groupBy sameSum sortedTriples
    sortedTriples = sortBy compareSum triples
    triples =
        [[a, b, c, a + b + c] |
            a <- [2,4..200],
            b <- [a + 2, a + 4..200],
            c <- [b + 2, b + 4..200],
            a * a + b * b == c * c]

sameSum :: [Int] -> [Int] -> Bool
sameSum x y = last x == last y

--Ordering: LT, EQ, GT
compareSum :: [Int] -> [Int] -> Ordering
compareSum x y =
    case compare (last x) (last y) of
        EQ -> compare x y
        other -> other


-- 3
ex3 :: Eq a => [a] -> [a] -> [Int]
ex3 xs ys = equalIndexes 0 xs ys

equalIndexes :: Eq a => Int -> [a] -> [a] -> [Int]
equalIndexes _ [] _ = []
equalIndexes _ _ [] = []
equalIndexes n (x:xs) (y:ys)
    | x == y = n : equalIndexes (n + 1) xs ys
    | otherwise = equalIndexes (n + 1) xs ys


-- 4
ex4 :: FilePath -> FilePath -> IO ()
ex4 input output = catch action handleError
  where
    action = do
        text <- readFile input
        let textLines = filter (not . null) (map trim (lines text))
            repeated = [line | line <- nub textLines, countLine line textLines > 1]
        writeFile output (unlines repeated)
    handleError :: IOException -> IO ()
    handleError _ = putStrLn "error"

countLine :: String -> [String] -> Int
countLine line xs = length (filter (== line) xs)

trim :: String -> String
trim s = reverse (dropWhile isSpace (reverse (dropWhile isSpace s)))
