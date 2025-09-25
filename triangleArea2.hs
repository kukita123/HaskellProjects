exists2 :: Double -> Double -> Double -> Bool

exists2 a b c =
    a >= 0 && b >= 0 && c >= 0 && 
    a + b > c && a + c > b && b + c > a 



triangleArea2 :: Double -> Double -> Double -> Double

triangleArea2 a b c
    | not (exists2 a b c) = 0
    | otherwise = sqrt (p * (p - a) * (p - b) * (p - c))
    where p = (a + b + c) / 2



main :: IO()
main = do
    putStrLn "Въведи страна a = "
    aStr <- getLine
    putStrLn "Въведи страна b = "
    bStr <- getLine
    putStrLn "Въведи страна c = "
    cStr <- getLine

    let a = read aStr :: Double
        b = read bStr :: Double
        c = read cStr :: Double

    putStrLn ("Лице на триъгълника: " ++ show (triangleArea2 a b c))