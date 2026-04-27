import Lab1

runTask1 :: IO ()
runTask1 = print task1

runTask2 :: IO ()
runTask2 = do
    print task2_1
    print task2_2
    print task2_3
    print task2_4

runTask3 :: IO ()
runTask3 = do
    print oddNaturals1
    print oddNaturals2
    print oddNaturals3

runTask4 :: IO ()
runTask4 = print triangularFermat

runTask5 :: IO ()
runTask5 = print pyramidalFermat

main :: IO ()
main = do
    command <- getLine
    case command of
        "ex1" -> runTask1
        "ex2" -> runTask2
        "ex3" -> runTask3
        "ex4" -> runTask4
        "ex5" -> runTask5
        _ -> putStrLn "error"
