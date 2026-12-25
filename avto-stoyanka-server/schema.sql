CREATE TABLE IF NOT EXISTS joylar(id int PRIMARY KEY,code text UNIQUE NOT NULL);
INSERT INTO joylar SELECT n,'P-'||lpad(n::text,2,'0') FROM generate_series(1,24)n ON CONFLICT DO NOTHING;
CREATE TABLE IF NOT EXISTS sessiyalar(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,joy_id int NOT NULL REFERENCES joylar(id),raqam varchar(16) NOT NULL,kirish timestamptz DEFAULT now() NOT NULL,chiqish timestamptz,tarif int DEFAULT 3000 NOT NULL,summa int,CHECK(chiqish IS NULL OR chiqish>=kirish));
CREATE UNIQUE INDEX IF NOT EXISTS occupied_place ON sessiyalar(joy_id) WHERE chiqish IS NULL;
CREATE UNIQUE INDEX IF NOT EXISTS active_car ON sessiyalar(raqam) WHERE chiqish IS NULL;