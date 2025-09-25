exists :: Double -> Double -> Double -> Bool

exists a b c =
   if a <= 0 && b <= 0 && c <= 0 && 
        a + b < c && a + c < b && b + c < 0 
        then False
        else True



triangleArea :: Double -> Double -> Double -> Double
 
triangleArea a b c =    
    if exists a b c
        then 
            let p = (a + b + c) / 2
            in sqrt (p * (p - a) * (p - b) * (p - c))
        else 0
  
        

main :: IO()
main = do
    putStrLn "Въведи страна а = "
    aStr <- getLine
    putStrLn "Въведи страна b = "
    bStr <- getLine
    putStrLn "Въведи страна c = "
    cStr <- getLine

    let a = read aStr :: Double
        b = read bStr :: Double
        c = read cStr :: Double
    putStrLn("Лице на триъгълник: " ++ show(triangleArea a b c))

