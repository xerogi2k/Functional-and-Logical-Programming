{- HLINT ignore "Evaluate" -}
module Lab1 where


-- 1

task1 :: Char
task1 = snd (fst ((1, 'a'), "abc"))


-- 2

task2_1 :: Char
task2_1 = head (tail ['a', 'b', 'c'])

task2_2 :: Char
task2_2 = head (tail (head [['a', 'b'], ['c', 'd']]))

task2_3 :: Char
task2_3 = head (tail (head (tail [['a', 'c', 'd'], ['a', 'b']])))

task2_4 :: Char
task2_4 = head (head (tail [['a', 'd'], ['b', 'c']]))


-- 3

oddNaturals1 :: [Int]
oddNaturals1 = [1, 3 .. 39]

oddNaturals2 :: [Int]
oddNaturals2 = take 20 [x | x <- [1 ..], odd x]

oddNaturals3 :: [Int]
oddNaturals3 = map (\n -> 2 * n - 1) [1 .. 20]


-- 4
--Для защиты от переполнения можем использовать тип данных "Integer", используя вариант через take n <- [1 ..]
triangularFermat :: [Int]
triangularFermat = [n * (n + 1) `div` 2 | n <- [1 .. 50]]


-- 5

pyramidalFermat :: [Int]
pyramidalFermat = [n * (n + 1) * (n + 2) `div` 6 | n <- [1 .. 50]]
