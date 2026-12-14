--1
SELECT cname
FROM 
	cust JOIN sal
	USING(snum);

--2
SELECT rating, cname
FROM cust
WHERE city = 'San Jose';

--3
SELECT DISTINCT snum
FROM ord;

--4
SELECT sname
FROM sal
WHERE city = 'London' AND comm > 0.11;

--5
SELECT *
FROM cust
WHERE city <> 'Rome' AND rating <= 200;

--6
SELECT onum
FROM ord
WHERE odate IN ('1990-10-4', '1990-10-6');

--7
SELECT * 
FROM sal
WHERE sname LIKE '%e%';

--8
SELECT SUM(amt)
FROM ord
WHERE odate = '1990-10-03';

--9
SELECT onum, snum, amt
FROM ord
GROUP BY snum, onum
HAVING amt IN (
	SELECT MAX(amt)
	FROM ord
	GROUP BY snum);

--10
SELECT cname
FROM cust
WHERE cname LIKE '%s'
ORDER BY cname 
LIMIT 1;

--11
SELECT onum, amt * 0.8 AS euro, sname, amt * 0.8 * comm AS sum_comm
FROM 
	ord JOIN sal
	USING(snum)
WHERE EXTRACT (MONTH FROM odate) = 10 AND
	EXTRACT (DAY FROM odate) = 3; 

--12
SELECT ord.snum, sname
FROM 
	sal JOIN ord
	USING(snum)
GROUP BY ord.snum, sname
HAVING COUNT(*) >= 2;

--13
SELECT sname, SUM(onum) AS sum_onum, SUM(amt * comm) AS sum_comm
FROM 
	ord JOIN sal
	USING(snum)
WHERE EXTRACT (MONTH FROM odate) < 10 OR
	(EXTRACT (MONTH FROM odate) = 10 AND EXTRACT(DAY FROM odate) < 5)
GROUP BY sname
ORDER BY sname;

--14
SELECT onum, amt, sname, cname
FROM
	sal s JOIN cust c
	USING(snum)
	JOIN ord o
	USING(cnum)
WHERE s.city = c.city;

--15


--16
SELECT cname 
FROM 
	cust c JOIN sal s
	USING(snum)
WHERE comm < 0.13;

--17
SELECT cname, rating * 2 AS rating
FROM cust;
