/**Query to examine correlation between average fitness metrics and age along with gender**/
/**Very Male Dominant, Age has no correlation -> Older people reporting high average calories burned and daily steps**/
SELECT age, gender, health_condition, ROUND(AVG(calories_burned), 2) AS avg_calories_burned,
ROUND(AVG(daily_steps), 2) AS avg_daily_steps
FROM health_fitness_data
GROUP BY participant_id
ORDER BY avg_calories_burned DESC;

/**Query to find most common activity for exercising and fitness -> Yoga and Weight Training are most popular**/
SELECT activity_type, COUNT(activity_type) AS count
FROM health_fitness_data
GROUP BY activity_type
ORDER BY count DESC;

/**Percentage that people exercise in a year -> relationship with stress levels**/	
SELECT COUNT(participant_id) AS num_days, 
SUM(duration_mins) AS total_mins, 
ROUND((((100 * COUNT(participant_id)) / 365)), 1) AS exercise_frequency_pct, 
ROUND(AVG(stress_level), 1) AS avg_stress_level
FROM health_fitness_data
GROUP BY participant_id
ORDER BY avg_stress_level ASC;

/**Hours sleep vs stress levels**/
SELECT age, ROUND(AVG(hours_sleep), 2) as avg_hours_sleep,
	CASE
		WHEN stress_level > 8 THEN "High"
		WHEN stress_level <= 8 AND stress_level > 3 THEN "Medium"
		WHEN stress_level <= 3 THEN "Low"
	END AS stress_levels
FROM health_fitness_data
GROUP BY participant_id
ORDER BY avg_hours_sleep DESC;

/**Query to find calories burned in relatioon to time playing basketball**/
SELECT activity_type, ROUND(AVG(calories_burned), 1) as avg_calories_burned, ROUND(AVG(duration_mins), 1) AS avg_duration_mins
FROM health_fitness_data
WHERE activity_type = "Basketball";

/**Top 5 calories burned for each activity type in comparison with age**/
SELECT r.activity_type, r.calories_burned, r.calories_burned_rank, r.age,
CASE
	WHEN LEAD(age) OVER(PARTITION BY activity_type ORDER BY calories_burned DESC) IS NULL THEN "N/A"
	WHEN r.age > LEAD(age) OVER(PARTITION BY activity_type ORDER BY calories_burned DESC) THEN "Older than next participant"
	WHEN r.age < LEAD(age) OVER(PARTITION BY activity_type ORDER BY calories_burned DESC) THEN "Younger than next participant"
	ELSE  "Same age"
END AS next_participant_age
 FROM (
	SELECT h.activity_type, h.calories_burned, h.age,
	dense_rank() OVER (PARTITION BY activity_type ORDER BY calories_burned DESC) AS calories_burned_rank
	FROM health_fitness_data h
	) r
WHERE calories_burned_rank < 6;

/**Participant id 1916 has the highest average calories burned per day**/
SELECT participant_id, ROUND(AVG(calories_burned)) AS avg_calories_burned
FROM health_fitness_data
GROUP BY participant_id
ORDER BY avg_calories_burned DESC;


SELECT c.date, c.activity_type, c.calories_burned, c.avg_calories_burned,
CASE
	WHEN calories_burned > avg_calories_burned THEN "Burned more calories than average"
	WHEN calories_burned < avg_calories_burned THEN "Burned less calories than average"
	ELSE "Burned same calories as average"
END AS avg_calories_comparison
FROM (
	SELECT date, activity_type, calories_burned, 
	ROUND(AVG(calories_burned) OVER(), 2) AS avg_calories_burned
	FROM health_fitness_data
	WHERE participant_id = 1916
	ORDER BY date ASC
) c;