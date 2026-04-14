-- create table
DROP TABLE IF EXISTS spotify;
CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views FLOAT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_played_on VARCHAR(50)
);

select * from spotify;

TRUNCATE TABLE spotify;


-- EDA 
select count(*) from spotify;

select count(distinct artist) as total_artist from spotify;

select count(distinct album) as total_artist from spotify;

select count(distinct album_type) as total_artist from spotify;

select distinct album_type from spotify;

select max(duration_min)from spotify;

select min(duration_min)from spotify;

select * from spotify
where duration_min = 0;

delete from spotify
where duration_min = 0;


select distinct most_played_on from spotify;

select distinct channel from spotify;

-- ----------------------------------------------------------------------------------------------------------------
-- data analyst - Easy Level
-- ----------------------------------------------------------------------------------------------------------------


-- 1.Retrieve the names of all tracks that have more than 1 billion streams.
select * 
from spotify
where stream >1000000000;



-- 2.List all albums along with their respective artists.
select distinct album , artist 
from spotify;


-- 3.Get the total number of comments for tracks where licensed = TRUE.
select sum(comments)
from spotify
where licensed = TRUE;

select track , comments 
from spotify
where licensed = TRUE;


-- 4.Find all tracks that belong to the album type single.
select * 
from spotify
where album_type = 'single';

-- 5.Count the total number of tracks by each artist.
select artist , count(track) as totalno_track 
from spotify
group by artist
order by totalno_track desc;


-- ----------------------------------------------------------------------------------------------------------------
-- data analyst - Medium Level
-- ----------------------------------------------------------------------------------------------------------------

-- 1.Calculate the average danceability of tracks in each album.
select distinct track ,avg(danceability) as avg_danceability 
from spotify
group by track
order by avg_danceability desc ;

-- 2.Find the top 5 tracks with the highest energy values.
select track ,max(energy) as highest_energy
from spotify
group by track 
order by highest_energy desc  limit 5;


-- 3.List all tracks along with their views and likes where official_video = TRUE.
select track , sum(views) as total_views , sum(likes) as total_likes
from spotify
where official_video = 'TRUE'
group by track 
order by 2 desc;


-- 4.For each album, calculate the total views of all associated tracks.
select album , track  , sum(views) as sum_view 
from spotify
group by album,track
order by 3 desc;


-- 5.Retrieve the track names that have been streamed on Spotify more than YouTube.
SELECT * FROM
(
SELECT
    track,
    -- most_played_on,
    COALESCE(SUM(CASE WHEN most_played_on = 'Youtube' THEN stream END), 0) AS streamed_on_youtube,
    COALESCE(SUM(CASE WHEN most_played_on = 'Spotify' THEN stream END), 0) AS streamed_on_spotify
FROM spotify
GROUP BY 1
) AS t1
WHERE
    streamed_on_spotify > streamed_on_youtube
    AND streamed_on_youtube <> 0;

-- ---------------------------------------------------------------------------------------------------------------
-- data analyst - Advanced Level
-- ----------------------------------------------------------------------------------------------------------------


-- 1.Find the top 3 most-viewed tracks for each artist using window functions.
with ranking_artist as(
select 
      artist ,
	  track , 
	  sum (views) as total_views
	  dense_rank() over(partition by artist order by total_views desc) as rank
from spotify
group by track ,artist
order by artist, total_views desc 
)
select * from ranking_artist
where <3;



-- 2.Write a query to find tracks where the liveness score is above the average.


-- 3.Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.


-- 4.Find tracks where the energy-to-liveness ratio is greater than 1.2.


-- 5.Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.


	

