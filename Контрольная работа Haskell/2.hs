import Control.Exception (SomeException, catch, evaluate)
import Modulemy

safePrint :: Show a => a -> IO ()
safePrint value = (evaluate value >>= print) `catch` handleError
  where
    handleError :: SomeException -> IO ()
    handleError _ = putStrLn "error"

ex_1 :: IO ()
ex_1 = do
    safePrint (ex1 3 [1,2,3,4,5,6,7])
    safePrint (ex1 5 [1,2,3,4,5,6,7])
    safePrint (ex1 0 [1,2,3,4,5,6,7])

ex_2 :: IO ()
ex_2 = print ex2

ex_3 :: IO ()
ex_3 = do
    safePrint (ex3 [1,2,3,4,5,6,7,8] [0,2,6,4,8])
    safePrint (ex3 [1,2,3,4,5,6,7,8] [10,12,16,14,18])
    safePrint (ex3 [] [0,2,6,4,8])
    safePrint (ex3 [1,2,3,4,5,6,7,8] [])

ex_4 :: IO ()
ex_4 = do
    ex4 "input.txt" "out.txt"
    contents <- readFile "out.txt"
    putStr contents

main :: IO ()
main = do
    startIO <- getLine
    case startIO of
        "ex1" -> ex_1
        "ex2" -> ex_2
        "ex3" -> ex_3
        "ex4" -> ex_4
        _ -> putStrLn "error"
