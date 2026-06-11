import duckdb

conn = duckdb.connect("nhl_warehouse.ddb")

result = conn.execute("""
    SELECT
        COUNT(*)                                            AS total_goals,
        SUM(CASE WHEN x IS NULL THEN 1 ELSE 0 END)         AS goals_missing_coords,
        ROUND(
            SUM(CASE WHEN x IS NULL THEN 1 ELSE 0 END)::FLOAT
            / COUNT(*) * 100, 2
        )                                                   AS pct_missing
    FROM fact_play
    WHERE event = 'Goal'
""").fetchdf()

print("=== 41% Finding - goals missing x/y coordinates ===")
print(result)

result2 = conn.execute("""
    SELECT
        COUNT(*)                                            AS total_shots,
        SUM(CASE WHEN x IS NULL THEN 1 ELSE 0 END)         AS shots_missing_coords,
        ROUND(
            SUM(CASE WHEN x IS NULL THEN 1 ELSE 0 END)::FLOAT
            / COUNT(*) * 100, 2
        )                                                   AS pct_missing
    FROM fact_play
    WHERE event = 'Shot'
""").fetchdf()

print("\n=== Comparison - shots missing x/y coordinates ===")
print(result2)

conn.close()