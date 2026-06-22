---
name: decision
description: 의사결정을 docs/decisions/<name>.md 규약으로 박제(초안·태깅·supersede·인덱스). 결정이 포착됐을 때 또는 "결정 기록/ADR 작성" 요청 시 사용.
---

# /adr:decision — 의사결정 박제

논의·구현에서 나온 결정을 `docs/decisions/<name>.md` 규약으로 기록한다. **초안은 에이전트가, 합의는 사람이.**

## 언제 띄우나 (포착)

구현·논의 중 다음 중 하나라도 YES면 결정 후보 → 초안을 띄운다:

1. **숨은 이유** — 코드만 보고 "왜 이렇게 했는지" 알 수 없다
2. **대안 존재** — 다르게 짤 수도 있었다 (임의로 보이는 선택)
3. **번복** — 기존 동작/결정을 바꾼다
4. **파급** — 다른 도메인·공용 계약·상대 작업에 영향
5. **되돌림 유혹** — 나중에 누가 "버그인 줄 알고" 지울 만하다

전부 NO → 기록하지 않는다 (코드가 곧 기록). 남발은 노이즈다.

## 규약 (절대 어기지 말 것)

- **위치**: 루트 `docs/decisions/<name>.md` — kebab-case slug, 도메인 폴더 없음.
- **앵커**: 결정이 박힌 코드 지점에 한 줄 — `// 결정: <한 줄 요지> — docs/decisions/<name>.md`
- **불변**: 한 번 머지된 결정 본문은 고치지 않는다. 번복은 삭제가 아니라 새 파일.

## 초안 절차

1. **무게 판정** — 리트머스 "뒤집으면 다른 코드까지 줄줄이 바뀌나?"
   - YES → `type: 구조`, 풀 본문 (맥락·결정·대안·결과). 참고: `templates/decision-구조.md`
   - NO → `type: 동작`, 한 줄 본문. 참고: `templates/decision-동작.md`
2. **frontmatter**: `status: accepted` · `type` · `scope: web|app|shared` · `tags: [...]` · `date: YYYY-MM-DD` · (번복이면 `supersedes: <old-name>`)
3. **본문**: 구조는 맥락·결정·대안·결과, 동작은 "결정 한 문장 + 이유 + 관련".
4. **앵커 삽입**: 결정이 박힌 코드 지점에 `// 결정:` 한 줄.
5. **사람에게 합의 요청** — 확정은 사람의 몫.

## 번복(supersede) 절차

1. 새 결정 파일 생성, frontmatter에 `supersedes: <old-name>`.
2. 옛 파일은 **삭제 금지** — frontmatter 두 줄만 갱신: `status: superseded` + `superseded-by: <new-name>`. 본문은 그대로.
3. 죽은 결정이 쌓이면 `docs/decisions/archive/`로 이동(히스토리 보존, 활성 grep셋 축소).

## 발견 (grep, 통째 로드 X)

결정을 찾을 땐 작업 도메인·키워드로 `docs/decisions/`를 grep한다. 비용이 총 결정 수가 아니라 이번 작업에 비례하게. 인덱스(있다면)는 사람용 네비게이션이며, 결정 추가·번복 시 이 스킬이 재생성한다.
