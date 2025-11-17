#!/bin/bash

# 블로그 초기 설정 스크립트
echo "========================================="
echo "  GitHub Pages 블로그 초기 설정"
echo "========================================="
echo ""

# 사용자 정보 입력
read -p "GitHub 사용자명을 입력하세요: " github_username
read -p "이메일 주소를 입력하세요: " email
read -p "블로그 제목을 입력하세요 (기본: JHK's Tech Blog): " blog_title
blog_title=${blog_title:-"JHK's Tech Blog"}
read -p "블로그 부제목을 입력하세요 (기본: AI & Machine Learning Research): " tagline
tagline=${tagline:-"AI & Machine Learning Research"}

echo ""
echo "입력한 정보:"
echo "  GitHub 사용자명: $github_username"
echo "  이메일: $email"
echo "  블로그 제목: $blog_title"
echo "  부제목: $tagline"
echo ""
read -p "이 정보로 진행하시겠습니까? (y/n): " confirm

if [ "$confirm" != "y" ]; then
    echo "설정이 취소되었습니다."
    exit 1
fi

# _config.yml 파일 수정
echo ""
echo "설정 파일을 업데이트하는 중..."

# URL 업데이트
sed -i "s|url: \"https://YOUR_USERNAME.github.io\"|url: \"https://${github_username}.github.io\"|g" _config.yml

# GitHub username 업데이트
sed -i "s|username: YOUR_USERNAME|username: ${github_username}|g" _config.yml

# Email 업데이트
sed -i "s|email: your.email@example.com|email: ${email}|g" _config.yml

# 블로그 제목 업데이트
sed -i "s|title: JHK's Tech Blog|title: ${blog_title}|g" _config.yml

# 부제목 업데이트
sed -i "s|tagline: AI & Machine Learning Research|tagline: ${tagline}|g" _config.yml

# GitHub 링크 업데이트
sed -i "s|github.com/YOUR_USERNAME|github.com/${github_username}|g" _config.yml
sed -i "s|https://github.com/username|https://github.com/${github_username}|g" _config.yml

# About 페이지 업데이트
sed -i "s|github.com/YOUR_USERNAME|github.com/${github_username}|g" _tabs/about.md
sed -i "s|your.email@example.com|${email}|g" _tabs/about.md

echo "✓ 설정 파일 업데이트 완료!"
echo ""

# Git 설정
echo "Git 저장소를 초기화하는 중..."
git init
git add .
git commit -m "Initial commit: Setup blog with Chirpy theme"

echo "✓ Git 저장소 초기화 완료!"
echo ""

# GitHub 원격 저장소 설정
echo "========================================="
echo "다음 단계:"
echo "========================================="
echo ""
echo "1. GitHub에서 새 저장소를 생성하세요:"
echo "   - 저장소 이름: ${github_username}.github.io"
echo "   - Public 저장소로 설정"
echo "   - README, .gitignore, license 추가하지 않음"
echo ""
echo "2. 저장소 생성 후 다음 명령어를 실행하세요:"
echo ""
echo "   git remote add origin https://github.com/${github_username}/${github_username}.github.io.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. GitHub 저장소 설정:"
echo "   Settings → Pages → Source를 'main' 브랜치로 설정"
echo ""
echo "4. 약 2-3분 후 블로그 접속:"
echo "   https://${github_username}.github.io"
echo ""
echo "========================================="
echo "설정이 완료되었습니다! 🎉"
echo "========================================="
