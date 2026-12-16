# Fit — 기업 공시에서 시작하는 자기소개서와 모의 면접

> SSAFY 15기 특화 프로젝트 · 빅데이터 분산 트랙 · 5인 · 2026.08.24–2026.10.13

지원하려는 기업을 검색하고, **어떤 사업을 하는지, 무엇이 성장하고 있는지, 공고가 어떤 경험을 요구하는지** 확인한 뒤 자기소개서와 면접을 준비하는 웹 서비스입니다.

- **기업 분석** — OpenDART 공시에서 재무, 인력, 사업 지표를 정리하고, 같은 산업의 기업과 비교합니다.
- **자기소개서** — 공고와 문항별 초안을 놓고, AI 담당자에게 공고 요구사항, 경험의 구체성, 문장 구성 피드백을 받습니다.
- **모의 면접** — 질문과 꼬리질문에 답하고, 답변 내용과 카메라로 분석한 시선과 머리 자세 리포트를 확인합니다.

## 화면

![Fit 홈 화면](docs/screenshots/01-home.png)

| 기업 검색 | 기업 상세 |
| --- | --- |
| ![삼성전자 검색 결과](docs/screenshots/02-companies.png) | ![삼성전자 기업 소개와 핵심 지표](docs/screenshots/07-company-metrics.png) |
| **사업부 매출과 주요 제품** | **모의 면접 질문과 답변** |
| ![삼성전자 사업부별 매출과 주요 제품](docs/screenshots/08-company-business.png) | ![모의 면접 질문과 답변 녹화 화면](docs/screenshots/09-interview-session.png) |
| **자기소개서** | **모의 면접 진입** |
| ![자기소개서 시작 화면](docs/screenshots/04-cover-letters.png) | ![로그인 후 모의 면접 홈](docs/screenshots/05-interviews.png) |


## 1. 왜 만들었나

기업 소개를 읽고도 자소서에 어떤 경험을 써야 할지 막힙니다. 채용공고에 답을 찾으러 갔다가, 회사 숫자 하나를 확인하려고 다시 사업보고서를 엽니다. 면접을 연습할 때는 준비해 둔 자료를 또 찾아야 합니다.

Fit에서는 **회사를 고르고 → 공고와 내 경험을 맞춰 보고 → 글과 말로 연습합니다.**

1. 회사를 검색해 어느 사업에서 매출이 나는지, 같은 산업의 기업과 어떻게 다른지 봅니다.
2. 채용공고와 자소서 초안을 놓고, 어떤 경험이 공고의 요구사항을 뒷받침하는지 확인합니다.
3. 면접 질문에 답하고, 답변 내용과 시선, 머리 자세를 돌아봅니다.

## 2. Key Features

| 영역 | 기능 |
| --- | --- |
| 기업 검색 | 상장사 시드 2,662개사 검색, 기업 기본정보와 산업 분류 조회 |
| 기업 상세 | 매출, 영업이익, 직원 수 등 핵심 지표, 기간별 재무 추이, 동일 산업 비교, 사업과 집중 분야, 최근 이슈 |
| 공고 분석 | 공고에서 직무와 요구사항을 정리하고, 사용자가 쓴 경험과 연결할 근거를 찾음 |
| 자기소개서 | 문항별 초안 작성, 담당자와 대화하는 검토방, 담당별 피드백과 총괄 요약 |
| 모의 면접 | 질문과 꼬리질문 생성, 답변 분석, MediaPipe로 시선과 머리 자세 분석, 면접 리포트 |
| 계정 | 회원가입, 이메일 인증, 로그인, 작성과 면접 기록 관리 |

## 3. Tech Stack

| 계층 | 기술 |
| --- | --- |
| 웹 | ![React 19](https://img.shields.io/badge/React%2019-61DAFB?style=flat-square&logo=react&logoColor=20232A) ![TypeScript 6](https://img.shields.io/badge/TypeScript%206-3178C6?style=flat-square&logo=typescript&logoColor=white) ![Vite 8](https://img.shields.io/badge/Vite%208-646CFF?style=flat-square&logo=vite&logoColor=white) ![Tailwind CSS 4](https://img.shields.io/badge/Tailwind%20CSS%204-067D90?style=flat-square&logo=tailwindcss&logoColor=white) ![MediaPipe](https://img.shields.io/badge/MediaPipe-007C82?style=flat-square&logo=mediapipe&logoColor=white) |
| 백엔드 | ![Java 21](https://img.shields.io/badge/Java%2021-A55718?style=flat-square) ![Spring Boot 4.1](https://img.shields.io/badge/Spring%20Boot%204.1-427B19?style=flat-square&logo=springboot&logoColor=white) ![Spring Security](https://img.shields.io/badge/Spring%20Security-427B19?style=flat-square&logo=springsecurity&logoColor=white) ![JPA](https://img.shields.io/badge/JPA-59666C?style=flat-square&logo=hibernate&logoColor=white) ![Flyway](https://img.shields.io/badge/Flyway-B52325?style=flat-square&logo=flyway&logoColor=white) |
| AI | ![Python 3.12](https://img.shields.io/badge/Python%203.12-3776AB?style=flat-square&logo=python&logoColor=white) ![FastAPI](https://img.shields.io/badge/FastAPI-007F73?style=flat-square&logo=fastapi&logoColor=white) ![LangGraph](https://img.shields.io/badge/LangGraph-235849?style=flat-square&logo=langgraph&logoColor=white) ![LLM](https://img.shields.io/badge/LLM-463488?style=flat-square) ![사업보고서 RAG](https://img.shields.io/badge/%EC%82%AC%EC%97%85%EB%B3%B4%EA%B3%A0%EC%84%9C%20RAG-463488?style=flat-square) |
| 데이터 | ![Apache Hadoop](https://img.shields.io/badge/Apache%20Hadoop-66512F?style=flat-square&logo=apachehadoop&logoColor=white) ![Apache Spark](https://img.shields.io/badge/Apache%20Spark-AF391A?style=flat-square&logo=apachespark&logoColor=white) ![PostgreSQL 18](https://img.shields.io/badge/PostgreSQL%2018-4169A1?style=flat-square&logo=postgresql&logoColor=white) |
| 인프라 / CI | ![Docker Compose](https://img.shields.io/badge/Docker%20Compose-1866B5?style=flat-square&logo=docker&logoColor=white) ![nginx](https://img.shields.io/badge/nginx-007E39?style=flat-square&logo=nginx&logoColor=white) ![Jenkins](https://img.shields.io/badge/Jenkins-A93E33?style=flat-square&logo=jenkins&logoColor=white) |
| 테스트 | ![Vitest](https://img.shields.io/badge/Vitest-486A22?style=flat-square&logo=vitest&logoColor=white) ![JUnit](https://img.shields.io/badge/JUnit-A22C39?style=flat-square&logo=junit5&logoColor=white) ![Python unittest](https://img.shields.io/badge/Python%20unittest-3776AB?style=flat-square&logo=python&logoColor=white) |
| 외부 데이터 | OpenDART 공시 · Google News RSS |

## 4. Architecture

```mermaid
flowchart LR
    User["사용자 브라우저"] --> Proxy["nginx"]
    Proxy -->|"웹 화면"| FE["React"]
    Proxy -->|"/api"| BE["Spring Boot"]
    BE --> DB[("PostgreSQL")]
    BE -->|"공고, 자소서, 기업 분석"| AI["FastAPI · LangGraph"]
    BE -->|"면접 질문, 답변 분석"| LLM["LLM"]
    AI -->|"기업 지표, 공시 근거 조회"| DB
    AI --> LLM
    DART["OpenDART · Google News RSS"] --> Batch["수집, 정규화, 적재"]
    Batch --> DB
```

- **Spring Boot**가 인증, 데이터 접근 권한, 사용자 기록을 맡습니다. 브라우저 요청은 Spring을 거쳐 내부 AI 서비스로 전달됩니다.
- **FastAPI**는 공고, 경험, 글쓰기 분석과 기업 근거 검색을 처리합니다. 총괄은 요청에 필요한 담당을 고르고 결과를 종합합니다.
- **데이터 파이프라인**은 웹 요청 경로와 별도로 돌아갑니다. 수집하고 정규화한 자료를 적재하면 화면 API와 기업 분석 담당이 함께 조회합니다.

[DB 스키마](docs/design/db-schema.md) · [총괄 에이전트 API](docs/api/supervisor-agent-api.md) · [인프라 구성](infra/README.md)

## 이민재(minjae5024) 담당

배포 환경(Jenkins, EC2, HTTPS, 환경별 배포), 세션 로그인과 이메일 인증, AI 모의 면접(서버 전체와 화면 첫 버전, 비언어와 음성 피드백), 채용공고 이미지 인식 개선을 맡았고, 팀원의 MR 병합을 담당했습니다.

| 영역 | 경로 |
|---|---|
| 배포 | `Jenkinsfile`, `infra` |
| 로그인과 이메일 인증 | `backend/src/main/java/com/ssafy/companyanalysis/auth`, `frontend/src/features/auth` |
| AI 모의 면접 | `backend/src/main/java/com/ssafy/companyanalysis/interview`, `frontend/src/features/interview` |

| 커밋 | 내용 |
|---|---|
| `da47753` | EC2 배포 구조, HTTPS, Jenkins 도입 |
| `c8da696` | CD 배포 단계 추가, 환경별 이미지 태그 분리 |
| `13e47e1` | 세션 기반 로그인과 이메일 인증 |
| `a7c61be`, `61de072` | AI 모의 면접, 비언어와 음성 피드백 |
| `776581f` | 채용공고 파싱 개선 |
