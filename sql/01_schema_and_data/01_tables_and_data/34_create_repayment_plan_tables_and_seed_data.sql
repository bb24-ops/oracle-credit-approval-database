SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 220
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_tables
     WHERE table_name IN ('PLANOTPLATE','STAVKAPLANA','VRSTADUGA','STAVKASTANJADUGA');
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20810,'Tabele vec postoje. Skripta 34 se pokrece jednom.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns
     WHERE table_name='UGOVOROKREDITU' AND column_name='IDVALUTE';
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20810,'Prvo povezi ugovor sa sifarnikom Valuta, skriptom 33.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM UgovorOKreditu WHERE brojUgovora BETWEEN 400001 AND 400050;
    IF l_broj<>50 THEN
        RAISE_APPLICATION_ERROR(-20810,'Nedostaju ugovori 400001-400050 iz skripte 29.');
    END IF;
END;
/

CREATE TABLE PlanOtplate (
    idPlana NUMBER(10),
    datumIzradePlana DATE NOT NULL,
    iznosKreditaUPlanu NUMBER(15,2) NOT NULL,
    brojRataCelogKredita NUMBER(4) NOT NULL,
    anuitet NUMBER(15,2) NOT NULL,
    NKS NUMBER(7,4) NOT NULL,
    EKS NUMBER(7,4) NOT NULL,
    trajanjeVazenjaMeseci NUMBER(4) NOT NULL,
    brojUgovora NUMBER(10) NOT NULL,
    idPotpisnika NUMBER(10) NOT NULL,
    idValute NUMBER(10) NOT NULL,
    CONSTRAINT pk_plan_otplate PRIMARY KEY (idPlana),
    CONSTRAINT fk_plan_ugovor FOREIGN KEY (brojUgovora) REFERENCES UgovorOKreditu (brojUgovora),
    CONSTRAINT fk_plan_potpisnik FOREIGN KEY (idPotpisnika) REFERENCES OvlasceniPotpisnik (idPotpisnika),
    CONSTRAINT fk_plan_valuta FOREIGN KEY (idValute) REFERENCES Valuta (idValute),
    CONSTRAINT ck_plan_iznos_rok CHECK (iznosKreditaUPlanu>0 AND brojRataCelogKredita>0 AND trajanjeVazenjaMeseci>0),
    CONSTRAINT ck_plan_kamate CHECK (NKS>=0 AND EKS>=0)
);

CREATE TABLE StavkaPlana (
    idPlana NUMBER(10),
    period NUMBER(4),
    datumDospeca DATE NOT NULL,
    planiranaIsplataKredita NUMBER(15,2) DEFAULT 0 NOT NULL,
    drugeIsplate NUMBER(15,2) DEFAULT 0 NOT NULL,
    anuitet NUMBER(15,2) DEFAULT 0 NOT NULL,
    deoGlavnice NUMBER(15,2) DEFAULT 0 NOT NULL,
    deoKamate NUMBER(15,2) DEFAULT 0 NOT NULL,
    drugeUplate NUMBER(15,2) DEFAULT 0 NOT NULL,
    stanjeKredita NUMBER(15,2) DEFAULT 0 NOT NULL,
    tokDepozita NUMBER(15,2) DEFAULT 0 NOT NULL,
    opis VARCHAR2(200 CHAR),
    netoNovcaniTok NUMBER(15,2) NOT NULL,
    diskontovaniNetoTok NUMBER(15,2) NOT NULL,
    CONSTRAINT pk_stavka_plana PRIMARY KEY (idPlana,period),
    CONSTRAINT fk_stavka_plan FOREIGN KEY (idPlana) REFERENCES PlanOtplate (idPlana),
    CONSTRAINT ck_stavka_period CHECK (period>=0)
);

CREATE TABLE VrstaDuga (
    idVrsteDuga NUMBER(10),
    nazivVrsteDuga VARCHAR2(100 CHAR) NOT NULL,
    CONSTRAINT pk_vrsta_duga PRIMARY KEY (idVrsteDuga)
);

CREATE TABLE StavkaStanjaDuga (
    idPlana NUMBER(10),
    rbStavkeDuga NUMBER(4),
    iznosDuga NUMBER(15,2) NOT NULL,
    idVrsteDuga NUMBER(10) NOT NULL,
    CONSTRAINT pk_stavka_stanja_duga PRIMARY KEY (idPlana,rbStavkeDuga),
    CONSTRAINT fk_stanje_plan FOREIGN KEY (idPlana) REFERENCES PlanOtplate (idPlana),
    CONSTRAINT fk_stanje_vrsta_duga FOREIGN KEY (idVrsteDuga) REFERENCES VrstaDuga (idVrsteDuga),
    CONSTRAINT ck_stanje_duga_iznos CHECK (iznosDuga>=0),
    CONSTRAINT ck_stanje_duga_rb CHECK (rbStavkeDuga>0)
);

INSERT INTO VrstaDuga (idVrsteDuga,nazivVrsteDuga) VALUES (1,'Glavnica');
INSERT INTO VrstaDuga (idVrsteDuga,nazivVrsteDuga) VALUES (2,'Redovna kamata');
INSERT INTO VrstaDuga (idVrsteDuga,nazivVrsteDuga) VALUES (3,'Zatezna kamata');
INSERT INTO VrstaDuga (idVrsteDuga,nazivVrsteDuga) VALUES (4,'Naknada');

PROMPT === Ilustrativni planovi: fiksna NKS, bez naknada; EKS se preuzima iz ugovora ===

DECLARE
    l_id_plana PlanOtplate.idPlana%TYPE;
    l_mesecna_stopa NUMBER;
    l_anuitet NUMBER(15,2);
    l_stanje NUMBER(15,2);
    l_kamata NUMBER(15,2);
    l_glavnica NUMBER(15,2);
    l_rata NUMBER(15,2);
BEGIN
    FOR u IN (
        SELECT * FROM UgovorOKreditu
         WHERE brojUgovora BETWEEN 400001 AND 400050 ORDER BY brojUgovora
    ) LOOP
        l_id_plana := u.brojUgovora+100000;
        l_mesecna_stopa := u.NKS/1200;
        l_stanje := u.iznosKredita;

        -- Mesecni anuitet za ilustrativni obracun sa fiksnom nominalnom stopom.
        IF l_mesecna_stopa=0 THEN
            l_anuitet := ROUND(u.iznosKredita/u.rokMeseci,2);
        ELSE
            l_anuitet := ROUND(u.iznosKredita*l_mesecna_stopa/
                (1-POWER(1+l_mesecna_stopa,-u.rokMeseci)),2);
        END IF;

        INSERT INTO PlanOtplate
            (idPlana,datumIzradePlana,iznosKreditaUPlanu,brojRataCelogKredita,anuitet,
             NKS,EKS,trajanjeVazenjaMeseci,brojUgovora,idPotpisnika,idValute)
        VALUES (l_id_plana,u.datumZakljucenja,u.iznosKredita,u.rokMeseci,l_anuitet,
                u.NKS,u.EKSNaDanUgovora,u.rokMeseci,u.brojUgovora,u.idPotpisnika,u.idValute);

        -- Period 0 prikazuje isplatu kredita; tokovi su iz ugla banke.
        INSERT INTO StavkaPlana
            (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,
             deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,
             netoNovcaniTok,diskontovaniNetoTok)
        VALUES (l_id_plana,0,u.datumZakljucenja,u.iznosKredita,0,0,
                0,0,0,u.iznosKredita,0,'Isplata kredita',-u.iznosKredita,-u.iznosKredita);

        FOR l_period IN 1..u.rokMeseci LOOP
            l_kamata := ROUND(l_stanje*l_mesecna_stopa,2);
            -- Poslednjom ratom zatvaramo preostalu glavnicu zbog zaokruzivanja.
            IF l_period=u.rokMeseci THEN
                l_glavnica := l_stanje;
            ELSE
                l_glavnica := LEAST(l_stanje,ROUND(l_anuitet-l_kamata,2));
            END IF;
            l_rata := l_glavnica+l_kamata;
            l_stanje := l_stanje-l_glavnica;

            INSERT INTO StavkaPlana
                (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,
                 deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,
                 netoNovcaniTok,diskontovaniNetoTok)
            VALUES (l_id_plana,l_period,ADD_MONTHS(u.pocetakRokaOtplate,l_period-1),0,0,l_rata,
                    l_glavnica,l_kamata,0,l_stanje,0,'Redovna rata kredita',
                    l_rata,ROUND(l_rata/POWER(1+l_mesecna_stopa,l_period),2));
        END LOOP;

        -- Pocetno stanje duga: isplacena glavnica, bez dospelih kamata i naknada.
        INSERT INTO StavkaStanjaDuga (idPlana,rbStavkeDuga,iznosDuga,idVrsteDuga)
        VALUES (l_id_plana,1,u.iznosKredita,1);
    END LOOP;
END;
/
COMMIT;

SELECT 'PlanOtplate' AS tabela,COUNT(*) AS broj_redova FROM PlanOtplate
UNION ALL SELECT 'StavkaPlana',COUNT(*) FROM StavkaPlana
UNION ALL SELECT 'VrstaDuga',COUNT(*) FROM VrstaDuga
UNION ALL SELECT 'StavkaStanjaDuga',COUNT(*) FROM StavkaStanjaDuga;

PROMPT === Primer mesecnih stavki za plan 500001 ===

SELECT period,datumDospeca,anuitet,deoGlavnice,deoKamate,stanjeKredita
  FROM StavkaPlana WHERE idPlana=500001 ORDER BY period FETCH FIRST 10 ROWS ONLY;

PROMPT === Pre denormalizacije naziv vrste duga citamo pomocu JOIN-a ===

COLUMN nazivVrsteDuga FORMAT A30
SELECT s.idPlana,s.rbStavkeDuga,s.iznosDuga,v.nazivVrsteDuga
  FROM StavkaStanjaDuga s JOIN VrstaDuga v ON v.idVrsteDuga=s.idVrsteDuga
 ORDER BY s.idPlana,s.rbStavkeDuga FETCH FIRST 20 ROWS ONLY;
