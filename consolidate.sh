# Loop through all matching repos and merge each into a subfolder
for repo in $(gh repo list fredchan23 --json name --jq '.[] | .name' | grep '^6m'); do
    git remote add $repo https://github.com/fredchan23/$repo.git
    git fetch $repo
    git merge -s ours --no-commit --allow-unrelated-histories $repo/main
    git read-tree --prefix=$repo/ -u $repo/main
    git commit -m "merge $repo into $repo/"
    git remote remove $repo
done
