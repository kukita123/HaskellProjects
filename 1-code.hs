factorial :: Integer -> Integer

factorial 0 = 1
factorial n = n * factorial (n-1)


double x = 2*x


fibonaci :: Int -> Int

fibonaci 1 = 1
fibonaci 2 = 2
fibonaci n = fibonaci (n-1) + fibonaci (n-2)    


