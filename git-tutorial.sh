# Etap główny
# Wprowadzenie 1-4
#1
git commit
git commit
#2
git branch bugFix
git checkout bugFix
#3
git branch bugFix
git checkout bugFix
git commit
git checkout main
git commit
git merge bugFix
#4
git checkout -b bugFix
git commit
git checkout main
git commit
git checkout bugFix
git rebase main

# Rozkręcenie 1-4
#1
git checkout C4
#2
git checkout bugFix^
#3
git checkout HEAD^
git branch -f bugFix HEAD^
git branch -f main C6
#4
git reset C1
git checkout pushed
git revert C2

# Przenoszenie pracy 1-2
#1
git cherry-pick C3 C4 C7
#2
git rebase -i overHere
#kolejność: C3, C5, C4 usunąć C2

#Po trochu wszystkiego 1-5
#1
git checkout main
git cherry-pick C4
#2
git rebase -i caption~2 --aboveAll #C3 C2
git commit --amend
git rebase -i caption~2 --aboveAll #C2 C3
git branch -f main caption
#3
git checkout main
git cherry-pick C2
git commit --amend
git cherry-pick C3
#4
git tag v0 C1
git tag v1 C2
git checkout C2
#5
git commit

#Tematy zaawansowane 1-3
#1
git rebase main bugFix
git rebase bugFix side
git rebase side another
git rebase another main
#2
git branch bugWork main~^2~
#3
git checkout one
git cherry-pick C4 C3 C2
git checkout two
git cherry-pick C5 C4 C3 C2
git branch -f three C2

#Etap zdalny
#Push & Pull -- Zdalne repozytoria 1-8
#1
git clone
#2
git commit
git checkout o/main
git commit
#3
git fetch
#4
git pull
#5
git clone
git fakeTeamwork main 2
git commit
git pull
#6
git commit
git commit
git push
#7
git clone
git fakeTeamwork
git commit
git pull --rebase
git push
#8
git reset --hard o/main
git checkout -b feature C2
git push

#Do źródła i dalej -- zaawansowane zdalne repozytoria 1-8
#1
git rebase side1 side2
git rebase side2 side3
git rebase side3 main
git pull --rebase
git push
#2
git checkout main
git pull
git merge side1
git merge side2
git merge side3
git push
#3
git checkout -b side o/main
git commit
git pull --rebase
git push
#4
git push origin main
git push origin foo
#5
git push origin main~1:foo
git push origin foo:main
#7
git push origin :foo
git fetch origin :bar
