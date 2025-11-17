# 🚀 빠른 시작 가이드

GitHub Pages 블로그를 5분 안에 시작하세요!

## 방법 1: 자동 설정 스크립트 사용 (권장)

```bash
cd /home/jhk/blog
./setup.sh
```

스크립트가 안내하는 대로 정보를 입력하면 자동으로 설정됩니다.

## 방법 2: 수동 설정

### 1단계: _config.yml 수정

`_config.yml` 파일을 열어서 다음 항목들을 수정하세요:

```yaml
# 17번째 줄 근처
title: 여기에_블로그_제목

# 19번째 줄 근처
tagline: 여기에_부제목

# 27번째 줄 근처
url: "https://여기에_GitHub아이디.github.io"

# 29번째 줄 근처
github:
  username: 여기에_GitHub아이디

# 35번째 줄 근처
social:
  name: 여기에_이름
  email: 여기에_이메일
  links:
    - https://github.com/여기에_GitHub아이디
```

### 2단계: GitHub에 업로드

```bash
cd /home/jhk/blog

# Git 초기화
git init
git add .
git commit -m "Initial commit"

# GitHub 저장소 연결 (YOUR_USERNAME을 본인의 GitHub 아이디로 변경)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_USERNAME.github.io.git
git branch -M main
git push -u origin main
```

### 3단계: GitHub Pages 활성화

1. GitHub 저장소로 이동
2. `Settings` → `Pages` 클릭
3. Source를 `main` 브랜치로 설정
4. Save 클릭

### 4단계: 블로그 확인

약 2-3분 후 `https://YOUR_USERNAME.github.io`에서 확인!

## 📝 새 글 작성하기

```bash
cd /home/jhk/blog/_posts

# 새 파일 생성 (날짜 형식 중요!)
nano 2025-11-18-my-new-post.md
```

파일 내용:
```markdown
---
title: 내 첫 번째 글
date: 2025-11-18 14:00:00 +0900
categories: [블로그, 일상]
tags: [첫글, 인사]
---

안녕하세요! 첫 번째 글입니다.
```

저장 후 GitHub에 푸시:
```bash
git add .
git commit -m "Add new post"
git push
```

## 🎨 프로필 사진 변경

```bash
# 이미지 폴더 생성
mkdir -p /home/jhk/blog/assets/img

# 프로필 사진 복사 (your-photo.jpg를 실제 파일명으로 변경)
cp /path/to/your-photo.jpg /home/jhk/blog/assets/img/avatar.jpg
```

`_config.yml`에서:
```yaml
avatar: "/assets/img/avatar.jpg"
```

## ❓ 자주 묻는 질문

### Q: 블로그가 표시되지 않아요
A: GitHub Actions 탭에서 빌드가 완료되었는지 확인하세요. 첫 배포는 5-10분 정도 걸릴 수 있습니다.

### Q: 이미지가 안 보여요
A: 이미지 경로가 `/assets/img/...`로 시작하는지 확인하세요.

### Q: 한글이 깨져요
A: `_config.yml`에서 `lang: ko-KR`로 설정되어 있는지 확인하세요.

## 📚 더 알아보기

자세한 내용은 `BLOG_GUIDE.md` 파일을 참고하세요!

---

**문제가 있나요?** GitHub Issues에 질문을 남겨주세요.
