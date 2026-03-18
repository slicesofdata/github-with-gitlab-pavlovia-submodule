# Usage: ./setup.sh username reponame
#!/bin/bash
# setup.sh
git submodule add https://gitlab.pavlovia.org/\$1/\$2.git submodules/gitlab-pavlovia
git submodule update --init
