create table if not exists participanti
(
    id_participant serial
        primary key,
    nume           varchar(100),
    sex            char,
    data_nasterii  date,
    oras           varchar(100),
    email          varchar(100)
);

alter table participanti
    owner to postgres;

create table if not exists curse
(
    id_cursa            serial
        primary key,
    nume                varchar(100),
    distanta_km         integer,
    data_cursa          date,
    ora_start           time,
    locatie             varchar(100),
    nr_max_participanti integer
);

alter table curse
    owner to postgres;

create table if not exists categorii
(
    id_categorie serial
        primary key,
    denumire     varchar(50),
    sex          char,
    varsta_min   integer,
    varsta_max   integer
);

alter table categorii
    owner to postgres;

create table if not exists detalii_cursa
(
    id_cursa            integer not null
        primary key
        references curse,
    altitudine_min      integer,
    altitudine_max      integer,
    nr_puncte_hidratare integer
);

alter table detalii_cursa
    owner to postgres;

create table if not exists sponsori
(
    id_sponsor serial
        primary key,
    nume       varchar(100),
    tip        varchar(50)
);

alter table sponsori
    owner to postgres;

create table if not exists cursa_sponsor
(
    id_cursa   integer not null
        references curse,
    id_sponsor integer not null
        references sponsori,
    suma_lei   integer,
    primary key (id_cursa, id_sponsor)
);

alter table cursa_sponsor
    owner to postgres;

create table if not exists inscrieri
(
    id_inscriere   serial
        primary key,
    id_participant integer
        references participanti,
    id_cursa       integer
        references curse,
    id_categorie   integer
        references categorii,
    nr_dorsal      integer,
    taxa_platita   boolean,
    timp_final_sec integer,
    loc_general    integer,
    loc_categorie  integer
);

alter table inscrieri
    owner to postgres;

create table if not exists premii
(
    id_premiu    serial
        primary key,
    id_cursa     integer
        references curse,
    id_categorie integer
        references categorii,
    loc          integer,
    descriere    varchar(100),
    valoare_lei  integer
);

alter table premii
    owner to postgres;

