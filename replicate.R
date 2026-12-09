# Reproduces every number on the "Where do Americanists get their PhDs?" page.
# Base R only. Run from this folder: Rscript replicate.R

fac  <- read.csv("data/faculty.csv", stringsAsFactors = FALSE)
dept <- read.csv("data/departments.csv", stringsAsFactors = FALSE)

TOP20 <- 18  # with ties, US News ranks 1-18 are the top 20
TOP50 <- 48  # and ranks 1-48 are the top 50

# A PhD program's rank is its department's rank; unranked or foreign = NA
fac$dept_rank <- dept$rank[match(fac$school, dept$school)]
fac$phd_rank  <- dept$rank[match(fac$phd, dept$university)]
known <- fac[fac$status == "confirmed", ]

shares <- function(phd, phd_rank) {
  c(n          = length(phd),
    top20_phd  = mean(!is.na(phd_rank) & phd_rank <= TOP20),
    top5_share = sum(head(sort(table(phd), decreasing = TRUE), 5)) / length(phd))
}
tier <- function(d, hi) d[!is.na(d$dept_rank) & d$dept_rank <= hi, ]

cat("Professors:", nrow(fac), "| confirmed PhD:", nrow(known), "\n")
print(table(fac$confidence))
print(round(rbind(all   = shares(known$phd, known$phd_rank),
                  top50 = with(tier(known, TOP50), shares(phd, phd_rank)),
                  top20 = with(tier(known, TOP20), shares(phd, phd_rank))), 3))
print(head(sort(table(known$phd), decreasing = TRUE), 15))  # feeder chart

# Share with a PhD from outside the top 20, by PhD cohort (all departments)
cohort <- cut(known$year, c(-Inf, 1999, 2009, 2014, 2019, Inf),
              c("before 2000", "2000-09", "2010-14", "2015-19", "2020 or later"))
print(round(tapply(is.na(known$phd_rank) | known$phd_rank > TOP20, cohort, mean), 3))

# Cross-check against Jepson and Hatemi (2025), all subfields.
# Download PhDMatters011025.csv (original CSV format) from their Dataverse
# replication files into data/; it is not redistributed here.
jh_file <- "data/PhDMatters011025.csv"
if (file.exists(jh_file)) {
  jh <- read.csv(jh_file, stringsAsFactors = FALSE, fileEncoding = "UTF-8-BOM")
  jh$dept_rank <- dept$rank[match(jh$InstitutionName, dept$jh_name)]
  jh$phd_rank  <- dept$rank[match(jh$PHDEarnedfrom, dept$jh_name)]
  print(round(rbind(jh_all   = shares(jh$PHDEarnedfrom, jh$phd_rank),
                    jh_top50 = with(tier(jh, TOP50), shares(PHDEarnedfrom, phd_rank))), 3))
}
