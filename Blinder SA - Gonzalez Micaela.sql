CREATE SCHEMA traslado;
USE traslado;

-- ================== CREACION DE TABLAS ==================

CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    fecha_traslado DATE NOT NULL,
    nombre_apellido VARCHAR(150) NOT NULL,
    nro_traslado INT NULL,
    tipo_traslado VARCHAR(50) NOT NULL, 
    Km_totales INT NULL,
    total DECIMAL(10, 2) NULL
);

CREATE TABLE Paciente (
id_paciente INT AUTO_INCREMENT PRIMARY KEY,
nombre_apellido VARCHAR(150) NOT NULL
);

CREATE TABLE obra_Social (
	id_obra_social INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL
);

CREATE TABLE ART (
	id_art INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL
);

CREATE TABLE traslado (
    id_traslado INT AUTO_INCREMENT PRIMARY KEY,
    desde VARCHAR(200) NOT NULL,
    hasta VARCHAR(200) NOT NULL,
    retorno TINYINT NOT NULL DEFAULT 0, 
    id_paciente INT NOT NULL,       
    id_obra_social INT NULL,        
    id_art INT NULL,                
    id_cliente INT NOT NULL,        
    id_servicio INT NOT NULL       
);

CREATE TABLE servicio (
	id_servicio INT AUTO_INCREMENT PRIMARY KEY,
	alta_sin_medico TINYINT DEFAULT 0,
	alta_con_medico TINYINT DEFAULT 0,
	derivacion_sin_medico TINYINT DEFAULT 0,
	derivacion_con_medico TINYINT DEFAULT 0,
	turno_sin_medico TINYINT DEFAULT 0,
	turno_con_medico TINYINT DEFAULT 0
);

-- ================== CLAVES FORANEAS ==================

ALTER TABLE traslado ADD CONSTRAINT fk_traslado_paciente
			FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente);

ALTER TABLE traslado ADD CONSTRAINT fk_traslado_obra_social
			FOREIGN KEY (id_obra_social) REFERENCES obra_Social(id_obra_social);

ALTER TABLE traslado ADD CONSTRAINT fk_traslado_art
			FOREIGN KEY (id_art) REFERENCES ART(id_art);

ALTER TABLE traslado ADD CONSTRAINT fk_traslado_cliente
			FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente);

ALTER TABLE traslado ADD CONSTRAINT fk_traslado_servicio
			FOREIGN KEY (id_servicio) REFERENCES servicio(id_servicio);
            
            
-- ================== INSERCION DE DATOS ==================            

INSERT INTO cliente ( id_cliente, fecha_traslado, nombre_apellido, nro_traslado, tipo_traslado, km_totales, total) 
			VALUES 	(NULL, '2025-07-01' , 'Tamagusuku Nestor', NULL , 'turno sin medico', 0 , 776.86), 
					(NULL, '2025-07-01' , 'Monje Ruben Aldo', 274550 , 'derivacion sin medico', 0 , 0.0),
                    (NULL, '2025-07-03' , 'Bustos Nicolas' , '174375' , 'derivacion sin medico' ,	0 , 55486.25),
					(NULL, '2025-07-04' , 'Navarro Jose Rodrigo', NULL , 'derivacion sin medico', 0, 34581.00),
                    (NULL, '2025-07-10' , 'Sayago Franco', 175756 , 'derivacion con medico', 196, 596370.12),
                    (NULL, '2025-07-15' , 'Troncoso Pablo', NULL , 'turno sin medico', 0 , 78797.64),
                    (NULL, '2025-07-15' , 'Alvarez Eduardo', 176754 , 'alta con medico', 215 , 687562.00),
					(NULL, '2025-07-15' , 'Ocampo Albaro', NULL , 'turno con medico' , 0 , 120622.99),
                    (NULL, '2025-07-16' , 'Moya Francisco', NULL , 'turno sin medico', 0 , 90000.00),
                    (NULL, '2025-07-18' , 'Vega Marcelo', 177323, 'derivacion con medico', 66, 191070.12),
                    (NULL, '2025-07-21' , 'Peralta Fabiana', NULL, 'turno sin medico', 90, 246381.49),
                    (NULL, '2025-07-25' , 'Villalba Mario' , 178430 , 'derivacion sin medico' , 110 , 212300.55),
                    (NULL, '2025-07-28' , 'Zorzini Adrian' , NULL , 'turno sin medico' , 0 , 33187.00),
					(NULL, '2025-07-31' , 'Zarlenga Humphreys Karen' , NULL , 'alta sin medico' , 900 , 1319400.00),
					(NULL, '2025-07-31' , 'Gimenez Emilia' , 280800 , 'alta sin medico' , 0 , 0.0);
                    
SELECT * FROM cliente;    

INSERT INTO Paciente (id_paciente, nombre_apellido)
		VALUES 	(NULL , 'Tamagusuku Nestor'), 
				(NULL , 'Monje Ruben Aldo'), 
				(NULL , 'Bustos Nicolas'),
				(NULL , 'Navarro Jose Rodrigo'), 
				(NULL , 'Bustos Nicolas'),
				(NULL , 'Sayago Franco'), 
				(NULL , 'Troncoso Pablo'), 
				(NULL , 'Alvarez Eduardo'), 
				(NULL , 'Ocampo Albaro'), 
				(NULL , 'Moya Francisco'), 
				(NULL , 'Vega Marcelo'), 
				(NULL , 'Peralta Fabiana'), 
				(NULL , 'Villalba Mario'), 
				(NULL , 'Zorzini Adrian'), 
				(NULL , 'Zarlenga Humphreys Karen'), 
				(NULL , 'Gimenez Emilia');                
        
SELECT * FROM paciente;        

INSERT INTO obra_social (id_obra_social, nombre) 
		VALUES 	(NULL, 'MET'),
				(NULL, 'Vittal'),
                (NULL, 'Centromedica SA'),
                (NULL, 'Jerarquicos salud'),
                (NULL, 'OSEP'),
                (NULL, 'En el hogar');
                
SELECT * FROM obra_social;                  

INSERT INTO art (id_art, nombre) 
		VALUES 	(NULL, 'La Segunda ART'),
				(NULL, 'Prevencion ART'),
                (NULL, 'Andina ART'),
                (NULL, 'Galeno ART');
                
SELECT * FROM art;  


INSERT INTO servicio (id_servicio, alta_sin_medico, alta_con_medico, derivacion_sin_medico, derivacion_con_medico, turno_sin_medico, turno_con_medico) 
			VALUES 	(NULL, 0, 0, 0, 0, 1, 0),  
					(NULL, 0, 0, 1, 0, 0, 0),	
					(NULL, 0, 0, 1, 0, 0, 0), 
                    (NULL, 0, 0, 1, 0, 0, 0), 
					(NULL, 0, 0, 0, 1, 0, 0),
					(NULL, 0, 0, 0, 0, 1, 0), 
					(NULL, 0, 1, 0, 0, 0, 0), 
					(NULL, 0, 0, 0, 0, 0, 1), 
					(NULL, 0, 0, 0, 0, 1, 0), 
					(NULL, 0, 0, 0, 1, 0, 0), 
					(NULL, 0, 0, 0, 0, 1, 0), 
					(NULL, 0, 0, 0, 1, 0, 0), 
					(NULL, 0, 0, 0, 0, 1, 0), 
					(NULL, 1, 0, 0, 0, 0, 0), 
					(NULL, 1, 0, 0, 0, 0, 0);

SELECT * FROM servicio;

INSERT INTO traslado (id_traslado, desde, hasta, retorno, id_paciente, id_obra_social, id_art, id_cliente, id_servicio) 
			VALUES 	(NULL, 'Rio Negro 2251', 'Neuro Ability', 1, 1 , 1 , NULL , 1 , 1),					
					(NULL, 'Hospital Ferreyra', 'Vélez Sarsfield 1190', 0, 2 , 2 , NULL , 2 , 2),
					(NULL, 'Sabatini 3250', 'Sanatorio del Salvador', 0, 3, NULL, 4, 3, 3),
					(NULL, 'Guardamonte 176', 'Instituto Vida Plena', 0, 4, NULL, 2, 4, 4),
					(NULL, 'Alma Fuerte', 'Clinica Velez Sarfield', 0, 5, 3, NULL, 5, 5),
                    (NULL, 'Lagunilla 2785', 'Fisiare', 1, 6, NULL, 1, 6, 6),
                    (NULL, 'Jesus Maria', 'Huerta Grande', 0, 7, 3, NULL, 7, 7),
                    (NULL, 'Av Colon 433', 'Instituto Modelo de Cardiologia', 1, 8, 4, NULL, 8, 8),
                    (NULL, 'Sanatorio Allende ', 'Transito Caceres', 0, 9, 2, NULL, 9, 9),
                    (NULL, 'Unquillo', 'Sanatorio Mayo', 0, 10, NULL, 3, 10, 10),
                    (NULL, 'Rio Segundo', 'Rio Segundo', 1, 11, 6, NULL, 11, 11),
                    (NULL, 'Jesus Maria', 'Hospital Aeronautico', 0, 12, 3, NULL, 12, 12),
                    (NULL, 'Idelfonso Muñecas 4609 ', 'Fisiare', 1, 13, NULL, 1, 13, 13),
                    (NULL, 'La Rioja', 'Sanatorio Allende', 0, 14, NULL, 2, 14, 14),
					(NULL, 'Hospital Ferreyra', 'Amancio Alcorta 3987 ', 0, 15, 2, NULL, 15, 15);

SELECT * FROM traslado;

-- ================== VISTAS ================== 

-- Detalle de traslado completo

CREATE VIEW V_Detalle_Traslado_Completo AS	
SELECT 
    T.id_traslado, 
    P.nombre_apellido AS Nombre_Paciente,
    C.nombre_apellido AS Nombre_Cliente,
    T.desde, 
    T.hasta, 
    
    (CASE WHEN T.retorno = 0 THEN 'SI' ELSE 'NO' END) AS sin_retorno, 
    (CASE WHEN T.retorno = 1 THEN 'SI' ELSE 'NO' END) AS con_retorno,
    
    COALESCE(OS.nombre, A.nombre) AS Cobertura_Utilizada,
    
    ( 
        CASE 	
            -- La lógica ahora comprueba si la columna TINYINT tiene el valor 1
            WHEN S.alta_sin_medico = 1 THEN 'Alta Sin Médico'
            WHEN S.alta_con_medico = 1 THEN 'Alta Con Médico'
            WHEN S.derivacion_sin_medico = 1 THEN 'Derivación Sin Médico'
            WHEN S.derivacion_con_medico = 1 THEN 'Derivación Con Médico'
            WHEN S.turno_sin_medico = 1 THEN 'Turno Sin Médico'
            WHEN S.turno_con_medico = 1 THEN 'Turno Con Médico'
            ELSE 'No Clasificado'
        END
    ) AS Tipo_Servicio 
FROM 
    traslado T
INNER JOIN Paciente P ON T.id_paciente = P.id_paciente
INNER JOIN Cliente C ON T.id_cliente = C.id_cliente
INNER JOIN servicio S ON T.id_servicio = S.id_servicio
LEFT JOIN obra_Social OS ON T.id_obra_social = OS.id_obra_social
LEFT JOIN ART A ON T.id_art = A.id_art;

-- Auditoria resumen cliente

CREATE VIEW V_Auditoria_Resumen_Cliente AS
SELECT
    C.nombre_apellido AS Nombre_Cliente,
    C.fecha_traslado,
    T.id_traslado,
    P.nombre_apellido AS Paciente_Trasladado,
    T.desde AS Origen_Traslado,
    T.hasta AS Destino_Traslado,
    C.Km_totales,
    C.total AS Costo_Total_Facturado
FROM
    Cliente C
INNER JOIN traslado T ON C.id_cliente = T.id_cliente
INNER JOIN Paciente P ON T.id_paciente = P.id_paciente;

-- Traslados con retorno

CREATE VIEW V_Traslados_Con_Retorno AS
	SELECT id_traslado, Nombre_Paciente, Nombre_Cliente, Tipo_Servicio, desde, hasta
	FROM V_Detalle_Traslado_Completo WHERE con_retorno = 'SI';
    
 -- Resumen de Cobertura por Tipo
 
CREATE VIEW V_Resumen_Cobertura AS
SELECT
    (
        CASE
            WHEN T.id_obra_social IS NOT NULL AND OS.nombre != 'En el hogar' THEN 'Obra Social'
            WHEN T.id_art IS NOT NULL THEN 'ART'
            ELSE 'Particular / En el Hogar'
        END
    ) AS Tipo_Cobertura,
    
    COUNT(T.id_traslado) AS Total_Traslados
FROM 
    traslado T
LEFT JOIN obra_Social OS ON T.id_obra_social = OS.id_obra_social
GROUP BY 
    Tipo_Cobertura
ORDER BY 
    Total_Traslados DESC;
    

-- Kilómetros y Costo por Cliente

CREATE VIEW V_Costo_Km_Por_Cliente AS
SELECT
    C.nombre_apellido AS Nombre_Cliente,
    SUM(C.Km_totales) AS Kilometros_Totales_Facturados,
    SUM(C.total) AS Costo_Total_Facturado,
    COUNT(T.id_traslado) AS Numero_de_Traslados
FROM
    Cliente C
INNER JOIN traslado T ON C.id_cliente = T.id_cliente
GROUP BY
    C.id_cliente, C.nombre_apellido
ORDER BY
    Costo_Total_Facturado DESC;
    
 -- ================== FUNCIONES ==================        
 
 -- Función para Obtener el Nombre del Servicio a partir del ID
 
DELIMITER //

CREATE FUNCTION FN_Obtener_Tipo_Servicio_Por_ID (
    p_id_servicio INT
) 
RETURNS VARCHAR(50)
READS SQL DATA
BEGIN
    DECLARE v_tipo_servicio VARCHAR(50);

    SELECT 
        CASE 
            WHEN S.alta_sin_medico = 1 THEN 'Alta Sin Médico'
            WHEN S.alta_con_medico = 1 THEN 'Alta Con Médico'
            WHEN S.derivacion_sin_medico = 1 THEN 'Derivación Sin Médico'
            WHEN S.derivacion_con_medico = 1 THEN 'Derivación Con Médico'
            WHEN S.turno_sin_medico = 1 THEN 'Turno Sin Médico'
            WHEN S.turno_con_medico = 1 THEN 'Turno Con Médico'
            ELSE 'No Clasificado'
        END
    INTO v_tipo_servicio
    FROM servicio S
    WHERE S.id_servicio = p_id_servicio;

    RETURN v_tipo_servicio;
END //

DELIMITER ; 
    
SELECT T.id_traslado, T.desde, T.hasta, FN_Obtener_Tipo_Servicio_Por_ID(T.id_servicio) AS Detalle_Servicio
		FROM traslado T  WHERE T.id_traslado = 5;    
        
-- Verificamos si el Traslado Cubrió ART o Obra Social       

DELIMITER //

CREATE FUNCTION FN_Es_Cobertura_Externa (
    p_id_traslado INT
) 
RETURNS TINYINT
READS SQL DATA
BEGIN
    DECLARE v_es_externa TINYINT;

    SELECT 
        CASE 
            -- Si id_obra_social o id_art NO son NULL, devuelve 1 (verdadero)
            WHEN T.id_obra_social IS NOT NULL OR T.id_art IS NOT NULL THEN 1
            ELSE 0 -- En caso contrario, el cliente pagó particular o 'En el hogar'
        END
    INTO v_es_externa
    FROM traslado T
    WHERE T.id_traslado = p_id_traslado
    LIMIT 1;

    RETURN v_es_externa;
END //

DELIMITER ;

SELECT id_traslado, id_cliente, FN_Es_Cobertura_Externa(id_traslado) AS Cubierto_Por_Terceros
		FROM traslado WHERE FN_Es_Cobertura_Externa(id_traslado) = 0; 


-- ================== PROCEDIMIENTOS ALMACENADOS ==================     

-- Obtener Traslados por Tipo de Servicio

DELIMITER //

CREATE PROCEDURE SP_Obtener_Traslados_Por_Servicio(
    IN p_tipo_servicio VARCHAR(50)
)
BEGIN
    SELECT 
        id_traslado, 
        Nombre_Paciente, 
        Nombre_Cliente, 
        Tipo_Servicio, 
        desde, 
        hasta,
        Cobertura_Utilizada
    FROM 
        V_Detalle_Traslado_Completo 
    WHERE 
        Tipo_Servicio = p_tipo_servicio;
END //

DELIMITER ;

-- Actualizar Costo de Traslado

DELIMITER //

CREATE PROCEDURE SP_Actualizar_Costo_Traslado(
    IN p_id_traslado INT,
    IN p_nuevos_km INT,
    IN p_nuevo_total DECIMAL(10, 2)
)
BEGIN
    DECLARE v_id_cliente INT;


    SELECT id_cliente INTO v_id_cliente
    FROM traslado
    WHERE id_traslado = p_id_traslado
    LIMIT 1;

    IF v_id_cliente IS NOT NULL THEN
        UPDATE Cliente
        SET 
            Km_totales = p_nuevos_km,
            total = p_nuevo_total
        WHERE 
            id_cliente = v_id_cliente;
    ELSE
        -- Manejo de error si el traslado no existe
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El ID de traslado especificado no existe.';
    END IF;
END //

DELIMITER ;

-- ================== TRIGGERS ==================     

-- Evitar valores negativos en Costo y Kilómetros

DELIMITER //

CREATE TRIGGER TR_Validar_Valores_Negativos_Cliente
BEFORE INSERT ON Cliente
FOR EACH ROW
BEGIN
    IF NEW.Km_totales < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERROR: Los kilómetros totales no pueden ser un valor negativo.';
    END IF;
    
    IF NEW.total < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERROR: El costo total no puede ser un valor negativo.';
    END IF;
END //

DELIMITER ;

-- Validar Lógica de Retorno

DELIMITER //

CREATE TRIGGER TR_Validar_Valor_Retorno
BEFORE INSERT ON traslado
FOR EACH ROW
BEGIN
    -- Verifica que el valor sea estrictamente 0 (SIN retorno) o 1 (CON retorno)
    IF NEW.retorno != 0 AND NEW.retorno != 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERROR: La columna "retorno" solo acepta los valores 0 o 1.';
    END IF;
    
END //

DELIMITER ;