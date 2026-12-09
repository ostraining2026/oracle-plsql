create or replace PACKAGE BODY LIB_RUNNER AS

  PROCEDURE delete_runner (p_runner_id in number)  AS
  BEGIN
    -- First delete dependent records from race_results table
    DELETE FROM race_results
    WHERE runner_id = p_runner_id;

    -- Then delete from parent table (Runners)
    DELETE FROM runners
    WHERE runner_id = p_runner_id;

    COMMIT;

  EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
  END delete_runner;

  PROCEDURE get_runner_stats (p_runner_id IN NUMBER,
                              p_best_position OUT NUMBER,
                              p_race_count OUT NUMBER) AS
  BEGIN
   SELECT MIN(position),COUNT(*)
   INTO p_best_position, p_race_count
   FROM race_results
   WHERE runner_id =p_runner_id;
  END get_runner_stats;

  PROCEDURE update_prize_money (p_race_id IN NUMBER ,p_percentage IN NUMBER) AS
  BEGIN
    UPDATE races
    SET prize_money = prize_money + (prize_money * p_percentage / 100)
    WHERE race_id = p_race_id;

    COMMIT;
  END update_prize_money;

  PROCEDURE update_race_date (p_race_id   IN number, p_race_date IN date) AS
      v_count NUMBER;
  BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM race_results
    WHERE race_id = p_race_id;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003,'Race date cannot be changed because results already exist');
    END IF;

    -- Update race date
    UPDATE races
    SET race_date = p_race_date
    WHERE race_id = p_race_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002,'No race found for the passed race_id');
    END IF;

    COMMIT;
  EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
  END update_race_date;

  FUNCTION  get_runner_age(p_runner_id NUMBER) RETURN NUMBER AS
       v_age NUMBER;
  BEGIN
   SELECT TRUNC(MONTHS_BETWEEN(SYSDATE, birth_date) / 12)
   INTO v_age
   FROM runners
   WHERE runner_id = p_runner_id;

   RETURN v_age;

  EXCEPTION
   WHEN NO_DATA_FOUND THEN
   -- If runner_id does not exist
      RETURN NULL; 
  END get_runner_age;

  FUNCTION  get_surface_type (p_race_id IN NUMBER) RETURN VARCHAR2 AS
    v_surface_type VARCHAR2(100);

  BEGIN

    SELECT UPPER(surface_type)
    INTO v_surface_type
    FROM races
    WHERE race_id = p_race_id;

    RETURN v_surface_type;

  EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Race ID not found';
  END get_surface_type;

END LIB_RUNNER;