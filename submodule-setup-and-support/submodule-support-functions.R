################################################################################
# Script Name: submodule-support-functions.R
# Author: slicesofdata
# GitHub: slicesofdata
# Date Created: 03-18-2026
#
# Purpose: These functions allow for building a submodule for the 
# gitlab/pavlovia repo inside this GH repo.

################################################################################
# libraries
library(gert)

################################################################################
# gitlab submodule repo management
# equivalent to: git submodule add + update --init
# adds the submodule in the GH repo and initializes it (clones) 

submodule_add_and_init_gitlab <- function(
    user_name, 
    repo_name, 
    add_and_push = TRUE,
    submod_dir = "submodules/gitlab-pavlovia") {
  
  #if (!is.null(user_name) & !is.null(repo_name)) { 
  
  gitlab_url <- sprintf("https://gitlab.pavlovia.org/%s/%s.git", 
                        user_name, 
                        repo_name
                        )
  
  # Add submodule (creates .gitmodules entry)
  message("Adding submodule entry...")
  #system(paste("git submodule add", gitlab_url, "vsubmodules/gitlab-pavlovia"))
  gert::git_submodule_add(url = gitlab_url, path = submod_dir)
  
  # Initialize and clone (equivalent to submodule update --init)
  message("Initializing and cloning Pavlovia/Gitlab repo...")
  system(paste("git submodule update --init"))
  # use this is error #system(paste("git submodule update --init", gitlab_url))

  #gert::git_submodule_init(submodule = submod_dir)
  #gert::git_clone(url = url, path = submod_dir) 
  #} else {
  #  warning("Missing user_name and/or repo_name. Fix and retry.")
  #}
  
  # if wanting to push changes too
  if (add_and_push) {
    # stage dir
    gert::git_add(submod_dir)
  
    # commit and push
    gert::git_commit("added feature: initial submodule")
    gert::git_push()
  }
}

# Usage: add_gitlab_submodule("username", "reponame")


######################################################
######################################################

# function to pull changes from gitab submodule
# pushes to GH repo if desired
submodule_update <- function(add_and_push = FALSE) {
  
  # verify git
  if (!dir.exists(".git")) stop("Not in git repo root")
  
  submodule = "submodules/gitlab-pavlovia"
  
  if (!dir.exists(here::here(submodule))) stop("No submodule.")

  # Checkout branch
  gert::git_branch_checkout("master", repo = submodule)

  # pull changes from submodule
  gert::git_pull(repo = submodule)
  
  # add the .gitmodules
  gert::git_add(".gitmodules")
  gert::git_commit("chore: update submodule")
  gert::git_push()

  # if wanting to push changes from the Gitlab/Pavlovia repo to0 
  if (add_and_push) {
    
    # stage the reference change in parent repo
    gert::git_add(submodule)

    # commit and push
    gert::git_commit("chore: update submodule")
    gert::git_push()
  }
}

