#joins column values from DF2 to DF1, based on values of another column in DF1
#additionally, z-scores DF2 values

zvalue_join <- function(DF, DF2, id_col = "IDs", val_col = "Value",
                        new_col = "zValue") {
  #create empty new_col in DF
  DF[[new_col]] <- NA
  #matching values
  for (i in seq_along(DF2[[id_col]])) {
    if (DF[[id_col]][i] %in% DF2[[id_col]]) {
      DF[[new_col]] <- DF2[[val_col]][match(DF[[id_col]], DF2[[id_col]])]
    }
    else {
      next
    }
  }
  #z-score the new_col values
  DF[[new_col]] <- as.numeric(DF[[new_col]])
  DF[[new_col]] <- scale(DF[[new_col]])
  #return the DF
  DF
}
