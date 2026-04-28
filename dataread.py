import pandas as pd
movies = pd.read_csv("animation_movies_enriched_1878_2029.csv")

# Making a new dataframe for our specific year range:
moviesSortedByYear = movies[(movies["Release_Year"] >= 1925) & (movies["Release_Year"] <= 2025)]


# 1: How have average movie profits in correlation to the number of movies released
# grown over the past 100 years?
movieAvgYearProfit = moviesSortedByYear.groupby(["Release_Year"]).agg({"Box_Office_Million_USD": ["mean"], "Movie_ID": ["sum"]})
movieAvgYearProfit.to_csv("movieAvgYearProfitOutput.csv", index=True)

# 2: Overall, what have the top grossing studios been over
# the past century, per decade?

movieStudiosTop = moviesSortedByYear.nlargest(33, "Box_Office_Million_USD")
movieStudiosTop10 = movieStudiosTop.groupby(["Studio"]).agg({"Box_Office_Million_USD": ["sum"]})
movieStudiosTop10.to_csv("movieTop10GrossingStudios.csv", index=True)

# 3: What are the top 20 grossing movies and how does budget relate to their earnings?
moviesTop100 = moviesSortedByYear.nlargest(100, "Box_Office_Million_USD")
moviesTop100Gross = moviesTop100.groupby(["Movie_ID"]).sum()
moviesTop100Gross.to_csv("Top20GrossingMovies.csv", index=True)

# 4: Are smaller/lesser known studios able to keep up with larger animation 
# studios?