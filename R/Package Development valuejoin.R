library(devtools) #load devtools from usethis

use_git_config(
  user.name = "Maya",
  user.email = "raomayasurya@gmail.com") #specify user
use_git() #configure a git repository for the project

#create R scripts for descriptions of each package function
use_r("valuejoin")
use_r("zvaluejoin")

load_all()
