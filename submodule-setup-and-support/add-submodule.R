################################################################################
# Script Name: add-submodule.R
# Author: slicesofdata
# GitHub: slicesofdata
# Date Created: 03-18-2026
#
# Purpose: This script adds the gitlab/pavlovia support module in the GH repo.
# 
################################################################################

################################################################################
# define functions
source(here::here("submodule-setup-and-support", "submodule-support-functions.R"))


################################################################################
# do once - create submodule and clone
submodule_add_and_init_gitlab(
  user_name = "", # your username on gitlab/pavlovia
  repo_name = ""  # the project repo name on gitlab/pavlovia
)


################################################################################
# get new data and updates from Gitlab/Pavlovia repo
#submodule_update()


################################################################################
# End of script



