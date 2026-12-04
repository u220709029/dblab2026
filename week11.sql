SELECT * FROM movie_db.denormalized;

load data
infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\denormalized.csv"
into table denormalized
columns terminated by ";";

select *from denormalized;
select distinct movie_id, title, ranking, budget, year ,votes, duration, oscars, rating
from denormalized;
insert into movies
select distinct movie_id, title, ranking, budget, year ,votes, duration, oscars, rating
from denormalized;

select* from movies;
