WITH all_ads_data AS (
    -- Збираємо дані Facebook Ads та приєднуємо назви кампаній і сегментів
    SELECT
        fbd.ad_date,
        'Facebook' AS source,
        fc.campaign_name,
        fa.adset_name,
        fbd.url_parameters,
        fbd.spend,
        fbd.impressions,
        fbd.reach,
        fbd.clicks,
        fbd.leads,
        fbd.value
    FROM facebook_ads_basic_daily fbd
    LEFT JOIN facebook_campaign fc ON fbd.campaign_id = fc.campaign_id
    LEFT JOIN facebook_adset fa ON fbd.adset_id = fa.adset_id
    UNION ALL
    -- Додаємо дані Google Ads (структура колонок повністю збігається)
    SELECT
        gad.ad_date,
        'Google' AS source,
        gad.campaign_name,
        gad.adset_name,
        gad.url_parameters,
        gad.spend,
        gad.impressions,
        gad.reach,
        gad.clicks,
        gad.leads,
        gad.value
    FROM google_ads_basic_daily gad
)
SELECT
    ad_date,
    source,
    campaign_name,
    adset_name,
    -- Витягуємо та декодуємо utm_campaign (якщо значення 'nan', замінюємо на NULL)
    CASE
        WHEN LOWER(SUBSTRING(url_parameters FROM 'utm_campaign=([^&#]+)')) = 'nan' THEN NULL
        ELSE url_decode(SUBSTRING(url_parameters FROM 'utm_campaign=([^&#]+)'))
    END AS utm_campaign,
    -- Замінюємо NULL на 0 та рахуємо сумарні метрики
    SUM(COALESCE(spend, 0)) AS total_spend,
    SUM(COALESCE(clicks, 0)) AS total_clicks,
    SUM(COALESCE(impressions, 0)) AS total_impressions,
    SUM(COALESCE(reach, 0)) AS total_reach,
    SUM(COALESCE(leads, 0)) AS total_leads,
    SUM(COALESCE(value, 0)) AS total_value
FROM all_ads_data
GROUP BY
    ad_date,
    source,
    campaign_name,
    adset_name,
    utm_campaign;
