# Private Ethereum Network Setup with Geth

이 저장소는 Information Security 과제용으로, Docker 기반 Ubuntu 환경에서 Geth를 사용해 private Ethereum network를 구성하고 실습 결과를 보고서로 정리한 자료입니다.

## 목적

Geth 1.8.16을 이용해 독립적인 private Ethereum blockchain을 만들고, 다음 과정을 실제 터미널 실행 결과와 스크린샷으로 증명합니다.

- `genesis.json` 작성 및 `geth init`을 통한 genesis state 초기화
- Ethereum account 생성 및 coinbase account 확인
- `miner.start(1)`을 통한 mining activation
- mining reward로 인한 account balance 증가 확인
- account unlock 후 5 ether transaction 생성 및 confirmation 확인

보고서에는 실습 가이드의 요구사항뿐 아니라, 수업 자료인 NISTIR 8202 기반 blockchain 개념도 짧게 연결해 설명했습니다.

## 저장소 구조

```text
.
├── README.md
├── Dockerfile
├── genesis.json
├── docs/
│   ├── Blockchain-NISTIR8202.pdf
│   └── New Blockchain Application Development Guide.pdf
└── report/
    ├── report.tex
    ├── report.pdf
    ├── terminal_session_notes.txt
    └── screenshots/
        ├── genesis.json.png
        ├── genesis_file_initialization.png
        ├── personal.newAccount.png
        ├── miner.start.png
        ├── getBalance.png
        ├── unlockAccount_sendTransaction.png
        └── transaction_balance.png
```

## 주요 파일

| 파일 | 설명 |
|---|---|
| `Dockerfile` | Docker 기반 Ubuntu/Geth 실습 환경 정의 |
| `genesis.json` | private Ethereum network의 custom genesis block 설정 |
| `report/report.pdf` | 최종 제출용 PDF 보고서 |
| `report/report.tex` | 보고서 LaTeX 원본 |
| `report/terminal_session_notes.txt` | 실습 중 실행한 전체 터미널 세션 기록 |
| `report/screenshots/` | 보고서에 포함된 단계별 증거 스크린샷 |
| `docs/New Blockchain Application Development Guide.pdf` | 과제 실습 가이드 |
| `docs/Blockchain-NISTIR8202.pdf` | 수업에서 사용한 NISTIR 8202 기반 강의자료 |

## 보고서 요약

보고서는 `Private Ethereum Network Setup with Geth`라는 제목으로 작성되었고, private Ethereum network 구축 과정을 단계별로 설명합니다.

핵심 결과는 다음과 같습니다.

- `genesis.json`의 `chainId`, `difficulty`, `gasLimit`, `coinbase`, `alloc` 값을 설정했습니다.
- `geth init` 실행 결과 `chaindata`와 `lightchaindata`에 genesis state가 정상 기록되었습니다.
- `personal.newAccount`로 3개의 계정을 생성했습니다.
- `eth.coinbase`가 `eth.accounts[0]`와 동일함을 확인했습니다.
- `miner.start(1)` 이후 `eth.mining`이 `true`를 반환했습니다.
- mining 후 `eth.accounts[0]`의 balance가 `15 ether`로 증가했습니다.
- `eth.accounts[0]`에서 `eth.accounts[2]`로 `5 ether`를 전송했습니다.
- transaction은 `blockNumber: 495`에 포함되었고, 수신 계정 balance가 `5 ether`로 변경되었습니다.

## 가이드라인 요구사항 대응

| 채점 항목 | 보고서/스크린샷 증거 | 상태 |
|---|---|---|
| Genesis File Initialization | `report/screenshots/genesis.json.png`, `report/screenshots/genesis_file_initialization.png` | 충족 |
| Account Creation | `report/screenshots/personal.newAccount.png` | 충족 |
| Mining Activation | `report/screenshots/miner.start.png` | 충족 |
| Block Creation & Balance | `report/screenshots/getBalance.png` | 충족 |
| Transaction Test | `report/screenshots/unlockAccount_sendTransaction.png`, `report/screenshots/transaction_balance.png` | 충족 |

## 보고서 재생성 방법

LaTeX 환경이 설치되어 있다면 `report/` 디렉터리에서 다음 명령으로 PDF를 다시 생성할 수 있습니다.

```bash
cd report
pdflatex report.tex
```

이미지는 `report/screenshots/` 디렉터리를 기준으로 참조되므로, `report.tex`를 컴파일할 때 해당 디렉터리 구조를 유지해야 합니다.

## 참고

이 실습은 single-node private lab network에서 수행되었습니다. 따라서 block creation, mining, transaction recording의 동작 원리를 확인하는 데 목적이 있으며, public blockchain과 같은 분산 복원성이나 adversarial consensus 환경을 완전히 재현하지는 않습니다.
