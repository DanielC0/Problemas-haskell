sumaImpares :: [Int] -> Int
sumaImpares lista = aux lista 0
  where
    aux [] acc = acc
    aux (x:xs) acc
      | odd x = aux xs (acc + x)
      | otherwise = aux xs acc


main :: IO()
main = do

  putStrLn "Ingrese la lista de numeros: "
  input <- getLine

  let lista = map read(words input) :: [Int]

  let resultado = sumaImpares lista

  putStrLn("El resultado de la suma de impares es: " ++ show(resultado))