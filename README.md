# 🐳 AWS EC2 & Docker Practice (ECS Deployment Prep)

AWS EC2 인스턴스 환경에서 Docker 컨테이너를 구축하고, 나만의 커스텀 이미지를 빌드하여 AWS ECR(Elastic Container Registry)에 배포하기 위한 실습 저장소입니다. 최종적으로 AWS ECS(Elastic Container Service)를 통한 컨테이너 오케스트레이션 배포를 목표로 합니다.

---

## 🛠️ Tech Stack & Environment
- **Cloud Infrastructure**: AWS EC2 (Amazon Linux 2023)
- **Container Technology**: Docker
- **Artifact Registry**: AWS ECR (Elastic Container Registry)
- **Source Control**: Git / GitHub

---

## 📝 실습 진행 과정 및 주요 성과

### 1. Docker 기초 및 네트워크 트러블슈팅
- Redis, Nginx, Apache 컨테이너를 독립된 포트로 구동하여 멀티 컨테이너 환경을 실습했습니다.
- AWS EC2 환경에서 외부 브라우저 접속을 위해 **퍼블릭 IP** 바인딩 및 **인바운드 보안 그룹 규칙(8080, 8090 포트 개방)** 설정을 직접 제어하며 인프라 네트워크의 흐름을 이해했습니다.
- `telnet` 인라인 프로토콜 문법 교정 및 `wget` 포트 지정 방식을 파악했습니다.

### 2. 커스텀 Docker 이미지 빌드 (`Dockerfile`)
- `root` 관리자 계정과 일반 사용자(`ec2-user`) 계정 간의 파일 시스템 경로를 추적하여 작업 디렉토리 구조를 명확히 파악했습니다.
- 작성된 `Dockerfile` 스크립트를 기반으로 레이어 기반의 가벼운 커스텀 웹 서버 이미지(`ecs-nginx`)를 성공적으로 빌드했습니다.

### 3. AWS ECR 인프라 연동 및 이미지 푸시 (Push)
- AWS CLI 명령어를 사용하여 서울 리전(`ap-northeast-2`) ECR 저장소의 임시 인증 토큰을 발급받아 Docker 클라이언트를 로그인시켰습니다.
- 고유 AWS 계정 ID가 포함된 ECR 레지스트리 주소로 이미지 태깅(`docker tag`)을 수행하고, 최종적으로 원격 클라우드 저장소에 이미지를 안전하게 업로드(`docker push`) 완료했습니다.

### 4. 로컬 환경 최적화 및 정리
- 실습 완료 후 `docker system prune -a` 및 컨테이너 일괄 정지/삭제 명령어를 통해 불필요한 이미지 찌꺼기와 캐시를 제거하여 백엔드 서버의 디스크 용량을 수백 MB 이상 효율적으로 확보했습니다.

### 5. GitHub 버전 관리 및 보안 인증 자격 증명
- EC2 환경 내에 Git 종속성을 설치하고 저장소를 초기화(`git init`)했습니다.
- GitHub의 강화된 패스워드 인증 정책에 대응하기 위해 주소 내에 **Personal Access Token (PAT)** 자격 증명을 안전하게 삽입하는 방식을 적용하여 아이디/비밀번호 프롬프트 없이 무인(Headless) 푸시를 성공시켰습니다.

---

## 🚀 Next Step
- [ ] AWS ECR에 업로드된 이미지를 기반으로 **AWS ECS(Elastic Container Service)** 클러스터 구축
- [ ] Task Definition(작업 정의) 설정 및 컨테이너 서비스 배포 자동화 구현
