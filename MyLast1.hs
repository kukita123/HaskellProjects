myLast :: [a] -> a

myLast [] = error "Empty List!"
myLast [x] = x
myLast (_:xs) = myLast xs



myLast2 :: [a] -> a

myLast2 [] = error "Empty List!"
myLast2 x = head (drop (length x - 1) x)



myLast3 :: [a] -> a

--myLast3 [] = error "Empty List!"
--myLast3 x = head (reverse x)
myLast3 = head . reverse    -- . Composition of functions in Haskell. 
                            --   No arguments there!!!
