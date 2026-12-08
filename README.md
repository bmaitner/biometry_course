# Overview

This repo contains materials related to a statistical ecology course I'm teaching. The course is based on Ben Bolker's Ecological Models and Data in R textbook (ISBN: 978-0691125220), and so the organization and topics covered are largely taken from that source. Code here is licensed under an MIT license and content I've written is CC-BY, but some material isn't mine to license — see [Licensing and reuse](#licensing-and-reuse) below.

**The lecture slides are online at <https://bmaitner.github.io/biometry_course/>**, along with the exercise solutions and supplements. The site is rebuilt from this repository whenever a deck changes.

[![DOI](https://zenodo.org/badge/github/1285196377.svg)](https://doi.org/10.5281/zenodo.24987918)

Several scripts load data over the network, some of them through `tinyurl.com` short links. Those links and what they point to are documented in [data/short_links.md](data/short_links.md).

Planned changes to the course are tracked in [course_notes.md](course_notes.md), and changes already made are listed in [CHANGELOG.md](CHANGELOG.md).

## Adapting this course

You're welcome to fork this repository and teach from it (see [Licensing and reuse](#licensing-and-reuse)). The most important things to change, in order:

1. **[course.yml](course.yml): your name, the course code, the course title and your institution.** Every slide deck, the website's front page, and the titles of the syllabus, assignments, final project and midterms read these from this one file. After editing it, re-render everything, because the committed HTML and Word files are what students get (the site serves the committed decks rather than rebuilding them). From the repository root:

   ```bash
   for f in lectures/*.qmd; do quarto render "$f" --to revealjs; done
   for f in supplements/*.qmd; do quarto render "$f" --to revealjs; quarto render "$f" --to html; done
   for f in syllabus/render_syllabus.R assignments/render_assignments.R final/render_final.R midterm/render_midterm.R; do Rscript "$f"; done
   ```

2. **The syllabus, [syllabus/syllabus.md](syllabus/syllabus.md):** instructor and contact details, meeting times and room, the schedule and its dates, grading, and the university policies and branding (`syllabus/images/`). Its title and author come from `course.yml`, but the course name and instructor in its opening lines and table are written out. Render it with `syllabus/render_syllabus.R`.

3. **Lecture 1's "Syllabus: basic stuff" slide** (`lectures/Lecture_01_course_introduction.qmd`): room, office, office hours and email are written out there.

4. **Dates and logistics inside the decks:** the course evaluation reminders at the start of Lectures 27 to 29, the final presentation dates in Lectures 26 and 29, and the mentions of Canvas and USF email.

5. **The website, [site/_quarto.yml](site/_quarto.yml):** `site-url`, `repo-url`, the site title and the GitHub links. To publish it, set Settings > Pages > Source to "GitHub Actions" in your fork.

6. **Credit and citation:** the copyright line in [LICENSE](LICENSE), the Zenodo DOI badge above, and the maintainer in `biometrydata/DESCRIPTION`.

Two things that keep working without changes, but that you may want to repoint:

* **Data links.** The decks and scripts load data from this repository's GitHub URLs (`github.com/bmaitner/biometry_course/raw/...`), and three `tinyurl.com` short links point there too ([data/short_links.md](data/short_links.md)). They work as long as this repository is public. If you change the data, replace `bmaitner/biometry_course` with your fork's path; the short links can only be changed by making your own.

* **This offering's history.** [course_notes.md](course_notes.md) and [CHANGELOG.md](CHANGELOG.md) record how this course was taught and changed. Keep them as a record or clear them for your own.

Quiz and exam answer keys are not in the repository (`*_key.md` is gitignored), so you'll need to write your own.

## Useful Links

R for Data Science

* https://r4ds.hadley.nz/ 

RStudio Keyboard Shortcuts

* https://support.posit.co/hc/en-us/articles/200711853-Keyboard-Shortcuts-in-the-RStudio-IDE

ggplot2 cheat sheet

* https://rstudio.github.io/cheatsheets/html/data-visualization.html 

## General Science Resources

BES Better Science Guides

* https://www.britishecologicalsociety.org/content/better-science-guides

Scientific Writing

* Turbek, S.P., Chock, T.M., Donahue, K., Havrilla, C.A., Oliverio, A.M., Polutchko, S.K., Shoemaker, L.G. and Vimercati, L. (2016). Scientific Writing Made Easy: A Step-by-Step Guide to Undergraduate Writing in the Biological Sciences. *Bulletin of the Ecological Society of America* 97: 417-426. <https://doi.org/10.1002/bes2.1258>

* Sayer, E.J. (2019). The essentials of effective scientific writing – A revised alternative guide for authors. *Functional Ecology* 33: 1576-1579. <https://doi.org/10.1111/1365-2435.13391>

## Places to look for data

Bird Population data

  * Breeding Bird Survey <https://doi.org/10.5066/P97WAZE5>, see also the BBS Assistant R package at <https://github.com/trashbirdecology/bbsAssistant>, subset of data available in the "data/BBS" folder here.
  
  * Christmas Bird Count <https://www.audubon.org/community-science/christmas-bird-count/access-christmas-bird-count-results>

Climate Data
  
  * CHELSA <https://chelsa-climate.org/>, see also the R package ClimDatDownloadR <https://github.com/HelgeJentsch/ClimDatDownloadR>

  * BIOCLIM/Worldclim <https://www.worldclim.org/data/bioclim.html>, see also the R package geodata <https://cran.r-project.org/package=geodata>
  
Coral Populations, Biodiversity

  * NOAA National Coral Reef Monitoring Program <https://obis.org/dataset/28ec3ad1-8499-452c-b402-533ebb985fdb>, subset of data available in the "data/Coral" folder here. 

Deep Sea Species

  * OBIS Deep Sea <https://obis.org/node/6f3223e3-50a6-4ba5-b02c-0037ae3863ce>

  * WORDSS <https://marinespecies.org/deepsea/>
  
  * Deep Sea Megabenthos samples <https://doi.org/10.1594/PANGAEA.946727>, data available in the folder "data/Deep_sea_megabenthos" here.
  
Reef Fish Data

  * NOAA National Coral Reef Monitoring Program reef fish surveys of the Florida Reef Tract <https://doi.org/10.7289/v52n50ks>, curated subset available in the folder "data/Reef_fish" here. Licensed CC0.
  * Reef Life Survey, global reef fish transects <https://reeflifesurvey.com/survey-data/>, also served through GBIF and the AODN portal.

Landcover Data

  * US: NLCD <https://www.mrlc.gov/>

  * Global: MODIS Landcover <https://doi.org/10.5067/MODIS/MCD12Q1.061>

Mangrove Biodiversity

  * Data available from the study <https://doi.org/10.1073/pnas.2016913118>, data available in the folder "data/Mangroves" here.
  
Marine Microorganisms

  * The Tara data may be useful <https://doi.org/10.1038/sdata.2015.23>, data available in the folder "data/Marine_microorganisms" here.

Movement Data

  * Movebank <https://datarepository.movebank.org/home>, see also the move2 R package <https://cran.r-project.org/package=move2>.
  
  * Data available from the study <https://doi.org/10.5061/dryad.51c59zwkg>, data available in the folder "data/Deer_movement" here.

Plant Datasets (include species, abundances, traits, environment, etc.)

  * Plant traits and associated ecological data from global change experiments and climate gradients in Norway <https://doi.org/10.1038/s41597-025-05509-4>
  
  * Plant trait and vegetation data along a 1,314 m elevation gradient with fire history in Puna grasslands, Perú <https://doi.org/10.1038/s41597-024-02980-3>
  
  * Plant traits and associated data from a warming experiment, a seabird colony, and along elevation in Svalbard <https://doi.org/10.1038/s41597-023-02467-7>
  
  * Plant traits and vegetation data from climate warming experiments along an 1100 m elevation gradient in China <https://www.nature.com/articles/s41597-020-0529-0>

Trait data

  * Open Traits <https://opentraits.org/>

## Licensing and reuse

Code in this repo is licensed under an MIT license (see [LICENSE](LICENSE)). Other content I've written — slides, syllabus, notes — should be considered CC-BY.

Some of what's here isn't mine to license, and the CC-BY grant does not extend to it:

* **Datasets and images** may carry their own licenses. Each folder in `data/` has a README recording where that data came from and how it's licensed.

* **Material adapted from the course textbook.** The lectures follow the organization of Bolker's *Ecological Models and Data in R*, and some slides adapt tables, examples, and figures from it in order to teach from it. That material remains the copyright of the author and publisher. It is reproduced here for nonprofit educational use, and is not covered by the CC-BY grant above.

If you'd like to reuse something and it isn't clear which of these it falls under, ask me.
