countEven :: Int -> Int


--countEven n
 --   |n <= 1         = 0
 --   |n `mod` 2 == 0 = 1 + countEven (n-1)
 --   |otherwise      = countEven (n-1)


countEven n = go n 0
    where 
        go 1 acc = acc
        go k acc
            |k <= 1         = acc
            |k `mod` 2 == 0 = go (k - 1) (acc + 1)
            |otherwise      = go (k - 1) acc


