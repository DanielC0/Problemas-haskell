
import System.IO

generarAlerta :: String -> IO()
generarAlerta articulo = do

    putStrLn "Sistema de alertas de Stock"

    appendFile "alerta.txt" ("El arituclo: " ++ articulo ++ " Se ha agotado")


main :: IO()
main = do

    putStrLn "Ingrese el articulo: "
    articulo <- getLine

    generarAlerta articulo