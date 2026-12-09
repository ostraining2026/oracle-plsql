create or replace PACKAGE LIB_RUNNER AS 

  -- If you have package level variables. Thet can be declared here... 
  PROCEDURE delete_runner (p_runner_id in number) ;
  PROCEDURE get_runner_stats (p_runner_id IN NUMBER,
                              p_best_position OUT NUMBER,
                              p_race_count OUT NUMBER);
  PROCEDURE update_prize_money (p_race_id IN NUMBER ,p_percentage IN NUMBER);  
  PROCEDURE update_race_date (p_race_id   IN number, p_race_date IN date);
  FUNCTION get_runner_age(p_runner_id NUMBER) RETURN NUMBER;
  FUNCTION get_surface_type (p_race_id IN NUMBER) RETURN VARCHAR2;

END ;