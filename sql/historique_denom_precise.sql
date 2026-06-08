SELECT
id,
observation_id,
url_insecte,
username,
date_action,
RANK() OVER (PARTITION BY url_insecte ORDER BY date_action aSC) AS ordre_action,
type_action,
nom_spipoll,
denominationPlusPrecise
from
(SELECT
spipoll_participation.id,
spipoll_observation.id as observation_id,
concat('https://www.spipoll.org/spipoll/observation/focus/', spipoll_observation.id) as url_insecte,
users.username,
spipoll_observation.created as date_action,
'saisie de l''observation' as type_action,
spipoll_insecte.long_name as nom_spipoll,
spipoll_observation.denominationPlusPrecise as denominationPlusPrecise 
FROM
spipoll_observation
inner join spipoll_participation on spipoll_observation.participationId =spipoll_participation.id
inner join spipoll_insecte on spipoll_observation.taxonId =spipoll_insecte.id
inner join users on spipoll_participation.userId =users.id
where spipoll_observation.id in (SELECT distinct
resourceId
FROM
spipoll_social_events
where length(JSON_value(`data`,
'$.denominationPlusPrecise'))>1 ) union
SELECT
spipoll_participation.id,
spipoll_observation.id as observation_id,
concat('https://www.spipoll.org/spipoll/observation/focus/', spipoll_observation.id),
users.username as modificateur,
spipoll_social_events.created as date_action,
social_event_types.value as type_action,
spipoll_insecte.long_name as nom_spipoll,
JSON_value(`data`,
'$.denominationPlusPrecise') as nouveau_nom_denom_plus_precise
FROM
spipoll_social_events
inner join social_event_types on
spipoll_social_events.typeId = social_event_types.id
inner join spipoll_observation on
spipoll_observation.id = spipoll_social_events.resourceId
inner join spipoll_participation on spipoll_observation.participationId = spipoll_participation.id
inner join users on spipoll_social_events.userId =users.id
inner join medias on
spipoll_observation.imgTaxon1Id = medias.id
left join spipoll_insecte on
spipoll_social_events.TaxonId = spipoll_insecte.id
where
spipoll_social_events.resourceType = 'Spipoll_Observation' and spipoll_social_events.resourceId in (SELECT distinct
resourceId
FROM
spipoll_social_events
where length(JSON_value(`data`,
'$.denominationPlusPrecise'))>1 )) t
order by url_insecte,
date_action;