survey <- data.frame(
  Customer_ID     = c(1,2,3,4,5,6,7,8,9,10,11,12,5),
  Age             = c(25,34,NA,45,29,52,38,NA,41,23,31,47,29),
  Gender          = c("M","F","F","M","F","M",NA,"F","M","F","M","F","F"),
  Purchase_Amount = c(1200,850,NA,2300,640,1800,950,1500,NA,430,1100,2000,640),
  Rating          = c(4,5,3,4,2,5,4,3,4,NA,5,4,2)
)
cat("Raw survey data:\n"); print(survey)

write.csv(survey, "survey_raw.csv", row.names = FALSE)
raw <- read.csv("survey_raw.csv")
cat("\nData imported from CSV:\n"); print(head(raw)); str(raw)

cat("\nMissing values per column:\n"); print(colSums(is.na(raw)))

dropped <- na.omit(raw)
cat("\nRows before:", nrow(raw), "| after na.omit():", nrow(dropped), "\n")

imputed <- raw
imputed$Age[is.na(imputed$Age)] <- round(mean(imputed$Age, na.rm = TRUE))
imputed$Purchase_Amount[is.na(imputed$Purchase_Amount)] <- median(imputed$Purchase_Amount, na.rm = TRUE)
imputed$Rating[is.na(imputed$Rating)] <- median(imputed$Rating, na.rm = TRUE)
imputed$Gender[is.na(imputed$Gender)] <- names(which.max(table(imputed$Gender)))
cat("Missing values after imputation:", sum(is.na(imputed)), "\n")

cat("\nDuplicate rows found:", sum(duplicated(imputed)), "\n")
clean <- imputed[!duplicated(imputed), ]
cat("Rows after removing duplicates:", nrow(clean), "\n")

clean$Gender <- factor(clean$Gender, levels = c("F","M"))
clean$Rating <- factor(clean$Rating, levels = 1:5, ordered = TRUE)
str(clean)

write.csv(clean, "survey_clean.csv", row.names = FALSE)
cat("\nCleaned data saved to survey_clean.csv\n")
print(summary(clean))