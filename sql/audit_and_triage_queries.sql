-- ============================================================================
-- GCP Sovereign Ops Lab: Audit, Access & Incident Triage Queries
-- Intended for exported Cloud Audit / VPC / Linux triage logs in SQL/BigQuery
-- ============================================================================

-- 1. Recent Compute & Firewall Administrative Activity
-- Helps verify who changed network/firewall rules or instance configurations.
SELECT
  timestamp,
  JSON_VALUE(protoPayload, '$.authenticationInfo.principalEmail') AS actor,
  JSON_VALUE(protoPayload, '$.methodName') AS method_name,
  JSON_VALUE(protoPayload, '$.resourceName') AS resource_name,
  resource.labels.zone AS zone
FROM `project_id.audit_logs.cloudaudit_googleapis_com_activity`
WHERE JSON_VALUE(protoPayload, '$.methodName') LIKE '%compute.instances%'
   OR JSON_VALUE(protoPayload, '$.methodName') LIKE '%compute.firewalls%'
ORDER BY timestamp DESC
LIMIT 50;

-- 2. IAP SSH & Access Audit Check
-- Useful during security reviews or incident investigations to trace SSH sessions.
SELECT
  timestamp,
  JSON_VALUE(protoPayload, '$.authenticationInfo.principalEmail') AS principal_email,
  JSON_VALUE(protoPayload, '$.methodName') AS method_name,
  JSON_VALUE(protoPayload, '$.requestMetadata.callerIp') AS caller_ip,
  JSON_VALUE(protoPayload, '$.status.code') AS status_code
FROM `project_id.audit_logs.cloudaudit_googleapis_com_activity`
WHERE JSON_VALUE(protoPayload, '$.methodName') LIKE '%iap%'
   OR JSON_VALUE(protoPayload, '$.serviceName') = 'iap.googleapis.com'
ORDER BY timestamp DESC
LIMIT 50;

-- 3. Error & Warning Event Summary by Method
-- Quickly spots repeated failures or denied actions during 2nd-level triage.
SELECT
  JSON_VALUE(protoPayload, '$.methodName') AS method_name,
  JSON_VALUE(protoPayload, '$.status.code') AS status_code,
  JSON_VALUE(protoPayload, '$.status.message') AS status_message,
  COUNT(*) AS event_count
FROM `project_id.audit_logs.cloudaudit_googleapis_com_activity`
WHERE SAFE_CAST(JSON_VALUE(protoPayload, '$.status.code') AS INT64) NOT IN (0, NULL)
GROUP BY method_name, status_code, status_message
ORDER BY event_count DESC;