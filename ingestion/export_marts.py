import duckdb

conn = duckdb.connect("nhl_warehouse.ddb")

marts = [
    "mart_player_season",
    "mart_shot_zones",
    "mart_penalty_cost",
    "mart_venue_advantage",
    "mart_team_trajectory",
]

for mart in marts:
    df = conn.execute(f"SELECT * FROM {mart}").fetchdf()
    df.to_csv(f"data/exports/{mart}.csv", index=False)
    print(f"Exported {mart}: {len(df):,} rows")

conn.close()