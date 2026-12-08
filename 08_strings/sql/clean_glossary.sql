create schema if not exists refined;

--alter table staging.sql_glossary rename column00 to sql_word0;
--alter table staging.sql_glossary rename column01 to description0;
--alter table staging.sql_glossary rename column02 to examples0;

create table if not exists refined.sql_glossary as (
    select 
        upper(trim(sql_word0)) as sql_word0,
        regexp_replace (trim(description0)), ' +', ' ',
        examples0
    FROM
        staging.sql_glossary

);