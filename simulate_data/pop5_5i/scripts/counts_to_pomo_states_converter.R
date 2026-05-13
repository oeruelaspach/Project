# This script reads a count file and creates a PoMo alignment in the "NaturalNumbers" type that can be uploaded into RevBayes.

# setting the working directory
setwd(getwd())

# install.packages("Rcpp")  
library("Rcpp")

# uploading the function counts_to_pomo_states_converter
sourceCpp("/Users/oerp1/Documents/Pruebas_ahorasi/simul_ibpp_rev_V2/simul1/scripts/weighted_sampled_method.cpp")

# name <- "concatenated_by_sp"
name <- "pop"

count_file <- paste0("countfile.txt")     # count file
n_alleles  <- 4                        # the four nucleotide bases A, C, G and T
N          <- 3                        # virtual population size

alignment <- counts_to_pomo_states_converter(count_file,n_alleles,N)

# writing the PoMo alignment
writeLines(alignment,paste0("./", name, ".txt"))
