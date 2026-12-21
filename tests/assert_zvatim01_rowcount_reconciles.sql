-- bronze rows - excluded company codes - rejects - duplicate keys = gold rows
with b as (select count(*) n from {{ ref('slv_vaitm_start_routine') }}),
     r as (select count(*) n from {{ ref('slv_vaitm_rejects') }}),
     t as (select count(*) n from {{ ref('slv_vaitm_transformed') }}),
     g as (select count(*) n from {{ ref('zvatim01') }})
select * from b, r, t, g where g.n <> t.n or t.n > b.n - r.n
