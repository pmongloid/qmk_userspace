# my_keymap 추가 키 설명

기본 키맵에는 배치되어 있지 않습니다. Argos에서 원하는 자리에 넣어야 동작합니다.

## 한눈에 보기

| 키 | 코드값 | 동작 |
|---|---|---|
| `DT_UP` | `0x7C71` | Tapping Term 10ms 늘리기 |
| `DT_DOWN` | `0x7C72` | Tapping Term 10ms 줄이기 |
| `DT_PRNT` | `0x7C70` | 현재 Tapping Term을 글자로 입력 |
| `QK_REP` | `0x7C79` | 직전 키 반복 |
| `QK_LLCK` | `0x7C7B` | 현재 레이어 고정/해제 |
| `QK_USER_0` (`PH_TOGG`) | `0x7E40` | Permissive Hold 켜기/끄기 |
| `QK_USER_1` (`CH_TOGG`) | `0x7E41` | Chordal Hold 켜기/끄기 |
| `QK_USER_2` (`HOLD_PRNT`) | `0x7E42` | 위 두 기능의 상태를 글자로 입력 |

## Tapping Term 조절

Tapping Term은 탭과 홀드를 구분하는 시간입니다. 기본값은 200ms, 조절 범위는 100~500ms입니다.

- 늘리면 타이핑 중 실수로 모드가 걸리는 일이 줄고, 줄이면 모드가 더 빨리 걸립니다.
- Argos의 Tapping Term과 같은 값을 바꾸며, 바로 저장됩니다.
- 간격과 범위는 `keyboards/bastardkb/charybdis/4x6/keymaps/my_keymap/config.h`의 `TAPPING_TERM_STEP`, `TAPPING_TERM_MIN`, `TAPPING_TERM_MAX`로 바꿉니다.

## Repeat Key

방금 누른 키를 다시 입력합니다. 누르고 있으면 자동 반복되고, `Ctrl+Z` 같은 단축키도 반복합니다.

## Layer Lock

고정하려는 레이어 안에 배치합니다.

1. `LOWER` 같은 레이어 키를 누른 채 `QK_LLCK`를 한 번 누르면 레이어가 고정됩니다.
2. `QK_LLCK`나 그 레이어 키를 다시 누르면 풀립니다.

## Permissive Hold / Chordal Hold

둘 다 처음에는 꺼져 있고, 바꾼 상태는 저장됩니다. `QK_USER_2`를 누르면 `ph1 ch0`처럼 입력됩니다(1이 켜짐).

- **Permissive Hold**: 모드 키를 누른 채 다른 키를 눌렀다 떼면, Tapping Term을 기다리지 않고 모드로 처리합니다.
- **Chordal Hold**: Tapping Term 안에 같은 손의 키를 누르면 모드가 아닌 글자로 처리합니다. 엄지 키는 제외됩니다.

`F`가 `LSFT_T(KC_F)`일 때, Tapping Term 안에 `F`를 누른 채 다른 키를 눌렀다 뗀 결과:

| 설정 | `F` + `A` (같은 손) | `F` + `J` (반대 손) |
|---|---|---|
| 둘 다 끔 | `fa` | `fj` |
| Permissive Hold만 켬 | `A` | `J` |
| 둘 다 켬 (추천) | `fa` | `J` |

Chordal Hold를 켠 상태에서 한 손 단축키를 쓰려면, 모드 키를 Tapping Term보다 오래 누른 다음 다른 키를 누릅니다.

## 별도 키 없이 동작하는 기능

- **Caps Word**: 왼쪽 Shift(`KC_LSFT`)와 오른쪽 Shift(`KC_RSFT`)를 함께 누르면 켜집니다. Space 등을 누르거나 5초 동안 입력이 없으면 꺼집니다.
- **Quick Tap Term**: 기본값이 0이라, 탭한 뒤 바로 다시 눌러 유지해도 글자가 반복되지 않습니다. 대신 `QK_REP`를 쓰면 됩니다.

## 주의

다른 날짜에 빌드한 펌웨어를 플래싱하면 키맵과 Argos 설정이 모두 초기화됩니다. 플래싱 전에 백업하세요.
