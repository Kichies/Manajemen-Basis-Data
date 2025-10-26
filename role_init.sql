CREATE USER backend_dev WITH PASSWORD 'backend123';
GRANT CONNECT ON DATABASE postgres TO backend_dev;
GRANT USAGE ON SCHEMA salam TO backend_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA salam TO backend_dev;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA salam TO backend_dev;

CREATE USER bi_dev WITH PASSWORD 'bi123';
GRANT CONNECT ON DATABASE postgres TO bi_dev;
GRANT USAGE ON SCHEMA salam TO bi_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA salam TO bi_dev;

CREATE USER data_engineer WITH PASSWORD 'dataeng123';
GRANT CONNECT ON DATABASE postgres TO data_engineer;
GRANT USAGE, CREATE ON SCHEMA salam TO data_engineer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA salam TO data_engineer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA salam TO data_engineer;

CREATE USER academic_assistant WITH PASSWORD 'assist123';
GRANT CONNECT ON DATABASE postgres TO academic_assistant;
GRANT USAGE ON SCHEMA salam TO academic_assistant;
GRANT SELECT ON ALL TABLES IN SCHEMA salam TO academic_assistant;
GRANT UPDATE ON salam.mahasiswas TO academic_assistant;

ALTER DEFAULT PRIVILEGES IN SCHEMA salam GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;
ALTER DEFAULT PRIVILEGES IN SCHEMA salam GRANT SELECT ON TABLES TO bi_dev;
ALTER DEFAULT PRIVILEGES IN SCHEMA salam GRANT ALL PRIVILEGES ON TABLES TO data_engineer;

SELECT 'Users created successfully' AS status;
SELECT usename FROM pg_user WHERE usename IN ('backend_dev','bi_dev','data_engineer');
