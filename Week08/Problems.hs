{-# LANGUAGE EmptyDataDeriving #-}
-- cover all cases!
 {-# OPTIONS_GHC -fwarn-incomplete-patterns #-}
-- warn about incomplete patterns v2
{-# OPTIONS_GHC -fwarn-incomplete-uni-patterns #-}
-- write all your toplevel signatures!
{-# OPTIONS_GHC -fwarn-missing-signatures #-}
-- use different names!
{-# OPTIONS_GHC -fwarn-name-shadowing #-}
-- use all your pattern matches!
{-# OPTIONS_GHC -fwarn-unused-matches #-}
{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
import Data.List

-- Отучвания

-- Да се дефинира тип за двоично дърво
data BTree a = Node a (BTree a) (BTree a) | Empty
    deriving Show

-- Да се дефинират fmap, apply и bind за двоичното дърво.
tFmap :: (a -> b) -> BTree a -> BTree b
tFmap _ Empty = Empty
tFmap f (Node a l r) = Node (f a) (tFmap f l) (tFmap f r)

tApply :: BTree (a -> b) -> BTree a -> BTree b
tApply Empty _ = Empty
tApply _ Empty = Empty
tApply (Node f lf rf) (Node a l r) = Node (f a) (tApply lf l) (tApply rf r)

tBind :: BTree a -> (a -> BTree b) -> BTree b
tBind Empty _ = Empty
tBind (Node a l r) f =
    case f a of
        Empty -> Empty
        Node b _ _ -> Node b (tBind l f) (tBind r f)

testTree1 :: BTree Int
testTree1 = Node 1 (Node 2 (Node 3 Empty Empty) (Node 4 Empty Empty)) (Node 5 (Node 6 Empty Empty) Empty)

testTree2 :: BTree Int
testTree2 = Node 10 (Node 20 (Node 20 Empty Empty) Empty) (Node 50 (Node 60 Empty Empty) Empty)

-- Да се дефинира функция, която приема две дървета и функция. 
-- Тя трябва да приложи функцията върху всички елементи на дървото, които са на еднакви позиции
mergeTrees :: BTree a -> BTree b -> (a -> b -> c) -> BTree c
mergeTrees t1 t2 f = flip tApply t2 $ tFmap f t1

-- Да се дефинира функция, която приема BTree Int и връща BTree Char като всяко число се 
-- заменя с ASCII символа, на който съответства.
toASCII :: BTree Int -> BTree Char
toASCII t = tFmap toEnum t

-- Да се дефинира функцията fold за двоично дърво
tFoldl :: (b -> a -> b) -> b -> BTree a -> b
tFoldl _ b Empty = b
tFoldl f b (Node a l r) = tFoldl f (f (tFoldl f b l) a) r

-- Да се дефинира функция validate, която проверява дали всеки елемент на дървото е уникален
validate :: Eq a => BTree a -> Bool
validate t = length list == length (nub list)
    where list = tFoldl (flip (:)) [] t

-- Да се дефинира функция, която приема стринг от вида 1 (2 (,), 3 (4 (,),)). 
-- 1 
-- 2   3
-- _ _ 4 _
-- Тя трябва да превръща стринга в BTree Int

parseTree :: String -> BTree Int
parseTree "" = Empty
parseTree s = Node val (parseTree leftStr) (parseTree rightStr)
    where
        valStr = takeWhile (/= '(') s
        val = read valStr
        withoutStart = drop (length valStr + 1) s
        childrenStr = take (length withoutStart - 1) withoutStart
        (_, leftStr, rightStr) = foldl helper (0, "", "") childrenStr

        helper :: (Int, String, String) -> Char -> (Int, String, String)
        helper (i, l, r) x
         | i == 0 && x == ',' = (-1, l, r)
         | i == -1 = (i, l, r ++ [x])
         | x == '(' = (i+1, l ++ [x], r)
         | x == ')' = (i-1, l ++ [x], r)
         | otherwise = (i, l ++ [x], r)




-- Да се дефинира функция, която чете от терминала стринг във формата от предната задача. Тя трябва да построи дървото и да го валидира.