# R Project with Pavlovia/GitLab Submodule Support

This repository template provides integrated support for managing [Pavlovia](https://pavlovia.org/) (GitLab) projects as Git submodules within your R workflow. This allows you to version-control your R analysis code on GitHub while maintaining a direct link to your PsychoPy experiments or stimuli hosted on Pavlovia.

## Overview

- **GitHub**: Hosts your R analysis code, data processing scripts, and documentation
- **Pavlovia/GitLab**: Hosts your PsychoPy experiments, stimuli, or task code
- **Submodule**: Creates a live link between the two projects, allowing you to pull updates from Pavlovia directly into your R project

## Prerequisites

Before using this template, you need:

1. **A Pavlovia/GitLab account** with access to the repository you want to link
2. **A Personal Access Token** from https://gitlab.pavlovia.org with `read_repository` scope
3. **R packages**: `{usethis}`, `{gert}` and `{gitcreds}`
4. **Recommended**: Git-Bash (for Windows users)

### 1. Obtain Your Pavlovia Token

1. Log in to [gitlab.pavlovia.org](https://gitlab.pavlovia.org)
2. Go to **User Settings** > **Access Tokens** (or **Personal Access Tokens**)
3. Create a new token:

<!--   - **Name**: `r-project-access`-->
- **Scopes**: Check `read_repository` (and `write_repository` if you need to push changes back)
- **Expiration**: Set duraton as desired

4. **Copy the token** (you won't see it again)

### 2. Configure Credentials in R

```bash
# Install required packages if needed
install.packages(c("usethis", "gert", "gitcreds"))

# Set your credentials for gitlab.pavlovia.org
gitcreds::gitcreds_set(url = "https://gitlab.pavlovia.org")
```

When prompted, paste your Personal Access Token (not your password).

### 3. Verify Configuration with Gitlab/Pavlovia

Test that your credentials work. If successful, commit hashes will be returned without authentication errors. If this fails, ensure your token from Gitlab/Pavlovia is for your user account (though repo level should also work) and repeat the token process.

At the Git Terminal:

```bash
git ls-remote https://gitlab.pavlovia.org/<user_name>/<repo_name>.git
```

Or using R code:

```bash
system("git ls-remote https://gitlab.pavlovia.org/<user_name>/<repo_name>.git")
```

## Initial Setup (After Using Template)

Once you have created a new repository from this template:

### Add the Gitlab/Pavlovia Submodule

Define functions and submodule using `add_pavlovia_submodule()` by providing your Pavlovia username and repository name:

```bash
# Define the relevant functions
source("submodule-setup-and-support/add-submodule.R")

# Add the Gitlab/Pavlovia repo as a submodule
add_pavlovia_submodule(
   user_name = "pavlovia_username", 
   repo_name = "experiment_name"
   )
```

This will:

- Add the `gitlab-pavlovia` repository as a sub-directory of `submodules/`
- Initialize and clone the Gitlab/Pavlovia repository
- Create and commit the necessary `.gitmodules` configuration
- Optionally, commit the `submodules/gitlab-pavlovia` submodule (ignored in `.gitigore` by default)


# Ongoing Workflow

When you need to update the Pavlovia experiment data, use `submodule_update()` to pull and optionally commit the changes

```bash
# Define the relevant functions (recommended to build into data analysis workflow)
source("submodule-setup-and-support/submodule-update.R")

# Pull changes from Gitlab/Pavlovia repo
submodule_update()
```

This function will:

- Checkout the `master` branch (Pavlovia's default) in the submodule
- Pull changes
- Optionally, add, commit, and push the `submodules/gitlab-pavlovia` submodule to the parent repository on GitHub
