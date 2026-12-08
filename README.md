# JMeter Performance Test - TMDB API

TMDB API를 대상으로 한 JMeter 기반 성능 테스트 포트폴리오입니다.

## 테스트 목표

| 항목 | SLA 기준 |
|------|----------|
| 응답시간 | 2,000ms 이내 |
| 에러율 | 0% |

## 테스트 시나리오

| TC ID | 시나리오 | 가상 유저 | Ramp-up | 반복 |
|-------|----------|-----------|---------|------|
| TC-PERF-001 | 인기 영화 목록 조회 (`GET /movie/popular`) | 20 | 20s | 2 |
| TC-PERF-002 | 영화 검색 (`GET /search/movie`) | 10 | 10s | 2 |
| TC-PERF-003 | 영화 상세 조회 (`GET /movie/{movie_id}`) | 15 | 15s | 2 |

- TC-PERF-002: CSV 기반 검색어 데이터 주입 (`docs/search_keywords.csv`)
- TC-PERF-003: CSV 기반 movie_id 데이터 주입 (`docs/movie_ids.csv`)

## 테스트 결과

| 시나리오 | Samples | Error % | Average (ms) | 90th pct (ms) | 95th pct (ms) | Throughput (req/s) |
|----------|---------|---------|--------------|----------------|----------------|---------------------|
| GET /movie/popular | 40 | 0.00% | 353 | 764 | 822 | 1.95 |
| GET /search/movie | 20 | 0.00% | 402 | 736 | 1117 | 1.90 |
| GET /movie/{movie_id} | 30 | 0.00% | 350 | 726 | 917 | 1.92 |
| **Total** | **90** | **0.00%** | **363** | **727** | **818** | **4.38** |

**결과 요약**
- 전 시나리오 에러율 0%, SLA 기준 충족
- 전체 평균 응답시간 363ms (기준 2,000ms 대비 82% 여유)
- 99th percentile 최대 1,164ms로 최악 조건에서도 SLA 이내

## 프로젝트 구조

```
JMeterPerformanceTest/
├── test-plans/
│   └── tmdb_popular_movie.jmx   # 테스트 플랜 (TC-PERF-001~003)
├── docs/
│   ├── search_keywords.csv      # TC-PERF-002 검색어 데이터
│   └── movie_ids.csv            # TC-PERF-003 movie_id 데이터
├── results/                     # 테스트 결과 jtl (gitignore)
├── reports/                     # HTML 리포트 (gitignore)
└── run_test.bat                 # 테스트 실행 + 리포트 생성 자동화 스크립트
```

## 실행 방법

```bat
:: 1) TMDB에서 발급받은 API 키를 환경변수로 넣기 (파일에는 적지 않음)
set TMDB_API_KEY=발급받은키
:: 2) JMeter가 PATH에 없으면 설치 폴더도 알려주기
set JMETER_HOME=C:\설치폴더\JMeter
:: 3) 실행
run_test.bat
```

실행 시 자동으로:
1. Non-GUI 모드로 테스트 실행 → `results/result.jtl` 저장
2. HTML 리포트 생성 → `reports/html/index.html` 브라우저 자동 오픈

## 기술 스택

- Apache JMeter 5.6.3
- TMDB API v3
- CSV Data Set Config (데이터 주입)
- Response Assertion / Duration Assertion

## 최근 정리 (2026-12-09)

- 테스트 계획 파일에 **TMDB API 키가 그대로 적혀 있던 것을 지우고**, 실행할 때 환경변수(`TMDB_API_KEY`)로 넣도록 바꿨습니다.
- `run_test.bat`과 테스트 계획 파일에 제 PC 경로(`C:\Users\...`)가 박혀 있어서 다른 PC에서는 안 돌아갔습니다. 파일 위치 기준 경로로 바꿨습니다.
- 확인: 가짜 키로 실행해서 요청 90건이 모두 나가고(키가 가짜라 응답은 401), CSV 데이터도 정상으로 읽히는 것을 확인했습니다.
