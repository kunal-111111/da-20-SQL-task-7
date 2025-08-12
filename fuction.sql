select * from students

----  new addminsion for 5 th class yes or no 

---- a student should be > 5 then yes or no 

create or replace function new_admision (AGE INT )
RETURNS varchar as $$
  BEGIN
    if age > 5 then 
    return 'eligible(_)';
  else
    return 
   'not_eligible(*)';
   end if;
 END
 $$ LANGUAGE PLPGSQL;

 select * from students

 alter table students rename stud to age

 select name,age,new_admision(age),email from students 













