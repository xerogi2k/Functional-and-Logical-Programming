import Lab2

runTask0 :: IO ()
runTask0 = do
    print (do_my_list 5)
    print (do_my_list 4)
    print (do_my_list 0)

runTask1 :: IO ()
runTask1 = do
    print (oddEven [2,5,7,9,1,8])
    print (oddEven [1,2,3,4,5])
    print (oddEven ['a','b','c','d','e'])
    print (oddEven ["qw", "er", "ty", "ui"])

runTask2 :: IO ()
runTask2 = do
    print (insert [1,2,3,4] 9 1)
    print (insert [1,2,3,4] 9 3)
    print (insert [1,2,3,4] 9 10)

runTask3 :: IO ()
runTask3 = do
    print (listSumm [1,2,3] [4,5,6])
    print (listSumm [1,2,3] [4,5])
    print (listSumm [1,2] [4,5,6])

runTask4 :: IO ()
runTask4 = do
    print (position [3,5,7,5,9] 5)
    print (position [3,5,7,5,9] 8)

runTask5 :: IO ()
runTask5 = do
    print (sumN 5)
    print (sumN 10)

runTask6 :: IO ()
runTask6 = do
    print (sumN2 5)
    print (sumN2 10)

main :: IO ()
main = do
    command <- getLine
    case command of
        "ex0" -> runTask0
        "ex1" -> runTask1
        "ex2" -> runTask2
        "ex3" -> runTask3
        "ex4" -> runTask4
        "ex5" -> runTask5
        "ex6" -> runTask6
        _ -> putStrLn "error"
