# Git 학습 가이드

Git은 **분산 버전 관리 시스템(DVCS)** 입니다. 코드의 변경 이력을 추적하고, 여러 사람이 함께 작업하며, 실수한 변경을 되돌릴 수 있게 도와줍니다.

## 1. Git의 기본 개념

| 용어 | 설명 |
|------|------|
| **Repository(저장소)** | 프로젝트 파일과 Git 이력이 저장되는 폴더 |
| **Working Directory(작업 디렉터리)** | 실제 파일을 편집하는 공간 |
| **Staging Area(스테이징 영역)** | 커밋할 변경 사항을 선별적으로 담는 공간 |
| **Commit(커밋)** | 저장소에 기록된 변경 사항의 스냅샷 |
| **Branch(브랜치)** | 독립적인 작업 흐름을 만듦 (기본: `main`) |
| **Remote(리모트)** | GitHub, GitLab 등에 있는 원격 저장소 |
| **HEAD** | 현재 있는 커밋/브랜치를 가리키는 포인터 |

### 파일의 4가지 상태
```
Working Directory  →  Staging Area  →  Repository(로컬)  →  Remote
   (수정 중)          (git add)         (git commit)         (git push)
```

## 2. 초기 설정

```bash
# 사용자 정보 설정 (한 번만)
git config --global user.name "홍길동"
git config --global user.email "hong@example.com"

# 설정 확인
git config --global --list
```

## 3. 기본 명령어

### 저장소 만들기
```bash
git init                 # 현재 폴더를 Git 저장소로 초기화
git clone <repository_url>   # 원격 저장소를 로컬로 복제
```

### 일일 작업 흐름 (가장 중요!)
```bash
git status               # 작업 디렉터리의 상태 확인
git add <file>           # 파일을 Staging 영역에 추가
git add .                # 모든 변경 파일 추가
git commit -m "메시지"    # 변경 사항을 커밋
git push origin <branch> # 원격 저장소에 푸시
git pull                 # 원격 변경 사항을 받아옴
```

### 히스토리 확인
```bash
git log                  # 커밋 이력 확인
git log --oneline --graph --all   # 그래프로 전체 이력 보기
git diff                 # Staging되지 않은 변경 사항 확인
git diff --staged        # Staging된 변경 사항 확인
```

## 4. 브랜치 관리

```bash
git branch                       # 로컬 브랜치 목록
git branch feature/login         # 새 브랜치 생성
git checkout feature/login       # 브랜치 전환 (또는 git switch)
git checkout -b feature/login    # 생성 + 전환 한 번에
git merge feature/login          # 현재 브랜치로 병합
git branch -d feature/login      # 병합된 브랜치 삭제
```

> 💡 최신 Git에서는 `git switch` / `git restore`를 권장합니다:
> ```bash
> git switch feature/login       # 브랜치 전환
> git switch -c feature/login    # 생성 + 전환
> git restore <file>             # 파일 변경 취소
> ```

## 5. 실수 복구하기

```bash
# 특정 파일 변경 취소 (Working Directory)
git restore <file>

# Staging에서 제거 (Working Directory는 유지)
git restore --staged <file>

# 특정 파일만 이전 커밋 상태로 되돌리기
git checkout <commit-hash> -- <file>

# 직전 커밋 취소 (변경 사항은 Staging에 유지)
git reset --soft HEAD~1

# 직전 커밋 취소 (변경 사항은 Working Directory로)
git reset --mixed HEAD~1   # 기본값

# 직전 커밋 + 변경 사항까지 전부 지우기 (위험!)
git reset --hard HEAD~1

# 이미 push한 커밋을 안전하게 되돌리기
git revert <commit-hash>
```

### reset vs revert 차이
- `git reset`: 로컬 커밋을 **지우고** 이력을 바꿈 (push 전에만 안전)
- `git revert`: 반대로 되돌리는 **새 커밋**을 만듦 (push 후 안전)

## 6. 임시 저장 (git stash)

작업 중인 변경 사항을 커밋하지 않고 **잠시 보관**해 두는 기능입니다.
작업 도중 급하게 다른 브랜치로 전환하거나, `git pull` 전에 작업 디렉터리를 깨끗하게 만들 때 유용합니다.

```bash
git stash                        # 변경 사항(추적 중인 파일)을 임시 저장하고 작업 디렉터리를 깨끗하게
git stash push -m "로그인 작업 중"  # 메시지를 붙여서 저장
git stash -u                     # 추적되지 않는 새 파일(untracked)까지 함께 저장

git stash list                   # 저장된 stash 목록 (stash@{0}이 가장 최근)
git stash show -p stash@{0}      # stash 내용 확인 (-p: 변경 내용 상세)

git stash pop                    # 가장 최근 stash를 적용하고 목록에서 삭제
git stash apply stash@{1}        # 특정 stash를 적용 (목록에는 그대로 유지)

git stash drop stash@{0}         # 특정 stash 삭제
git stash clear                  # 모든 stash 삭제 (위험!)
```

### 사용 예시
```bash
# feature/login 작업 중 급하게 main의 버그를 고쳐야 할 때
git stash push -m "로그인 작업 중"   # 1. 작업 내용 임시 저장
git switch main                      # 2. main으로 이동해서 버그 수정
# ... 수정 후 커밋 ...
git switch feature/login             # 3. 원래 브랜치로 복귀
git stash pop                        # 4. 저장해 둔 작업 복원
```

- `pop`은 적용 후 stash를 **삭제**하고, `apply`는 **남겨 둡니다**.
- 적용할 때 현재 파일과 충돌하면 충돌을 해결해야 하며, 이 경우 `pop`해도 stash가 삭제되지 않습니다.
- 기본값으로는 untracked 파일이 저장되지 않으니, 새 파일도 보관하려면 `-u`를 사용하세요.

## 7. 원격 저장소 (GitHub)

```bash
git remote -v                    # 원격 저장소 확인
git remote add origin <url>      # 원격 저장소 연결
git push -u origin main          # 최초 푸시 (트래킹 설정)
git pull origin main             # 원격에서 받아와 병합
```

### 브랜치 푸시/실험
```bash
git push -u origin feature/login # 새 브랜치를 원격에 올리기
git fetch                        # 원격 변경 사항을 가져오기만 (병합 없음)
```

## 8. 실전 예제 (Example Usage)

```bash
# 1. 새 프로젝트 시작
mkdir my-project && cd my-project
git init
git add .
git commit -m "First commit"

# 2. GitHub에 저장소 만들고 연결
git remote add origin https://github.com/username/my-project.git
git push -u origin main

# 3. 기능 개발
git checkout -b feature/login
# ... 코드를 수정 ...

# 4. 변경 사항 확인 후 커밋
git status
git diff
git add .
git commit -m "로그인 기능 추가"

# 5. 브랜치를 원격에 푸시
git push -u origin feature/login

# 6. main에 병합 (GitHub에서는 보통 Pull Request로 진행)
git switch main
git pull origin main             # 최신 main 받아오기
git merge feature/login          # 기능 브랜치 병합
git push origin main

# 7. 병합 끝난 브랜치 정리
git branch -d feature/login              # 로컬 브랜치 삭제
git push origin --delete feature/login   # 원격 브랜치 삭제
```

> 💡 서로 관련 없는 히스토리를 가진 브랜치를 병합할 때는
> `fatal: 관계 없는 커밋 내역의 병합을 거부합니다` 오류가 납니다.
> 내용을 확인한 뒤 `git merge --allow-unrelated-histories <branch>`로 병합할 수 있습니다.
