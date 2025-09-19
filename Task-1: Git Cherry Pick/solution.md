Que. What is Git Cherry-Pick?
Solution: git cherry-pick is a Git command used to apply a single commit (or a range of commits) from one branch onto another — without merging the entire branch. 

Why Use It?
Imagine you're working on a long-running feature branch (feature) with many commits, but you only want to take one specific commit (e.g., a bug fix or a file update) and bring it into the master branch now — without merging everything else from feature.
That's exactly what cherry-pick is for.

✂️ "Cherry-picking" a specific change from one branch
🍒 ...and "pasting" it into another branch.

Steps to Solve the task:
1. Checkout to the master branch:
git checkout master

2. Find the commit hash of the commit with message Update info.txt in the feature branch:
git log feature

3. Look for the commit with the message:  Update info.txt

4. Copy the commit hash : e.g., abc1234

5. Cherry-pick the commit onto master:
git cherry-pick <commit-hash>
Replace <commit-hash> with the actual hash you copied, e.g.: git cherry-pick abc1234

6. Resolve any conflicts if they occur during cherry-pick. Once resolved:
git add .
git cherry-pick --continue

7. Push the Changes to the master branch
git push origin master

You can use the script as well for the same.