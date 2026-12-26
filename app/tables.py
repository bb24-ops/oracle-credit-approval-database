"""Registar tabela. Svaka definicija je u svom fajlu u table_definitions/."""

from table_definitions.poslodavac import CONFIG as poslodavac
from table_definitions.klijent import CONFIG as klijent
from table_definitions.tekuci_racun import CONFIG as tekuci_racun
from table_definitions.zaposlenje import CONFIG as zaposlenje
from table_definitions.podatak_o_primanju import CONFIG as podatak_o_primanju
from table_definitions.mesecno_primanje import CONFIG as mesecno_primanje
from table_definitions.zahtev_za_kredit import CONFIG as zahtev_za_kredit
from table_definitions.odluka import CONFIG as odluka
from table_definitions.ugovor_o_kreditu import CONFIG as ugovor_o_kreditu
from table_definitions.plan_otplate import CONFIG as plan_otplate
from table_definitions.stavka_plana import CONFIG as stavka_plana
from table_definitions.stavka_stanja_duga import CONFIG as stavka_stanja_duga
from table_definitions.vrsta_duga import CONFIG as vrsta_duga
from table_definitions.ovlasceni_potpisnik import CONFIG as ovlasceni_potpisnik
from table_definitions.konacni_status import CONFIG as konacni_status
from table_definitions.nacin_otplate import CONFIG as nacin_otplate
from table_definitions.kreditni_analiticar import CONFIG as kreditni_analiticar
from table_definitions.predsednik_kreditnog_odbora import CONFIG as predsednik_kreditnog_odbora
from table_definitions.vrsta_kredita import CONFIG as vrsta_kredita
from table_definitions.valuta import CONFIG as valuta
from table_definitions.banka import CONFIG as banka
from table_definitions.mesto import CONFIG as mesto
from table_definitions.opstina import CONFIG as opstina
from table_definitions.rok_otplate import CONFIG as rok_otplate
from table_definitions.iznos_kredita import CONFIG as iznos_kredita
from table_definitions.opste_informacije import CONFIG as opste_informacije
from table_definitions.stavka_plana_h_pre import CONFIG as stavka_plana_h_pre
from table_definitions.stavka_plana_h_part import CONFIG as stavka_plana_h_part
from table_definitions.klijent_v_pre import CONFIG as klijent_v_pre
from table_definitions.klijent_v_osnovni import CONFIG as klijent_v_osnovni
from table_definitions.klijent_v_detalji import CONFIG as klijent_v_detalji
from table_definitions.klijent_v_pun import CONFIG as klijent_v_pun


# Redosled ovog recnika odredjuje redosled stavki u meniju "Tabele".
TABLES = {
    "Poslodavac": poslodavac,
    "Klijent": klijent,
    "TekuciRacun": tekuci_racun,
    "Zaposlenje": zaposlenje,
    "PodatakOPrimanju": podatak_o_primanju,
    "MesecnoPrimanje": mesecno_primanje,
    "ZahtevZaKredit": zahtev_za_kredit,
    "Odluka": odluka,
    "UgovorOKreditu": ugovor_o_kreditu,
    "PlanOtplate": plan_otplate,
    "StavkaPlana": stavka_plana,
    "StavkaStanjaDuga": stavka_stanja_duga,
    "VrstaDuga": vrsta_duga,
    "OvlasceniPotpisnik": ovlasceni_potpisnik,
    "KonacniStatus": konacni_status,
    "NacinOtplate": nacin_otplate,
    "KreditniAnaliticar": kreditni_analiticar,
    "PredsednikKreditnogOdbora": predsednik_kreditnog_odbora,
    "VrstaKredita": vrsta_kredita,
    "Valuta": valuta,
    "Banka": banka,
    "Mesto": mesto,
    "Opstina": opstina,
    "RokOtplate": rok_otplate,
    "IznosKredita": iznos_kredita,
    "OpsteInformacije": opste_informacije,
    "StavkaPlana_H_Pre": stavka_plana_h_pre,
    "StavkaPlana_H_Part": stavka_plana_h_part,
    "Klijent_V_Pre": klijent_v_pre,
    "Klijent_V_Osnovni": klijent_v_osnovni,
    "Klijent_V_Detalji": klijent_v_detalji,
    "Klijent_V_Pun": klijent_v_pun,
}
