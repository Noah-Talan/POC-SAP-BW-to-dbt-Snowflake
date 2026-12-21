-- the end routine must not add or lose records
select * from (select count(*) n from {{ ref('silver_VAITM') }}) s, (select count(*) n from {{ ref('ZVAITM') }}) g
where s.n <> g.n
