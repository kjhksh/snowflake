# Git 학습 가이드 (초보자용)

> 이 문서는 Git을 처음 쓰는 사람도 따라 할 수 있도록 **쉬운 말과 그림**으로 설명합니다.
> 순서대로 읽으면서 `bash`로 표시된 명령어를 직접 따라 해 보세요.

## 목차

1. [Git이 뭔가요?](#1-git이-뭔가요)
2. [처음 한 번만 하는 설정](#2-처음-한-번만-하는-설정)
3. [기본 작업 흐름 (가장 중요!)](#3-기본-작업-흐름-가장-중요)
4. [변경 이력 확인하기](#4-변경-이력-확인하기)
5. [브랜치: 작업 공간 나누기](#5-브랜치-작업-공간-나누기)
6. [충돌 해결하기](#6-충돌-해결하기)
7. [실수 되돌리기](#7-실수-되돌리기)
8. [임시 저장 (git stash)](#8-임시-저장-git-stash)
9. [리베이스 (git rebase)](#9-리베이스-git-rebase)
10. [특정 커밋만 가져오기 (git cherry-pick)](#10-특정-커밋만-가져오기-git-cherry-pick)
11. [GitHub와 연결하기 (원격 저장소)](#11-github와-연결하기-원격-저장소)
12. [.gitignore: 올리면 안 되는 파일](#12-gitignore-올리면-안-되는-파일)
13. [실전 예제 처음부터 끝까지](#13-실전-예제-처음부터-끝까지)
14. [자주 만나는 오류와 해결법](#14-자주-만나는-오류와-해결법)
15. [명령어 한눈에 보기 (치트시트)](#15-명령어-한눈에-보기-치트시트)

---

## 1. Git이 뭔가요?

Git은 **파일의 변경 이력을 기록해 주는 도구**입니다. 게임의 **세이브 포인트**와 비슷합니다.

- 문서를 고치다가 망쳤을 때 → **예전 세이브 지점으로 돌아갈 수 있습니다.**
- 여러 사람이 같은 프로젝트를 할 때 → **서로의 작업을 합칠 수 있습니다.**
- "누가, 언제, 왜 바꿨는지"가 모두 남습니다.

> 💡 **Git**은 내 컴퓨터에서 쓰는 도구이고, **GitHub**는 그 기록을 인터넷에 올려 두는 사이트입니다.
> 이름이 비슷하지만 서로 다른 것입니다.

### 꼭 알아야 할 용어

| 용어 | 쉬운 설명 |
|------|-----------|
| **Repository (저장소, repo)** | 프로젝트 폴더 + 그 폴더의 모든 변경 기록을 담은 보관함 |
| **Commit (커밋)** | "지금 상태를 저장!" 하는 **세이브 포인트**. 메시지를 붙여서 남깁니다 |
| **Branch (브랜치)** | 원래 작업과 **따로 갈라져 나온 작업 공간**. 실험해도 원본이 안전합니다 |
| **Merge (병합)** | 갈라진 브랜치를 **하나로 합치는 것** |
| **Remote (원격 저장소)** | GitHub처럼 **인터넷에 있는 저장소** |
| **Clone (클론)** | 원격 저장소를 **내 컴퓨터로 통째로 복사**하는 것 |
| **Push (푸시)** | 내 커밋을 **원격 저장소로 올리기** ⬆️ |
| **Pull (풀)** | 원격 저장소의 새 내용을 **내 컴퓨터로 받아오기** ⬇️ |
| **HEAD** | "지금 내가 보고 있는 위치"를 가리키는 표지판 |
| **main** | 가장 기본이 되는 브랜치의 이름 (예전에는 `master`라고도 불렀습니다) |

### 파일이 거치는 4단계

내가 고친 파일은 아래 4칸을 차례로 지나서 GitHub까지 올라갑니다.

```
 ┌──────────────┐  git add   ┌──────────────┐ git commit ┌──────────────┐ git push ┌──────────────┐
 │ 작업 폴더     │ ─────────▶ │ 스테이징 영역  │ ─────────▶ │ 내 저장소      │ ───────▶ │ GitHub       │
 │ (파일 수정 중) │            │ (커밋할 것 선택)│            │ (로컬 기록)    │          │ (원격 저장소)  │
 └──────────────┘            └──────────────┘            └──────────────┘          └──────────────┘
```

> 💡 **스테이징 영역**은 "택배 상자"라고 생각하세요. 보낼 물건(변경한 파일)을 상자에 **담고(add)**,
> 상자를 **포장해서 기록(commit)**한 다음, **발송(push)**합니다.

---

## 2. 처음 한 번만 하는 설정

Git이 "누가 작업했는지" 기록할 수 있도록 **이름과 이메일**을 알려 줍니다. 컴퓨터에서 **딱 한 번만** 하면 됩니다.

```bash
# 이름과 이메일 설정 (본인 정보로 바꾸세요)
git config --global user.name "홍길동"
git config --global user.email "hong@example.com"

# 기본 브랜치 이름을 main으로 (선택)
git config --global init.defaultBranch main

# 설정이 잘 됐는지 확인
git config --global --list
```

> 💡 GitHub에 가입한 이메일을 쓰면 내 커밋이 내 계정과 연결되어 표시됩니다.

---

## 3. 기본 작업 흐름 (가장 중요!)

Git 사용의 90%는 이 흐름입니다. **"수정 → add → commit → push"** 를 외워 두세요.

### 3-1. 저장소 만들기 (둘 중 하나)

```bash
git init                       # 지금 폴더를 새 Git 저장소로 만들기
git clone <저장소 주소>          # GitHub에 있는 저장소를 내 컴퓨터로 복사하기
```

예: `git clone https://github.com/kjhksh/snowflake.git`

### 3-2. 매일 하는 작업

```bash
git status                     # 1. 지금 상태 확인 (가장 자주 쓰는 명령어!)
git add 파일이름                # 2. 커밋할 파일을 스테이징 영역에 담기
git add .                      #    (현재 폴더의 모든 변경 파일을 한 번에 담기)
git commit -m "무엇을 했는지"    # 3. 세이브 포인트 만들기
git push origin main           # 4. GitHub에 올리기
git pull origin main           # (반대로) GitHub의 새 내용 받아오기
```

### 3-3. `git status`가 알려 주는 것

```
$ git status
Changes not staged for commit:      ← 수정은 했지만 아직 add 안 한 파일
        modified:   README.md

Untracked files:                     ← Git이 아직 모르는 새 파일
        memo.txt

Changes to be committed:             ← add 했고, 커밋만 하면 되는 파일
        new file:   app.py
```

### 3-4. 좋은 커밋 메시지 쓰는 법

커밋 메시지는 **나중에 내가(또는 동료가) 읽는 기록**입니다.

| 😕 나쁜 예 | 😀 좋은 예 |
|-----------|-----------|
| `수정` | `로그인 화면에 비밀번호 보기 버튼 추가` |
| `asdf` | `README에 설치 방법 추가` |
| `버그 고침` | `주문 금액이 0원으로 나오던 버그 수정` |

- 한 커밋에는 **한 가지 일만** 담으세요.
- "무엇을 했는지"가 한눈에 보이게 짧게 쓰세요.

---

## 4. 변경 이력 확인하기

```bash
git log                           # 커밋 기록을 자세히 보기 (q 를 누르면 나가기)
git log --oneline                 # 한 줄씩 짧게 보기
git log --oneline --graph --all   # 브랜치 흐름을 그림으로 보기
git diff                          # 아직 add 하지 않은 변경 내용 보기
git diff --staged                 # add 한 변경 내용 보기
```

`git log --oneline` 결과 예시:

```
a814586 루트 README.md 삭제
cb4abf9 git/README.md 삭제
1733123 git 사용법 7번 예제 뒷부분 보충
5a3aa6f Initial commit
```

> 💡 맨 앞의 `a814586` 같은 문자열이 **커밋 해시(커밋의 고유 번호)**입니다.
> 나중에 "이 커밋으로 돌아가고 싶다" 할 때 이 번호를 사용합니다.

---

## 5. 브랜치: 작업 공간 나누기

**브랜치**는 원본(main)을 건드리지 않고 **복사본에서 안전하게 작업**하는 방법입니다.
새 기능을 실험하다가 망해도 main은 멀쩡합니다.

```mermaid
gitGraph
    commit id: "A"
    commit id: "B"
    branch feature/login
    checkout feature/login
    commit id: "로그인 화면"
    commit id: "로그인 기능"
    checkout main
    commit id: "다른 수정"
    merge feature/login
```

> 위 그림: main에서 `feature/login` 가지를 쳐서 작업한 뒤, 완성되면 main으로 **합칩니다(merge)**.

### 브랜치 명령어

```bash
git branch                         # 브랜치 목록 (* 표시가 현재 브랜치)
git branch feature/login           # 새 브랜치 만들기 (이동은 안 함)
git switch feature/login           # 그 브랜치로 이동
git switch -c feature/login        # 만들기 + 이동을 한 번에 (가장 많이 씀)
git merge feature/login            # 현재 브랜치에 feature/login을 합치기
git branch -d feature/login        # 다 쓴(병합된) 브랜치 삭제
```

> 💡 예전 문서에서는 `git checkout feature/login`, `git checkout -b feature/login`도 많이 보입니다.
> 같은 동작이지만 최신 Git에서는 **`git switch`를 권장**합니다.

### 합치는 순서 (merge)

**"받는 쪽 브랜치로 먼저 이동한 뒤"** merge 합니다. 순서가 헷갈리기 쉬운 부분입니다.

```bash
git switch main                    # 1. 합침을 받을 브랜치(main)로 이동
git merge feature/login            # 2. feature/login 내용을 main에 합치기
```

---

## 6. 충돌 해결하기

**충돌(conflict)**은 **같은 파일의 같은 줄을 두 곳에서 서로 다르게 고쳤을 때** 생깁니다.
Git이 "어느 쪽이 맞는지 모르겠어요, 직접 골라 주세요"라고 요청하는 것이니 **고장이 아닙니다.**

### 충돌이 나면 파일이 이렇게 바뀝니다

```
<<<<<<< HEAD
점심 메뉴는 김치찌개입니다.        ← 내 쪽(현재 브랜치)의 내용
=======
점심 메뉴는 된장찌개입니다.        ← 합치려는 쪽(상대 브랜치)의 내용
>>>>>>> feature/menu
```

### 해결 방법 (4단계)

1. 충돌한 파일을 엽니다. (`git status`에 `both modified`로 표시됩니다)
2. 남길 내용만 남기고 `<<<<<<<`, `=======`, `>>>>>>>` 표시줄은 **모두 지웁니다.**
   ```
   점심 메뉴는 김치찌개입니다.
   ```
3. 저장한 뒤 `git add 파일이름`
4. `git commit` (병합 중이었다면 이것으로 병합이 끝납니다)

> 💡 병합을 아예 취소하고 싶다면 `git merge --abort` 로 시작 전 상태로 돌아갈 수 있습니다.

---

## 7. 실수 되돌리기

누구나 실수합니다. 상황에 맞는 되돌리기 방법을 찾아보세요.

| 이런 상황이에요 | 이렇게 하세요 |
|-----------------|---------------|
| 파일을 고쳤는데 **마음에 안 들어서 원래대로** (아직 add 전) | `git restore 파일이름` |
| `git add`를 **잘못했어요** (취소하고 싶어요) | `git restore --staged 파일이름` |
| **방금 커밋을 취소**하고 싶어요 (파일 내용은 유지) | `git reset --soft HEAD~1` |
| **방금 커밋을 취소**하고 파일도 add 전으로 | `git reset --mixed HEAD~1` |
| 방금 커밋과 **수정 내용까지 전부 삭제** ⚠️ | `git reset --hard HEAD~1` |
| **이미 push한** 커밋을 되돌리고 싶어요 | `git revert 커밋해시` |
| 특정 파일만 **예전 커밋 상태로** | `git checkout 커밋해시 -- 파일이름` |

> ⚠️ `git restore 파일이름`과 `git reset --hard`는 **수정한 내용이 영구히 사라집니다.**
> 실행하기 전에 정말 버려도 되는지 꼭 확인하세요.

> 💡 `HEAD~1`은 "현재 커밋에서 **하나 전**"이라는 뜻입니다. `HEAD~3`은 세 개 전입니다.

### reset 과 revert 의 차이

```
reset  : 커밋을 "없었던 일"로 만듦 (기록이 사라짐)    A ─ B ─ C   →   A ─ B
revert : 되돌리는 "새 커밋"을 추가 (기록은 남음)       A ─ B ─ C   →   A ─ B ─ C ─ C'(C를 취소)
```

- `reset`: **push 하기 전**(내 컴퓨터에만 있는 커밋)에만 안전합니다.
- `revert`: **push 한 후**(다른 사람도 볼 수 있는 커밋)에는 이것을 쓰세요.

---

## 8. 임시 저장 (git stash)

작업하던 내용을 **커밋하지 않고 잠깐 서랍에 넣어 두는** 기능입니다.
작업 중에 급하게 다른 브랜치로 가야 할 때 유용합니다.

> 💡 비유: 책상에서 하던 일을 **서랍에 잠깐 치워 두고**, 급한 일을 처리한 뒤 **다시 꺼내서** 이어서 하는 것입니다.

```bash
git stash                          # 변경 사항을 서랍에 넣기 (작업 폴더가 깨끗해짐)
git stash push -m "로그인 작업 중"   # 메모를 붙여서 넣기 (여러 개일 때 편리)
git stash -u                       # 새로 만든 파일(untracked)까지 함께 넣기

git stash list                     # 서랍에 뭐가 들었는지 목록 보기
git stash show -p stash@{0}        # 서랍 속 내용 자세히 보기

git stash pop                      # 가장 최근 것을 꺼내서 적용 + 서랍에서 삭제
git stash apply stash@{1}          # 꺼내서 적용하되 서랍에는 그대로 남김

git stash drop stash@{0}           # 특정 항목 버리기
git stash clear                    # 서랍을 전부 비우기 ⚠️
```

### 사용 예시

```bash
# feature/login 작업 중에 main의 급한 버그를 고쳐야 할 때
git stash push -m "로그인 작업 중"   # 1. 하던 작업을 서랍에 넣기
git switch main                      # 2. main으로 이동해서 버그 수정
# ... 수정하고 커밋 ...
git switch feature/login             # 3. 원래 브랜치로 돌아오기
git stash pop                        # 4. 서랍에서 꺼내 이어서 작업
```

- `pop`은 꺼내고 **서랍에서 삭제**, `apply`는 꺼내되 **서랍에 남겨 둡니다.**
- 새로 만든 파일은 기본으로 보관되지 않으니, 포함하려면 `-u` 를 붙이세요.
- 꺼낼 때 충돌이 나면 [6장](#6-충돌-해결하기)처럼 해결해야 하고, 이때는 서랍에서 삭제되지 않습니다.

---

## 9. 리베이스 (git rebase)

> 🔰 **초보자라면 이 장은 나중에 읽어도 됩니다.** 처음에는 `merge`만 써도 충분합니다.

브랜치가 갈라져 나온 **시작점을 최신 위치로 옮겨서**, 기록을 **한 줄로 깔끔하게** 만드는 기능입니다.
`merge`가 "두 갈래를 합치는 커밋"을 만든다면, `rebase`는 **내 커밋들을 main 최신 커밋 뒤에 다시 이어 붙입니다.**

```
 rebase 전                              rebase 후 (feature를 main 위로 옮김)

       A───B───C   feature                          A'──B'──C'   feature
      /                                            /
 D───E───F───G     main                 D───E───F───G            main
```

> `A'` 처럼 `'`가 붙은 것은 내용은 같지만 **새로 만들어진 커밋(해시가 바뀜)**이라는 표시입니다.

### 기본 사용법

```bash
git switch feature/login         # 내 작업 브랜치로 이동
git rebase main                  # main의 최신 커밋 위로 내 커밋들을 옮기기

# 이후 main에 병합하면 갈래 없이 깔끔하게 합쳐집니다
git switch main
git merge feature/login
```

### 충돌이 났을 때

```bash
# 1. 충돌 파일을 수정한 뒤 (6장 참고)
git add 파일이름
git rebase --continue            # 2. 다음 커밋으로 계속 진행

git rebase --skip                # 이 커밋은 건너뛰기
git rebase --abort               # 전부 취소하고 시작 전 상태로 돌아가기
```

### 커밋 정리하기 (인터랙티브 리베이스)

```bash
git rebase -i HEAD~3             # 최근 3개 커밋을 편집기에서 정리
```

각 커밋 앞의 단어를 바꿔서 이력을 정리합니다.

| 명령어 | 의미 |
|--------|------|
| `pick` | 그대로 사용 |
| `reword` | 커밋 메시지만 수정 |
| `squash` | 앞 커밋에 합치기 (메시지도 합침) |
| `fixup` | 앞 커밋에 합치기 (이 메시지는 버림) |
| `drop` | 커밋 삭제 |

### merge 와 rebase 비교

| | merge | rebase |
|---|-------|--------|
| 기록 모양 | 갈래가 그대로 보임 + 병합 커밋 생김 | 한 줄로 깔끔 |
| 원래 커밋 | 그대로 보존 | **새 커밋으로 바뀜 (해시 변경)** |
| 안전성 | 안전 | 주의 필요 |

> ⚠️ **이미 push 해서 다른 사람이 쓰고 있는 브랜치는 rebase 하지 마세요.**
> 커밋 해시가 바뀌어서 동료의 기록과 어긋납니다.
> 내 브랜치를 rebase 한 뒤 다시 push 해야 한다면 `git push --force-with-lease` 를 쓰세요. (`--force`보다 안전합니다)
> **원칙: rebase 는 push 하기 전의 내 로컬 브랜치에만 사용합니다.**

---

## 10. 특정 커밋만 가져오기 (git cherry-pick)

> 🔰 이 장도 필요할 때 찾아보는 용도로 보시면 됩니다.

다른 브랜치의 **커밋 하나만 골라서** 지금 브랜치에 복사해 오는 기능입니다. 브랜치 전체를 합치고 싶지는 않을 때 씁니다.
(cherry-pick = 체리를 **하나만 골라 따는** 것)

```
 cherry-pick 전                         cherry-pick 후 (feature의 B만 main에 가져옴)

       A───B───C   feature                    A───B───C   feature
      /                                      /
 D───E───F         main                 D───E───F───B'   main
```

### 기본 사용법

```bash
git log --oneline feature/login  # 1. 가져올 커밋의 해시 확인
git switch main                  # 2. 가져와서 붙일 브랜치로 이동
git cherry-pick 커밋해시          # 3. 그 커밋을 현재 브랜치에 적용
```

### 여러 가지 사용 방법

```bash
git cherry-pick 해시1 해시2       # 여러 커밋을 차례로 가져오기
git cherry-pick A..B             # A 다음부터 B까지 (A는 제외)
git cherry-pick A^..B            # A부터 B까지 (A 포함)
git cherry-pick -n 해시           # 커밋은 하지 않고 변경 내용만 가져오기
git cherry-pick -x 해시           # 커밋 메시지에 원본 커밋 해시를 함께 기록
```

### 충돌이 났을 때

```bash
git add 파일이름                  # 충돌을 해결한 뒤
git cherry-pick --continue       # 계속 진행

git cherry-pick --skip           # 이 커밋은 건너뛰기
git cherry-pick --abort          # 취소하고 시작 전 상태로
```

### 이럴 때 사용해요

- 다른 브랜치에서 만든 **버그 수정 커밋 하나만** main에 급하게 반영할 때
- **엉뚱한 브랜치에 커밋**했을 때 올바른 브랜치로 옮길 때
- 이미 배포된 이전 버전에 **특정 수정만 적용**할 때 (백포트)

> ⚠️ cherry-pick 은 같은 내용을 **새 커밋(새 해시)으로 복제**합니다.
> 나중에 두 브랜치를 merge 하면 같은 변경이 중복되어 충돌이 나거나 기록이 지저분해 보일 수 있으니,
> 꼭 필요할 때만 사용하세요.
> (merge 커밋을 가져올 때는 `-m 1` 처럼 부모 번호를 지정해야 합니다.)

---

## 11. GitHub와 연결하기 (원격 저장소)

### 전체 그림

```
   내 컴퓨터                                    GitHub (인터넷)
 ┌─────────────┐        git push ⬆️         ┌─────────────┐
 │  로컬 저장소  │ ────────────────────────▶ │  원격 저장소  │
 │             │ ◀──────────────────────── │  (origin)    │
 └─────────────┘        git pull ⬇️         └─────────────┘
```

> 💡 `origin`은 **원격 저장소의 기본 별명**입니다. 주소가 길어서 `origin`이라는 이름표를 붙여 둔 것입니다.

### 원격 저장소 명령어

```bash
git remote -v                    # 연결된 원격 저장소 확인
git remote add origin 주소        # 원격 저장소를 origin이라는 이름으로 연결
git push -u origin main          # 처음 push (이후에는 git push 만 써도 됨)
git pull origin main             # 원격의 최신 내용을 받아서 합치기
git fetch                        # 원격의 최신 내용을 "가져오기만" (합치지는 않음)
```

### 새 브랜치를 GitHub에 올리기

```bash
git push -u origin feature/login      # 새 브랜치를 원격에 올리기
git push origin --delete feature/login  # 원격의 브랜치 삭제
```

### fetch 와 pull 의 차이

| 명령어 | 하는 일 | 비유 |
|--------|---------|------|
| `git fetch` | 원격의 새 소식을 **가져오기만** 함 (내 파일은 그대로) | 택배가 왔는지 **확인만** |
| `git pull` | 가져오기 + **내 브랜치에 합치기** | 택배를 받아서 **뜯어서 정리까지** |

### GitHub 로그인(인증) 방법

GitHub에 push 하려면 "내가 이 저장소 주인이 맞다"는 인증이 필요합니다. 둘 중 하나를 사용합니다.

**방법 1) HTTPS + 토큰** — 주소가 `https://github.com/...` 형태
- GitHub 비밀번호 대신 **Personal Access Token**을 사용합니다.
- GitHub → Settings → Developer settings → Personal access tokens 에서 발급합니다.
- push 할 때 비밀번호 칸에 토큰을 붙여 넣습니다.

**방법 2) SSH 키** — 주소가 `git@github.com:...` 형태 (한 번 설정하면 편리)

```bash
ssh-keygen -t ed25519 -C "내이메일@example.com"   # 1. 키 만들기 (Enter 를 계속 눌러도 됨)
cat ~/.ssh/id_ed25519.pub                          # 2. 공개 키 출력 → 전체 복사
# 3. GitHub → Settings → SSH and GPG keys → New SSH key 에 붙여 넣고 저장
ssh -T git@github.com                              # 4. 연결 확인 ("Hi 아이디!" 가 나오면 성공)
git remote set-url origin git@github.com:아이디/저장소.git   # 5. 주소를 SSH 방식으로 변경
```

> ⚠️ **비밀 키(`id_ed25519`, `.pub` 이 없는 파일)와 토큰은 절대 남에게 공유하거나 GitHub에 올리지 마세요.**
> 공개해도 되는 것은 `.pub` 이 붙은 **공개 키**뿐입니다.

---

## 12. .gitignore: 올리면 안 되는 파일

비밀번호, 개인 설정 파일, 용량이 큰 임시 파일 등은 **Git이 아예 무시하도록** 설정할 수 있습니다.
프로젝트 최상위 폴더에 `.gitignore` 라는 파일을 만들고, 무시할 이름을 한 줄에 하나씩 적습니다.

```gitignore
# 비밀 정보
.env
*.key

# 임시/빌드 파일
*.log
node_modules/
__pycache__/

# 운영체제가 만드는 파일
.DS_Store
Thumbs.db
```

- `*.log` : 확장자가 `.log` 인 모든 파일
- `폴더이름/` : 그 폴더 전체
- `#` 으로 시작하는 줄은 설명(주석)입니다.

> ⚠️ **이미 커밋된 파일은 `.gitignore` 에 추가해도 계속 추적됩니다.**
> 추적을 끊으려면 `git rm --cached 파일이름` 을 실행한 뒤 커밋하세요. (내 컴퓨터의 파일은 지워지지 않습니다.)

> 🔒 비밀번호나 토큰이 **한 번이라도 GitHub에 올라갔다면**, 파일을 지워도 기록에 남습니다.
> 그 비밀번호/토큰은 **즉시 폐기하고 새로 발급**받으세요.

---

## 13. 실전 예제 처음부터 끝까지

새 프로젝트를 만들고, 기능을 추가해서, main에 합치고 정리하기까지의 전체 과정입니다.

```bash
# 1. 새 프로젝트 시작
mkdir my-project && cd my-project
git init
echo "# My Project" > README.md
git add .
git commit -m "First commit"

# 2. GitHub에 저장소를 만들고(웹에서) 연결
git remote add origin https://github.com/username/my-project.git
git push -u origin main

# 3. 기능 개발은 새 브랜치에서
git switch -c feature/login
# ... 코드를 수정 ...

# 4. 변경 사항 확인 후 커밋
git status
git diff
git add .
git commit -m "로그인 기능 추가"

# 5. 브랜치를 GitHub에 올리기
git push -u origin feature/login

# 6. main에 병합 (GitHub에서는 보통 Pull Request 로 진행)
git switch main
git pull origin main             # 최신 main 받아오기
git merge feature/login          # 기능 브랜치 합치기
git push origin main

# 7. 다 쓴 브랜치 정리
git branch -d feature/login              # 내 컴퓨터의 브랜치 삭제
git push origin --delete feature/login   # GitHub의 브랜치 삭제
```

### 전체 흐름 한눈에 보기

```mermaid
flowchart LR
    A[파일 수정] --> B[git add]
    B --> C[git commit]
    C --> D[git push]
    D --> E[GitHub에 반영]
    E --> F[다른 사람이 git pull]
```

> 💡 **Pull Request(PR)란?** GitHub에서 "제 브랜치를 main에 합쳐 주세요"라고 **요청하는 기능**입니다.
> 팀원이 코드를 검토(리뷰)한 뒤 승인하면 합쳐집니다. 혼자 하는 프로젝트라면 위처럼 직접 merge 해도 됩니다.

---

## 14. 자주 만나는 오류와 해결법

| 오류 메시지 / 상황 | 원인 | 해결 방법 |
|--------------------|------|-----------|
| `fatal: not a git repository` | Git 저장소가 아닌 폴더에서 실행함 | 올바른 폴더로 `cd` 이동하거나 `git init` |
| `nothing to commit, working tree clean` | 커밋할 변경 사항이 없음 | 정상입니다. 파일을 수정했는지 확인 |
| `Author identity unknown` | 이름/이메일 설정을 안 함 | [2장](#2-처음-한-번만-하는-설정)의 `git config` 실행 |
| `rejected ... (fetch first)` / `non-fast-forward` | 원격에 내가 모르는 새 커밋이 있음 | 먼저 `git pull` 로 받은 뒤 다시 `git push` |
| `CONFLICT (content): Merge conflict` | 같은 부분을 서로 다르게 수정함 | [6장](#6-충돌-해결하기) 참고 |
| `fatal: could not read Username for 'https://github.com'` | GitHub 로그인(인증) 정보가 없음 | [11장](#github-로그인인증-방법)의 토큰 또는 SSH 설정 |
| `Permission denied (publickey)` | SSH 키가 GitHub에 등록되지 않음 | 공개 키(`.pub`)를 GitHub에 등록했는지 확인 |
| `fatal: refusing to merge unrelated histories` | 서로 공통 조상이 없는 별개의 기록을 합치려 함 | 내용 확인 후 `git merge --allow-unrelated-histories 브랜치` |
| `error: Your local changes would be overwritten` | 수정 중인 파일이 있어서 브랜치 전환/pull 이 막힘 | 커밋하거나 `git stash` 로 잠깐 치워 두기 |
| `detached HEAD` 상태 | 브랜치가 아니라 특정 커밋을 직접 보고 있음 | `git switch main` 으로 돌아오기 (새 작업이면 `git switch -c 새브랜치`) |

> 💡 오류가 나면 **당황하지 말고 메시지를 끝까지 읽어 보세요.** Git은 대개 "다음에 무엇을 하면 되는지"를 메시지 안에 알려 줍니다.

---

## 15. 명령어 한눈에 보기 (치트시트)

| 하고 싶은 일 | 명령어 |
|--------------|--------|
| 저장소 만들기 | `git init` |
| 저장소 복사해 오기 | `git clone 주소` |
| 상태 확인 | `git status` |
| 파일 담기 | `git add 파일` / `git add .` |
| 커밋 | `git commit -m "메시지"` |
| 올리기 | `git push origin 브랜치` |
| 받아오기 | `git pull origin 브랜치` |
| 기록 보기 | `git log --oneline --graph --all` |
| 브랜치 목록 | `git branch` |
| 브랜치 만들고 이동 | `git switch -c 이름` |
| 브랜치 이동 | `git switch 이름` |
| 브랜치 합치기 | `git merge 이름` |
| 파일 수정 취소 | `git restore 파일` |
| add 취소 | `git restore --staged 파일` |
| 마지막 커밋 취소 | `git reset --soft HEAD~1` |
| push 한 커밋 되돌리기 | `git revert 해시` |
| 작업 임시 보관 / 복원 | `git stash` / `git stash pop` |
| 커밋 하나만 가져오기 | `git cherry-pick 해시` |

> 🎉 여기까지 읽으셨다면 Git의 기본은 모두 익히신 겁니다.
> 처음에는 **`status` → `add` → `commit` → `push`** 네 가지만 확실히 익히고, 나머지는 필요할 때 이 문서에서 찾아보세요.
