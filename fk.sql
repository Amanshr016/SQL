use bbd;
desc trainees;
desc training_info;
ALTER TABLE training_info
ADD COLUMN t_id INT;
ALTER TABLE training_info  
ADD CONSTRAINT fk_trainees
FOREIGN KEY(t_id)
REFERENCES trainees(t_id);
SHOW KEYS FROM training_info;
desc training_info;

SHOW CREATE TABLE trainees;
SHOW CREATE TABLE training_info;
ALTER TABLE training_info
ADD CONSTRAINT fk1
FOREIGN KEY (t_id)
REFERENCES trainees(id);
SHOW CREATE TABLE training_info;
SHOW KEYS FROM training_info;
