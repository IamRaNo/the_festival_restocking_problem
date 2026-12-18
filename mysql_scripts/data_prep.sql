-- Active: 1745477253100@@127.0.0.1@3306@festival_db
select * from festival_dates_clean limit 5;

select * from trends_state_weekly_clean limit 5;


create table dates as
select * from festival_dates_clean;

create table trends as 
select * from trends_state_weekly_clean;


select * from dates;

update dates
set date =  str_to_date(date,"%d-%m-%Y");

select * from dates;

alter table dates
drop column year;

select * from dates;


select count(*) as row_count from dates ;

select * from trends limit 5;

update trends
set week = str_to_date(`week`, "%d-%m-%Y");

select * from trends limit 5;


select count(distinct festival) as unique_festivals from trends;
select count(distinct festival) as unique_festivals from dates;

select count(*) from dates;

select count(*) from trends;



------------------------------------------------
-- Creation of The Data to solve the first question
------------------------------------------------

-- How many weeks before each festival does demand start rising?

select * from dates;

select * from trends;
create view festival_weekly_base as(
    with temp_table as(
    select 
        week, 
        interest, 
        t.festival, 
        state,
        d.date as festival_date,
        floor(datediff(d.date, t.week)/7) as wk_before
    from trends t
    join dates d
        on t.festival = d.festival
        and t.week >= d.date - interval 26 week
        and t.week <  d.date + interval 26 week
    ),
    normal_avg as(
        select
            festival, 
            state, 
            year(festival_date) as festiv_year,
            round(avg(interest),2) as normal_interest
        from temp_table
        where wk_before not between -8 and 8
        group by festival, state, year(festival_date)
    )
    select 
        week, 
        interest, 
        tt.festival, 
        tt.state, 
        tt.festival_date,
        tt.wk_before, 
        na.normal_interest 
    from temp_table tt
    join normal_avg na
        on na.state = tt.state 
        and na.festival = tt.festival 
        and na.festiv_year = year(tt.festival_date)
);

Select * from festival_weekly_base;


------------------------------------------------
-- Created The Data to solve the first question
------------------------------------------------