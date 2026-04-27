{- HLINT ignore "Use camelCase" -}

module Lab2 where


-- 0

do_my_list :: Int -> [Int]
do_my_list n
    | n <= 0 = []
    | otherwise = [n .. (n + n - 1)]


-- 1

oddEven :: [a] -> [a]
oddEven (x:y:xs) = y : x : oddEven xs
--Если остался 0 или 1 элемент, то менять нечего
oddEven xs = xs


-- 2

insert :: [a] -> a -> Int -> [a]
insert xs a n
    | n <= 1 = a : xs
insert [] a _ = [a]
insert (x:xs) a n = x : insert xs a (n - 1)


-- 3

listSumm :: Num a => [a] -> [a] -> [a]
-- можем приравнять к пустому списку, чтобы получить ответ по короткому списку
listSumm [] ys = ys
listSumm xs [] = xs
listSumm (x:xs) (y:ys) = (x+y) : listSumm xs ys


-- 4

position :: Eq a => [a] -> a -> Int
position [] _ = 0
position (x:xs) a
    | x == a = 1
    | otherwise =
        let posit = position xs a
        in if posit == 0 then 0 else posit + 1


-- 5

sumN :: Int -> Int

sumN n = n * (n + 1) `div` 2


-- 6

sumN2 :: Int -> Int

sumN2 n = n * (n - 1) `div` 2