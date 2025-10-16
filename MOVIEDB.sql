-- https://www.w3resource.com/sql-exercises/movie-database-exercise/subqueries-exercises-on-movie-database.php
CREATE database MOVIEDB;
USE MOVIEDB;
CREATE TABLE actor(
act_id int primary key,
act_fname varchar(40),
act_lname varchar(40),
act_gender char
);

select *from movie_cast;
ALTER TABLE movie_cast
ADD COLUMN mov_id int;

CREATE TABLE movie_cast(
	act_id int,
    mov_id int,
    role varchar(50),
    foreign key (act_id) references actor(act_id),
    foreign key (mov_id) references movie(mov_id)
);
alter table movie_cast 
add foreign key (act_id) references actor(act_id);
alter table movie_cast 
add foreign key (mov_id) references movie(mov_id);


create table movie(
mov_id int primary key,
mov_title varchar(40),
mov_year date,
mov_time time,
mov_lang char,
mov_dt_rel date,
mov_rel_country char

);
create table mov_genre(
	mov_id int,
    gen_id int
);
 create table director(
	dir_id int primary key,
    dir_fname varchar(50),
    dir_lname varchar(50)    
 );
 
 create table movie_direction(
 dir_id int,
 mov_id int
 );
 
alter table movie_direction 
add foreign key (dir_id) references director(dir_id);
alter table movie_cast 
add foreign key (mov_id) references movie(mov_id);
 
 create table reviewer(
	rev_id int,
    rev_name char(30)
 );
 alter table reviewer
 add primary key (rev_id);
 
 create table rating(
	mov_id integer,
    rev_id integer,
    rev_star integer,
    num_o_ratings integer
 );
alter table rating 
add foreign key (rev_id) references reviewer(rev_id);
alter table movie_cast 
add foreign key (mov_id) references movie(mov_id);





