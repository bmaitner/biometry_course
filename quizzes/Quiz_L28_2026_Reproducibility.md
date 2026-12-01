# Quiz, Lecture 28

Name: ______________________________

1.  From the reading: which of these two lines should go in a script you share
    with someone else? Why?

    ```r
    diamonds <- read.csv("C:/Users/hadley/Documents/r4ds/data/diamonds.csv")
    diamonds <- read.csv("data/diamonds.csv")
    ```
    &nbsp;\
    &nbsp;\
    &nbsp;

2.  From the reading: the book says never to put `install.packages()` in a
    script you share. Why not, and what should the top of the script have
    instead?\
    &nbsp;\
    &nbsp;\
    &nbsp;

3.  From the reading: the book recommends telling RStudio never to save your
    workspace (`.RData`) when you quit. What problem does that prevent?\
    &nbsp;\
    &nbsp;\
    &nbsp;

4.  From last Tuesday: this runs without an error, but every `mean_wing` comes
    out `NA`.

    ```r
    birds |>
      group_by(habitat) |>
      summarise(mean_wing = mean(wing_length))
    ```

    What most likely went wrong, and how would you fix it?\
    &nbsp;\
    &nbsp;\
    &nbsp;
