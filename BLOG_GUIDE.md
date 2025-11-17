# JHK's Tech Blog

AI, Machine Learning, Deep Learning 연구 및 개발 경험을 공유하는 기술 블로그입니다.

## 🚀 빠른 시작

### 1. GitHub 저장소 생성

1. GitHub에서 새 저장소 생성
2. 저장소 이름: `YOUR_USERNAME.github.io` (예: `jhk.github.io`)
   - ⚠️ 반드시 이 형식으로 이름을 지어야 합니다!

### 2. 블로그 파일 업로드

```bash
cd /home/jhk/blog

# Git 초기화
git init

# 파일 추가
git add .

# 첫 커밋
git commit -m "Initial commit: Setup blog with Chirpy theme"

# GitHub 저장소 연결 (YOUR_USERNAME을 본인의 GitHub 아이디로 변경)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_USERNAME.github.io.git

# main 브랜치로 변경 (GitHub 기본값)
git branch -M main

# 푸시
git push -u origin main
```

### 3. GitHub Pages 설정

1. GitHub 저장소 페이지로 이동
2. `Settings` → `Pages` 클릭
3. **Source** 섹션에서:
   - Branch: `main` 선택
   - Folder: `/ (root)` 선택
4. **Save** 버튼 클릭

### 4. GitHub Actions 워크플로우 설정

저장소에 `.github/workflows/pages-deploy.yml` 파일이 자동으로 생성되어 있습니다.
GitHub Actions가 자동으로 Jekyll 빌드 및 배포를 처리합니다.

**Actions 탭에서 진행 상황 확인:**
- `Actions` 탭으로 이동
- 워크플로우가 성공적으로 완료될 때까지 대기 (약 2-3분)

### 5. 블로그 접속

배포가 완료되면 `https://YOUR_USERNAME.github.io`에서 블로그를 확인할 수 있습니다!

## ⚙️ 설정 커스터마이징

### _config.yml 파일 수정

블로그를 개인화하려면 `_config.yml` 파일을 수정하세요:

```yaml
# 필수 변경 사항
title: JHK's Tech Blog              # 블로그 제목
tagline: AI & Machine Learning Research  # 부제목
url: "https://YOUR_USERNAME.github.io"   # 본인의 GitHub Pages URL

github:
  username: YOUR_USERNAME           # GitHub 아이디

social:
  name: JHK                         # 표시될 이름
  email: your.email@example.com    # 이메일
  links:
    - https://github.com/YOUR_USERNAME  # GitHub 프로필
```

### 프로필 이미지 변경

1. 프로필 이미지를 `assets/img/` 폴더에 저장
2. `_config.yml`에서 avatar 경로 수정:

```yaml
avatar: "/assets/img/your-profile.jpg"
```

## 📝 새 글 작성하기

### 1. 파일 생성

`_posts/` 폴더에 새 마크다운 파일 생성:
- 파일명 형식: `YYYY-MM-DD-title.md`
- 예: `2025-11-18-my-first-post.md`

### 2. Front Matter 작성

파일 맨 위에 다음 형식으로 작성:

```markdown
---
title: 글 제목
date: 2025-11-18 14:00:00 +0900
categories: [카테고리1, 카테고리2]
tags: [태그1, 태그2, 태그3]
author: jhk
description: 글 요약 (SEO에 사용됨)
---

여기에 본문 내용을 작성하세요...
```

### 3. 포스트 작성 예시

```markdown
---
title: PyTorch 시작하기
date: 2025-11-18 14:00:00 +0900
categories: [Deep Learning, PyTorch]
tags: [pytorch, deep-learning, tutorial]
author: jhk
math: true
mermaid: true
description: PyTorch 기초부터 실전까지
---

## 소개

PyTorch는...

## 설치

\`\`\`bash
pip install torch torchvision
\`\`\`

## 예제 코드

\`\`\`python
import torch

x = torch.tensor([1, 2, 3])
print(x)
\`\`\`
```

### 4. 수학 수식 사용

Front Matter에 `math: true` 추가 후:

```markdown
인라인 수식: $E = mc^2$

블록 수식:
$$
\frac{\partial L}{\partial w} = \frac{1}{N} \sum_{i=1}^{N} (y_i - \hat{y}_i)x_i
$$
```

### 5. 다이어그램 사용

Front Matter에 `mermaid: true` 추가 후:

````markdown
```mermaid
graph LR
    A[Input] --> B[Model]
    B --> C[Output]
```
````

## 🎨 테마 특징

### Chirpy 테마 주요 기능

- ✨ **다크 모드**: 자동 다크/라이트 모드 전환
- 📱 **반응형 디자인**: 모바일, 태블릿, 데스크톱 최적화
- 🔍 **검색 기능**: 전체 글 검색 지원
- 🏷️ **카테고리 & 태그**: 체계적인 글 분류
- 📊 **목차(TOC)**: 긴 글의 네비게이션
- 💬 **댓글**: Disqus, Utterances, Giscus 지원
- 📈 **방문자 통계**: Google Analytics 연동
- 🔗 **소셜 공유**: Twitter, Facebook 등 공유 버튼

### 댓글 시스템 설정 (선택사항)

`_config.yml`에서 댓글 시스템 활성화:

```yaml
comments:
  provider: giscus  # disqus, utterances, giscus 중 선택
  giscus:
    repo: YOUR_USERNAME/YOUR_USERNAME.github.io
    repo_id: YOUR_REPO_ID
    category: General
    category_id: YOUR_CATEGORY_ID
```

## 📁 주요 디렉토리 구조

```
blog/
├── _config.yml          # 블로그 설정 파일
├── _posts/              # 블로그 글 저장 폴더
├── _tabs/               # About, Archives 등 페이지
├── assets/              # 이미지, CSS, JS 파일
│   └── img/            # 이미지 저장 폴더
├── _data/              # 데이터 파일 (네비게이션 등)
└── .github/
    └── workflows/      # GitHub Actions 워크플로우
```

## 🔧 로컬에서 테스트하기 (선택사항)

### Ruby & Jekyll 설치

```bash
# Ruby 설치 (Ubuntu/Debian)
sudo apt-get update
sudo apt-get install ruby-full build-essential zlib1g-dev

# Jekyll 설치
gem install jekyll bundler

# 프로젝트 의존성 설치
cd /home/jhk/blog
bundle install

# 로컬 서버 실행
bundle exec jekyll serve

# 브라우저에서 http://localhost:4000 접속
```

## 📚 추가 리소스

- [Jekyll 공식 문서](https://jekyllrb.com/docs/)
- [Chirpy 테마 문서](https://github.com/cotes2020/jekyll-theme-chirpy)
- [GitHub Pages 가이드](https://docs.github.com/en/pages)
- [Markdown 가이드](https://www.markdownguide.org/)

## 🐛 문제 해결

### GitHub Actions 빌드 실패

1. `Actions` 탭에서 에러 로그 확인
2. `_config.yml` 문법 오류 확인
3. Front Matter 형식 확인

### 이미지가 표시되지 않음

- 이미지 경로가 `/assets/img/...`로 시작하는지 확인
- 이미지 파일이 실제로 업로드되었는지 확인

### 댓글이 작동하지 않음

- `_config.yml`에서 댓글 설정이 올바른지 확인
- 저장소가 Public인지 확인

## 📄 라이선스

이 블로그는 [MIT License](LICENSE)를 따릅니다.

---

**Happy Blogging! 🎉**

궁금한 점이 있으시면 GitHub Issues를 통해 문의해주세요.
