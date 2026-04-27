import Modulemy

ex_1  = do
   print(ex1 3 [1,2,3,4,5,6,7,8,9,10])
   print(ex1 5 [1,2,3,4,5,6,7,8,9,10])
   print(ex1 0 [1,2,3,4,5,6,7,8,9,10])
ex_2  = do 
    print(ex2)

ex_3  = do 
    print(ex3 [1,2,3,4,5,6,7,8] [0,2,6,4,8])
    print(ex3 [1,2,3,4,5,6,7,8] [10,12,16,14,18])
    print(ex3 [] [0,2,6,4,8])
    print(ex3 [1,2,3,4,5,6,7,8] [])

ex_4  = do     
      ex4 "input.txt" "out.txt"
      contents <- readFile "out.txt"
      putStr contents

    
main = do

    startIO <- getLine
    case startIO of 
        "ex1" -> ex_1 
        "ex2" -> ex_2
        "ex3" -> ex_3
        "ex4" -> ex_4

                    