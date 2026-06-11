import polars as pl

files = [
    'game', 'game_goalie_stats', 'game_goals', 'game_officials',
    'game_penalties', 'game_plays', 'game_plays_players', 'game_scratches',
    'game_shifts', 'game_skater_stats', 'game_teams_stats',
    'player_info', 'team_info'
]

for f in files:
    print(f"\n=== {f} ===")
    df = pl.read_csv(
        f'data/raw/{f}.csv',
        n_rows=3,
        null_values=["NA", "N/A", "", "null"],
        infer_schema_length=10000
    )
    print(f"Columns: {df.columns}")
    print(df)