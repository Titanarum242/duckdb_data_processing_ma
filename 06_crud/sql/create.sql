create schema if not exists databases;
create schema if not exists programing;

create sequence if not exists id_sql_seq START 1;
create sequence if not exists id_vectordb_seq START 1;
create sequence if not exists id_python_seq START 1;
create sequence if not exists id_cpp_seq START 1;

create table if not exists databases.sql (
    id INTEGER DEFAULT nextval('id_sql_seq'),
    word STRING,
    descriptions STRING


);

create table if not exists databases.vectordb(
    id INTEGER DEFAULT nextval('id_vectordb_seq'),
    word STRING,
    descriptions STRING


);

create table if not exists programing.cpp (
    id INTEGER DEFAULT nextval('id_cpp_seq'),
    word STRING,
    descriptions STRING
 


);
create table if not exists programing.python (
    id INTEGER DEFAULT nextval('id_python_seq'),
    word STRING,
    descriptions STRING
 


);

