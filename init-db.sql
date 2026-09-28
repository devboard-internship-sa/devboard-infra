-- Runs once on first postgres container start (empty volume).
-- Creates all five service databases owned by the default postgres user.

CREATE DATABASE devboard_auth;
CREATE DATABASE devboard_files;
CREATE DATABASE devboard_integrations;
CREATE DATABASE devboard_analytics;
CREATE DATABASE devboard_issue_tracker;
