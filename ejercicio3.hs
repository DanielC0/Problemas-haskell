
--Declaro dato algebraico

data EstadoReserva = Confirmada | CheckIn String | Cancelada String
        deriving (Show,Eq)


generarAlerta :: EstadoReserva -> String
generarAlerta Confirmada = "Su habitacion esta lista. Esperando su llegada"
generarAlerta (CheckIn hora) = "El cliente llego a las: " ++ hora
generarAlerta (Cancelada mot) = "Estado: Cancelado. Motivo: " ++ mot


main :: IO()
main = do

    putStrLn "Ingrese el estado de alerta: "
    opcion <- getLine

    estado <- case opcion of

        "1" -> do
            return Confirmada

        "2" -> do
            putStrLn "Ingrese la hora: (HH:MM)" 
            hora <- getLine
            return (CheckIn hora)

        "3" -> do
            putStrLn "Ingrese el motivo: "
            motivo <- getLine
            return (Cancelada motivo)


    let resultado = generarAlerta estado

    putStrLn $ resultado
