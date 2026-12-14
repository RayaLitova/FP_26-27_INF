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

-- Да се дефинира клас Shape. Той трябва да съдържа функциите area, perimeter и description
-- Да се направи default-на имплементация на description. Описанието трябва да включва периметъра и лицето
class Shape s where 
    area :: s -> Int
    perimeter :: s -> Int
    description :: s -> String 
    description s = show (area s) ++ " " ++ show (perimeter s)
    
-- Да се дефинират типове за 2д фигура и 3д фигура.
data Shape2D = Rectangle Int Int | Circle Int
data Shape3D = Box Int Int Int | Sphere Int

-- Да се направи инстанция на Shape за всеки от тях
instance Shape Shape2D where
    area :: Shape2D -> Int 
    area (Rectangle x y) = x * y 
    area (Circle r) = floor $ 3.14 * fromIntegral r * fromIntegral r

    perimeter :: Shape2D -> Int 
    perimeter (Rectangle x y) = 2 * x + 2 * y 
    perimeter (Circle r) = floor $ 2.0 * 3.14 * fromIntegral r

instance Shape Shape3D where 
    area :: Shape3D -> Int 
    area (Box x y z) = 2 * x * y + 2 * x * z + 2 * y * z 
    area (Sphere r) = 4 * 3 * r * r

    perimeter :: Shape3D -> Int
    perimeter (Box x y _) = perimeter $ Rectangle x y
    perimeter (Sphere r) = perimeter $ Circle r

-- Да се дефинира тип, представляващ рецепта за отвара. Рецептата представлява дърво.
-- Възможните върхове на дървото са: Ingredient Name Amount, Combine func Recipes и Stir func Recipe
data Recipe a = Ingredient String a | Combine (Recipe a -> Recipe a -> Recipe a ) [Recipe a] | Stir (Recipe a -> Recipe a) (Recipe a)

testRecipe :: Recipe Int
testRecipe = Combine (\_ r -> r) [Ingredient "ing1" 1, Stir id (Combine (\_ r -> r) [Ingredient "ing2" 2, Ingredient "ing3" 3]) ]

-- Да се инстанцира Show и Foldable за рецептата (foldr)
instance Show a => Show (Recipe a) where 
    show :: Recipe a -> String 
    show (Ingredient n a) = "(" ++ n ++ " " ++ show a ++ ")"
    show (Combine _ l) = "(" ++" Combine " ++ concatMap show l ++ ")"
    show (Stir _ r) = "(" ++" Stir " ++ show r ++ ")"

instance Foldable Recipe where 
    foldr :: (a -> b -> b) -> b -> Recipe a -> b
    foldr f acc (Ingredient _ i) = f i acc
    foldr f acc (Stir _ r) = foldr f acc r
    foldr f acc (Combine _ l) = foldr (flip $ foldr f) acc l

-- Да се дефинира клас Combinable който съдържа функцията combine.   (combinable -> combinable)
class Combinable c where 
    combine :: c -> c

-- Да се инстанцира Combinable за Recipe.  
instance Combinable (Recipe a) where 
    combine :: Recipe a -> Recipe a 
    combine (Combine f l) = foldl1 f $ map combine l
    combine (Stir f r) = f $ combine r 
    combine i = i

-- Да се дефинира тип за Shelf. Той съдържа матрица от рецепти, функция, която задава по какъв 
-- начин се избират рецептите, и функция, която задава по какъв начин се комбинират избраните рецепти. 
data Shelf a = Shelf [[Recipe a]] (Recipe a -> Bool) ([Recipe a] -> Recipe a)

-- Да се инстанцира Combinable за Shelf. Преди списъка от рецепти да се комбинира, всяка рецепта трябва да се комбинира
instance Combinable (Shelf a) where 
    combine :: Shelf a -> Shelf a
    combine (Shelf m p f) = Shelf ([f $ map combine $ concatMap (filter p) m] : map (filter (not . p)) m) p f