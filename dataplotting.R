library(ggplot2)
options(scipen=999)

x = read.table('movieAvgYearProfitOutput.csv', 
		sep=',',
            header=FALSE,
            skip=3,
            col.names=c('ReleaseYear','AvgBoxOfficeGross','NumMoviesReleased'),
            colClasses =c('numeric', 'numeric', 'numeric'),
            blank.lines.skip=TRUE,
            comment.char=";")
head(x)

x_table = ggplot(x, aes(x=ReleaseYear,y=NumMoviesReleased)) +
    geom_bar(stat="identity") +
    xlab("Release Year") + 
    ylab("Num. Movies Released") + 
    ggtitle("Number of Movies Released each year")  +   
    scale_x_continuous(breaks=seq(1925.0, 2025.0, 10)) +   
    scale_y_continuous(breaks=seq(0, 25000000, 1000000))
x_table

x2_table = ggplot(x, aes(x=ReleaseYear,y=AvgBoxOfficeGross)) +
    geom_bar(stat="identity") +
    xlab("Release Year") + 
    ylab("Avg. Box Office Gross") + 
    ggtitle("Avg. Movie Gross per Year (per million)")  +   
    scale_x_continuous(breaks=seq(1925.0, 2025.0, 10))  +   
    scale_y_continuous(breaks=seq(0, 350, 10))
x2_table

y = read.table('movieTop10GrossingStudios.csv', 
		sep=',',
            header=FALSE,
            skip=3,
            col.names=c('Studio','AvgBoxOfficeGross'),
            colClasses =c('character', 'numeric'),
            blank.lines.skip=TRUE,
            comment.char=";")
y