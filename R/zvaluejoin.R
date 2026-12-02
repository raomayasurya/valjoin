
# Insert roxygen skeleton -------------------------------------------------
#' Join a set of z-scored values based on an existing column in DF
#'
#' @param DF original DF where values need to be added
#' @param DF2 second DF (or database) to pull values from
#' @param id_col column in DF determining pattern of values inserted into DF
#' @param val_col column in DF2 containing values of interest
#' @param new_col new column in DF containing joined values from DF2
#'
#'
#' @return A new column in a data frame.
#' @export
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

