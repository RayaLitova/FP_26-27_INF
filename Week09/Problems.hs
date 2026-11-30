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

-- Да се дефинира клас Shape. Той трябва да съдържа функциите area и parameter
-- Да се дефинират типове за 2д фигура и 3д фигура.
-- Да се направи инстанция на Shape за всеки от тях

-- Да се дефинира тип, представляващ рецепта за отвара. Рецептата представлява дърво.
-- Възможните върхове на дървото са: Ingredient Name Amount, Combine func Recipes и Stir func Recipe
-- Да се инстанцира Foldable за рецептата (foldr)
-- Да се дефинира клас Combinable който съдържа функцията combine. (combinable -> combinable)
-- Да се инстанцира Combinable за Recipe.  
-- Да се дефинира тип за Cauldron. Той съдържа матрица от рецепти и функция, която задава по какъв начин се избират рецептите. 
-- Да се инстанцира Combinable за Cauldron