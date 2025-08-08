CREATE TABLE IF NOT EXISTS person_audit (
    created timestamp with time zone DEFAULT current_timestamp NOT NULL,
    type_event CHAR(1) DEFAULT 'I' NOT NULL,
    row_id BIGINT NOT NULL,
    name VARCHAR NOT NULL,
    age INTEGER NOT NULL,
    gender VARCHAR NOT NULL,
    address VARCHAR NOT NULL,
    CONSTRAINT ch_type_event CHECK (type_event IN ('I', 'U', 'D'))
);

COMMENT ON COLUMN person_audit.created IS 'timestamp when a new event has been created. Default value is a current timestamp';
COMMENT ON COLUMN person_audit.type_event IS 'possible values I (insert), D (delete), U (update). Default value is I';
COMMENT ON COLUMN person_audit.row_id IS 'copy of person.id. NOT NULL';
COMMENT ON COLUMN person_audit.name IS 'copy of person.name (no any constraints)';
COMMENT ON COLUMN person_audit.age IS 'copy of person.age (no any constraints)';
COMMENT ON COLUMN person_audit.gender IS 'copy of person.gender (no any constraints)';
COMMENT ON COLUMN person_audit.address IS 'copy of person.address (no any constraints)';

CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit()
RETURNS TRIGGER AS $$
    BEGIN
        IF (TG_OP = 'INSERT') THEN
            INSERT INTO person_audit VALUES (current_timestamp, 'I', new.id, new.name, new.age, new.gender, new.address);
        END IF;
        RETURN NULL;
    END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trg_person_insert_audit AFTER INSERT ON person
    FOR EACH ROW EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO
    person(id, name, age, gender, address)
VALUES
    (10, 'Damir', 22, 'male', 'Irkutsk');

select * from person_audit