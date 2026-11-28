# BDA400 Assignment 2 dependencies
packages <- c('quantmod','TTR')
missing <- packages[!vapply(packages,requireNamespace,logical(1),quietly=TRUE)]
if(length(missing)) install.packages(missing,repos='https://cloud.r-project.org')
print(sapply(packages,packageVersion))
