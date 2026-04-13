create view drm_analysis_daily as(
with bhd as(
select count(distinct lbm."CustomerID" ) as "BHD Customers", cast(lbm."DATE" as date) as "Date"
from log_bhd_movieid lbm 
join mv_propertiesshowvn mp on mp.id = lbm."MovieID" 
where mp."isDRM" = 1
group by cast(lbm."DATE" as date)
),
film as(
select count(distinct lfm."CustomerID") as "Film+ Customers", cast(lfm."date" as date) as "Date"
from log_fimplus_movieid lfm 
join mv_propertiesshowvn mp on mp.id = lfm."MovieId"
where mp."isDRM" = 1
group by cast(lfm."date" as date)
),
muagoi as(
select count(distinct lgdl."CustomerID") as "Mua goi Customers", cast(lgdl."Date" as date) as "Date"
from log_get_drm_list lgdl 
join customerservice c on c."CustomerID" = lgdl."CustomerID"
group by cast(lgdl."Date" as date)
),
all_dates as(
select cast(lfm."date" as date) as "Date"
from log_fimplus_movieid lfm 
union 
select cast(lbm."DATE" as date) from log_bhd_movieid lbm 
union 
select cast(lgdl."Date" as date) from log_get_drm_list lgdl 
)
select
	coalesce(b."Date", f."Date", m."Date") as "Date",
	coalesce(b."BHD Customers", 0) as "BHD Customers",
	coalesce(f."Film+ Customers",0) as "Film+ Customers",
	coalesce(m."Mua goi Customers", 0) as "Mua goi Customers",
	coalesce(b."BHD Customers", 0)+coalesce(f."Film+ Customers",0)+coalesce(m."Mua goi Customers", 0) as "Total Customers"
	from all_dates ad
	left join bhd b on ad."Date" = b."Date"
	left join film f on ad."Date" = f."Date"
	left join muagoi m on ad."Date" = m."Date"
	where ad."Date" between '2020-04-03' and '2020-06-01'
	order by ad."Date" desc
)

select * from drm_analysis_daily

-- Luong customer trong 1 ngay
select max("Total Customers") as "peak day",
	min("Total Customers") as "slowest day",
	avg("Total Customers") as "Average Daily Keys"
from drm_analysis_daily;

SELECT 
    -- 1. Độ lệch chuẩn (Std Deviation)
    ROUND(STDDEV("Total Customers"), 0) as "Std Deviation",
    -- 2. Trung bình ngày thường (Thứ 2 - Thứ 6)
    ROUND(AVG("Total Customers") FILTER (WHERE EXTRACT(DOW FROM "Date") BETWEEN 1 AND 5), 0) as "Weekday Average",
    -- 3. Trung bình cuối tuần (Thứ 7, Chủ Nhật)
    ROUND(AVG("Total Customers") FILTER (WHERE EXTRACT(DOW FROM "Date") IN (0, 6)), 0) as "Weekend Average"
FROM drm_analysis_daily;