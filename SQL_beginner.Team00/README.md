# Team 00 - SQL Bootcamp  
## _Traveling Salesman Problem Implementation_

This team challenge focuses on solving the classic Traveling Salesman Problem using SQL queries.

---

## Exercises

### ✅ Exercise 00 - Classic TSP Solution  
Task: Find cheapest roundtrip tour starting from city 'a'  
Concept: Hamiltonian cycle with minimal cost  
Technique: Recursive path enumeration  
SQL: `WITH RECURSIVE` for path generation  

Expected Output:  
```
 total_cost |      tour       
------------+-----------------
         80 | {a,b,d,c,a}
         80 | {a,c,d,b,a}
```

### ✅ Exercise 01 - Extended TSP Solution  
Task: Include most expensive tours in results  
Concept: Complete cost spectrum analysis  
Technique: Union of min/max cost queries  
SQL: Combine recursive CTEs with UNION  

Expected Output:  
```
 total_cost |      tour       
------------+-----------------
         80 | {a,b,d,c,a} 
         80 | {a,c,d,b,a}
         ...
         95 | {a,b,c,d,a}
         95 | {a,d,c,b,a}
```
