import polars as pl
import duckdb

conn = duckdb.connect("nhl_warehouse.ddb")

files = {
    # Core tables (used in your 5 gold marts)
    "raw_game":               "data/raw/game.csv",
    "raw_game_skater_stats":  "data/raw/game_skater_stats.csv",
    "raw_game_teams_stats":   "data/raw/game_teams_stats.csv",
    "raw_game_plays":         "data/raw/game_plays.csv",
    "raw_game_penalties":     "data/raw/game_penalties.csv",
    "raw_player_info":        "data/raw/player_info.csv",
    "raw_team_info":          "data/raw/team_info.csv",

    # Bonus tables (loaded for completeness)
    "raw_game_goals":         "data/raw/game_goals.csv",
    "raw_game_goalie_stats":  "data/raw/game_goalie_stats.csv",
    "raw_game_plays_players": "data/raw/game_plays_players.csv",
    "raw_game_officials":     "data/raw/game_officials.csv",
    "raw_game_scratches":     "data/raw/game_scratches.csv",
    "raw_game_shifts":        "data/raw/game_shifts.csv",
}

for table_name, filepath in files.items():
    print(f"Loading {filepath}...")
    df = pl.read_csv(
        filepath,
        null_values=["NA", "N/A", "", "null"],
        infer_schema_length=10000
    )
    conn.execute(f"CREATE OR REPLACE TABLE {table_name} AS SELECT * FROM df")
    print(f"  ✓ {table_name}: {df.shape[0]:,} rows loaded")

conn.close()
print("\nIngestion complete.")