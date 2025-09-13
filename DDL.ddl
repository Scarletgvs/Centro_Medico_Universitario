-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-13 18:29:45 CLST
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



DROP TABLE AFP CASCADE CONSTRAINTS 
;

DROP TABLE AGENDA_MEDICA CASCADE CONSTRAINTS 
;

DROP TABLE CARRERA CASCADE CONSTRAINTS 
;

DROP TABLE COMUNA CASCADE CONSTRAINTS 
;

DROP TABLE CONVENIO CASCADE CONSTRAINTS 
;

DROP TABLE EFECTIVO CASCADE CONSTRAINTS 
;

DROP TABLE ESPECIALIDAD CASCADE CONSTRAINTS 
;

DROP TABLE ESTUDIANTE CASCADE CONSTRAINTS 
;

DROP TABLE EXAMEN CASCADE CONSTRAINTS 
;

DROP TABLE EXTERNO CASCADE CONSTRAINTS 
;

DROP TABLE FICHA_ATENCION CASCADE CONSTRAINTS 
;

DROP TABLE FUNCIONARIO CASCADE CONSTRAINTS 
;

DROP TABLE INDICACION_EXAMEN CASCADE CONSTRAINTS 
;

DROP TABLE MEDICO CASCADE CONSTRAINTS 
;

DROP TABLE PACIENTE CASCADE CONSTRAINTS 
;

DROP TABLE PAGO_ATENCION CASCADE CONSTRAINTS 
;

DROP TABLE PREVISION_SALUD CASCADE CONSTRAINTS 
;

DROP TABLE REGION CASCADE CONSTRAINTS 
;

DROP TABLE SEXO CASCADE CONSTRAINTS 
;

DROP TABLE SOLICITUD_EXAMEN CASCADE CONSTRAINTS 
;

DROP TABLE TARJETA CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_ATENCION CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_CONSULTA CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_DE_MUESTRA CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_TARJETA CASCADE CONSTRAINTS 
;

DROP TABLE UNIDAD CASCADE CONSTRAINTS 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AFP 
    ( 
     id_afp  NUMBER (2)  NOT NULL , 
     nom_afp VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE AGENDA_MEDICA 
    ( 
     id_agenda_medica               NUMBER (4)  NOT NULL , 
     hora_cita                      DATE  NOT NULL , 
     fecha_cita                     DATE  NOT NULL , 
     PACIENTE_rut_paciente          NUMBER (8)  NOT NULL , 
     MEDICO_rut_medico              NUMBER (8)  NOT NULL , 
     TIPO_ATENCION_id_tipo_atencion NUMBER (2)  NOT NULL , 
     TIPO_CONSULTA_id_tipo_consulta NUMBER (2)  NOT NULL , 
     id_solicitud_examen            NUMBER 
    ) 
;

ALTER TABLE AGENDA_MEDICA 
    ADD CONSTRAINT AGENDA_MEDICA_PK PRIMARY KEY ( id_agenda_medica ) ;

CREATE TABLE CARRERA 
    ( 
     id_carrera     NUMBER (3)  NOT NULL , 
     nombre_carrera VARCHAR2 (30 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE CARRERA 
    ADD CONSTRAINT CARRERA_PK PRIMARY KEY ( id_carrera ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (3)  NOT NULL , 
     nombre_comuna    VARCHAR2 (30 CHAR)  NOT NULL , 
     REGION_id_region NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE CONVENIO 
    ( 
     id_pago         NUMBER (6)  NOT NULL , 
     nombre_empresa  VARCHAR2 (15 CHAR)  NOT NULL , 
     codigo_convenio VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE CONVENIO 
    ADD CONSTRAINT CONVENIO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE EFECTIVO 
    ( 
     id_pago  NUMBER (6)  NOT NULL , 
     paga_con NUMBER (10)  NOT NULL , 
     vuelto   NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE EFECTIVO 
    ADD CONSTRAINT EFECTIVO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad  NUMBER (2)  NOT NULL , 
     nom_especialidad VARCHAR2 (25 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE ESTUDIANTE 
    ( 
     rut_paciente       NUMBER (8)  NOT NULL , 
     fecha_matricula    DATE  NOT NULL , 
     CARRERA_id_carrera NUMBER (3)  NOT NULL 
    ) 
;

ALTER TABLE ESTUDIANTE 
    ADD CONSTRAINT ESTUDIANTE_PK PRIMARY KEY ( rut_paciente ) ;


CREATE TABLE EXAMEN 
    ( 
     id_examen                         NUMBER (3)  NOT NULL , 
     nom_examen                        VARCHAR2 (30 CHAR)  NOT NULL , 
     TIPO_MUESTRA_id_tipo_muestra   NUMBER (3)  NOT NULL ,  
     INDICACION_EXAMEN_id_indicacion NUMBER (3)  NOT NULL , 
     UNIDAD_id_unidad                  NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE EXAMEN 
    ADD CONSTRAINT EXAMEN_PK PRIMARY KEY ( id_examen ) ;

CREATE TABLE EXTERNO 
    ( 
     rut_paciente NUMBER (8)  NOT NULL , 
     convenio     VARCHAR2 (15 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE EXTERNO 
    ADD CONSTRAINT EXTERNO_PK PRIMARY KEY ( rut_paciente ) ;


CREATE TABLE FICHA_ATENCION 
    ( 
     id_ficha_atencion                    NUMBER (6)  NOT NULL , 
     PAGO_ATENCION_id_pago                NUMBER (6)  NOT NULL , 
     SOLICITUD_EXAMEN_id_solicitud_examen NUMBER (6) , 
     MEDICO_rut_medico                    NUMBER (8)  NOT NULL , 
     AGENDA_MEDICA_id_agenda_medica       NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE FICHA_ATENCION 
    ADD CONSTRAINT FICHA_ATENCION_PK PRIMARY KEY ( id_ficha_atencion ) ;

CREATE TABLE FUNCIONARIO 
    ( 
     rut_paciente              NUMBER (8)  NOT NULL , 
     legajo_funcionario        NUMBER (6)  NOT NULL , 
     fecha_ingreso_funcionario DATE  NOT NULL , 
     UNIDAD_id_unidad          NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FUNCIONARIO_PK PRIMARY KEY ( rut_paciente ) ;


ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FUNCIONARIO_legajo_funcionario_UN UNIQUE ( legajo_funcionario ) ;


CREATE TABLE INDICACION_EXAMEN 
    ( 
     id_indicaciones   NUMBER (3)  NOT NULL , 
     indicacion_examen VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE INDICACION_EXAMEN 
    ADD CONSTRAINT INDICACION_EXAMEN_PK PRIMARY KEY ( id_indicaciones ) ;

CREATE TABLE MEDICO 
    ( 
     rut_medico                         NUMBER (8)  NOT NULL , 
     nombres_medico                     VARCHAR2 (50 CHAR)  NOT NULL , 
     fecha_ingreso                      DATE  NOT NULL , 
     AFP_id_afp                         NUMBER (2)  NOT NULL , 
     PREVISION_SALUD_id_prevision_salud NUMBER (2)  NOT NULL , 
     ESPECIALIDAD_id_especialidad       NUMBER (2)  NOT NULL , 
     MEDICO_rut_medico                  NUMBER (8)  NOT NULL , 
     UNIDAD_id_unidad                   NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( rut_medico ) ;

CREATE TABLE PACIENTE 
    ( 
     rut_paciente                     NUMBER (8)  NOT NULL , 
     nombres                          VARCHAR2 (40 CHAR)  NOT NULL , 
     apellidos                        VARCHAR2 (40 CHAR)  NOT NULL , 
     SEXO_id_sexo                     NUMBER (2)  NOT NULL , 
     fecha_nac                        DATE  NOT NULL , 
     telefono                         NUMBER (9)  NOT NULL , 
     email                            VARCHAR2 (30 CHAR) , 
     direccion                        VARCHAR2 (80 CHAR)  NOT NULL , 
     COMUNA_id_comuna                 NUMBER (3)  NOT NULL , 
     FICHA_ATENCION_id_ficha          NUMBER (6) , 
     telefono2                        NUMBER (9)  NOT NULL , 
     email2                           VARCHAR2 (50 CHAR) , 
     id_agenda_medica                 NUMBER 
    ) 
;

 
ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( rut_paciente ) ;

CREATE TABLE PAGO_ATENCION 
    ( 
     id_pago     NUMBER (6)  NOT NULL , 
     monto       NUMBER (8)  NOT NULL , 
     fecha_pago  DATE  NOT NULL , 
     fecha_pago2 DATE  NOT NULL 
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT CK_PAGO_ATENCION_MONTO 
    CHECK (monto>=0) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE PREVISION_SALUD 
    ( 
     id_prevision_salud NUMBER (2)  NOT NULL , 
     nom_prevision      VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PREVISION_SALUD 
    ADD CONSTRAINT PREVISION_SALUD_PK PRIMARY KEY ( id_prevision_salud ) ;

CREATE TABLE REGION 
    ( 
     id_region     NUMBER (2)  NOT NULL , 
     nombre_region VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE SEXO 
    ( 
     id_sexo  NUMBER (2)  NOT NULL , 
     nom_sexo CHAR (1)  NOT NULL 
    ) 
;

ALTER TABLE SEXO 
    ADD CONSTRAINT SEXO_PK PRIMARY KEY ( id_sexo ) ;

CREATE TABLE SOLICITUD_EXAMEN 
    ( 
     id_solicitud_examen   NUMBER (6)  NOT NULL , 
     PACIENTE_rut_paciente NUMBER (8)  NOT NULL , 
     MEDICO_rut_medico     NUMBER (8)  NOT NULL , 
     EXAMEN_id_examen      NUMBER (3)  NOT NULL 
    ) 
;

ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_PK PRIMARY KEY ( id_solicitud_examen ) ;

CREATE TABLE TARJETA 
    ( 
     id_pago                      NUMBER (6)  NOT NULL , 
     numero_tarjeta               NUMBER (16)  NOT NULL , 
     fecha_expiracion             DATE  NOT NULL , 
     cvv                          NUMBER (3)  NOT NULL , 
     cuotas                       NUMBER (3) , 
     TIPO_TARJETA_id_tipo_tarjeta NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE TARJETA 
    ADD CONSTRAINT TARJETA_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE TIPO_ATENCION 
    ( 
     id_tipo_atencion NUMBER (2)  NOT NULL , 
     tipo_atencion    VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

COMMENT ON COLUMN TIPO_ATENCION.id_tipo_atencion IS '01 general
02 urgencia
03 preventiva' 
;

COMMENT ON COLUMN TIPO_ATENCION.tipo_atencion IS '01 general
02 urgencia
03 preventiva' 
;

ALTER TABLE TIPO_ATENCION 
    ADD CONSTRAINT TIPO_ATENCION_PK PRIMARY KEY ( id_tipo_atencion ) ;

CREATE TABLE TIPO_CONSULTA 
    ( 
     id_tipo_consulta  NUMBER (2)  NOT NULL , 
     nom_tipo_consulta VARCHAR2 (10 CHAR) 
    ) 
;

ALTER TABLE TIPO_CONSULTA 
    ADD CONSTRAINT CK_TIPO_CONSULTA 
    CHECK (id_tipo_consulta IN (01, 02)) 
;

COMMENT ON COLUMN TIPO_CONSULTA.id_tipo_consulta IS '01 VIRTUAL
02 PRESENCIAL' 
;

COMMENT ON COLUMN TIPO_CONSULTA.nom_tipo_consulta IS '01 VIRTUAL
02 PRESENCIAL' 
;

ALTER TABLE TIPO_CONSULTA 
    ADD CONSTRAINT TIPO_CONSULTA_PK PRIMARY KEY ( id_tipo_consulta ) ;

CREATE TABLE TIPO_DE_MUESTRA 
    ( 
     id_tipo_muestra NUMBER (3)  NOT NULL , 
     tipo_de_muestra VARCHAR2 (15 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_DE_MUESTRA 
    ADD CONSTRAINT TIPO_DE_MUESTRA_PK PRIMARY KEY ( id_tipo_muestra ) ;

CREATE TABLE TIPO_TARJETA 
    ( 
     id_tipo_tarjeta     NUMBER (2)  NOT NULL , 
     nombre_tipo_tarjeta VARCHAR2 (7 CHAR)  NOT NULL 
    ) 
;

COMMENT ON COLUMN TIPO_TARJETA.id_tipo_tarjeta IS '01 debito
02 credito' 
;

COMMENT ON COLUMN TIPO_TARJETA.nombre_tipo_tarjeta IS '01 debito
02 credito' 
;

ALTER TABLE TIPO_TARJETA 
    ADD CONSTRAINT TIPO_TARJETA_PK PRIMARY KEY ( id_tipo_tarjeta ) ;

CREATE TABLE UNIDAD 
    ( 
     id_unidad     NUMBER (2)  NOT NULL , 
     nombre_unidad VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE UNIDAD 
    ADD CONSTRAINT CK_UNIDAD_ID_UNIDAD 
    CHECK (id_unidad IN (01, 02, 03)) 
;

COMMENT ON COLUMN UNIDAD.id_unidad IS '01 Medicina General
02 Salud Mental 
03 Laboratorio Clínico' 
;

COMMENT ON COLUMN UNIDAD.nombre_unidad IS '01 Medicina General
02 Salud Mental 
03 Laboratorio Clínico' 
;

ALTER TABLE UNIDAD 
    ADD CONSTRAINT UNIDAD_PK PRIMARY KEY ( id_unidad ) ;

ALTER TABLE AGENDA_MEDICA 
    ADD CONSTRAINT AGENDA_MEDICA_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_rut_medico
    ) 
    REFERENCES MEDICO 
    ( 
     rut_medico
    ) 
;

ALTER TABLE AGENDA_MEDICA 
    ADD CONSTRAINT AGENDA_MEDICA_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_rut_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_paciente
    ) 
;

ALTER TABLE AGENDA_MEDICA 
    ADD CONSTRAINT AGENDA_MEDICA_TIPO_ATENCION_FK FOREIGN KEY 
    ( 
     TIPO_ATENCION_id_tipo_atencion
    ) 
    REFERENCES TIPO_ATENCION 
    ( 
     id_tipo_atencion
    ) 
;

ALTER TABLE AGENDA_MEDICA 
    ADD CONSTRAINT AGENDA_MEDICA_TIPO_CONSULTA_FK FOREIGN KEY 
    ( 
     TIPO_CONSULTA_id_tipo_consulta
    ) 
    REFERENCES TIPO_CONSULTA 
    ( 
     id_tipo_consulta
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE CONVENIO 
    ADD CONSTRAINT CONVENIO_PAGO_ATENCION_FK FOREIGN KEY 
    ( 
     id_pago
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     id_pago
    ) 
;

ALTER TABLE EFECTIVO 
    ADD CONSTRAINT EFECTIVO_PAGO_ATENCION_FK FOREIGN KEY 
    ( 
     id_pago
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     id_pago
    ) 
;

ALTER TABLE ESTUDIANTE 
    ADD CONSTRAINT ESTUDIANTE_CARRERA_FK FOREIGN KEY 
    ( 
     CARRERA_id_carrera
    ) 
    REFERENCES CARRERA 
    ( 
     id_carrera
    ) 
;

ALTER TABLE ESTUDIANTE 
    ADD CONSTRAINT ESTUDIANTE_PACIENTE_FK FOREIGN KEY 
    ( 
     rut_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_paciente
    ) 
;

ALTER TABLE EXAMEN 
    ADD CONSTRAINT EXAMEN_INDICACION_EXAMEN_FK FOREIGN KEY 
    ( 
     INDICACION_EXAMEN_id_indicaciones
    ) 
    REFERENCES INDICACION_EXAMEN 
    ( 
     id_indicaciones
    ) 
;

ALTER TABLE EXAMEN 
    ADD CONSTRAINT EXAMEN_TIPO_DE_MUESTRA_FK FOREIGN KEY 
    ( 
     TIPO_DE_MUESTRA_id_tipo_muestra
    ) 
    REFERENCES TIPO_DE_MUESTRA 
    ( 
     id_tipo_muestra
    ) 
;

ALTER TABLE EXAMEN 
    ADD CONSTRAINT EXAMEN_UNIDAD_FK FOREIGN KEY 
    ( 
     UNIDAD_id_unidad
    ) 
    REFERENCES UNIDAD 
    ( 
     id_unidad
    ) 
;

ALTER TABLE EXTERNO 
    ADD CONSTRAINT EXTERNO_PACIENTE_FK FOREIGN KEY 
    ( 
     rut_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_paciente
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE FICHA_ATENCION 
    ADD CONSTRAINT FICHA_ATENCION_AGENDA_MEDICA_FK FOREIGN KEY 
    ( 
     AGENDA_MEDICA_id_agenda_medica
    ) 
    REFERENCES AGENDA_MEDICA 
    ( 
     id_agenda_medica
    ) 
;

ALTER TABLE FICHA_ATENCION 
    ADD CONSTRAINT FICHA_ATENCION_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_rut_medico
    ) 
    REFERENCES MEDICO 
    ( 
     rut_medico
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE FICHA_ATENCION 
    ADD CONSTRAINT FICHA_ATENCION_PAGO_ATENCION_FK FOREIGN KEY 
    ( 
     PAGO_ATENCION_id_pago
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     id_pago
    ) 
;

ALTER TABLE FICHA_ATENCION 
    ADD CONSTRAINT FICHA_ATENCION_SOLICITUD_EXAMEN_FK FOREIGN KEY 
    ( 
     SOLICITUD_EXAMEN_id_solicitud_examen
    ) 
    REFERENCES SOLICITUD_EXAMEN 
    ( 
     id_solicitud_examen
    ) 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FUNCIONARIO_PACIENTE_FK FOREIGN KEY 
    ( 
     rut_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_paciente
    ) 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FUNCIONARIO_UNIDAD_FK FOREIGN KEY 
    ( 
     UNIDAD_id_unidad
    ) 
    REFERENCES UNIDAD 
    ( 
     id_unidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_AFP_FK FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_rut_medico
    ) 
    REFERENCES MEDICO 
    ( 
     rut_medico
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PREVISION_SALUD_FK FOREIGN KEY 
    ( 
     PREVISION_SALUD_id_prevision_salud
    ) 
    REFERENCES PREVISION_SALUD 
    ( 
     id_prevision_salud
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_UNIDAD_FK FOREIGN KEY 
    ( 
     UNIDAD_id_unidad
    ) 
    REFERENCES UNIDAD 
    ( 
     id_unidad
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_FICHA_ATENCION_FK FOREIGN KEY 
    ( 
     FICHA_ATENCION_id_ficha_atencion
    ) 
    REFERENCES FICHA_ATENCION 
    ( 
     id_ficha_atencion
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_SEXO_FK FOREIGN KEY 
    ( 
     SEXO_id_sexo
    ) 
    REFERENCES SEXO 
    ( 
     id_sexo
    ) 
;

ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_EXAMEN_FK FOREIGN KEY 
    ( 
     EXAMEN_id_examen
    ) 
    REFERENCES EXAMEN 
    ( 
     id_examen
    ) 
;

ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_rut_medico
    ) 
    REFERENCES MEDICO 
    ( 
     rut_medico
    ) 
;

ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_rut_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_paciente
    ) 
;

ALTER TABLE TARJETA 
    ADD CONSTRAINT TARJETA_PAGO_ATENCION_FK FOREIGN KEY 
    ( 
     id_pago
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     id_pago
    ) 
;

ALTER TABLE TARJETA 
    ADD CONSTRAINT TARJETA_TIPO_TARJETA_FK FOREIGN KEY 
    ( 
     TIPO_TARJETA_id_tipo_tarjeta
    ) 
    REFERENCES TIPO_TARJETA 
    ( 
     id_tipo_tarjeta
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            26
-- CREATE INDEX                             0
-- ALTER TABLE                             64
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                  26
-- WARNINGS                                 0
