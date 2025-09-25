factorial :: Integer -> Integer

factorial 0 = 1
factorial n = n * factorial (n-1)

double x = 2*x
