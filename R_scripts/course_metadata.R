# Course details for the documents rendered with R Markdown.
#
# The slide decks read course.yml directly, through Quarto's `metadata-files`.
# R Markdown can't, so the render scripts for the assignments, final project,
# midterms and syllabus source this file and pass the same values to pandoc as
# metadata. Values passed this way override the document's own front matter,
# so those documents leave the fields out and say where they come from.
#
# Used from the project root, by:
#   assignments/render_assignments.R, final/render_final.R,
#   midterm/render_midterm.R, syllabus/render_syllabus.R

# Read course.yml, from the project root

  read_course_info <- function(file = "course.yml") {

    if (!file.exists(file)) {
      stop("course.yml not found. Are you running this from the project root?")
    }

    info <- yaml::read_yaml(file)

    needed <- c("author", "course-code", "course-title")
    missing <- setdiff(needed, names(info))

    if (length(missing) > 0) {
      stop("course.yml is missing: ", paste(missing, collapse = ", "))
    }

    info

  }

# The full course name, as the documents show it: "PCB 6456C / BSC 4933: Biometry"

  course_name <- function(info = read_course_info()) {

    paste0(info[["course-code"]], ": ", info[["course-title"]])

  }

# Turn named values into pandoc arguments, for example
#   course_pandoc_args(subtitle = course_name())
# gives c("--metadata", "subtitle=PCB 6456C / BSC 4933: Biometry")

  course_pandoc_args <- function(...) {

    fields <- c(...)

    as.vector(rbind("--metadata", paste0(names(fields), "=", fields)))

  }
