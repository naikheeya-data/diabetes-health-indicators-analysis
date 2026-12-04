FROM rocker/verse:4.6.1 AS base

RUN mkdir -p /home/rstudio/project
WORKDIR /home/rstudio/project

RUN apt-get update && apt-get install -y --no-install-recommends \
    libharfbuzz-dev \
    libfribidi-dev \
    libfreetype6-dev \
    libfontconfig1-dev \
    libpng-dev \
    libjpeg-dev \
    libtiff5-dev \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p renv
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir -p renv/.cache
ENV RENV_PATHS_CACHE=renv/.cache

RUN Rscript -e "renv::restore(prompt = FALSE)"

###### DO NOT EDIT STAGE 1 BUILD LINES ABOVE ######

FROM rocker/verse:4.6.1

RUN mkdir -p /home/rstudio/project
WORKDIR /home/rstudio/project

RUN apt-get update && apt-get install -y --no-install-recommends \
    libharfbuzz-dev \
    libfribidi-dev \
    libfreetype6-dev \
    libfontconfig1-dev \
    libpng-dev \
    libjpeg-dev \
    libtiff5-dev \
    texlive-latex-base \
    texlive-latex-recommended \
    texlive-latex-extra \
    texlive-plain-generic \
    lmodern \
    && rm -rf /var/lib/apt/lists/*

COPY --from=base /home/rstudio/project .

# Copy the diabetes project files
COPY diabetes_project.Rmd diabetes_project.Rmd
COPY Makefile Makefile
COPY R/ R/
COPY data/ data/

# Create the folder where the generated report will be saved
RUN mkdir -p report

# Render the PDF and save it in the mounted report folder
ENTRYPOINT ["Rscript", "-e", "rmarkdown::render('diabetes_project.Rmd', output_file = 'diabetes_project.pdf', output_dir = 'report', output_format = 'pdf_document')"]


