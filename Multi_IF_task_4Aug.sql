CREATE OR REPLACE FUNCTION checkExperienceLevel(years INT)
RETURNS VARCHAR AS $$
BEGIN
    IF years < 1 THEN
        RETURN 'Intern';
    ELSIF years >= 1 AND years <= 3 THEN
        RETURN 'Junior';
    ELSIF years >= 4 AND years <= 6 THEN
        RETURN 'Mid-Level';
    ELSIF years >= 7 AND years <= 10 THEN
        RETURN 'Senior';
    ELSE
        RETURN 'Principal';
    END IF;
END;
$$ LANGUAGE plpgsql;

select checkExperienceLevel(5)