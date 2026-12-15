// 보컬 이름과 기본 색은 모든 곡 데이터베이스에서 공통으로 사용합니다.
// 예외적인 색상은 databaseColors에 곡 데이터베이스 ID별로 지정합니다.
// SERA처럼 글자색 예외가 있을 때만 textColor를 지정합니다.
//
// entries 항목 형식:
// { id: "stable-vocalist-id", names: { ko: "", en: "", ja: "" }, color: "#RRGGBB", databaseColors: { tsukuyomi: "#RRGGBB", theBinary: "#RRGGBB" }, textColor: "#RRGGBB" }
//
// 곡 카탈로그 형식:
// vocalists: { "곡의 일본어 원제": ["stable-vocalist-id"] }

const vocalDatabase = window.musicDatabase.vocalDatabase;
vocalDatabase.entries = [
  { id: 'mikoto', names: { ko: 'mikoto', en: 'mikoto', ja: 'mikoto' }, color: '#FFFF00', textColor: '#000000' },
  { id: 'yue', names: { ko: 'Yue', en: 'Yue', ja: 'Yue' }, color: '#7d45ff' },
  { id: 'juna', names: { ko: 'Juna', en: 'Juna', ja: 'Juna' }, color: '#22aa11' },
  { id: 'mido', names: { ko: 'mido', en: 'mido', ja: 'mido' }, color: '#ff0000', databaseColors: { tsukuyomi: '#ff0000', theBinary: '#22aa11' } },
  { id: 'noa', names: { ko: 'noa', en: 'noa', ja: 'noa' }, color: '#ff7300' },
  { id: 'akamaru', names: { ko: 'akamaru', en: 'akamaru', ja: 'akamaru' }, color: '#ff0000' },
  { id: 'sera', names: { ko: 'SERA', en: 'SERA', ja: 'SERA' }, color: '#c8f7ff', textColor: '#000000' },
  { id: 'yoshino', names: { ko: 'Yoshino', en: 'Yoshino', ja: 'Yoshino' }, color: '#000000' },
  { id: 'inst', names: { ko: 'inst.', en: 'inst.', ja: 'inst.' }, color: '#555866' },
  { id: 'other', names: { ko: '기타', en: 'Other', ja: 'その他' }, color: '#ffffff', textColor: '#000000' }
];