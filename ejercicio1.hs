import System.IO

ajustarSalario :: [(String, Double, String)] -> [(String,Double,String)]
ajustarSalario = map(\(nombre,salario,dpto) -> 
    if salario < 1500
        then (nombre,salario * 1.15, dpto)
        else (nombre,salario,dpto))


main :: IO()
main = do

    putStrLn "Ingrese el numero de empleados: "
    numEmpleados <- (readLn :: IO Int)

    empleados <- mapM(\_ -> do
        
        putStrLn "Ingrese el nombre: "
        nombre <- getLine

        putStrLn "Ingrese el salario: "
        input <- getLine
        let salario = read input :: Double
        
        putStrLn "Ingrese el departamento: "
        dpto <- getLine
        
        return (nombre,salario,dpto)) [1..numEmpleados]

    let resultado = ajustarSalario empleados

    appendFile "resultado.txt" ("El resultado de la operacion es: " ++ show(resultado))

    putStrLn("El resultado de la operacion es: " ++ show(resultado))

