class_name StoryData
## 제2장~제5장 이야기, 장(章) 설정, 장별 길 위 대화
## 인물: 윤도결(포도대장) · 서휘(왈패 대장, 푸른 눈의 혼혈, 애체(안경)) · 백운(다래 할아버지 = 왈패 대대장)

# ── 장 설정 ─────────────────────────────────────────────
# board: 보드 파일 / days: 기한 / goal: 목적지 이름 / goal_pre·goal_battle·goal_lose_ok: 목적지에서 벌어지는 이야기와 싸움
# stages: 작은 맵들 (map: assets/data/stages/<map>.json, after: 그 맵을 끝낸 뒤 나오는 이야기)
# world: true 이면 대동여지도식 큰 지도(board)를 그대로 쓴다
const CHAPTERS := {
	1: {"title": "제1장  누명", "goal": "화엄골", "intro": "PROLOGUE", "end": "CHAPTER1_END",
		"stages": [{"map": "s1_0", "goal": "운종가 약재상을 돌며\n당귀·감초·숙지황을 구해 약방으로 돌아가라.", "name": "운종가 약재 심부름", "after": "PROLOGUE_B", "after_story": true,
				"errand": ["당귀", "감초", "숙지황"], "foes": {"walpae": "walpae", "pojol": "walpae"}, "extra_guards": 1},
			{"map": "s1_1", "goal": "다래와 함께 포졸들의 눈을 피해\n운종가를 지나 숭례문까지 가라.", "name": "한양 빠져나가기", "after": "C1_OUT", "after_story": true, "ally": "darae_flee"},
			{"map": "s1_2", "goal": "뒤쫓는 그림자를 따돌리고\n지리산 화엄골의 백운 노인을 찾아가라.", "name": "화엄골 가는 길", "ally": "darae_flee"}],
		"goal_text": "안개 낀 계곡 끝, 대숲 속 초당이 보인다.\n지리산 화엄골에 도착했다!", "goal_title": "화엄골", "goal_pic": "friend", "goal_bg": "byeolchae",
		"end_battle": "shadow_s", "end_after": "CH1_AFTER_SHADOW"},
	2: {"title": "제2장  남장", "goal": "한양 약방", "intro": "CH2_INTRO", "end": "CH2_END",
		"stages": [{"map": "s2_1", "goal": "남장이 들키지 않게 조심하며\n고갯길 검문소를 피해 지나가라.", "name": "검문소 피해 가기", "after": "C2_DOGYEOL", "ally": "darae_disguise"},
			{"map": "s2_3", "goal": "한양 도성으로 들어가\n허 의원의 약방까지 가라.", "name": "한양 약방으로", "ally": "darae_disguise"}],
		"goal_pre": "CH2_GOAL", "goal_battle": "seohwi"},
	3: {"title": "제3장  왈패 소굴", "goal": "왈패 소굴", "intro": "CH3_INTRO", "end": "CH3_END",
		"stages": [{"map": "s3_0", "goal": "서휘와 함께 흑룡파 왈패들을 몰아내고\n다친 아이들을 데리고 소굴로 돌아와라.", "name": "서휘와 흑룡파 몰아내기", "after": "C3_HEUK_ORDER", "ally": "seohwi"},
			{"map": "s3_h", "goal": "인삼·황기·감초를 구해\n왈패 소굴로 돌아와라.", "name": "자양강장 약재 찾기", "after": "C3_BREW", "errand": ["인삼", "황기", "감초"]},
			{"map": "s3_1", "goal": "청계천을 돌며 약재를 더 모아\n왈패 소굴로 돌아와라.", "name": "청계천 약재 심부름", "after": "C3_DOGYEOL"},
			{"map": "s3_c", "goal": "포졸들을 피해\n서휘가 달아난 골목을 쫓아가라.", "name": "서휘를 쫓아서", "after": "C3_CHASE", "foes": {"walpae": "pojol", "pojol": "pojol"},
				"talks": [{"who": "물장수", "text": "방금 금발 사내가 지붕으로 넘어갔소.\n저쪽 수표교 쪽이오. 꼬마도 얼른 숨어!"},
					{"who": "엿장수", "text": "포졸들이 수표교를 에워싸고 있어.\n…저 금발 청년, 우리 골목 아이들 엿값 대 주던 사람인데."},
					{"who": "백성", "text": "쉿, 이 담 밑으로 지나가.\n포졸들은 큰길만 지키고 있으니까."}]},
			{"map": "s3_d", "goal": "서휘와 함께 포졸들의 눈을 피해\n광통교 아래 새 소굴로 가라.", "name": "새 소굴로", "after": "C3_NEWDEN", "ally": "seohwi", "foes": {"walpae": "pojol", "pojol": "pojol"}},
			{"map": "s3_k", "goal": "서휘와 함께 청계천 하류 소금 창고로 숨어들어\n흑룡파 두목을 쓰러뜨리고 아이들을 구하라.", "name": "소금 창고의 아이들", "after": "C3_HK2", "ally": "seohwi", "after_battle": {"battle": "heukdu2", "pre": "C3_HK2_PRE", "post": "C3_HK2_POST", "after_last": true}},
			{"map": "s3_2", "goal": "약 보따리를 들고\n종로 뒷골목을 지나 왈패 소굴로 돌아가라.", "name": "종로 뒷골목", "after": "C3_TRUTH"},
			{"map": "s3_3", "goal": "서휘가 기다리는\n남산 아래 공터로 가라.", "name": "남산 아래 결투", "after": "C3_GLOOM", "after_battle": {"battle": "seohwi2", "pre": "C3_BOSS", "post": "C3_BOSS_WIN", "after_last": true}},
			{"map": "s3_e", "goal": "서휘와 함께 대대장의 복면 호위꾼 눈을 피해\n소굴 안쪽 방 벽장까지 숨어들어라.", "name": "소굴 안쪽 방으로", "bg": "den2_night", "ally": "seohwi", "foes": {"walpae": "masked_guard", "pojol": "masked_guard"}}],
		"goal_text": "광통교 아래 새 소굴.\n안쪽 방에서 낮은 목소리가 새어 나온다…", "goal_title": "새 소굴", "goal_pic": "", "goal_bg": "den2_night"},
	4: {"title": "제4장  대대장", "goal": "천수각", "intro": "CH4_INTRO", "end": "CH4_END",
		"stages": [{"map": "s4_0", "goal": "서휘와 함께 성 밖 병든 마을을 돌며\n앓는 이들을 살펴라.", "foes": {"walpae": "walpae", "pojol": "pojol"}, "name": "성 밖 병든 마을", "after": "C4_PLAGUE", "ally": "seohwi"},
			{"map": "s4_h", "goal": "장마가 오기 전에\n아이들 약에 쓸 약초를 모아라.", "name": "아이들 약초 캐기", "after": "C4_RAINY", "ally": "", "errand": ["도라지", "감초", "금은화"]},
			{"map": "s4_1", "rain": true, "goal": "쏟아지는 비를 뚫고 청계천을 지나\n소굴로 돌아가라.", "foes": {"walpae": "walpae", "pojol": "pojol"}, "name": "비 오는 청계천", "after": "C4_STREAM", "ally": ""},
			{"map": "s4_2", "goal": "서휘와 함께 군산 포구를 뒤져\n대대장의 돈이 흘러간 흔적을 찾아라.", "name": "군산 포구 뒤지기", "after": "C4_CLUE", "ally": "seohwi", "after_battle": {"battle": "baegun_mask", "pre": "C4_MASK1", "post": "C4_MASK1_FLEE", "after_last": true}},
			{"map": "s4_p", "goal": "화엄골 아래 산기슭을 돌며\n감초·녹두·박하를 모두 구해라.", "name": "화엄골 아래 약초 캐기", "after": "C4_PREP", "ally": "seohwi", "errand": ["감초", "녹두", "박하"]},
			{"map": "s4_3", "goal": "서휘와 함께\n지리산 화엄골, 백운의 성 앞까지 가라.", "name": "화엄골 가는 길", "after": "C4_CASTLE", "ally": "seohwi",
				"after_battle": {"battle": "seohwi3", "pre": "C4_GATE_PRE", "post": "C4_GATE_POST"}},
			{"map": "s4_f1", "goal": "백운의 성 1층 창고를 지나\n위층으로 오르는 계단을 찾아라.", "foes": {"walpae": "rival", "pojol": "mob"}, "name": "백운의 성 1층 · 창고", "after": "C4_F1", "ally": "seohwi"},
			{"map": "s4_f3", "goal": "쓴 약 냄새가 진동하는 2층 공방을 지나\n3층으로 올라가라.", "foes": {"walpae": "rival", "pojol": "mob"}, "name": "백운의 성 2층 · 약 공방", "after": "C4_F3", "ally": "seohwi"},
			{"map": "s4_f2", "goal": "독안개 낀 3층 회랑을 지나\n천수각으로 올라가라.", "foes": {"walpae": "rival", "pojol": "mob"}, "name": "백운의 성 3층 · 독안개 회랑", "after": "C4_F2X", "ally": "seohwi"},
			{"map": "s4_f5", "goal": "성 꼭대기 천수각으로 올라가\n백운과 마주하라.", "foes": {"walpae": "gatekeeper", "pojol": "mob"}, "name": "백운의 성 4층 · 천수각", "ally": "seohwi", "ally2_chibi": "friend"}],
		"goal_pre": "CH4_GOAL", "goal_battle": "baegun", "goal_ally": "seohwi",
		"end_battle": "darae", "end_after": "CH4_AFTER_DUEL"},
	5: {"title": "제5장  어의", "goal": "허 의원 약방", "intro": "CH5_INTRO", "end": "CH5_END",
		"stages": [{"map": "s5_0", "foes": {"walpae": "walpae", "pojol": "mob"}, "name": "한양으로 돌아가는 길", "after": "CH5_SUMMON", "ally": ""},
			{"map": "s5_g", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "경복궁 가는 길", "after": "CH5_PALACE", "ally": "dogyeol"},
			{"map": "s5_1", "goal": "빚어 둔 환심단을 들고\n성 밖 마을의 아픈 백성들을 돌봐라.", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "성 밖 마을 왕진", "after": "C5_HEAL",
				"patients": 3, "patient_pic": "addict", "patient_who": "앓는 백성", "patient_thanks": "고맙습니다, 어의 나리… 머리가 한결 맑아졌어요…",
				"patient_texts": ["사립문 앞에 사내 하나가 머리를 감싸 쥐고 주저앉아 있다.\n눈빛이 흐릿하다.\n\n\"머리가… 머리가 깨질 것 같아요…\n그 붉은 환약만 있으면 되는데…\"", "거적 위에 아낙 하나가 웅크린 채 떨고 있다.\n손끝이 얼음장 같다.\n\n\"자꾸 헛것이 보여요…\n우리 애 이름도 생각이 안 나요…\""],
				"talks": [{"who": "다래", "pic": "darae_court", "text": "{name|아}, 저 집 할머니도 같은 증상이래!\n약 보따리 이리 줘, 내가 들게.", "potion": 1}]},
			{"map": "s5_2", "hero_chibi": "hero", "goal": "종로 약재상을 돌며\n필요한 약재를 구해 와라.", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "종로에서 약재 구하기", "after": "C5_SEOHWI"},
			{"map": "s5_n", "hero_chibi": "hero", "goal": "서휘와 함께\n남산 절벽 바위틈까지 가라.", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "남산 절벽 하수오 찾기", "after": "C5_HASUO", "ally": "seohwi"},
			{"map": "s5_3", "hero_chibi": "hero", "goal": "장터를 돌며 남은 약재를 모아\n내의원 약재 창고로 가져가라.", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "장터에서 남은 약재 모으기", "after": "",
				"after_battle": {"battle": "shadow_s", "pre": "C5_SHADOW", "post": "C5_SHADOW_END"}},
			{"map": "s5_4", "hero_chibi": "hero", "goal": "윤도결과 함께 허 의원의 약방,\n그 검은 사내가 기다리는 곳으로 가라.", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "허 의원 약방으로", "ally": "dogyeol",
				"after_battle": {"battle": "shadow", "pre": "CH5_GOAL", "post": "CH5_REUNION"}},
			{"map": "s5_t", "hero_chibi": "hero", "talks_block": true, "goal": "허 의원과 함께 북촌 골목을 돌며\n왕진을 다녀와라.", "foes": {"walpae": "walpae", "pojol": "walpae"}, "name": "허 의원과 왕진", "ally": "heo", "after": "C5_LESSON_END",
				"talks": [{"who": "허 의원", "pic": "heo", "text": "{name|아}, 저 할멈 손톱을 봐라. 하얗게 질렸지?\n맥보다 손이 먼저 말해 줄 때가 있다.", "potion": 1},
					{"who": "물장수", "pic": "muljangsu", "text": "허 의원님! 일어나셨구먼요!\n아이고, 이렇게 다시 뵈니… 우리 막내 기침 좀 봐 주시오.", "potion": 1},
					{"who": "허 의원", "pic": "heo", "text": "약은 병에 쓰는 게 아니라 사람에게 쓰는 거다.\n같은 기침이라도, 저 사람이 오늘 무얼 먹었는지부터 물어라."},
					{"who": "주막 주모", "pic": "jumo", "text": "의원님, 약값은 다음 장에 꼭…\n아이고, 또 안 받으신다고요? 이 은혜를 어찌…", "potion": 1}]}],
		"goal_text": "노을 진 골목 끝에 약방 대문이 보인다.\n허 의원의 걸음이 조금씩 느려졌다.", "goal_title": "허 의원 약방", "goal_pic": "", "goal_bg": "yakbang_calm"},
	6: {"title": "제6장  작별", "goal": "산마루 약초밭", "intro": "CH6F_INTRO", "end": "CH6F_END", "stage_ally": "darae",
		"stages": [{"map": "s6_r", "rain": true, "goal": "비 내리는 밤길을 걸어라.", "name": "비 내리는 밤길", "after": "C6_RAIN", "after_story": true, "ally": "seohwi", "quiet_ally": true, "foes": {"walpae": "walpae", "pojol": "walpae"}},
			{"map": "s6_2", "goal": "다래와 함께 북한산에 올라 약초를 가르치며\n산마루 약초밭까지 가라.", "name": "산마루 약초밭으로", "after": "C6_HILL", "after_story": true},
			{"map": "s6_p", "hero_chibi": "hero", "goal": "윤도결을 따라 인왕산 숲길을 올라\n그가 아끼는 숨은 계곡까지 가라.", "name": "인왕산 숲길", "ally": "dogyeol", "foes": {"walpae": "walpae", "pojol": "walpae"},
				"talks": [{"who": "나무꾼", "text": "아이고, 포도대장 나리 아니십니까. 오늘은 혼자가 아니시구먼요.\n…두 분 참 잘 어울리십니다, 허허."},
					{"who": "윤도결", "pic": "jongsagwan_blush", "text": "…걸음이 빠르군. 천천히 가자.\n오늘은 쫓을 사람도 없으니."}]}],
		"goal_text": "숲을 빠져나오자, 작은 폭포가 쏟아지는 맑은 소가 나타났다.\n윤도결만 아는 숨은 계곡이었다.", "goal_title": "숨은 계곡", "goal_pic": "", "goal_bg": "dogyeol_valley"},
	7: {"title": "제7장  만리길", "world": true, "board": "board6", "days": 36, "goal": "화란", "intro": "CH6_INTRO", "end": "CH6_END",
		"goal_text": "멀리 바닷가에 풍차가 보인다.\n서쪽 끝 나라, 화란에 닿았다!", "goal_title": "화란", "goal_pic": "", "goal_bg": "holland_coast"},
	8: {"title": "제8장  화란의 봄", "goal": "풍차 언덕", "intro": "CH7_INTRO", "end": "CH7_END", "stage_ally": "seohwi",
		"stages": [{"map": "s7_c", "goal": "배를 댄 포구에서 해안길을 따라\n바닷가 작은 마을로 가라.", "name": "화란 해안길", "after": "C7_MEET", "ally": "", "foes": {"walpae": "haejeok", "pojol": "haejeok"}},
			{"map": "s7_1", "goal": "역병 도는 마을을 돌며\n앓는 사람들을 치료하라.", "name": "역병 도는 마을", "after": "C7_MID", "patients": 3},
			{"map": "s7_r", "goal": "학교에서 다락방까지 이어진 골목을 지나며\n쥐굴 네 곳을 모두 막아라.", "name": "쥐굴 막기, 다락방 가는 길", "after": "C7_NIGHT", "ally": "", "patients": 4, "holes": true, "hole_fights": 3},
			{"map": "s7_s", "name": "학교 가는 밤길", "after": "C7_NIGHT_B", "ally": "", "patients": 2},
			{"map": "s7_2", "goal": "서휘와 함께 마을 골목을 돌며\n앓는 마을 사람들을 돌봐라.", "name": "마을 골목 왕진", "after": "C7_SICK", "patients": 3},
			{"map": "s7_m", "goal": "서휘와 함께 언덕을 올라\n멈춘 풍차의 풍차지기를 찾아가라.", "name": "풍차 언덕 가는 길", "after": "C7_SICK_B"},
			{"map": "s7_3", "goal": "서휘의 쪽지를 따라\n겨울 항구 창고까지 가라.", "name": "겨울 항구 가는 길", "ally": "", "foes": {"walpae": "haejeok", "pojol": "haejeok"}}],
		"goal_text": "겨울 항구 창고 앞.\n서휘가 커다란 보따리를 안고 기다리고 있었다.", "goal_title": "겨울 항구", "goal_pic": "seohwi_dutch", "goal_bg": "holland_coast"},
	9: {"title": "마지막 장  돌아오는 봄", "goal": "남산 아래 새집", "intro": "C9_LEAVE", "end": "CH9_END", "epilogue": "EPILOGUE", "stage_ally": "seohwi",
		"stages": [{"map": "s9_f", "goal": "서휘와 함께 봄 들판과 바닷가 모래언덕을 돌며\n약초를 모아라.", "name": "봄 들판 약초 캐기", "after": "C9_DUNE", "ally_pic": "seohwi_dutch", "errand": ["카밀레", "딱총나무꽃", "민들레"], "foes": {"walpae": "rat", "pojol": "rat"},
				"talks": [{"who": "마을 아이", "pic": "dutch_child", "text": "의원님, 이 노란 꽃도 약초예요?\n우리 엄마는 민들레 잎을 빵에 얹어 먹던데!", "potion": 1},
					{"who": "빵집 주인", "pic": "dutch_baker", "text": "약초 캐러 가시오? 이 빵 들고 가시오.\n들판 바람이 아직 차다오.", "potion": 1},
					{"who": "어부", "pic": "dutch_fisherman", "text": "모래언덕 너머에 하얀 딱총나무꽃이 한창이더이다.\n바람 불면 꽃잎이 눈처럼 날리지.", "coin": 2}]},
			{"map": "s9_h", "talks_block": true, "name": "마지막 왕진 길", "after": "C9_LEAVE2", "ally_pic": "seohwi_dutch", "foes": {"walpae": "haejeok", "pojol": "haejeok"},
				"talks": [{"who": "마을 아이", "pic": "dutch_child", "text": "의원님! 저 이제 끓인 물만 마셔요.\n약속 지켰죠? 헤헤.", "potion": 1},
					{"who": "어부", "pic": "dutch_fisherman", "text": "이 팔뚝 좀 보시오, 이젠 그물 두 개도 끈다오!\n…떠난다는 소문이 정말이었구먼.", "coin": 2},
					{"who": "우물가 아이 엄마", "pic": "dutch_woman", "text": "다락방은 그대로 둘게요.\n언제든 다시 오시면 의원님 방이에요.", "potion": 1},
					{"who": "풍차지기", "pic": "dutch_miller", "text": "허허, 마지막 왕진인가. 이 늙은이는 보다시피 쌩쌩하네.\n자네 쓴 약 덕일세.", "coin": 2},
					{"who": "빵집 주인", "pic": "dutch_baker", "text": "우리 꼬마는 요즘 감기 한 번 안 걸리오.\n…배웅은 항구에서 제대로 하리다!", "potion": 1}]},
			{"map": "h_port", "goal": "배웅 나온 마을 사람들 사이를 지나\n항구에 정박한 상선까지 가라.", "ally_pic": "seohwi_dutch", "name": "화란 항구, 떠나는 날", "after": "C9_SHIP", "foes": {"walpae": "haejeok", "pojol": "haejeok"}},
			{"board": "board7", "world": true, "days": 36, "name": "귀향의 만리길", "goal": "한양", "after": "C9_RETURN", "after_story": true, "ally_pic": "seohwi_dutch", "foes": {"walpae": "haejeok", "pojol": "haejeok"},
				"goal_text": "강 건너 산마루 너머로 낯익은 산세가 보인다.\n마침내 조선 땅에 돌아왔다!", "goal_title": "조선 땅", "goal_pic": "", "goal_bg": "spring_path",
				"talks": [{"who": "얀", "pic": "redhair_sailor", "text": "의원님, 등주까지는 이 배가 꼭 모셔다드릴게요!\n…멀미약은 이번에도 의원님 거 주세요.", "potion": 1},
					{"who": "선장", "pic": "dutch_captain", "text": "갈 때 받은 선의 품삯일세. 올 때 몫까지 미리 주지.\n조선에 닿거든 좋은 약방 차리게나.", "coin": 4},
					{"who": "서휘", "pic": "seohwi_dutch", "text": "…돌아가는 바닷길은 갈 때보다 짧게 느껴지는군.\n네가 옆에 있어서 그런가.", "potion": 1},
					{"who": "얀", "pic": "redhair_sailor", "text": "남쪽 바다 해적들, 선생님이 지난번에 혼쭐을 내서\n요즘은 잠잠하대요! 그래도 조심하세요.", "coin": 2}]},
			{"map": "s9_g", "goal": "서휘와 함께 산길을 올라\n허 의원의 묘에 닿아라.", "ally_pic": "seohwi", "name": "허 의원 묘 가는 산길", "after": "C9_GRAVE_RET", "after_story": true, "foes": {"walpae": "sanjeok", "pojol": "sanjeok"},
				"talks": [{"who": "나무꾼", "text": "허 의원님 묘 말이오? 이 길로 쭉 올라가면 매화나무 아래요.\n누군가 철마다 와서 벌초를 해 두더이다. 갈 때마다 깨끗하지.", "coin": 3},
					{"who": "약초 캐는 할머니", "text": "허 의원님이 키운 그 아이라고? 아이고, 이리 곱게 컸구먼.\n그 양반 덕에 우리 영감이 살았지. 이 도라지 가져가요.", "potion": 1},
					{"who": "서휘", "pic": "seohwi", "text": "…이 산길, 허 의원 어른도 약초 캐러 자주 오르셨겠군.\n발밑에 감초가 지천이다.", "potion": 1}]},
			{"map": "s9_k", "goal": "운종가를 지나\n경복궁 광화문까지 가라.", "name": "경복궁 가는 길", "ally": "", "after": "C9_PALACE_RET", "after_story": true, "foes": {"walpae": "walpae", "pojol": "walpae"},
				"talks": [{"who": "물장수", "text": "아이고, 허 의원님 댁 아가씨 아니오? 바다 건너 갔다더니 정말 돌아왔구먼!\n약수터에서 길어 온 약수 한 병 들고 가시오. 오늘은 공짜요.", "potion": 1},
					{"who": "엿장수", "text": "어이쿠, 그때 그 약초꾼… 아니, 아가씨였어요?\n하하, 어쩐지 엿을 그리 맛있게 먹더라. 그때 엿값 더 받은 거, 이제 돌려줄게요.", "coin": 2},
					{"who": "약방 손님이던 아낙", "text": "의원님! 우리 막내 기침 고쳐 주신 거 기억하세요?\n이제 저만큼 컸어요. 다시 약방 여시면 제일 먼저 갈게요!", "coin": 2}]},
			{"map": "s9_b", "goal": "서휘와 함께 밤길을 지나\n청계천 수표교까지 가라.", "name": "청계천 수표교 가는 밤길", "after": "C9_BRIDGE", "after_story": true, "foes": {"walpae": "walpae", "pojol": "walpae"},
				"talks": [{"who": "순라꾼", "text": "아, 포도대장 나리 손님이시오? 수표교로 가는 길이면 저 다리 쪽이오.\n나리가 오늘따라 다리 위를 몇 번이나 서성이시던데.", "coin": 2},
					{"who": "주막 주모", "text": "어머, 이 밤에 둘이서 어딜 가? 국밥 한 그릇씩 하고 가!\n…바쁘다고? 그럼 내가 달여 둔 생강탕이라도 한 병 들고 가.", "potion": 1},
					{"who": "엿장수", "text": "어이쿠, 아가씨! 엿판 접고 들어가는 길인데 또 만났네.\n이 밤에 둘이서 어딜? …옜소, 우리 마누라가 달인 배즙 한 병. 밤바람 차요.", "potion": 1}]},
			{"map": "s9_w", "goal": "보따리를 들고\n새벽 포도청까지 가라.", "name": "새벽, 포도청 가는 길", "ally": "", "after": "C9_PODO_RET", "after_story": true, "foes": {"walpae": "walpae", "pojol": "walpae"},
				"talks": [{"who": "물장수", "text": "새벽부터 어딜 그리 바삐 가오? 포도청?\n어제 금발 사내 하나가 포도청에 들어갔다고 장안이 시끌벅적하던데!", "coin": 3},
					{"who": "엿장수", "text": "아가씨, 그 보따리 냄새 좋네!\n우리 집 꿀물 한 병 덤으로 넣어 가요. 고된 날엔 단 게 최고지.", "potion": 1},
					{"who": "주막 주모", "text": "어머, 새벽부터 부지런도 하지! 장국 막 끓였는데 한 술 뜨고 가.\n…바쁘다고? 그럼 내가 달여 둔 쌍화탕이라도 한 병 들고 가.", "potion": 1}]},
			{"map": "s9_d", "goal": "다래와 함께\n산마루 양지바른 비탈까지 가라.", "name": "산마루 도라지밭 가는 길", "ally": "darae", "ally_pic": "darae_casual", "ally_chibi": "darae_travel", "after": "C9_DORAJI_RET", "after_story": true, "foes": {"walpae": "walpae", "pojol": "walpae"},
				"talks": [{"who": "약초 캐는 할머니", "text": "아이고, 다래 아가씨가 삼 년 내내 물 주던 그 밭에 가는구먼.\n어여 가 봐요. 올해 꽃이 아주 곱게 폈어. 이것도 가져가고.", "potion": 1},
					{"who": "나무꾼", "text": "허허, 그 비탈 도라지밭 말이오? 누가 손대면 저 아가씨가\n불같이 화를 내서 나도 근처엔 얼씬 안 했소.", "coin": 2}]},
			{"map": "s10_isle", "goal": "다래와 함께 바닷길을 건너\n남쪽 유배 섬까지 가라.", "name": "남쪽 유배 섬 가는 길", "after": "C10_ISLE", "after_story": true, "ally": "darae", "ally_pic": "darae_casual", "ally_chibi": "darae_travel",
				"talks": [{"who": "섬 뱃사람", "pic": "baetsaram", "text": "저 언덕 초가 노인 말이오? 귀양 온 몸인데도 섬사람들 병은 다 봐 준다오.\n우리 애 종기도 그 양반이 짜 줬지. 이 해송 진액 한 병 가져가시오.", "potion": 1}],
				"foes": {"walpae": "haejeok", "pojol": "haejeok"}},
			{"map": "s10_back", "goal": "다래와 함께\n궁으로 돌아가라.", "name": "궁으로 돌아가는 길", "after": "C10_BACKED", "after_story": true, "ally": "darae", "ally_pic": "darae_casual", "ally_chibi": "darae_travel"},
			{"map": "s10_podo", "goal": "다래의 누명을 벗길 증거를 찾아\n새벽 포도청까지 가라.", "name": "포도청 가는 새벽길", "after": "C10_PODO", "after_story": true, "ally": "",
				"foes": {"walpae": "walpae", "pojol": "walpae"}},
			{"map": "s10_palace", "goal": "윤도결과 함께 밤의 궁궐에 잠입해\n단서를 찾아라.", "name": "밤의 궁궐 잠입", "after": "",
				"foes": {"walpae": "masked_henchman", "pojol": "masked_henchman"}, "ally": "dogyeol",
				"after_battle": {"battle": "jeong_shadow1", "pre": "C10_JEONG1_PRE", "post": "C10_JEONG1_END"}},
			{"map": "s10_ferry", "goal": "홀로 마포 나루로 가서\n청 상선을 찾아 용뇌를 구하라.", "name": "마포 나루 청 상선", "after": "C10_FERRY", "after_story": true, "ally": "",
				"foes": {"walpae": "mapo_thug", "pojol": "mapo_thug"}},
			{"map": "s10_ginseng", "goal": "마포 장터 약재전을 돌며 진짜 고려 인삼 다섯 뿌리를 구해\n청 상선으로 돌아와라.", "name": "마포 장터 인삼 구하기", "after": "C10_YONGNOE2", "after_story": true, "ally": "",
				"errand": ["인삼", "인삼", "인삼", "인삼", "인삼"], "no_herbs": true, "foes": {"walpae": "mapo_thug", "pojol": "mapo_thug"}},
			{"map": "s10_mapo", "goal": "윤도결과 함께\n마포 나루 청 상인 창고까지 가라.", "name": "마포 나루 청 상인 창고", "after": "C10_CURE_WED", "after_story": true, "hero_chibi": "hero_adult",
				"foes": {"walpae": "mapo_thug", "pojol": "walpae"}, "ally": "dogyeol",
				"after_battle": {"battle": "jeong_shadow", "pre": "C10_JEONG_PRE", "post": "C10_JEONG_POST"}},
			{"map": "s9_1", "goal": "운종가에서 청계천까지\n추억이 깃든 길을 걸어라.", "name": "운종가에서 청계천까지", "after": "C9_MEM"}],
		"goal_text": "남산 아래, 볕 잘 드는 언덕.\n마침내 둘만의 보금자리에 닿았다.", "goal_title": "새 보금자리", "goal_pic": "", "goal_bg": ""},
}

static func talks(ch: int) -> Array:
	if TALKS.has(ch):
		return TALKS[ch]
	if TALKS_EXTRA.has(ch):
		return TALKS_EXTRA[ch]
	return GameData.TALKS

static func lines(key: String) -> Array:
	match key:
		"PROLOGUE": return GameData.PROLOGUE
		"PROLOGUE_B":   # 누명·다래와 도망 → 목표: 한양 빠져나가기 (맵)
			var pb: Array = GameData.PROLOGUE_B.slice(0, GameData.PROLOGUE_B.size() - 2)
			return pb + [{"who": "", "text": "【목표】\n다래와 함께 포졸들의 눈을 피해\n운종가를 지나 숭례문까지 가라.", "end": true}]
		"C1_OUT":   # 한양을 빠져나온 뒤 → 문경새재 주막 → 지리산 모닥불 → 목표 → 화엄골 가는 길 맵
			var n: int = GameData.PROLOGUE_B.size()
			return [GameData.PROLOGUE_B[n - 2]] + GameData.STORY1 + GameData.STORY2 + [GameData.PROLOGUE_B[n - 1]]
		"C9_RETURN": return C9_ARRIVE
		"C9_GRAVE_RET": return C9_GRAVE + CH9_INTRO.slice(2, 11) + [{"who": "", "text": "이튿날 아침. {name|은} 홀로 입궐 길에 나섰다.\n【목표】\n운종가를 지나 경복궁 광화문까지 가라."}]
		"C9_PALACE_RET": return C9_KING + C9_DARAE + C9_CALL
		"C9_BRIDGE": return C9_BRIDGE
		"C9_PODO_RET": return C9_PODO.slice(0, 11) + C9_DG_GATE + C9_DORAJI_GO
		"C9_DORAJI_RET": return C9_DORAJI + C9_PODO.slice(11) + C9_SHOP + C10_LETTER
		"C9_SHOP_WED": return C9_SHOP + C10_WED
		"C3_HEUK_ORDER": return C3_HEUK + C3_ORDER
		"C4_F2X": return C4_F2 + C4_F4
		"C10_SHOP_LETTER": return C9_SHOP + C10_LETTER
		"C10_ISLE": return C10_EXILE + C10_BACK
		"C10_BACKED": return C10_FALL
		"C10_FERRY": return C10_YONGNOE
		"C10_YONGNOE2": return C10_YONGNOE2
		"C10_PODO": return C10_PODO_RET
		"C10_JEONG1_END": return C10_JEONG1_POST + C10_CLUE
		"C5_SHADOW_END": return C5_SHADOW_FLEE + C5_DOGYEOL
		"C10_CURE_WED": return C10_CURE + C10_CHOICE + C10_WED
		"CHAPTER1_END": return GameData.CHAPTER1_END
		"C1_ROAD": return GameData.STORY1 + GameData.STORY2
		"story1": return GameData.STORY1
		"story2": return GameData.STORY2
	return ALL.get(key, [])

# ── 제2장 「남장」 ───────────────────────────────────────
const CH2_INTRO := [
	{"bg": "byeolchae_day", "who": "", "text": "― 제2장 「남장」 ―"},
	{"who": "", "text": "며칠 뒤.\n싸움에 다친 팔도 제법 아물었다. 이제 떠날 때였다."},
	{"who": "", "pose": "hero_disguise", "text": "패랭이 아래로 머리를 감추고, 가슴엔 무명천을 단단히 둘렀다.\n거울 속에는 낯선 사내아이 하나가 서 있었다."},
	{"who": "다래", "pose": "friend", "text": "와… 할아버지 옷이 딱 맞네. 진짜 누가 봐도 사내아이야.\n목소리만 조금 낮추면 되겠어. 자, 이름을 불러 볼까? {alias}!"},
	{"who": "{alias}", "pose": "hero_disguise", "text": "…으, 응. 어색하다.\n그래도 이제 한양에 들어갈 수 있어."},
	{"who": "다래", "pose": "friend_worried", "text": "할아버지도 한양에 계시댔지. 의원님의 해독약도 한양 약방 지하에 있고.\n…저 검은 사내도 결국 한양으로 가겠지?"},
	{"who": "{alias}", "pose": "hero_disguise_angry", "text": "그러니까 쉴 만큼 쉬었으면 바로 가야 해.\n그 사내보다 먼저 약방 지하에서 해독약을 찾아낼 거야. 그 전엔 절대 안 잡혀."},
	{"who": "", "text": "【목표】\n스물엿새 안에 서쪽 길로 돌아 한양 약방에 닿아라.\n남장이 들키지 않도록 조심할 것.", "end": true},
]

const C2_DOGYEOL := [
	{"who": "", "bg": "checkpoint_road", "text": "어느 고을 어귀, 검문소.\n붉은 술 전립을 쓴 포졸들 사이로, 검은 철릭의 젊은 관리 하나가 걸어 나왔다."},
	{"who": "", "text": "초소 기둥에 붙은 방 속 얼굴은 댕기 머리 소녀였다.\n{alias}는 패랭이를 더 깊이 눌러 썼다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "포도대장 윤도결이다.\n한양 약방 사건의 계집아이를 쫓아 여기까지 왔지."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "…약초꾼이냐. 어디서 오는 길이냐?",
		"choices": [{"text": "지리산 약초꾼이라 둘러댄다", "set": "c2_lie"}, {"text": "고개를 숙이고 입을 다문다", "set": ""}]},
	{"if": "c2_lie", "who": "다래", "pic": "friend", "text": "맞아요, 나리! 얘는 제 사촌 동생이에요. 둘이 약초 팔러 한양 가는 길이고요!"},
	{"who": "윤도결", "pic": "jongsagwan", "text": "흠, 약초꾼 아이들이군. 가 봐라.\n…혹시 길에서 수상한 계집아이를 보거든 알려라. 그 계집아이는 의원을 해치고 돈궤를 턴 흉악범이다. 반드시 내 손으로 잡는다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(…나 아니라고요. 정말로.)"},
]

const C4_PLAGUE := [
	{"bg": "village_outside", "who": "", "text": "한양을 떠나기 전, 성 밖 작은 마을.\n열병이 돌아 의원은 도망가고, 아이와 노인들만 거적 위에 누워 있었다."},
	{"who": "서휘", "pic": "seohwi", "text": "의원, 우리 갈 길이 바쁘다. 포졸들도 아직 너를 찾고 있고."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…의원님이라면 그냥 지나치지 않으셨을 거예요.\n쑥이랑 금은화부터 구해 주세요. 오늘 밤은 여기 있을래요."},
	{"who": "", "text": "{alias}는 밤새 아이들의 이마를 식히고 약을 달였다."},
	{"who": "", "text": "동이 틀 무렵.\n순찰을 돌던 윤도결이 마을 어귀를 지나다 걸음을 멈췄다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "(저 패랭이… 내가 쫓던 그 약초꾼 녀석이다.\n이번엔 놓치지 않는다.)"},
	{"who": "", "text": "윤도결이 칼자루에 손을 얹고 거적 쪽으로 다가가던 그때,\n열이 내린 아이가 처음으로 웃었다."},
	{"who": "", "text": "{alias}는 그 아이의 이마를 한 번 쓸어 주고는, 쉴 틈도 없이 옆 아이에게로 무릎걸음을 옮겼다.\n윤도결은 저도 모르게 멈칫하더니, 마을 어귀 큰 느티나무 뒤로 몸을 숨겼다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "(…눈 밑이 퀭한 게, 밤을 꼬박 새운 얼굴이다.\n제 몸은 돌보지도 않고 아이들부터 챙기는 녀석이… 정말 사람을 해쳤을까?)"},
	{"music": "heart_flutter", "who": "", "text": "새벽 햇살 속에서 {alias}가 아이를 안고 환하게 웃었다.\n그 순간, 윤도결의 가슴이 쿵 하고 내려앉았다."},
	{"who": "윤도결", "pic": "jongsagwan_blush", "text": "(…뭐지, 이건. 왜 가슴이 뛰는 거냐.\n저건 사내아이다. 그것도 쫓고 있는 도망자라고!)"},
	{"who": "윤도결", "pic": "jongsagwan_blush", "text": "(사내아이를 보고 두근거리다니… 이러면 안 된다, 윤도결.\n정신 차려라. 도망자는 도망자다.)"},
	{"who": "", "text": "(마을 사람들이 고맙다며 엽전과 약병을 쥐여 주었다.)", "coin": 6, "potion": 1},
	{"bg": "ferry", "music": "night", "who": "", "text": "마을을 떠나 마포 나루에 닿았지만, 남쪽으로 가는 배는 한 척도 뜨지 않았다."},
	{"who": "뱃사공", "text": "장마가 코앞이오. 이 비 그치기 전엔 서해로 나가는 배는 없소.\n보름은 기다려야 할 거요."},
	{"who": "서휘", "pose": "seohwi", "text": "…할 수 없지. 배가 뜰 때까지 소굴에서 기다린다.\n그동안 대대장 장부를 더 뒤져 보겠다. 돈이 흘러간 포구부터 짚어 둬야 하니까."},
	{"bg": "den2", "music": "yakbang_day", "who": "", "text": "배를 기다리는 보름 남짓, 소굴에서의 날들이 조용히 흘렀다."},
	{"bg": "den2_night", "who": "", "text": "{alias|은} 낮에는 다리 밑 아이들의 상처를 돌보고, 밤에는 허 의원의 처방을 몇 번이고 되짚었다.\n서휘는 낮에는 아이들과 함께 장터에서 짐을 나르고, 밤이면 등잔 아래서 장부를 넘겼다."},
	{"who": "서휘", "pose": "seohwi", "text": "찾았다. 대대장 은자가 군산 포구 객주로 흘러갔다.\n…배가 뜨면 거기부터 간다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "네. 그때까지 아이들 약은 넉넉히 달여 둘게요."},
	{"who": "밤톨", "pose": "bamtol", "text": "꼬마 의원, 막내가 또 기침해.\n장마 들면 다들 고뿔 걸린단 말이야…"},
	{"who": "{alias}", "pose": "hero_disguise", "text": "그럼 장마 오기 전에 약초를 넉넉히 캐 두자.\n도라지랑 감초, 금은화… 남산 기슭이면 다 있을 거야."},
	{"who": "", "text": "【목표】\n장마가 오기 전에\n아이들 약에 쓸 약초를 모아라."},
]

const C4_RAINY := [
	{"bg": "mountain", "music": "night", "who": "", "text": "약초 바구니가 가득 찼을 무렵, 하늘이 시커멓게 내려앉았다.\n장마가 시작된 것이다."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "(큰비가 오겠어…! 다리 밑 아이들, 물이 불기 전에 옮겨야 할 텐데.\n서휘가 먼저 움직였겠지만… 서둘러 돌아가야 해.)"},
]

const CH2_GOAL := [
	{"who": "", "bg": "yakbang_ransacked", "text": "마침내 한양, 허 의원의 약방.\n그런데 부서진 대문 안에서 웬 사내들의 웃음소리가 들려왔다."},
	{"who": "", "text": "약방은 이미 왈패들 차지였다.\n약장은 뜯겨 나가고, 마당엔 술독이 굴러다녔다."},
	{"who": "", "text": "{alias}는 담 그늘에 몸을 붙이고, 다래에게 소곤소곤 말했다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "다래야, 넌 대문 밖 담 그늘에 숨어 있어.\n내가 먼저 들어가 볼게. 무슨 일 있으면 바로 도망쳐."},
	{"who": "다래", "pic": "friend_worried", "text": "…알았어. 조심해, 꼭."},
	{"who": "???", "pic": "seohwi", "text": "손님이 왔구나. 주인 없는 이 약방은 이제 우리 '청안파' 차지다.\n…어린 약초꾼이 무슨 볼일이지?"},
	{"who": "", "text": "흐트러진 금빛 머리칼, 서양식 애체(안경) 너머로 빛나는 푸른 눈.\n왈패라기엔 지나치게 단정한 말씨의 사내였다."},
	{"who": "", "text": "{alias}의 눈길이 저도 모르게 자물쇠 걸린 지하실 문으로 향했다.\n사내의 푸른 눈이 그 눈길을 따라 천천히 움직였다."},
	{"who": "서휘", "pic": "seohwi", "text": "나는 서휘. 이 동네에선 '청안(靑眼)'이라고들 부르지.\n…방금 그 눈길. 지하실 문을 봤지? 그 아래 약재는 벌써 우리가 다 챙겼다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "여긴 허 의원님 약방이에요!\n약재 말고… 그 지하실엔 꼭 찾아야 할 중요한 게 있어요. 반드시 들어가 봐야 해요."},
	{"who": "서휘", "pic": "seohwi", "text": "중요한 것이라.\n…그렇다면 더더욱 들여보내 줄 수 없지."},
	{"who": "서휘", "pic": "seohwi", "text": "어린 약초꾼이 청안파가 차지한 곳에 겁도 없이 제 발로 들어와 찾는 물건이라면,\n분명 값나가는 물건이겠지. 우리 식구들 몇 달은 배불리 먹이겠군."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "돈 될 물건이 아니에요! 사람 목숨이 걸린 거라고요!\n…비켜요. 안 비키면 억지로라도 지나갈 거예요."},
	{"who": "서휘", "pic": "seohwi_battle", "text": "후후, 용감하군. 그럼 한번 증명해 보시지.", "end": true},
]

const CH2_END := [
	{"who": "", "text": "{alias}의 마지막 일격에 서휘가 한 걸음 물러섰다.\n서휘는 비뚤어진 애체를 고쳐 쓰며, 처음으로 웃었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…제법이군. 이 동네에서 나를 물러서게 한 놈은 처음이다.\n그런데 그 손, 주먹보다는 약초 냄새가 짙군."},
	{"who": "", "text": "그때, 마당 구석에서 끙끙 앓는 소리가 났다.\n싸움에 휩쓸린 꼬마 왈패 하나가 이마가 찢어져 피를 흘리고 있었다."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "(피가 너무 많이 나…!)"},
	{"who": "", "text": "{alias}는 저도 모르게 달려가, 오는 길에 캐 둔 약초를 품에서 꺼내 짓찧어 상처에 붙이고\n옷자락을 찢어 단단히 동여맸다."},
	{"who": "꼬마 왈패", "text": "…어? 하나도… 안 아파."},
	{"who": "서휘", "pose": "seohwi", "text": "…약초꾼이 아니라, 의원이었군."},
	{"who": "", "text": "그때, 대문 밖이 소란스러워졌다.\n담 그늘에 숨어 있던 다래가 왈패 둘에게 붙들려 끌려 들어왔다."},
	{"who": "다래", "pose": "friend_worried", "text": "이거 놔! 놓으란 말이야! {alias}, 도와줘!"},
	{"who": "서휘", "pose": "seohwi", "text": "밖에서 망을 보던 동무였나. …거래를 하지. 내가 거두는 아이들 중엔 다친 놈, 병든 놈이 많다.\n네가 우리 소굴의 의원이 되어 준다면, 이 아가씨는 곱게 보내 주지."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "…거절하면요?"},
	{"who": "서휘", "pose": "seohwi", "text": "거절할 리가 없지. 넌 저 아이를 버리고 갈 사람이 아니니까.",
		"choices": [{"text": "\"…약속은 지켜.\"", "set": ""}, {"text": "\"다래한테 손대면 가만 안 둬.\"", "set": "c2_threat"}]},
	{"if": "c2_threat", "who": "서휘", "pose": "seohwi", "text": "후후, 좋은 눈빛이다. 걱정 마라. 나는 약속은 지킨다."},
	{"who": "다래", "pose": "friend_worried", "text": "{alias}… 안 돼…!"},
	{"who": "", "text": "왈패들이 다래를 놓아주었다."},
	{"who": "다래", "pose": "friend_worried", "text": "{alias}… 나, 할아버지를 찾아볼게. 한양 어딘가 계실 텐데…\n못 찾으면 화엄골로 돌아가서 기다릴게. 할아버지께 다 말씀드리고, 꼭 너 데리러 올게!"},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "응. 조심히 가, 다래야.\n…나는 괜찮아. 걱정하지 마."},
	{"who": "", "text": "다래는 몇 번이고 뒤를 돌아보다가, 골목 저편으로 달려갔다."},
	{"who": "서휘", "pose": "seohwi", "text": "우리 식구들이 사는 소굴은 여기가 아니다. 청계천 다리 밑이지.\n…의원, 너도 따라와라."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "(지하실… 의원님이 남긴 게 아직 저 아래 있을지도 몰라.\n…언젠가 꼭 다시 와서 확인할 거야.)"},
	{"bg": "den", "who": "", "text": "그렇게 {alias}는 청계천 다리 밑 왈패 소굴의 의원이 되었다.", "end": true},
]

# ── 제3장 「왈패 소굴」 ─────────────────────────────────
const CH3_INTRO := [
	{"bg": "den", "who": "", "text": "― 제3장 「왈패 소굴」 ―"},
	{"who": "", "text": "청계천 수표교 아래, 비밀 창고.\n{alias}는 날마다 다친 아이, 열나는 아이, 배앓이하는 아이들을 돌보며 바쁘게 하루를 보냈다."},
	{"who": "밤톨", "pose": "bamtol", "text": "어이 꼬마 의원, 어제 준 고약 말이야… 진짜 하나도 안 아프더라.\n…고맙다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "(무서운 사람들인 줄만 알았는데… 대부분 갈 곳 없는 아이들이었어.)"},
	{"who": "서휘", "pose": "seohwi", "text": "솜씨가 좋군, 의원.\n그런데 이 녀석들 상처, 절반은 흑룡파 놈들 짓이다."},
	{"who": "서휘", "pose": "seohwi", "text": "흑룡파가 요즘 우리 구역 약한 놈들만 골라 털고 다니지.\n함께 가자, 의원. 치는 건 내가 하고, 다친 사람은 네가 고친다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "…다친 사람을 고치는 거라면, 갈게요."},
	{"who": "", "text": "【목표】\n서휘와 함께 흑룡파 왈패들을 몰아내고\n다친 아이들을 데리고 소굴로 돌아와라."},
]

## 약재를 구해 왔지만 약이 잘 안 된다 → 삿갓 노인의 재료 → 청심보명단 완성
const C3_BREW := [
	{"bg": "den", "who": "", "text": "소굴 구석, 약탕관 앞.\n{alias}는 밤낮으로 인삼과 황기, 감초를 달이고 빻고 환으로 빚었다."},
	{"who": "밤톨", "pose": "bamtol", "text": "꼬마 의원, 이거… 쓰기만 하고 아무렇지도 않은데?\n기운이 나긴커녕 졸리기만 하다."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "(배합이 틀렸나… 달이는 시간이 모자랐나.\n의원님이라면 금방 아셨을 텐데. 나는 아무것도 몰라…)"},
	{"who": "", "text": "그날 밤, 소굴 안쪽 방에서 또다시 서휘를 부르는 낮은 목소리가 들려왔다."},
	{"who": "백운", "pose": "baegun_boss", "text": "서휘야. 내가 일러 둔 약은 어찌 되어 가느냐."},
	{"who": "서휘", "pose": "seohwi", "text": "…의원 아이가 밤낮으로 달이고 있습니다만,\n아직 효험이 없다며 끙끙 앓고 있습니다."},
	{"who": "백운", "pose": "baegun_boss", "text": "허허, 그럴 줄 알았다. 그 약은 흔한 약재만으로는 안 되느니라.\n이 붉은 씨앗과 가루를 그 아이에게 건네거라. 조금만 섞으면 효험이 확 오를 게다."},
	{"who": "백운", "pose": "baegun_boss", "text": "…내가 줬다는 말은 하지 말고."},
	{"who": "서휘", "pose": "seohwi", "text": "…예, 대대장님."},
	{"who": "", "text": "서휘가 작은 주머니 하나를 들고 안쪽 방을 나왔다."},
	{"who": "서휘", "pose": "seohwi", "text": "…의원. 이걸 써 봐라.\n어디서 났는지는 묻지 마라. 약에 조금만 섞으면 효험이 확 오른다더군."},
	{"who": "", "text": "주머니 안에는 처음 보는 붉은 씨앗과, 반짝이는 붉은 가루가 들어 있었다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "(처음 보는 약재야… 이름도 모르는데.)"},
	{"who": "{alias}", "pose": "hero_disguise", "text": "…조금만 섞어서 먼저 써 볼게요.\n아이들 겨울나기가 걸렸으니까."},
	{"who": "", "text": "붉은 씨앗을 조금 빻아 넣자, 탕약 빛깔이 순식간에 맑은 금빛으로 바뀌었다."},
	{"who": "밤톨", "pose": "bamtol", "text": "오, 오오…! 이거다, 꼬마 의원!\n삼 일 굶은 것처럼 축 처져 있었는데 몸이 날아갈 것 같아!"},
	{"who": "서휘", "pose": "seohwi", "text": "…됐군. 이름은 '청심보명단(淸心保命丹)'이라 하자.\n마음을 맑게 하고 목숨을 지키는 약."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "(내 손으로 만든 첫 약이야.\n…이걸로 아픈 사람들이 기운을 차리면 좋겠다.)"},
	{"who": "", "text": "【목표】\n청심보명단을 찾는 사람이 늘었다.\n청계천을 돌며 약재를 더 모아 왈패 소굴로 돌아와라."},
]

const C3_DOGYEOL := [
	{"bg": "alley", "who": "", "text": "그날 밤부터 한양 곳곳에 '패랭이 쓴 약초꾼'을 찾는 방이 새로 붙었다."},
	{"who": "주막 주모", "pose": "jumo", "text": "꼬마 의원, 이리 숨어! 포졸들이 골목마다 뒤지고 있어."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "(이제 윤도결 나리는 내가 도망자라는 걸 알아. 더 조심해야 해…)"},
	{"who": "주막 주모", "pose": "jumo", "text": "걱정 마. 우리 주막 사람들은 네가 공짜로 고쳐 준 걸 다 기억한다고."},
	{"bg": "den", "music": "dread_shadow", "who": "", "text": "며칠 뒤 새벽, 다리 밑 소굴.\n횃불 불빛이 물 위로 번졌다."},
	{"who": "밤톨", "pose": "bamtol_scared", "text": "형님! 포졸이에요!\n다리 양쪽으로 몰려와요!"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "청안파 서휘! 오늘은 놓치지 않는다.\n순순히 나와라!"},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "(윤도결 나리…!\n나까지 여기 있는 걸 들키면…)"},
	{"who": "서휘", "pose": "seohwi", "text": "…또 그 포도대장이군. 끈질긴 양반이야."},
	{"who": "서휘", "pose": "seohwi", "text": "밤톨, 아이들 데리고 뒷물길로 빠져라.\n의원, 너도 같이 가."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "서휘는요?"},
	{"who": "서휘", "pose": "seohwi", "text": "누군가는 저 사람들을 끌고 가야지. 나만 쫓게 만들면 된다.\n…걱정 마라. 저 포도대장한테 잡힌 적은 한 번도 없으니까."},
	{"who": "", "text": "서휘가 지붕 위로 뛰어올라 일부러 횃불 앞을 가로질렀다.\n포졸들이 일제히 서휘를 쫓아 달려갔다."},
	{"who": "밤톨", "pose": "bamtol_scared", "text": "꼬마 의원, 이쪽이야! 빨리!"},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "(…한 번도 안 잡혔다고 해도, 이번엔 포졸이 너무 많아.)\n밤톨, 아이들 부탁해. 난 서휘를 따라갈게!"},
	{"who": "", "text": "【목표】\n포졸들을 피해\n서휘가 달아난 골목을 쫓아가라."},
]

const C3_CHASE := [
	{"bg": "stream", "music": "dread_shadow", "who": "", "text": "수표교 위. 서휘가 다리 난간에 몰려 있었다.\n앞은 윤도결, 뒤는 불어난 물살."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "끝이다, 서휘.\n다리 밑에서만 몇 해를 쫓았는지 모르겠군."},
	{"who": "서휘", "pose": "seohwi", "text": "…나리도 참 한결같소.\n그 열심을 진짜 나쁜 놈 잡는 데 쓰면 좋을 텐데."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "(어떡하지… 맞다, 약 보따리에 산초 가루가 있어!)"},
	{"who": "", "text": "{alias|은} 산초와 고춧가루를 한 줌 쥐어 바람결에 흩뿌렸다.\n매운 가루가 포졸들 얼굴로 날아들었다."},
	{"who": "포졸", "pose": "pojol", "text": "콜록, 콜록! 눈이, 눈이 매워!"},
	{"who": "서휘", "pose": "seohwi", "text": "…의원?! 네가 왜 여기…!\n됐다, 뛰어!"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "콜록… 패랭이…? 거기 서라!"},
	{"who": "", "text": "둘은 자욱한 가루를 뚫고 골목 깊숙이 사라졌다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…또 놓쳤군.\n…그런데 방금 그 패랭이는…"},
	{"bg": "alley", "who": "", "text": "한참을 내달린 끝에, 인적 없는 뒷골목.\n둘은 담벼락에 기대어 거친 숨을 몰아쉬었다."},
	{"who": "서휘", "pose": "seohwi_sad", "text": "…하아. 저 포도대장, 이제 다리 밑 소굴까지 다 알아 버렸군.\n저긴 다시 못 간다."},
	{"who": "서휘", "pose": "seohwi", "text": "밤톨이 아이들을 광통교 아래로 데려갔을 거다.\n급할 때 쓰려고 봐 둔 곳이지. 날 따라와라."},
	{"who": "", "text": "【목표】\n서휘와 함께 포졸들의 눈을 피해\n광통교 아래 새 소굴로 가라."},
]

const C3_NEWDEN := [
	{"bg": "den2", "music": "lonely_night", "who": "", "text": "동틀 무렵, 광통교 아래 새 소굴.\n먼저 와 있던 아이들이 젖은 거적을 깔고 옹기종기 모여 있었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…바보 같은 짓을. 너까지 잡혔으면 어쩔 뻔했나.\n넌 쫓기는 몸이라고."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "서휘가 혼자 잡힐까 봐 걱정됐단 말이에요.\n…그리고 안 잡혔잖아요."},
	{"who": "서휘", "pose": "seohwi", "text": "…하. 늘 혼자 도망쳤는데,\n같이 도망친 건 처음이군."},
	{"who": "", "text": "서휘의 입가에 아주 잠깐, 웃음이 스쳤다."},
	{"who": "", "text": "그때, 밤톨이 숨을 헐떡이며 소굴로 뛰어 들어왔다."},
	{"who": "밤톨", "pose": "bamtol_scared", "text": "형님! 흑룡파 놈들이 장터 아이들을 잡아갔어요!\n청계천 하류 소금 창고에 가둬 놨대요. 우리 막내도 거기 있어요!"},
	{"who": "서휘", "pose": "seohwi", "text": "…지난번에 쫓겨난 앙갚음인가. 아이들한테까지 손을 대다니."},
	{"who": "서휘", "pose": "seohwi", "text": "의원, 같이 가자. 다친 아이가 있을 거다.\n이번엔 두목 놈까지 끝장을 본다."},
	{"who": "{alias}", "pose": "hero_disguise_angry", "text": "…가요. 아이들을 그냥 둘 순 없어요."},
	{"who": "", "text": "【목표】\n서휘와 함께 청계천 하류 소금 창고로 숨어들어\n흑룡파 두목을 쓰러뜨리고 아이들을 구하라."},
]


const C3_TRUTH := [
	{"who": "", "bg": "alley", "text": "종로 뒷골목.\n머리를 쥐어뜯으며 벽에 머리를 찧는 사내가 있었다."},
	{"who": "백성", "pic": "addict", "text": "약… 약을 더 다오… 청심보명단…\n머리가… 머리가 깨질 것 같아…!"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "청심보명단…? 내가 빚은 약이잖아!"},
	{"who": "", "text": "{alias}의 손에서 약 꾸러미가 툭 떨어졌다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "내가 만든 약이… 사람을 이렇게 만들었다고…?\n기운이 나는 약인 줄만 알았는데."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "…내 탓이야.\n이름도 모르는 재료를, 남이 준다고 덥석 넣었어.\n의원님은 늘 '약보다 독을 먼저 알아보라'고 하셨는데…"},
	{"who": "", "text": "그날 밤, {alias}는 소굴로 돌아가 서휘를 찾았다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "서휘, 청심보명단은 이제 팔면 안 돼요.\n그건 약이 아니라 독이에요. 사람들이 미쳐 가고 있어요."},
	{"who": "서휘", "pic": "seohwi", "text": "…독이라고? 그 어른이 주신 거다.\n그럴 리가…"},
	{"who": "서휘", "pic": "seohwi", "text": "…아니. 사실 이상하긴 했다. 한 번 먹은 놈들이 자꾸 다시 찾아왔으니까.\n모른 척했던 걸지도 모르지."},
	{"who": "서휘", "pic": "seohwi", "text": "하지만 이 약값으로 내가 거둔 아이들이 겨울을 난다.\n그 어른께 직접 여쭤볼 때까지만… 며칠만 더 빚어 다오.",
		"choices": [{"text": "\"…알겠어요.\" 일단 따르는 척한다", "set": "c3_pretend"}, {"text": "\"싫어요. 차라리 절 때려요.\"", "set": "c3_refuse"}]},
	{"if": "c3_refuse", "who": "서휘", "pic": "seohwi", "text": "…그 눈빛. 정말 싫군.\n오늘은 넘어가지. 하지만 약은 내일도 나간다. 아이들 밥줄이니까."},
	{"if": "c3_pretend", "who": "{alias}", "pic": "hero_disguise_sad", "text": "(…몰래 그 붉은 씨앗과 가루를 빼고 감초만 넣자. 그거라도 해야 해.)"},
	{"if": "c3_refuse", "who": "{alias}", "pic": "hero_disguise_sad", "text": "(…그래도 빚어야 한다면, 붉은 씨앗은 빼자. 감초만 넣는 거야.)"},
	{"who": "", "text": "다음 날도, 그다음 날도 사람들은 청심보명단을 사러 줄을 섰다."},
	{"who": "", "bg": "den2_night", "text": "며칠 뒤 밤, 소굴."},
	{"who": "밤톨", "pose": "bamtol", "text": "꼬마 의원! 서휘 형님이 남산 아래 공터로 오래."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "이 밤에? 무슨 일인데?"},
	{"who": "밤톨", "pose": "bamtol_scared", "text": "몰라. 혼자 오랬어.\n…근데 서휘 형님 얼굴이 엄청 굳어 있던데. 꼬마 의원, 뭐 잘못했어?"},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "(혹시… 약에서 붉은 씨앗을 뺀 걸 알아챈 걸까.)"},
	{"who": "", "text": "【목표】\n서휘가 기다리는\n남산 아래 공터로 가라."},
]

const C3_BOSS := [
	{"who": "서휘", "pic": "seohwi_sad", "text": "왔군. 그 어른께 여쭤봤다. 독이 아니라더군.\n네가 약을 망쳐 놓고 핑계를 댄 거라고. …덕분에 손님이 반으로 줄었다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "그 사람 말만 믿는 거예요?\n아이들이 그 약 먹고 어떻게 되는지 직접 보고도요?"},
	{"who": "서휘", "pic": "seohwi_battle", "text": "…내가 믿을 사람은 그 어른뿐이다.\n증명하고 싶으면 실력으로 해 봐라."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "좋아요. 제가 이기면 그 사람 말 말고, 제 말을 믿어 줘요!"},
	{"who": "서휘", "pic": "seohwi_battle", "text": "…좋다. 네가 이기면, 네 말을 믿어 주지. 덤벼라."},
]
const C3_BOSS_WIN := [
	{"who": "서휘", "pic": "seohwi", "text": "…하. 처음 왔을 때랑은 딴사람이로군.\n…네 눈은 거짓말하는 눈이 아니야. 그 어른께 다시 물어봤자 같은 대답일 거다."},
	{"who": "서휘", "pic": "seohwi", "text": "며칠 뒤 밤, 그 어른이 소굴 안쪽 방에서 귀한 손님을 만난다더군.\n그날 내 눈으로 직접 보겠다. …너도 와라."},
]

const C3_GLOOM := [
	{"bg": "den2_night", "who": "", "text": "며칠 뒤, 달도 없는 그믐밤.\n서휘가 {alias}를 소굴 뒤편 어두운 골목으로 조용히 불러냈다."},
	{"who": "서휘", "pose": "seohwi", "text": "…오늘 밤이다.\n그 어른이 방금 손님을 안쪽 방으로 들였다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "안쪽 방 앞엔 지키는 사람들이 있잖아요.\n들키면 어떡해요?"},
	{"who": "서휘", "pose": "seohwi", "text": "그 어른이 데려온 복면 호위꾼들이 곳곳을 돌고 있다.\n마주치면… 소리 나기 전에 재빨리 쓰러뜨려야지."},
	{"who": "서휘", "pose": "seohwi", "text": "그 방 옆 벽장은 내가 어릴 때 숨던 곳이라, 호위꾼들은 모른다.\n거기까지만 가면 된다. 내 뒤만 따라와라."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "(…무슨 말이 오가든, 오늘 밤 다 알게 되겠지.)"},
	{"who": "", "text": "【목표】\n서휘와 함께 대대장의 복면 호위꾼 눈을 피해\n소굴 안쪽 방 벽장까지 숨어들어라."},
]

const CH3_END := [
	{"bg": "den2_night", "music": "dread_shadow", "who": "", "text": "벽장 틈으로 촛불 하나만 켜진 방이 보였다.\n삿갓 쓴 노인과 갓을 깊이 눌러쓴 사내가 마주 앉아 있었다."},
	{"who": "백운", "pose": "baegun_boss", "text": "그 약 한 상자가 은 열 냥이오, 정 나리.\n한 번 맛본 자는 다시 안 찾고는 못 배기지요."},
	{"who": "???", "pose": "jeong_shadowed", "text": "궁 안에도 원하는 분들이 많소.\n효험은 확실하겠지?"},
	{"who": "백운", "pose": "baegun_boss", "text": "그 붉은 씨앗 쓰는 법은 허가 놈 약방 지하에서 가져온 책장에서 알아냈소.\n원하시면 그 책장도 넘겨 드리리다… 값만 맞는다면."},
	{"who": "???", "pose": "jeong_shadowed", "text": "…허 의원의 책장이라. 그거 좋군."},
	{"who": "", "text": "사내가 묵직한 돈주머니를 상 위에 내려놓았다."},
	{"who": "백운", "pose": "baegun_boss", "text": "서휘 그놈은 아직도 보약인 줄 알지요.\n모르는 게 약이니라."},
	{"who": "???", "pose": "jeong_shadowed", "text": "그 약을 빚는다는 아이는… 입은 무겁소?"},
	{"who": "백운", "pose": "baegun_boss", "text": "그 꼬마 의원은 허가 놈의 계집아이요.\n내가 패랭이를 씌워 한양으로 보냈지."},
	{"who": "백운", "pose": "baegun_boss", "text": "일이 터지면 역적 의원의 제자가 독을 판 게 되는 거요.\n나리 이름은 어디에도 안 나오리다."},
	{"who": "", "text": "{alias}의 목에서 헉 하고 숨이 터져 나오려는 순간,\n서휘의 손이 재빨리 {alias}의 입을 틀어막았다."},
	{"who": "", "text": "움찔한 발밑에서, 널빤지가 덜컥 울렸다."},
	{"who": "백운", "pose": "baegun_boss", "text": "…누구냐."},
	{"who": "", "text": "그 순간, 벽장 아래 틈에서 쥐 한 마리가 찍찍거리며\n방 한가운데를 가로질러 달아났다."},
	{"who": "백운", "pose": "baegun_boss", "text": "…쥐새끼로군. 소굴이라 별수 없지."},
	{"who": "", "text": "거래를 마친 두 사람이 차례로 방을 나섰다.\n발소리가 멀어질 때까지 서휘는 {alias}의 입을 막은 손을 떼지 않았다."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "(백운 할아버지…! 패랭이를 씌워 주시던 그 손이… 처음부터 나를…\n그리고 저 사내는 의관 복색이었어. 궁 사람…?)"},
	{"who": "", "text": "서휘는 문밖을 한 번 더 살피고서야\n{alias}를 데리고 소굴 뒷문으로 빠져나갔다.", "end": true},
]

# ── 제4장 「대대장」 ─────────────────────────────────────
const CH4_INTRO := [
	{"bg": "den2_night", "who": "", "text": "― 제4장 「대대장」 ―"},
	{"bg": "alley", "who": "", "text": "같은 밤, 소굴 뒷문 밖 인적 끊긴 골목.\n서휘는 한참을 말없이 담벼락에 기대어 서 있었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…다 들었지. 대대장이 널 '허가 놈의 계집아이'라더군."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "……"},
	{"who": "", "pose": "hero_disguise_hair", "text": "{alias}는 천천히 패랭이를 벗었다.\n동여맨 머리를 풀자, 사내 옷 위로 긴 머리칼이 어깨까지 흘러내렸다."},
	{"who": "{name}", "pose": "hero_disguise_hair", "text": "…제 이름은 {name|예요}. 허 의원님 약방에서 자란 아이요.\n누명을 쓰고 쫓기느라, 사내아이인 척할 수밖에 없었어요."},
	{"who": "서휘", "pose": "seohwi", "text": "……"},
	{"who": "서휘", "pose": "seohwi", "text": "…어쩐지. 다친 놈들 이마를 짚던 손이 사내 손치곤 너무 조심스러웠지.\n처음부터 조금은 알고 있었는지도 모르겠군."},
	{"who": "{name}", "pose": "hero_disguise_hair", "text": "화… 화 안 나요? 속였는데."},
	{"who": "서휘", "pose": "seohwi", "text": "속인 건 나도 마찬가지다. 그 씨앗이 수상한 줄 알면서도 너에게 건넸으니.\n…사내든 계집이든, 너는 다리 밑 아이들을 고쳐 준 의원이다. 그건 변하지 않아."},
	{"who": "서휘", "pose": "seohwi", "text": "(…그런데 왜 이렇게 가슴이 시끄럽지.\n정신 차려라, 서휘. 지금은 그럴 때가 아니다.)"},
	{"who": "", "pose": "hero_disguise", "text": "{name}는 다시 머리를 동여매고 패랭이를 눌러 썼다.\n\"밖에선 여전히 '{alias}'예요. 아직은 쫓기는 몸이니까요.\""},
	{"who": "서휘", "pose": "seohwi", "text": "그 붉은 씨앗과 가루를 준 건 대대장이다.\n얼굴은 늘 삿갓으로 가리지만, 돈은 전부 남쪽 지리산으로 실려 간다."},
	{"who": "서휘", "pose": "seohwi_sad", "text": "나는 이제 더는 못 하겠다.\n내가 거둔 아이들한테 독을 팔게 할 순 없어."},
	{"who": "서휘", "pose": "seohwi", "text": "…그리고 허 의원 약방 말이다.\n그동안 우리 애들이 멋대로 드나들었지. 이제 아무도 발 들이지 못하게 하마."},
	{"who": "서휘", "pose": "seohwi", "text": "…그날 네가 찾던 걸, 나도 지하실에서 찾아봤다.\n처방책 한가운데가 몇 장 통째로 뜯겨 나갔더군."},
	{"who": "서휘", "pose": "seohwi", "text": "방금 그 어른 입으로 들었지. '허가 놈 약방 지하에서 가져온 책장'이라고.\n가져간 건 대대장이다."},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "의원님 해독약 처방도 그 지하에 있다고 했어요…\n그럼 그것도 대대장이 같이 가져갔겠네요."},
	{"who": "서휘", "pose": "seohwi", "text": "아마도. 씨앗 쓰는 법은 이제 그 '정 나리'라는 자 손에 넘어갔겠지."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "그 정 나리라는 사람… 의관 옷을 입고 있었어요.\n궁 안에도 그 약을 원하는 사람이 많다고 했고요."},
	{"who": "서휘", "pose": "seohwi", "text": "궁 사람이라면 우리 같은 놈들 손이 닿는 데가 아니다.\n아는 거라곤 '정 나리'라는 이름뿐이지."},
	{"who": "서휘", "pose": "seohwi", "text": "하지만 돈과 약이 오가는 길목은 대대장이 쥐고 있다.\n대대장을 잡으면, 그 정 나리 꼬리도 언젠가 드러날 거다."},
	{"who": "{alias}", "pose": "hero_disguise_angry", "text": "그럼 대대장을 쫓아야겠네요.\n의원님 해독약 처방, 제가 꼭 되찾을 거예요."},
	{"who": "서휘", "pose": "seohwi", "text": "…혼자 가겠다고? 대대장 장부는 내 손에 있다.\n돈이 남쪽 어디로 흘러갔는지 짚어 가려면, 내가 있어야 할 거다."},
	{"who": "서휘", "pose": "seohwi", "text": "아이들한테 독을 팔게 한 빚, 나도 갚아야지.\n…내가 따라가마."},
	{"bg": "den2", "who": "", "text": "이튿날 오후, 서휘는 청안파 아이들을 모두 소굴 마당에 불러 모았다."},
	{"who": "", "pose": "seohwi", "text": "서휘가 붉은 씨앗과 가루가 든 주머니를 하나씩 풀어, 청계천 물에 쏟아 버렸다."},
	{"who": "서휘", "pose": "seohwi", "text": "오늘부터 청안파는 청심보명단을 팔지 않는다."},
	{"who": "밤톨", "pose": "bamtol", "text": "형님… 그럼 올겨울은요?"},
	{"who": "서휘", "pose": "seohwi", "text": "굶더라도 독은 안 판다.\n짐을 지든 장작을 패든, 떳떳하게 번다."},
	{"who": "서휘", "pose": "seohwi", "text": "장터 객주한테 짐 나를 일자리를 알아 뒀다. 큰 녀석들은 내일부터 거기 나가라.\n주막 주모한테도 쌀 몇 말 맡겨 뒀으니, 모자라면 찾아가고."},
	{"who": "밤톨", "pose": "bamtol_scared", "text": "…형님, 어디 가요?"},
	{"who": "서휘", "pose": "seohwi", "text": "대대장 돈줄을 끊으러 지리산에 다녀오마.\n그게 끊겨야 너희가 다시는 독을 안 만진다."},
	{"who": "밤톨", "pose": "bamtol", "text": "그럼 애들은 제가 챙길게요!\n…꼭 돌아와요, 형님. 꼬마 의원, 너도!"},
	{"who": "{alias}", "pose": "hero_disguise", "text": "응, 다녀올게.\n막내 또 열 나면 생강 달여서 먹이고."},
	{"who": "", "text": "이튿날 새벽, 두 사람은 아이들의 배웅을 받으며 소굴을 나섰다."},
	{"who": "", "text": "【목표】\n서휘와 함께 대대장의 돈이 흘러간 길을 쫓아라.\n이번에는 서쪽 바닷길이다.", "end": true},
]

const C4_STREAM := [
	{"bg": "stream", "rain": true, "who": "", "pose": "hero_disguise", "text": "그날 밤, 장맛비가 억수같이 쏟아졌다.\n불어난 청계천에 한 아이가 휩쓸려 가고 있었다."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "안 돼!"},
	{"who": "", "pose": "hero_disguise_surprised", "text": "{alias}는 약초 바구니를 둑에 내던지고 망설임 없이 물에 뛰어들었다.\n아이를 둑으로 밀어 올린 순간, 거센 물살이 {alias}를 삼켰다."},
	{"who": "", "pose": "jongsagwan", "text": "그때, 빗속에 둑길을 순찰하던 윤도결이 그 모습을 보았다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "패랭이…! 그 약초꾼이다!!"},
	{"who": "", "pose": "jongsagwan", "text": "윤도결이 망설임 없이 뒤따라 뛰어들었다.\n흙탕물 속에서 겨우 소매 끝을 붙잡았다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "잡았다…! 조금만 버텨라!"},
	{"who": "", "pose": "jongsagwan", "text": "한참 뒤, 둑 위로 끌어올린 {alias}의 얼굴은 하얗게 질려 있었다.\n입술은 파랗고, 가슴은 움직이지 않았다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "이봐! 눈 떠! …숨을 안 쉬어."},
	{"who": "", "pose": "jongsagwan", "text": "윤도결은 {alias}의 턱을 가만히 젖히고, 두 손을 겹쳐 가슴 한가운데를 힘껏 눌렀다.\n하나, 둘, 셋…"},
	{"who": "", "pose": "jongsagwan", "text": "그리고 숨을 크게 들이마신 뒤,\n숨을 불어넣기 위해 {alias}의 입술에 제 입술을 댔다."},
	{"who": "", "pose": "jongsagwan", "text": "차갑게 식은 입술. 한 번, 두 번…\n다시 가슴을 누르고, 또 입술을 겹쳐 숨을 불어넣었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "돌아와라… 제발, 숨 쉬어…!"},
	{"who": "", "pose": "jongsagwan", "text": "세 번째로 입술을 댄 순간—"},
	{"who": "", "pose": "hero_disguise_hair", "text": "콜록, 콜록…! {alias}가 물을 토해 내며 눈을 떴다.\n떠내려간 패랭이, 젖은 무명천 아래로 풀려 내린 긴 머리, 가냘픈 어깨…"},
	{"music": "heart_flutter", "who": "윤도결", "pose": "jongsagwan", "text": "…여, 여자였어…?\n네가… 방에 붙은 그 약방 계집아이였구나."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "(…그날 병든 마을에서 가슴이 뛴 게… 이상한 게 아니었구나.)"},
	{"who": "{name}", "pose": "hero_disguise_hair_surprised", "text": "콜록, 콜록…! 아, 아이는요?\n콜록… 그 아이는 무사해요?"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "둑 위에서 울고 있다. 다친 데는 없어.\n…제 목숨보다 아이부터 묻는군."},
	{"who": "", "pose": "hero_disguise_hair", "text": "{name|은} 몇 번이고 물을 게워 내며 콜록거렸다.\n윤도결이 말없이 그 등을 두드려 주었다."},
	{"who": "{name}", "pose": "hero_disguise_hair", "text": "…콜록. 제 이름은 {name|예요}.\n속여서 죄송해요. 하지만 의원님을 해친 건 정말 제가 아니에요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…안다. 아이를 구하겠다고 제 목숨도 내던지는 사람이 의원을 해쳤을 리 없지."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "약방 사건엔 이상한 게 너무 많았다. 돈궤를 연 손은 어른의 손이었지.\n넌 범인이 아니야. 내가 증명해 주마."},
	{"who": "{name}", "pose": "hero_disguise_hair_surprised", "text": "나리… 정말요?"},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "그, 그리고… 방금 그건 숨을 살리려던 것뿐이다! 오해하지 마라!"},
	{"who": "{name}", "pose": "hero_disguise_hair_surprised", "text": "…네? 무슨… 아."},
	{"who": "", "pose": "jongsagwan_blush", "text": "그날 이후, 윤도결은 {name}를 볼 때마다 남몰래 가슴께를 누르곤 했다."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "(…진정해라, 윤도결. 심장이 왜 이리 시끄러운 거냐.)"},
	{"who": "", "text": "(윤도결이 몰래 뒤를 봐주기로 했다. 다음 전투 시작 시 막기 10)", "guard": 10},
	{"bg": "den2_night", "rain": false, "who": "", "text": "흠뻑 젖은 채, 둑에 두었던 약초 바구니를 끌어안고 소굴로 돌아오자,\n아이들을 다 피신시킨 서휘가 기다리고 있었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…물에 빠진 생쥐 꼴이군. 무슨 일 있었나?"},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "아, 아무것도 아니에요!\n비, 비가 너무 와서…"},
	{"bg": "ferry", "who": "", "text": "보름 남짓 지나, 마침내 장맛비가 그쳤다.\n마포 나루에서 서해로 나가는 첫 배가 닻을 올렸다."},
	{"who": "서휘", "pose": "seohwi", "text": "드디어 뜨는군.\n군산 포구 객주부터 뒤진다. 대대장 은자가 흘러간 곳이니까."},
	{"bg": "gunsan_port", "who": "", "text": "며칠 뒤, 배는 군산 포구에 닿았다."},
]

const C4_CLUE := [
	{"who": "", "bg": "gunsan_port", "text": "어느 포구의 객주.\n장부를 뒤지던 서휘가 손가락으로 한 줄을 짚었다."},
	{"who": "서휘", "pic": "seohwi", "text": "'청심보명단 대금, 은 삼백 냥. 화엄골 백(白) 노인 앞.'\n…화엄골. 다래라는 아이의 고향 아닌가?"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "화엄골 백 노인… 역시 백운 할아버지예요.\n돈이 다래 고향으로 흘러가고 있었어요."},
	{"who": "서휘", "pic": "seohwi", "text": "백 노인이 그 할아버지인지는 아직 모른다.\n하지만 각오는 해 두는 게 좋겠군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그럼 이대로 가면 안 돼요.\n할아버지는 약을 누구보다 잘 아세요. 맨손으로 갔다간 독에 먼저 당할 거예요."},
	{"who": "서휘", "pic": "seohwi", "text": "…무슨 약이 필요한데?"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "독을 삼키거나 들이마셨을 때 먹일 해독환, 독한 연기를 막을 박하 적신 천,\n그리고 붙잡힌 사람들이 있으면 먹일 탕약이요."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "감초랑 녹두, 박하…\n화엄골 가는 산기슭이면 다 있을 거예요."},
	{"who": "서휘", "pic": "seohwi", "text": "좋다. 약초는 같이 캐자. 망은 내가 보지."},
	{"who": "", "text": "【목표】\n화엄골 아래 산기슭을 돌며\n감초·녹두·박하를 모두 구해라."},
]

const C4_PREP := [
	{"bg": "jumak_street", "who": "", "text": "화엄골 아래 작은 산골 주막.\n{alias}는 마당 한쪽에 약탕관을 걸고, 해 질 녘부터 밤새 불을 지폈다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "감초랑 녹두를 진하게 달여 졸이면… 해독환.\n독을 삼켰거나 들이마셨을 때 한 알씩."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "박하 달인 물에 무명천을 적셔 말려 두면,\n독한 연기를 바로 들이마시지 않게 막아 줘요."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "남은 감초로는 탕약도 넉넉히.\n성 안에 붙잡힌 사람이 있으면 바로 먹여야 하니까."},
	{"who": "서휘", "pic": "seohwi", "text": "…밤새 안 잘 셈이냐."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "할아버지는 약으로 싸우는 분이잖아요.\n그러니까 저도 약으로 준비해야죠."},
	{"who": "", "text": "새벽녘, 무명 주머니 가득 해독환이 담기고,\n박하 냄새 밴 천 두 장이 나란히 말라 갔다."},
	{"who": "", "potion": 2, "text": "(해독환과 박하 천을 챙겼다. 약병 +2)"},
]

const CH4_GOAL := [
	{"who": "", "bg": "cheonsugak", "text": "백운의 성 4층, 천수각.\n금칠한 기둥 사이로 화엄골 골짜기가 발아래 펼쳐졌다."},
	{"who": "백운", "pic": "baegun_boss", "text": "기어이 여기까지 왔구나. 서휘, 그리고… 허가 놈의 계집아이."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "할아버지… 왜 그러셨어요?\n의원님은 할아버지 제자잖아요!"},
	{"who": "백운", "pic": "baegun_boss", "text": "제자? 흑심단은 원래 내 처방이었다.\n허가 놈은 그걸로 마음의 검은 것을 떼어 내겠다는 헛된 꿈을 꿨지."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "그럼… 의원님이 검은 사내가 된 것도…"},
	{"who": "백운", "pic": "baegun_boss", "text": "제 몸에 시험해 보라 부추긴 게 나다.\n그 검은 사내는 내가 쓰기 좋은 개였지. 흐흐흐…"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "한양 사람들이 청심보명단을 먹고 미쳐 가는 것도요?"},
	{"who": "백운", "pic": "baegun_boss", "text": "한 번 맛본 자는 다시 찾게 되어 있다.\n약으로 사람을 길들이는 법… 그게 내가 알아낸 것이다."},
	{"who": "백운", "pose": "baegun_boss", "text": "그리고 서휘야. 다리 밑에서 굶어 죽어 가던 너를 거둬 먹인 게 누구냐.\n그 은혜도 모르고 내게 이빨을 드러내?"},
	{"who": "서휘", "pose": "seohwi", "text": "은혜는 잊은 적 없다. 그래서 수상한 줄 알면서도 끝까지 캐묻지 않았지.\n하지만 이제 확실히 그것이 독인 걸 알았으니, 당신은 더 이상 내 어른이 아니다."},
	{"who": "백운", "pose": "baegun_boss", "text": "흥. 양귀 새끼는 결국 양귀 새끼구나.\n다리 밑에서 썩게 내버려 둘 걸 그랬어."},
	{"who": "서휘", "pose": "seohwi", "text": "…그 말, 오늘이 마지막이다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…다래가 얼마나 할아버지를 자랑스러워했는데.\n이제 할아버지를 막을 거예요!"},
	{"who": "백운", "pic": "baegun_boss", "text": "흐흐… 약보다 독을 먼저 알아보라 했더니, 이제야 알아본 게냐.\n한참 늦었구나. 어디, 그 잘난 눈으로 이 늙은이를 막아 보거라.", "end": true},
]

const CH4_END := [
	{"bg": "cheonsugak", "who": "", "text": "백운이 무릎을 꿇었다.\n그때 계단 아래에서 낯익은 발소리가 올라왔다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "…역시 여기 있었군, {name}.\n화엄골 사람들이 성으로 끌려간다는 소문을 듣고 쫓아왔다."},
	{"who": "{name}", "pic": "hero_disguise_surprised", "text": "포도대장 나리…!"},
	{"who": "", "text": "윤도결과 포졸들이 노인을 오랏줄로 묶었다."},
	{"who": "", "text": "회랑에 쓰러져 있던 흑룡파 두목도 포졸들 손에 오랏줄로 묶여 끌려 나왔다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "청심보명단을 퍼뜨린 노인, 아이들을 잡아다 판 흑룡파 두목.\n…오늘 한꺼번에 포도청으로 간다."},
	{"who": "서휘", "pic": "seohwi_sad", "text": "…대대장이 준 붉은 씨앗, 수상한 줄 알면서도 이 아이에게 건넨 게 나다.\n아이들 끼니에 눈이 멀어 끝까지 캐묻지 않았지. 나도 데려가라."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "알고 있었다. 네가 청안파 서휘라는 것쯤은.\n…하지만 잡을 놈은 따로 있었지. 오늘 네가 그놈을 잡았다."},
	{"who": "다래", "pose": "friend_worried", "text": "할아버지?! …{alias}, 너…\n우리 할아버지한테 무슨 짓을 한 거야!"},
	{"who": "{alias}", "pose": "hero_disguise_sad", "text": "다래야, 들어 봐. 할아버지가 청심보명단을…"},
	{"who": "다래", "pose": "friend_worried", "text": "듣기 싫어! 너만 믿고 따라왔는데…\n결국 우리 할아버지를 포도청에 넘기려고 날 이용한 거잖아!", "end": true},
]

const CH4_AFTER_DUEL := [
	{"bg": "cheonsugak", "who": "", "text": "다래의 주먹이 힘없이 풀렸다.\n오랏줄에 묶인 백운은 고개를 떨군 채 아무 말이 없었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "다래라 했나. 이 아이 탓이 아니다.\n청심보명단 장부, 지리산으로 실려 간 은자, 성 지하의 약 공방… 전부 내가 직접 봤다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "네 할아버지가 만든 약 때문에 한양에서 사람들이 쓰러졌다.\n…이 아이는 그걸 막으러 목숨 걸고 여기까지 온 거다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그리고 저 궤짝 안에, 허 의원을 되돌릴 해독약 처방이 있다.\n이 아이가 아니었으면 영영 묻혔을 거다."},
	{"who": "다래", "pose": "friend_worried", "text": "할아버지… 정말이야…?"},
	{"who": "", "text": "백운은 끝내 고개를 들지 못했다. 그 침묵이 대답이었다."},
	{"who": "다래", "pose": "friend_worried", "text": "…{alias}, 아니, {name|아}. 미안해. 정말 미안해…"},
	{"who": "{name}", "pose": "hero_disguise_sad", "text": "나도 미안해. 더 일찍 말했어야 했는데.\n…우리, 아직 친구지?"},
	{"who": "다래", "pose": "friend", "text": "당연하지, 바보야!"},
	{"who": "서휘", "pose": "seohwi", "text": "…다행이군. 둘이 다시 웃으니.\n(수상한 씨앗을 건넨 나를 끝까지 믿어 준 사람. …잊지 못하겠군.)"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "{name}, 그리고 서휘.\n너희 덕분에 삿갓 노인을 잡을 수 있었다. …고맙다."},
	{"who": "", "text": "― 제4장 「대대장」 끝 ―", "end": true},
]

# ── 제5장 「어의」 ─────────────────────────────────────
const CH5_INTRO := [
	{"bg": "jiri_foothill", "who": "", "text": "― 제5장 「어의」 ―"},
	{"who": "", "text": "백운은 윤도결과 포졸들에게 이끌려 먼저 한양으로 압송되었다.\n성에 붙잡혀 있던 화엄골 사람들도 하나둘 제 집으로 돌아갔다."},
	{"who": "서휘", "pose": "seohwi", "text": "나는 먼저 간다. 다리 밑 아이들이 며칠째 굶고 있을지 몰라.\n…한양에서 보자, 의원."},
	{"who": "", "text": "서휘는 그 길로 서둘러 산을 내려갔다.\n한양에 두고 온 아이들 생각에 걸음이 바빴다."},
	{"who": "다래", "pose": "friend_worried", "text": "{name|아}, 나는… 며칠만 더 여기 있을게.\n할아버지 초당도 정리하고, 성에서 풀려난 마을 사람들도 좀 돌봐야 하니까."},
	{"who": "다래", "pose": "friend", "text": "너는 얼른 한양 가서 의원님 해독약부터 써 봐.\n금방 뒤따라갈게. 약속!"},
	{"who": "{name}", "pose": "hero_disguise", "text": "…응. 의원님이 기다리고 계셔.\n다래야, 꼭 와야 해."},
	{"who": "", "text": "【목표】\n홀로 지리산을 내려가\n한양 도성까지 돌아가라.", "end": true},
]

const CH5_SUMMON := [
	{"bg": "jangteo", "who": "", "text": "며칠 뒤, 한양."},
	{"who": "", "text": "흑룡파 왈패들과 그 뒤에 숨은 대대장 백운을 쓰러뜨리고,\n청심보명단의 독을 밝혀낸 소녀 의원.\n그 소문은 바람보다 빨리 팔도에 퍼졌다."},
	{"who": "", "text": "장터 사람들이 {name|을} 알아보고 하나둘 모여들었다."},
	{"who": "주모", "pose": "jumo", "text": "아이고, 그 약방 아이 아니냐! 누명 벗었다며?\n장하다, 장해!"},
	{"who": "엿장수", "pose": "yeotjangsu", "text": "축하해요! 오늘 엿은 공짜예요.\n우리 동네 의원님한테 돈을 어떻게 받아요."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "꼬마 의원 최고!\n진짜 멋있다, 우리 꼬마 의원!"},
	{"who": "{name}", "pose": "hero", "text": "다들… 고마워요."},
	{"who": "", "text": "그때, 사람들 틈으로 낯익은 얼굴이 다가왔다."},
	{"who": "", "text": "윤도결이 몇 걸음 앞에서 우뚝 멈춰 섰다. 한참 동안 아무 말이 없었다."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "(…늘 사내 옷에 머리 질끈 묶고 뛰어다니던 녀석이,\n치마저고리를 입으니 이리 고울 줄은 몰랐군.)"},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "(…심장이 왜 이리 뛰는 거냐. 칼을 맞대고도 떨린 적이 없거늘.\n정신 차려라, 윤도결.)"},
	{"who": "{name}", "pose": "hero", "text": "나리? 왜 그렇게 서 계세요?\n얼굴이 좀 붉으신데요."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…볕이 따가워서다.\n(윤도결이 갓 챙을 슬쩍 눌러 눈가를 가렸다.)"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "{name}, 기다리고 있었다.\n너의 누명은 모두 벗겨졌다. 그리고… 전하께서 너를 부르신다."},
	{"who": "{name}", "pose": "hero", "text": "전하께서… 저를요?"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그래. 궁까지 내가 함께 가마.\n…가자."},
	{"who": "", "text": "【목표】\n윤도결과 함께 경복궁 강녕전까지 가라.", "end": true},
]

const CH5_PALACE := [
	{"bg": "gangnyeong", "who": "", "text": "경복궁 강녕전."},
	{"who": "임금", "pose": "king", "text": "그대가 청심보명단의 독을 밝히고 백성을 구한 의원이로구나.\n여인의 몸으로 그리 하였다니 더욱 기특하도다."},
	{"flag": "court", "who": "임금", "pose": "king", "text": "내 그대를 내의원의 의녀로 삼고, 특별히 어의의 소임을 맡기겠노라.\n내의원 약재 창고를 모두 열어 줄 터이니, 청심보명단에 상한 백성들을 고칠 약을 만들어 보라."},
	{"who": "{name}", "pose": "hero", "text": "황공하옵니다, 전하.\n…다만 한 가지 청이 있사옵니다. 제 동무 다래도 궁에 함께 들게 해 주시옵소서."},
	{"who": "임금", "pose": "king", "text": "허허, 어의의 첫 청이 동무 걱정이라. 좋다, 허락하노라.\n그 아이를 궁녀로 들여 그대 곁에 두도록 하라."},
	{"bg": "naeuiwon", "music": "yakbang_day", "who": "", "text": "며칠 뒤, 내의원 약재 창고.\n지리산에서 올라온 다래가 궁녀복 차림으로 문을 열고 들어섰다."},
	{"music": "darae_cheer", "who": "다래", "pose": "darae_court", "text": "헤헤, 궁녀복 어때? 이제 매일 같이 있을 수 있어!\n약초 캐는 건 여전히 내가 최고니까, 필요하면 언제든 불러!"},
	{"who": "{name}", "pose": "hero", "text": "잘 어울려, 다래야. 마침 잘 왔어.\n같이 봐 줘야 할 게 있거든."},
	{"who": "", "text": "그날부터 {name|은} 다래와 함께 내의원에 틀어박혀 밤낮으로 약을 연구했다."},
	{"who": "내관", "text": "허허, 어의 나리 방엔 오늘도 밤새 불이 꺼지질 않는구려."},
	{"who": "궁녀", "text": "나리, 수라간에서 죽 한 그릇 올렸어요. 좀 드시고 하셔요."},
	{"who": "", "text": "백운의 궤짝 속 처방을 펼치자, 허 의원이 남긴 해독약 '환심단(還心丹)'이 적혀 있었다."},
	{"who": "다래", "pose": "darae_court", "text": "이게 의원님 글씨야? 약재 하나하나 꼼꼼하게도 적으셨네."},
	{"who": "{name}", "pose": "hero", "text": "인삼, 감초, 원지…\n대부분은 이 창고에 있겠어."},
	{"who": "다래", "pose": "darae_court", "text": "{name|아}, 여기 맨 끝에 크게 적어 두신 건 뭐야?"},
	{"who": "{name}", "pose": "hero", "text": "'독이 깊이 든 자에겐 백년 묵은 하수오를 반드시 더할 것'…"},
	{"who": "다래", "pose": "darae_court", "text": "백년 묵은 하수오? 그건 궁 창고에도 없을걸.\n산 깊은 바위틈에서나 겨우 난다던데."},
	{"who": "{name}", "pose": "hero", "text": "그럼 우선 있는 약재로 조금만 빚어 보자.\n이 약이 정말 잘 듣는지, 먼저 확인해 봐야 하니까."},
	{"who": "다래", "pose": "darae_court", "text": "좋아! 약재는 내가 골라 올게."},
	{"who": "", "text": "이틀 밤을 새워, 첫 환심단 몇 알이 작은 약합에 담겼다."},
	{"who": "", "text": "【목표】\n처음 빚은 환심단을 들고\n성 밖 마을의 아픈 백성들에게 효험을 시험해 봐라.", "end": true},
]

const C5_HEAL := [
	{"who": "", "bg": "village_outside", "text": "성 밖 마을. 청심보명단에 정신이 무너진 사람들이 거적 위에 누워 있었다."},
	{"who": "백성", "pic": "addict", "text": "머리가… 머리가 깨질 것 같아요, 나으리…"},
	{"who": "{name}", "pic": "hero", "text": "괜찮아요. 이 탕약부터 천천히 드세요.\n아직 다 갖추진 못했지만, 있는 약재로 먼저 빚어 본 환심단이에요."},
	{"who": "", "text": "밤낮으로 달인 약이 조금씩 효험을 보였다.\n멍하던 눈빛에 하나둘 빛이 돌아오기 시작했다."},
	{"who": "다래", "pic": "darae_court", "text": "{name|아}, 저 아저씨 방금 자기 딸 이름을 불렀어!\n…됐어. 이 약이면 의원님도 돌아오실 수 있을 거야."},
	{"who": "{name}", "pic": "hero", "text": "아직이야. 이건 하수오가 빠진 반쪽짜리 약이야.\n의원님처럼 독이 깊이 든 분한테는, 처방대로 백년 묵은 하수오가 꼭 들어가야 해."},
	{"who": "{name}", "pic": "hero", "text": "그래도 이만큼 듣는 건 확인했어.\n궁에 돌아가면 넉넉히 빚자. 기다리는 사람들이 아직 많아."},
	{"who": "", "text": "그날부터 내의원 약재 창고에서는 밤마다 환심단 빚는 소리가 끊이지 않았다."},
	{"who": "", "text": "(내의원의 지원: 엽전 +8냥, 약병 +2)", "coin": 8, "potion": 2},
	{"who": "", "bg": "jangteo", "text": "해 질 녘, 약재를 사러 궁 밖으로 나선 길.\n순찰을 돌던 포도대장 윤도결과 우연히 마주쳤다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "{name}. …이제 쫓기는 몸이 아닌 너를 길에서 만나니, 어쩐지 낯설군."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "한 가지 늘 궁금했다.\n포도청 문서에 네 이름이 처음 오른 건 허 의원이 사라진 날 새벽이었지.\n…어쩌다 네가 의심을 받아 도망자가 된 거냐?"},
	{"who": "{name}", "pic": "hero_girl_sad", "text": "그날 밤, 검은 갓 쓴 사내가 약방을 다 뒤엎고 갔어요.\n새벽에 포졸들이 들이닥쳤는데… 의원님은 사라지고, 돈궤는 비어 있고, 핏자국까지 있었죠."},
	{"who": "{name}", "pic": "hero_girl_sad", "text": "밤새 그 집에 있던 건 저 하나뿐이라고, 검은 갓 이야기는 핑계라며 오랏줄부터 꺼내더라고요.\n잡히면 의원님을 찾을 사람이 아무도 없을 것 같아서… 편지를 품고 뒷문으로 달아났어요."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "…그랬군. 그 새벽 보고에는 '수상한 계집아이가 돈궤를 털고 달아났다'는 한 줄뿐이었다.\n나도 그 한 줄만 믿고 너를 쫓았지."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "포도청이 진짜 범인 대신 억울한 아이를 쫓은 셈이다. …미안하다.\n이제부터는 문서 한 줄보다 사람의 말을 먼저 듣겠다."},
	{"who": "{name}", "pic": "hero_girl", "text": "사과하지 않으셔도 돼요.\n그 일이 아니었으면 나리를 만나지도 못했을 테고, 지금의 저도 없었을 테니까요."},
	{"who": "윤도결", "pic": "jongsagwan_blush", "text": "…흠. 해 지면 길이 험하다.\n약재 사거든 날 저물기 전에 궁으로 돌아가라. …조심해서."},
	{"who": "{name}", "pic": "hero_girl", "text": "네, 나리. 나리도 순찰 살펴 다니세요."},
	{"who": "", "text": "윤도결은 몇 번이나 뒤를 돌아보며, 순찰 길 저편으로 멀어져 갔다."},
]

const C5_SEOHWI := [
	{"who": "", "bg": "jangteo", "text": "종로 네거리. 낯익은 금빛 머리칼이 보였다."},
	{"who": "서휘", "pic": "seohwi", "text": "어의 나으리께서 여긴 어쩐 일이신가.\n…농담이다. 청안파는 이제 왈패 짓 대신 짐꾼 일을 한다. 정직하게 벌어서 정직하게 먹지."},
	{"who": "{name}", "pic": "hero_girl", "text": "정말요? 잘됐어요, 서휘.\n아이들도 이제 배곯을 일은 없겠네요."},
	{"who": "서휘", "pic": "seohwi", "text": "덕분이지. …그런데 얼굴이 왜 그래. 뭘 찾는 눈치다."},
	{"who": "{name}", "pic": "hero_girl", "text": "네… 혹시 백년 묵은 하수오 본 적 있어요?\n환심단에 꼭 들어가야 하는데, 종로 약재상을 다 돌아도 없어요."},
	{"who": "서휘", "pic": "seohwi", "text": "백년 묵은 하수오라… 장담은 못 하겠다만.\n얼마 전 아이들과 남산 절벽 아래를 지나다, 바위틈에 이상한 덩굴을 봤다."},
	{"who": "서휘", "pic": "seohwi", "text": "뿌리가 사람 주먹만 하게 흙 밖으로 드러나 있었지.\n…혹시 그게 하수오 아닐까?"},
	{"who": "{name}", "pic": "hero_girl", "text": "주먹만 한 뿌리…? 맞을지도 몰라요!\n서휘, 거기까지 같이 가 줄 수 있어요?"},
	{"who": "서휘", "pic": "seohwi", "text": "짐꾼 일은 하루 쉬면 그만이다. 따라와라."},
]

const C5_HASUO := [
	{"bg": "namsan_cliff", "who": "", "text": "남산 절벽 아래. 올려다보니 아득한 바위벽 중턱,\n틈새로 굵은 덩굴이 늘어져 있었다."},
	{"who": "{name}", "pic": "hero_girl", "text": "저기예요…! 잎 모양이 하수오예요.\n그런데 너무 높은 데 있네요."},
	{"who": "서휘", "pic": "seohwi", "text": "내가 올라가마. 넌 여기서 기다…"},
	{"who": "{name}", "pic": "hero_girl", "text": "아뇨, 뿌리가 끊어지면 약효가 없어요.\n캐는 건 제가 해야 해요."},
	{"who": "", "text": "{name|은} 바위틈에 손끝을 걸고 한 뼘씩 절벽을 올랐다.\n덩굴 밑동에 손이 닿은 순간…"},
	{"music": "dread_shadow", "who": "", "text": "우지끈!\n디딤돌이 부서지며 {name}의 몸이 허공으로 기울었다."},
	{"who": "{name}", "pic": "hero_girl_surprised", "text": "앗…!"},
	{"who": "서휘", "pic": "seohwi", "text": "{name}!!"},
	{"who": "", "text": "떨어지기 직전, 서휘의 손이 {name}의 손목을 낚아챘다.\n발밑으로 부서진 돌덩이가 한참을 굴러 떨어졌다."},
	{"who": "서휘", "pic": "seohwi", "text": "…놓지 마라. 절대 놓지 마."},
	{"who": "{name}", "pic": "hero_girl_surprised", "text": "서휘, 하수오… 하수오가 아직 손에…!"},
	{"who": "서휘", "pic": "seohwi", "text": "지금 그게 중요하냐!\n…하나, 둘, 셋!"},
	{"who": "", "text": "서휘가 이를 악물고 {name|을} 힘껏 끌어당겼다.\n그 반동에 둘은 함께 바위 위로 굴러 넘어졌다."},
	{"music": "heart_flutter", "who": "", "text": "정신을 차려 보니, 서휘의 품 안이었다.\n서휘의 팔이 {name|을} 꽉 끌어안고 있었다."},
	{"who": "", "text": "거친 숨소리. 귓가에 쿵쾅대는 서휘의 심장 소리.\n…아니, 어쩌면 제 심장 소리였을지도 몰랐다."},
	{"who": "서휘", "pic": "seohwi", "text": "…다친 데는.\n…없으면, 잠깐만 이대로 있어라."},
	{"who": "{name}", "pic": "hero_girl", "text": "서, 서휘…?"},
	{"who": "", "text": "서휘는 그제야 퍼뜩 팔을 풀고 고개를 돌렸다.\n귀 끝이 붉게 물들어 있었다."},
	{"who": "{name}", "pic": "hero_girl", "text": "…그, 그래도 봐요. 뿌리째 캤어요.\n백 년은 족히 묵었겠어요."},
	{"who": "서휘", "pic": "seohwi", "text": "…넌 정말. 다음엔 내 말 좀 들어라.\n(놀라서 그런 거다. …그래, 놀라서.)"},
	{"who": "{name}", "pic": "hero_girl", "text": "서휘, 고마워요.\n서휘 아니었으면 정말 큰일 날 뻔했어요."},
	{"who": "서휘", "pic": "seohwi", "text": "…고맙다는 말은 됐다."},
	{"who": "", "text": "(백년 묵은 하수오: 최대 체력 +10, 체력 회복 +10)", "maxhp": 10, "heal": 10},
]

const C5_DOGYEOL := [
	{"who": "", "text": "윤도결이 말없이 {name}의 약재 보따리를 받아 들었다.\n내의원 약재 창고까지, 둘은 나란히 걸었다."},
	{"who": "윤도결", "pic": "jongsagwan_blush", "text": "…그믐까지 이틀이다. 그동안 끼니 거르지 말고, 잠도 좀 자 둬라.\n약만 빚다 네가 먼저 쓰러지면 곤란하니까."},
	{"who": "{name}", "pic": "hero_girl", "text": "포도대장 나리…",
		"choices": [{"text": "\"같이 가요. 든든할 거예요.\"", "set": "c5_together"}, {"text": "\"나리도 몸조심하세요.\"", "set": ""}]},
	{"who": "윤도결", "pic": "jongsagwan", "text": "…그 말이면 충분하다."},
]

const CH5_GOAL := [
	{"who": "", "bg": "yakbang_calm", "text": "그믐밤. 모든 것이 시작된 허 의원의 약방."},
	{"who": "검은 사내", "pic": "shadow", "text": "흐흐흐… 기다렸다, 꼬마야.\n백운 그 늙은이가 무너지니 이제 이 몸을 묶어 둘 것도 없지."},
	{"who": "검은 사내", "pic": "shadow", "text": "그 환심단을 이리 내라. 그 약이 허가 놈을 깨우면, 나는 사라진다.\n…싫다. 나는 영원히 밤이고 싶다!"},
	{"who": "{name}", "pic": "hero_girl_angry", "text": "의원님은 저를 길에서 업어다 살려 주셨어요.\n이번엔 제가 의원님을 업고 돌아갈 차례예요!"},
	{"who": "윤도결", "pic": "jongsagwan_battle", "text": "포도대장 윤도결, 여기 있다!\n네 이놈, 허 의원의 몸에서 당장 나와라!", "end": true},
]

const CH5_REUNION := [
	{"bg": "yakbang_calm", "who": "", "text": "검은 사내가 무릎을 꿇은 순간, {name|은} 환심단을 그의 입에 밀어 넣었다."},
	{"who": "검은 사내", "pose": "shadow", "text": "크으윽…! 안 돼… 밤이… 밤이 끝난다…"},
	{"who": "", "text": "검은 연기가 사내의 몸에서 빠져나와 새벽빛 속으로 흩어졌다.\n그리고 그 자리에, 지친 얼굴의 노인이 쓰러져 있었다."},
	{"who": "허 의원", "pose": "heo", "text": "…{name|아}? 네가… 어찌 여기에…\n아아, 내가 무슨 짓을… 꿈이 아니었구나…"},
	{"who": "{name}", "pose": "hero_girl", "text": "의원님…! 괜찮아요. 이제 다 끝났어요.\n의원님 마음은 이제 의원님 거예요."},
	{"bg": "yakbang_day", "music": "yakbang_day", "who": "", "text": "사흘 뒤 아침. 허 의원이 지팡이를 짚고 자리에서 일어났다."},
	{"who": "허 의원", "pose": "heo", "text": "{name|아}, 마루에 좀 앉자.\n약초 다듬는 법을 잊어버렸을까 걱정이구나."},
	{"who": "", "text": "둘은 약방 마루에 나란히 앉아, 예전처럼 감초와 당귀를 다듬었다.\n햇살이 따뜻했다."},
	{"who": "{name}", "pose": "hero_girl", "text": "의원님 손은 여전하시네요.\n저보다 빠르세요."},
	{"who": "허 의원", "pose": "heo", "text": "허허, 네 손이 더 야무지다.\n…그래도 아직 못 가르친 게 하나 남았지."},
	{"who": "허 의원", "pose": "heo", "text": "오늘은 나와 왕진을 다녀오자. 북촌 골목 끝, 내가 늘 돌보던 사람들이 있다.\n의원이 사람을 어떻게 보는지, 보여 주마."},
	{"who": "{name}", "pose": "hero_girl", "text": "…네! 얼른 왕진 보따리 챙길게요!"},
	{"who": "", "text": "【목표】\n허 의원과 함께 북촌 골목을 돌며\n왕진을 다녀와라."},
]

const C5_LESSON_END := [
	{"bg": "alley", "who": "", "text": "해 질 녘, 왕진을 마치고 돌아오는 골목길."},
	{"who": "허 의원", "pose": "heo", "text": "오늘 본 것을 잊지 마라.\n병을 보기 전에 사람을 보거라. 약값보다 먼저, 그 사람의 하루를 물어보고."},
	{"who": "허 의원", "pose": "heo", "text": "…이제 내가 가르칠 건 다 가르쳤다.\n너는 이미 나보다 나은 의원이다."},
	{"who": "{name}", "pose": "hero_girl", "text": "아니에요. 저는 아직 의원님한테 배울 게 산더미예요.\n내일도, 모레도요."},
	{"who": "허 의원", "pose": "heo", "text": "허허… 그래, 그래야지."},
]

const CH5_END := [
	{"bg": "yakbang_calm", "music": "sad_farewell", "who": "", "text": "그날 이후, 허 의원의 몸은 하루가 다르게 약해져 갔다.\n마루에 나와 앉는 날이 줄더니, 이윽고 자리에서 일어나지 못하게 되었다."},
	{"who": "", "text": "흑심단에 너무 오래 상한 몸이었다.\n{name|은} 밤낮으로 약을 달였지만, 그 약도 점점 넘기지 못했다."},
	{"who": "허 의원", "pose": "heo", "text": "울지 마라, {name|아}.\n마음속 검은 것을 떼어 내려다 오히려 그것에 먹혔구나. 검은 것도 내 마음이었는데…"},
	{"who": "허 의원", "pose": "heo", "text": "길가에 쓰러져 있던 일곱 살 아이가… 이렇게 훌륭한 의원이 되었구나.\n네가 나를 되찾아 주었다. 그거면… 됐다."},
	{"who": "{name}", "pose": "hero_girl_sad", "text": "의원님… 그날 밤, 소리 지르고 뛰쳐나가서 죄송해요.\n그게 마지막 말이 될까 봐… 쫓기는 내내 그게 제일 무서웠어요."},
	{"who": "허 의원", "pose": "heo", "text": "아니다. 미안한 건 나다.\n너를 지키려고 숨긴 것이, 오히려 너를 혼자 세상에 떠돌게 만들었구나."},
	{"who": "허 의원", "pose": "heo", "text": "그날 하지 못한 말을 이제 하마.\n…피는 섞이지 않았어도, 넌 나의 하나밖에 없는 소중한 딸이다."},
	{"who": "{name}", "pose": "hero_girl_sad", "text": "…아버지.\n아버지… 아버지…!"},
	{"who": "{name}", "pose": "hero_girl_sad", "text": "의원님… 의원님!"},
	{"who": "", "text": "보름 뒤, 매화 꽃잎이 떨어지던 새벽.\n허 의원은 {name}의 손을 잡은 채 조용히 눈을 감았다."},
	{"bg": "yakbang_calm", "music": "sad_farewell", "who": "", "text": "장례 날 밤. 허 의원의 약방에 빈소가 차려졌다.\n북촌 어귀부터 골목 끝까지, 조문 온 사람들이 등불을 들고 길게 늘어섰다."},
	{"who": "주막 주모", "text": "약값 없는 우리 같은 사람들을 그리 살펴 주시던 분이…\n하늘도 무심하시지."},
	{"who": "물장수", "text": "우리 아이 열병도 그 어른이 밤새 고쳐 주셨수.\n한양에 그런 의원이 또 어디 있겠소…"},
	{"who": "엿장수", "text": "밤마다 날뛰던 검은 갓 사내 놈은 결국 못 잡았다지?\n그놈이 허 의원님을 해친 게 틀림없어!"},
	{"who": "약재 상인", "text": "가난한 사람 약에도 제일 좋은 약재만 고르시던 분이오.\n그 고집 덕에 살아난 사람이 한둘이 아니지."},
	{"who": "{name}", "pose": "hero_girl_sad", "text": "(아무도 몰라. 그 검은 사내가 의원님 마음 한구석이었다는 걸.\n…모르는 채로 두자. 사람들 기억 속 의원님은, 가난한 이의 의원님으로 남아야 해.)"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…포도청 문서에는 '검은 사내는 달아나 행방불명'이라고만 적겠다.\n그게 그 어른께 드릴 수 있는 내 마지막 예다."},
	{"who": "다래", "pose": "friend_worried", "text": "{name|아}, 울어도 돼. 오늘은 울어도 돼…"},
	{"who": "", "pose": "seohwi_sad", "text": "서휘는 빈소 한쪽에서 말없이 향을 올리고,\n한참을 {name}의 곁에 서 있다가 조용히 나갔다."},
	{"bg": "palace", "music": "lonely_night", "who": "", "text": "그 뒤로 한동안, {name|은} 약방 문을 열지 못했다."},
	{"who": "", "text": "― 제5장 「어의」 끝 ―"},
]

# ── 제6장 「만리길」 (세계 지도) ─────────────────────────
const CH6_INTRO := [
	{"bg": "sungnyemun", "who": "", "text": "― 제7장 「만리길」 ―"},
	{"who": "", "pose": "hero_disguise", "text": "의주에서 압록강을 건너, 청나라 등주 포구로.\n그리고 배를 타고 남쪽 바다로, 더 서쪽으로."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "의원님, 보고 계세요?\n세상엔 우리가 모르는 약초도, 우리가 모르는 병도 이렇게 많아요."},
	{"who": "", "text": "【목표】\n바닷길을 따라 서쪽 끝 나라, 화란(和蘭)까지 가라.\n길에서 만나는 아픈 이들을 돌보며.", "end": true},
]


# ── 제7장 만리길: 구간별 사건 ─────────────────────────
const C7_FERRY := [
	{"who": "", "bg": "ferry", "text": "의주, 압록강 나루.\n강 건너 안개 너머로 청나라 관문의 깃발이 펄럭였다."},
	{"who": "수문장", "pic": "sumunjang", "text": "멈춰라! 조선에서 넘어오는 자는 통행첩부터 내놔라."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(청나라 군졸인데… 조선말을 하네?)"},
	{"who": "수문장", "pic": "sumunjang", "text": "뭘 그리 놀라나. 이 강가에서 조선 장사치들 통행첩만 스무 해를 봤다.\n조선말이야 내 입에 붙은 지 오래고, 조선 글도 웬만큼은 읽지."},
	{"who": "수문장", "pic": "sumunjang", "text": "흠… 의원이라? 사내치고는 목소리가 곱구나. 손도 희고.\n수상한데."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(들키면 안 돼…!)",
		"choices": [{"text": "침착하게 수문장의 맥을 짚어 보인다", "set": "c7_calm"}, {"text": "수문장의 배를 짚어 체증부터 풀어 준다", "set": ""}]},
	{"if": "c7_calm", "who": "수문장", "pic": "sumunjang", "text": "…손목만 잡고도 내가 밤마다 속이 쓰린 걸 맞히다니.\n진짜 의원이로군."},
	{"ifnot": "c7_calm", "who": "수문장", "pic": "sumunjang", "text": "오, 오오…! 사흘 묵은 체기가 쑥 내려가는군!\n진짜 의원이로군."},
	{"who": "수문장", "pic": "sumunjang", "text": "그런데 짐 속의 이 서찰은 뭐냐?\n…조선 포도대장의 인장이군. '이 자의 신분은 내가 보증한다. 윤도결.'"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(나리… 언제 이걸 짐 속에 넣어 두셨어요.)"},
	{"who": "수문장", "pic": "sumunjang", "text": "좋다, 건너가라. 등주까지 몸조심하고."},
	{"who": "", "text": "(수문장의 배웅: 엽전 +4냥)", "coin": 4},
]

const C7_YANJING_PRE := [
	{"who": "", "bg": "yanjing", "text": "청나라 바닷가 포구 등주.\n포구 장터 약재 거리는 처음 보는 약재로 가득했다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "녹용, 서양에서 온 쓴 나무껍질, 남방 열매까지…\n조선에선 이름도 못 들어 본 약재들이야."},
	{"who": "", "text": "그때, 옆 가게 앞에서 한 노인이 상인과 흥정하며 돈주머니를 꺼내고 있었다."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "(상인이 청나라 말로 무어라 빠르게 떠들며,\n굵은 인삼 한 뿌리를 노인 코앞에 들이밀고 손가락으로 돈주머니를 가리켰다.)"},
	{"who": "노인", "pic": "yanjing_elder", "text": "(노인이 한참 망설이다,\n떨리는 손으로 돈주머니를 통째로 내밀었다.)"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(무슨 말인지는 모르겠지만… 저 인삼, 어딘가 이상해.)"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "할아버지, 잠깐만요! 그 돈 내지 마세요!\n(노인의 손목을 붙잡았다.)"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…역시. 이건 도라지 뿌리에 인삼 껍질을 붙인 가짜예요.\n잔뿌리 끝을 보세요. 아교로 붙인 자국이 있잖아요.\n(뿌리를 집어 들어 노인의 눈앞에 대 보였다.)"},
	{"who": "노인", "pic": "yanjing_elder", "text": "(노인이 뿌리 끝을 손톱으로 긁어 보더니\n얼굴이 하얗게 질렸다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "이, 이놈이 남의 장사를 망치려고!\n이 조선 놈, 내가 직접 혼쭐을 내 주마!"},
]

const C7_YANJING_POST := [
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "아이고, 내가 졌소, 졌어!"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "아픈 손주 약값으로 가짜를 파는 건, 약을 파는 게 아니라 사람을 해치는 거예요.\n다시는 가짜 팔지 마세요."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "…….\n(상인이 손에 든 가짜 인삼을 한참 내려다보았다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "…그 말이 맞소. 내가 몹쓸 짓을 했구려.\n다시는 가짜 인삼 안 팔겠소."},
	{"who": "노인", "pic": "yanjing_elder", "text": "(노인이 청나라 말로 연신 무어라 하며,\n{alias}의 두 손을 붙잡고 몇 번이고 고개를 숙였다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(고마워하시는 건 알겠는데… 청나라 말은 하나도 모르겠어.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "(상인이 머쓱하게 뒷머리를 긁으며)\n…고맙다는구려. 하마터면 손주 약값을 몽땅 날릴 뻔했다고."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "아저씨… 조선말을 하시네요?"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "고려 인삼 장사만 이십 년이오. 의주 장사꾼들이랑 흥정하다 보니\n조선말이 늘었지. …가짜 붙이는 솜씨도 같이 늘었지만."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "손주가 어디가 아픈데요?\n제가 한번 봐 드릴게요. 그렇게 좀 전해 주세요.\n(노인 앞에 쪼그려 앉아 제 손목을 짚어 보이며 고개를 갸웃했다.)"},
	{"who": "노인", "pic": "yanjing_elder", "text": "(노인이 청나라 말로 무어라 하며,\n제 목을 감싸 쥐고 콜록콜록 기침하는 시늉을 했다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "손주가 밤마다 기침을 달고 산다는구려."},
	{"who": "", "text": "{alias|은} 상인의 입을 빌려 손주에게 맞는 약재와 달이는 법을 일러 주고,\n바다 건너 화란으로 가는 길이라며 작별 인사를 건넸다."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "…화, 화란? 마침 화란 배 한 척이 지금 이 등주 부두에 닻을 내리고 있소.\n그 배 선장을 내가 잘 아오. 가짜 판 죄를 갚는 셈 치고, 내가 직접 소개해 드리리다."},
	{"bg": "port", "who": "", "text": "상인을 따라 부두 끝으로 가자, 돛대 셋 달린 화란 상선이 정박해 있었다.\n갑판 위에서 덩치 큰 선장이 짐 싣는 선원들을 지켜보고 있었다."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "선장 양반! 내가 사람 하나 데려왔소.\n조선에서 온 의원인데, 화란까지 가겠다는구려."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "(선장에게 화란말로 무어라 외치더니 돌아보며)\n내가 장사하느라 화란말을 몇 마디 하오. 내가 옮겨 드리리다."},
	{"who": "선장", "pic": "dutch_captain", "text": "의원? 이렇게 어린 녀석이?\n(선장이 {alias}를 위아래로 훑어보더니 콧방귀를 뀐다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "…너무 어리다는구려."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "화란에 꼭 가야 해요. 그곳 의술을 배워서 사람들을 살리고 싶어요.\n배삯은 일을 해서라도 갚을게요.\n(선장을 올려다보며 먼 바다를 가리키고, 두 손을 모아 깊이 고개를 숙였다.)"},
	{"who": "선장", "pic": "dutch_captain", "text": "우리 배엔 빈자리가 없네. …다만 배 의사가 지난 항구에서 내려 버렸지.\n(선장이 선실 쪽을 가리키며 제 이마를 짚고, 고개를 절레절레 젓는다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "배 의사가 없는데,\n선원들이 열병으로 앓아누웠다는구려."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "그럼 제가 고칠게요!\n(약초 보따리를 들어 보이며 선실 쪽을 가리켰다.)"},
	{"who": "선장", "pic": "dutch_captain", "text": "광주까지는 태워 주지. 짐 싣는 동안 다 고쳐 내면, 선의로 화란까지 데려가겠네.\n(선장이 남쪽 바다를 가리키고, 손가락으로 선원들을 하나하나 세어 보인다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "광주 항구까지는 태워 주겠다오.\n거기서 앓는 선원들을 다 고쳐 내면, 화란까지 선의로 데려가겠답니다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "약속하신 거예요!\n(선장 앞에 새끼손가락을 쑥 내밀었다.)"},
	{"who": "선장", "pic": "dutch_captain", "text": "허허, 배짱 하나는 마음에 드는군.\n(선장이 껄껄 웃으며 {alias}의 어깨를 툭 쳤다.)"},
	{"who": "", "text": "(노인의 사례: 엽전 +6냥)", "coin": 6},
]

const C7_SEA_PRE := [
	{"who": "", "bg": "deck", "music": "dread_shadow", "text": "광주를 떠난 지 스무 날, 천축 앞바다.\n해 질 녘 수평선 끝에서 검은 돛 하나가 다가오고 있었다."},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "의원님, 저 배… 깃발 없어요.\n계속 따라와요!\n(얀이 수평선의 검은 돛을 가리키며 목소리를 낮췄다.)"},
	{"who": "선장", "pic": "dutch_captain", "text": "해적선이다! 모두 갑판으로!\n(선장이 칼을 뽑아 들고 고래고래 소리친다.)"},
	{"who": "", "text": "쇠갈고리가 뱃전에 철컥 걸리더니,\n칼을 문 사내들이 하나둘 갑판 위로 기어올랐다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "선실엔 아직 기운을 못 차린 선원들이 있어요.\n여기서 막아야 해요!\n(선실 문을 가리켰다가, 주먹을 꽉 쥐고 뱃전 쪽으로 돌아섰다.)"},
	{"who": "선장", "pic": "dutch_captain", "text": "다친 놈들은 자네가 맡게!\n(선장이 선실 문을 가리키더니, 제 칼로 해적들을 가리켰다.)"},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "다친 사람은 의원님이, 해적은 우리가!\n그 말이에요!\n(얀이 {alias}를 가리켰다가 제 가슴을 탕탕 쳤다.)"},
]

const C7_PORT_PRE := [
	{"who": "", "bg": "port", "text": "광주 항구. 화란 상선이 짐을 싣기 위해 닻을 내렸다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "흔들리는 배 안에선 열이 안 내려.\n앓는 분들은 땅에 내려서 돌봐야겠어.\n(선원들에게 부두 쪽을 가리키며, 앓는 이를 들어 옮기는 시늉을 했다.)"},
	{"who": "", "text": "{alias|은} 선원들의 손을 빌려, 앓는 이들을 하나씩 부두 그늘로 옮겨 눕혔다."},
]

const C7_PORT := [
	{"who": "", "bg": "port", "text": "{alias|은} 마지막 선원의 열까지 내리고 갑판으로 올라왔다.\n이튿날 새벽, 앓던 선원들이 하나둘 자리에서 일어났다."},
	{"who": "붉은 머리 선원", "pic": "redhair_sailor", "text": "사, 살았다! 고마워요… 의원님!\n나, 얀. 조선말… 조금 해요!\n(얀이 비틀거리며 일어나 {alias}의 두 손을 덥석 잡았다.)"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "조선말을 해요? 어떻게요?\n(눈을 동그랗게 뜨고 얀의 입과 제 입을 번갈아 가리켰다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "몇 해 전… 우리 배에 조선 사람 탔어요.\n금발, 동그란 안경. 그 사람한테 배웠어요.\n(얀이 제 머리를 쓸어 보이고, 손가락으로 눈가에 동그라미 두 개를 그렸다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "밤마다 갑판에서… 낡은 천 조각 봤어요.\n화란 바닷가 마을… 간다고 했어요.\n(얀이 두 손으로 작은 천을 펼쳐 들고 들여다보는 시늉을 했다.)"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "금발에… 동그란 애체…\n(서휘…? 정말 서휘야?)"},
	{"who": "선장", "pic": "dutch_captain", "text": "좋아, 약속은 약속이지. 오늘부터 자네가 이 배의 선의일세.\n(선장이 모자를 벗어 흔들며 무어라 크게 외친다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "선장님이… 오늘부터 의원님, 우리 배 의원이래요!\n그 마을, 우리 배 닿는 항구에서… 가까워요!\n(얀이 선장과 {alias}를 번갈아 가리키며 신이 나서 팔짝 뛰었다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(품에서 쪽지를 꺼내 들여다보며)\n다, 당크… 유?"},
	{"who": "선장", "pic": "dutch_captain", "text": "허! 화란말을 하는구먼!\n(선장이 눈을 휘둥그레 뜨더니, 배를 잡고 껄껄 웃었다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "의원님, 발음 엉망! 그래도 선장님 좋대요!\n(얀이 배를 잡고 웃으며 엄지를 치켜세웠다.)"},
	{"who": "", "text": "(선의 자리를 얻었다: 엽전 +5냥, 약병 +1)", "coin": 5, "potion": 1},
]

const C7_ISLAND_PRE := [
	{"who": "", "bg": "island", "text": "배가 물을 채우러 남쪽 섬 바타비아에 닿았다.\n숨이 막힐 듯 더운 한낮."},
	{"who": "선장", "pic": "dutch_captain", "text": "선의 양반, 이번 뱃길 품삯일세. 선원 놈들이 하나도 안 아프니 내가 다 편하군.\n(선장이 엽전 꾸러미를 {alias}의 손에 쥐여 주며 껄껄 웃었다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "선장님이… 이번 뱃길 품삯이래요! 의원님 덕에 다 튼튼해서 좋대요!"},
	{"who": "", "coin": 10, "text": "(선의 품삯: 엽전 +10냥)"},
	{"who": "선장", "pic": "dutch_captain", "text": "물 싣는 데 반나절은 걸리겠군. 남쪽 섬 물은 탈이 잘 나지.\n(선장이 물통을 툭툭 치더니, 고개를 젓고 섬 안쪽을 가리켰다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "선장님이… 마을 물, 먹어도 되는지 봐 달래요.\n해 지기 전엔 꼭 돌아와요! 배, 안 기다려요!\n(얀이 물통을 두드리고 섬 안쪽을 가리키더니, 해를 가리켰다가 서쪽 수평선으로 손가락을 그었다.)"},
	{"who": "", "text": "마을로 가는 길목,\n야자수 그늘에서 한 아이가 훌쩍이고 있었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "얘, 왜 울고 있니? 어디 아프니?\n(쪼그려 앉아 아이와 눈을 맞추고, 제 이마와 배를 짚어 보이며 고개를 갸웃했다.)"},
	{"who": "섬마을 아이", "pic": "island_child_sad", "text": "동생이… 며칠째 열이 나고 배가 아파요. 아무도 못 고쳐요…\n(아이가 제 배를 움켜쥐고, 오두막 쪽을 가리키며 울먹였다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "나는 저 배에 탄 의원이야. 가는 길에 약재부터 구해 가자.\n(바다의 배를 가리키고 약초 보따리를 열어 보인 뒤, 오두막 쪽을 가리키며 고개를 크게 끄덕였다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(배를 덥히는 생강, 설사를 멎게 하는 잎…\n그리고 맑은 샘물이 필요해.)"},
]

const C7_ISLAND := [
	{"who": "", "bg": "island", "text": "야자수 숲 너머, 마을 안쪽 작은 오두막.\n아이의 동생이 거적 위에서 배를 움켜쥐고 있었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…더위를 먹은 데다 물이 나빠서 탈이 났구나.\n모아 온 약재를 달이자.",
		"choices": [{"text": "아껴 둔 귀한 약을 아이에게 쓴다", "set": "c7_gave"}, {"text": "약초만 달여 주고 귀한 약은 아껴 둔다", "set": ""}]},
	{"if": "c7_gave", "who": "", "text": "{alias}는 품에 아껴 둔 약을 아이의 입에 흘려 넣었다.\n저녁 무렵, 아이가 눈을 뜨고 배시시 웃었다."},
	{"if": "c7_gave", "who": "섬마을 아이", "pic": "island_child", "text": "이거, 할머니가 준 행운의 부적이에요.\n의원님이 가져가요!\n(아이가 목에 건 조개 부적을 풀어 {alias}의 손에 꼭 쥐여 주었다.)"},
	{"if": "c7_gave", "who": "", "text": "(섬 아이의 부적: 최대 체력 +5)", "maxhp": 5},
	{"ifnot": "c7_gave", "who": "", "text": "밤새 달인 약초 물에 아이의 열이 천천히 내렸다.\n아이 어머니가 말린 열매를 한 바구니 내밀었다."},
	{"ifnot": "c7_gave", "who": "", "text": "(말린 열매: 체력 회복 +10)", "heal": 10},
	{"who": "", "text": "{alias|은} 마을 우물물을 한 바가지 떠 보았다. 누런 흙탕물이었다.\n탈이 난 건 이 아이만이 아닐 것이다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "물은 꼭 이렇게, 펄펄 끓였다가 식혀서 마셔요.\n(솥에 물을 붓고 불을 지핀 뒤, 보글보글 끓는 물을 가리켰다가 바가지에 떠서 후후 불어 마시는 시늉을 했다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…알겠죠? 끓여서!\n(흙탕물 바가지를 가리키며 손사래를 치고, 끓인 물을 가리키며 엄지를 세웠다.)"},
	{"who": "", "text": "마을 사람들이 솥 주위로 모여들어,\n김이 오르는 물을 보며 하나둘 고개를 끄덕였다."},
	{"who": "섬마을 아이", "pic": "island_child", "text": "고마워요, 의원님!\n…아, 저 배 선원들이 그러는데, 화란 바닷가 마을에 무서운 병이 돈대요.\n(아이가 {alias}의 허리를 와락 끌어안더니, 배가 갈 북쪽 바다를 가리키며 제 몸을 덜덜 떠는 시늉을 했다.)"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(역병…? 서휘가 있는 곳일지도 몰라.\n서둘러야 해.)"},
]

# ── 카나리아 제도 (가는 길: 사탕수수밭 맵 / 돌아오는 길: 이야기 칸) ──
const C7_CANARY_PRE := [
	{"who": "", "bg": "canary_island", "text": "배가 물과 식량을 싣느라 화산섬 카나리아에 닻을 내렸다.\n섬 한가운데 눈 덮인 봉우리가 구름 위로 솟아 있었다."},
	{"who": "선장", "pic": "dutch_captain", "text": "이번 뱃길 품삯일세. 해적 놈들 칼에 베인 녀석들까지 다 꿰매 줬으니.\n(선장이 엽전 꾸러미를 내밀며 {alias}의 어깨를 툭툭 쳤다.)"},
	{"who": "", "coin": 10, "text": "(선의 품삯: 엽전 +10냥)"},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "의원님! 큰일!\n섬 사탕수수밭 사람들… 열병으로 많이 쓰러졌대요!\n(얀이 숨을 헐떡이며 언덕 너머 밭을 가리키고, 제 이마를 짚었다가 털썩 쓰러지는 시늉을 했다.)"},
	{"who": "선장", "pic": "dutch_captain", "text": "섬엔 약초 할멈 하나뿐이라더군. 게다가 해적 졸개들까지 창고를 털러 들어왔다네.\n(선장이 언덕 위 집을 가리키더니, 칼자루를 두드리며 얼굴을 찌푸렸다.)"},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "저 언덕에 약초 할머니 있대요.\n그리고… 해적도 왔대요. 조심!\n(얀이 언덕 위 하얀 집을 가리키더니, 칼을 휘두르는 시늉을 하며 고개를 저었다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "물 싣는 동안만이라도 다녀올게요.\n아픈 사람들을 두고 그냥 지나칠 순 없어요.\n(물통을 가리켰다가 언덕 위 집을 가리키고, 금방 오겠다는 듯 손가락 하나를 펴 보였다.)"},
]

const C7_CANARY := [
	{"who": "", "bg": "canary_island", "text": "언덕 위, 하얀 회벽의 작은 약초집.\n마당 한가운데 우산처럼 가지를 펼친 거대한 나무가 서 있었다."},
	{"who": "약초 할머니", "pic": "maria_healer", "text": "배에서 내린 손님이우? 저기 좀 보우, 일꾼들이 사흘째 불덩이라오!\n(할머니가 누운 일꾼들을 가리키더니, 제 이마에 손을 얹었다가 화들짝 떼며 고개를 젓는다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(말은 하나도 모르겠지만… 열이 펄펄 끓는다는 거구나.)\n제가 의원이에요. 같이 고쳐요!\n(제 가슴을 짚었다가 누운 일꾼들을 가리키고, 약초 보따리를 번쩍 들어 보였다.)"},
	{"who": "", "text": "{alias|은} 보따리에서 감초 한 조각을 꺼내 보였다.\n할머니는 냄새를 맡아 보더니, 버드나무 껍질 다발을 내밀었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "버드나무 껍질… 열을 내리는 거군요.\n여기에 감초를 더하면, 쓴맛도 덜고 기운도 북돋을 거예요.\n(껍질 다발과 감초를 나란히 들어 솥 쪽으로 내밀며, 고개를 끄덕였다.)"},
	{"who": "약초 할머니", "pic": "maria_healer_smile", "text": "옳지, 그 단 뿌리를 넣으면 애들도 잘 받아먹겠구먼! 한 솥에 같이 끓이자고!\n(할머니가 두 손을 모아 솥에 함께 넣는 시늉을 하고 엄지를 치켜세웠다.)"},
	{"who": "", "text": "둘은 해 질 녘까지 서로 제 나라 말로 떠들며, 손짓 몸짓으로 탕약을 달였다.\n할머니가 손바닥을 아래로 누르면 {alias|이} 불을 줄이고,\n{alias|이} 손가락 셋을 펴 보이면 할머니가 약재를 세 줌 덜어 넣었다."},
	{"who": "마리아 할머니", "pic": "maria_healer_smile", "text": "내 이름은 마리아라우. 이리 와 보우, 고마워서 그냥은 못 보내겠수.\n(할머니가 제 가슴을 두드리며 \"마리아\" 하더니, 마당의 큰 나무 앞으로 이끌었다.)"},
	{"who": "", "text": "할머니가 나무껍질에 칼집을 내자,\n핏빛 진이 천천히 배어 나왔다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "이건… 혈갈(血竭)!\n조선에선 금보다 귀한 약재인데, 이런 나무에서 나는 거였구나!"},
	{"who": "마리아 할머니", "pic": "maria_healer_smile", "text": "용의 피라고들 하지. 상처에 바르면 피가 멎고 새살이 돋는다오. 가져가우.\n(할머니가 진 한 덩이를 내밀더니, 제 팔의 오래된 흉터를 문지르며 빙그레 웃었다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(상처에 쓰는 약이라는 거구나.) 고맙습니다, 마리아 할머니!\n(혈갈을 두 손으로 받쳐 들고 깊이 고개를 숙였다.)"},
	{"who": "마리아 할머니", "pic": "maria_healer_smile", "text": "고맙긴, 내가 고맙지. 잘 가우, 조선 의원.\n(할머니가 {alias}의 두 손을 꼭 잡고 몇 번이고 흔들었다.)"},
	{"who": "", "text": "{alias|은} 남은 감초를 할머니의 약장 한 칸에 넣어 두고 배로 돌아왔다."},
	{"who": "", "bg": "deck_night", "text": "그날 밤, {alias|은} 밧줄에 쓸려 터지고 갈라진 제 손바닥에\n혈갈을 조금 녹여 발라 보았다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "…따끔하더니 금세 피가 멎고, 열감이 가라앉네.\n몸 안쪽까지 훈훈해지는 것 같아. 정말 귀한 약이구나."},
	{"who": "", "text": "(마리아 할머니의 혈갈: 약병 +1 · 최대 체력 +10)", "potion": 1, "maxhp": 10},
]

const C9_CANARY_RET := [
	{"bg": "canary_island", "who": "", "text": "돌아오는 뱃길, 배가 물과 식량을 싣느라 다시 카나리아에 닻을 내렸다.\n마리아 할머니께 인사라도 드리고 싶어 부두에 내리자,\n지팡이를 짚은 할머니가 느릿느릿 마중을 나와 있었다."},
	{"who": "마리아 할머니", "pic": "maria_healer", "text": "……? 그때 그 조선 의원이우? 머리를 풀고 오니 몰라봤네!\n(할머니가 {name}의 얼굴을 한참 들여다보더니, 활짝 웃으며 손바닥을 마주 댔다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "네, 할머니! 다시 뵈러 왔어요.\n(할머니 손바닥에 제 손을 마주 대며 활짝 웃었다.)"},
	{"who": "마리아 할머니", "pic": "maria_healer_smile", "text": "자네가 두고 간 감초 덕에, 그해 겨울 마을 기침병을 다 이겨 냈다오!\n(할머니가 콜록콜록 기침하는 시늉을 하더니, 감초 한 조각을 들어 보이며 엄지를 치켜세웠다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "(감초가 기침병에 잘 들었다는 거구나.)\n다행이에요, 할머니!\n(할머니의 두 손을 꼭 잡고 활짝 웃어 보였다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…이 섬 말은 나도 한마디도 모르겠는데.\n둘이 잘도 통하는군."},
	{"who": "마리아 할머니", "pic": "maria_healer_smile", "text": "이 푸른 눈 총각은 누구우? …옳거니, 자네 짝이구먼!\n(할머니가 서휘와 {name}를 번갈아 가리키더니, 두 손을 꼭 맞잡아 보이며 껄껄 웃었다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…방금 그 손짓은 무슨 뜻이지?"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "아, 아무것도 아니에요!\n(할머니께 얼른 손사래를 쳐 보였지만, 귀까지 빨개졌다.)"},
	{"who": "마리아 할머니", "pic": "maria_healer_smile", "text": "자네 나라 약장 한 칸에, 우리 섬 약도 하나 넣어 두우.\n(할머니가 작은 화분 하나를 내밀더니, 해 뜨는 동쪽 하늘을 가리켰다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "용혈수 묘목…! 고맙습니다, 마리아 할머니.\n조선 약방 마당에 꼭 심을게요.\n(화분을 품에 안고, 동쪽 바다를 가리킨 뒤 땅을 파서 심는 시늉을 했다.)"},
	{"who": "", "text": "(마리아 할머니의 선물: 체력 회복 +15 · 약병 +1)", "heal": 15, "potion": 1},
]

const C7_PIRATE_PRE := [
	{"who": "", "bg": "deck", "text": "뱃머리에 다다르자,\n붉은 두건을 쓴 거구의 사내가 앞을 가로막았다."},
	{"who": "해적 두목", "pic": "pirate_captain", "text": "흐흐흐, 비단에 은화를 가득 실은 화란 배로구나.\n몽땅 내놓아라!\n(해적 두목이 칼끝으로 짐칸을 가리키며 누런 이를 드러냈다.)"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "이 배엔 아픈 사람들이 타고 있어요.\n한 발짝도 못 지나가요!\n(선실 문 앞을 두 팔로 가로막고 섰다.)"},
]

const C7_PIRATE_POST := [
	{"who": "", "bg": "deck", "text": "해적들은 바다로 뛰어들어 달아났다.\n{alias}는 갑판 위에서 다친 선원들의 상처를 꿰매고 피를 멎게 했다."},
	{"who": "선장", "pic": "dutch_captain", "text": "동양 의원이 싸움까지 할 줄이야.\n(선장이 엄지를 치켜세우자, 선원들이 {alias}를 둘러싸고 무어라 외쳤다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "다들… '우리 의원님'이래요!\n의원님 없었으면 우리 다 죽었어요!\n(얀이 환호하는 선원들을 가리키며 {alias}의 등을 팡팡 두드렸다.)"},
	{"who": "", "text": "(선원들의 믿음: 체력 회복 +5)", "heal": 5},
]

const C6_STORM := [
	{"who": "", "bg": "deck_night", "text": "희망의 곶을 도는 밤, 큰 폭풍이 배를 덮쳤다.\n산더미 같은 파도가 갑판을 덮치고, 돛대 하나가 우지끈 부러졌다."},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "사람 깔렸어요!\n의원님, 이쪽!"},
	{"who": "", "text": "부러진 돛대에 다리가 깔린 선원, 파도에 쓸려 머리가 찢어진 선원…\n{alias|은} 흔들리는 선실에서 등잔 하나에 의지해 밤새 상처를 꿰매고 열을 내렸다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(한 사람도… 한 사람도 바다에 내줄 순 없어!)"},
	{"who": "", "text": "새벽, 폭풍이 지나가자 선장이 다친 선원들을 하나하나 세어 보더니,\n모자를 벗어 고개를 숙였다."},
	{"who": "선장", "pic": "dutch_captain", "text": "이 곶을 돌 때마다 선원 몇은 꼭 바다에 묻었지. …그런데 이번엔 단 한 명도 잃지 않았소.\n(선장이 손가락으로 선원들을 세어 보이더니, {alias}의 손을 잡고 오래도록 흔들었다.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "선장님이… 이번엔 한 명도 안 죽었대요.\n의원님 덕분이래요!"},
	{"who": "", "bg": "deck_night", "text": "그날 밤.\n곶을 돌아 나온 검은 바다 위로 별이 쏟아졌다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(의원님… 의원님이 그토록 보고 싶어 하던 넓은 세상이에요.)"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(다래는 지금쯤 산마루 약초밭에 물을 주고 있겠지.\n도결 나리는 오늘 밤도 순찰을 돌고 계시겠고.)"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(…그리고 서휘. 정말 이 바다 끝에 있을까.)"},
	{"who": "", "text": "고향 생각에 눈가가 뜨거워질 무렵,\n갑판 저편에서 서툰 조선말이 들려왔다."},
	{"who": "얀", "pic": "redhair_sailor", "text": "의—원—님! 밤바람 차요!\n따뜻한 차 끓여 놨어요!"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…응. 고마워요, 얀. 금방 갈게요."},
	{"who": "", "text": "(선원들의 감사: 체력 회복 +5, 약병 +1)", "heal": 5, "potion": 1},
]

const CH6_END := [
	{"bg": "dutch_classroom", "who": "", "text": "한편, 서쪽 끝 나라 화란.\n바닷가 작은 마을의 학교 창가에서, 금빛 머리의 선생이 창밖 먼 바다를 바라보고 있었다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "(벌써 해가 몇 번이나 바뀌었군.\n…한양의 봄은 지금쯤 어떨까.)"},
	{"who": "", "text": "서휘는 품에서 낡은 무명천 조각을 꺼냈다.\n다리 밑 소굴에서, 찢어진 손등에 누군가 감아 주었던 바로 그 천이었다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "(아이들 상처를 싸맬 때마다 그 손이 떠오른다.\n고약을 바르며 '가만있어 봐요' 하던 목소리도.)"},
	{"who": "서휘", "pic": "seohwi_dutch_sad", "text": "(…어의가 되었으니 이제 궁 밖으로 나올 일도 없겠지.\n바보 같군. 다시 볼 수 없는 사람을 이렇게 그리워하다니.)"},
	{"who": "", "text": "그 무렵 마을엔 역병이 번지기 시작했고, 서휘는 매일 밤 앓는 아이들 곁을 지켰다.\n…바다 건너에서 한 척의 배가 다가오고 있다는 것도 모른 채."},
	{"bg": "holland_coast", "who": "", "text": "마침내 화란 바닷가.\n석 달의 뱃길 끝에, 풍차가 늘어선 해안이 눈앞에 펼쳐졌다."},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "의원님, 정말 내리시는 거예요?\n우리 배 선의로 계속 있으면 안 돼요?"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "미안해요, 얀. 찾아야 할 사람이 있어요.\n…돛대에서 떨어지지 말고, 물은 꼭 끓여 마셔요."},
	{"who": "얀", "pic": "redhair_sailor", "text": "히잉… 알았어요.\n꼭 다시 만나요, 의원님!"},
	{"who": "선장", "pic": "dutch_captain", "text": "(선장이 해안 너머 풍차 쪽을 가리키고는, 선원들에게 배를 그리 대라고 손짓했다.)\n조선의 의원, 자네 덕에 이번 뱃길에선 한 명도 잃지 않았네.\n그 바닷가 마을 바로 앞 포구에 배를 대 주겠네."},
	{"who": "얀", "pic": "redhair_sailor", "text": "저기 풍차 보이는 마을 바로 앞에 배를 대 준대요!\n내려서 해안길만 조금 걸으면 된대요."},
	{"who": "선장", "pic": "dutch_captain", "text": "약속한 삯에, 내 마음을 조금 얹었네. 받아 두게.\n(선장이 묵직한 돈주머니와 약병 두 개를 {alias}의 품에 안겼다.)"},
	{"who": "", "coin": 25, "potion": 2, "text": "(선장의 품삯: 엽전 +25냥, 약병 +2)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "선장님, 그동안 정말 감사했습니다.\n모두 건강하세요."},
	{"who": "", "text": "{alias|은} 선원들의 배웅을 받으며 해안길로 걸음을 옮겼다."},
]

# ── 제7장 「화란의 봄」 ─────────────────────────────────
const CH7_INTRO := [
	{"bg": "holland_coast", "who": "", "text": "― 제8장 「화란의 봄」 ―"},
	{"who": "", "text": "【목표】\n배를 댄 포구에서 해안길을 따라\n바닷가 작은 마을로 가라."},
]

const C7_MEET := [
	{"bg": "holland", "who": "", "text": "해안길 끝에서 닿은, 화란 바닷가의 작은 마을.\n풍차는 멈춰 있었고, 집집마다 문에 흰 십자가가 그려져 있었다."},
	{"who": "", "text": "역병이었다. 아이들부터 쓰러지고 있었다."},
	{"who": "???", "pic": "seohwi_dutch", "text": "…거기 서 있는 동양 청년, 혹시 길을 잃었소?\n이 마을엔 지금 들어오면 안 되오."},
	{"who": "", "text": "낯선 나라의 옷, 그러나 낯익은 금빛 머리칼과 동그란 애체."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "…서휘?"},
	{"who": "", "text": "서휘의 손에서 약초 바구니가 툭 떨어졌다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "그 목소리…\n…아니야. 그럴 리가 없어. 내가 너무 보고 싶어서 헛것을 보는 거다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "헛것 아니에요. 패랭이 벗어 볼까요?"},
	{"who": "", "pose": "hero_disguise_hair", "text": "패랭이를 벗고 동여맨 머리를 풀자,\n긴 머리칼이 바닷바람에 흩날렸다."},
	{"who": "{name}", "pose": "hero_disguise_hair", "text": "…저예요, 서휘. {name}."},
	{"who": "", "text": "서휘는 성큼 다가와 {name}의 두 어깨를 붙잡았다.\n떨리는 손끝이 그것이 꿈이 아님을 확인하듯 한참을 머물렀다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "정말… 정말 너로구나. 이 먼 바다를 건너서…\n하하, 믿을 수가 없군. 매일 밤 그 무명천을 꺼내 보면서 생각했는데."},
	{"who": "", "text": "서휘가 {name|을} 와락 끌어안았다.\n바닷바람에 식은 어깨 위로, 서휘의 숨결이 떨리며 흩어졌다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…보고 싶었다. 정말, 보고 싶었어."},
	{"who": "{name}", "pose": "hero_disguise_hair", "text": "…저도요. 배 위에서 푸른 눈 사내 얘기를 들은 날부터,\n하루도 빠짐없이 이 바다 끝을 생각했어요."},
	{"who": "", "text": "한참 뒤에야 서휘가 팔을 풀었다.\n애체 너머 푸른 눈가가 붉어져 있었다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…반갑다는 말로는 모자라는군.\n하지만 미안하다. 지금은 너를 붙잡고 기뻐만 할 수가 없어."},
	{"who": "서휘", "pic": "seohwi_dutch_sad", "text": "나는 이 마을 학교에서 아이들을 가르치고 있다.\n그런데 내가 가르치는 아이들이 하나둘 죽어 가. 이 나라 의원들은 피를 뽑는 것밖에 모르고."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "부탁이다, 의원. 다시 한번… 내게 힘을 빌려 다오."},
	{"who": "", "pose": "hero_disguise", "text": "{name|은} 머리를 다시 동여매고 패랭이를 눌러썼다.\n낯선 나라에선 아직 사내 차림이 안전했다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "당연하죠. 의원님 대신 화란 의술을 배우러 온 길이지만…\n눈앞에 아픈 사람이 먼저예요."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "…고맙다."},
	{"who": "", "text": "바닷가의 작은 화란 마을.\n운하를 따라 늘어선 거리엔 오가는 사람 하나 없이 적막했다."},
	{"who": "", "text": "낯선 동양 사람을 본 마을 사람들이 하나둘 덧문을 닫았다.\n창틈으로 겁먹은 눈들만 내다보았다."},
	{"who": "", "text": "서휘가 화란 말로 몇 마디 건넸지만, 대답하는 사람은 아무도 없었다.\n골목에는 문 닫히는 소리만 이어졌다."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "…역병이 돌고부터 낯선 사람을 꺼린다.\n나도 처음 왔을 땐 한 달 동안 마을 사람들이 날 멀리했다.\n빵 한 덩이 사는 것도 쉽지 않았지."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "그럼 마음부터 열어야겠네요. 약은 그다음이고요."},
	{"bg": "dutch_classroom", "who": "", "text": "서휘가 앞장선 곳은 마을 학교였다.\n책상은 벽으로 밀려나 있고, 교실 바닥엔 앓는 아이들과 어른들이 줄지어 누워 있었다."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "마을에 의원이 하나뿐인데, 그 의원도 앓아누웠다.\n집집이 앓는 사람을 둘 데가 없어서… 교실을 임시 병원으로 쓰고 있다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "잘하셨어요. 앓는 사람을 한데 모아 두면 돌보기도 쉽고, 성한 식구들한테 덜 옮아요.\n여기를 이 마을 의원으로 꾸려 봐요."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "물은 꼭 끓여서만 마시게 하고, 앓는 사람은 따로 눕혀 주세요.\n열이 오르는 병엔 금은화와 황련이 좋아요. 비슷한 풀이 이 나라에도 있을 거예요."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "알았다. 아이들 집은 내가 안다. 앞장서지."},
	{"who": "빵집 주인", "pic": "dutch_baker_cold", "text": "…흥, 당신이 서휘가 말하던 그 조선 의원이오?\n동양에서 왔다는 풀뿌리 장수들, 이 마을에도 몇 번 다녀갔지.\n(빵집 주인이 팔짱을 낀 채 {alias}를 위아래로 훑어보았다.)"},
	{"who": "빵집 주인", "pic": "dutch_baker_cold", "text": "…우리 꼬마가 사흘째 열이 안 내리오. 마을 의원은 쓰러졌고.\n못 미덥지만, 달리 방도가 없으니 한번 보기나 하시오.\n(빵집 주인이 가게 위층 창문을 가리키더니, 제 이마를 짚고 한숨을 쉬었다.)"},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "…동양 약장수들한테 몇 번 속았던 모양이다. 아들이 사흘째 열이 안 내린단다.\n이 마을 빵집 주인이다. 마을 아이들 아침은 다 저 사람 손에서 나오지."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "네, 지금 바로 갈게요. 앞장서 주세요."},
	{"who": "", "text": "【목표】\n역병 도는 마을을 돌며 아이들을 살피고\n언덕 너머 약초밭에서 약을 구해 와라.", "end": true},
]

const C7_MID := [
	{"bg": "holland", "who": "", "text": "마을에 들어서자 집집마다 문간에 어른들이 쓰러져 있었다.\n아이들만이 아니었다. 역병은 마을 전체를 덮치고 있었다."},
	{"who": "앓는 어부", "pic": "dutch_sick_man", "text": "물… 물 좀…\n머리가… 깨질 것 같소…\n(어부가 마른 입술을 가리키며 허공에 손을 허우적거렸다.)"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "서휘, 끓인 물부터 나눠 줘요!\n열이 높은 사람은 그늘로 옮기고, 쓰던 물은 절대 마시지 말라고 해요."},
	{"who": "앓는 여인", "pic": "dutch_sick_woman", "text": "우리 아이… 우리 아이가 우물가에 갔어요…\n거긴 쥐가 들끓는 곳인데…\n(여인이 떨리는 손으로 마을 어귀 우물 쪽을 가리켰다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "아이가 우물가에 갔다는군. …쥐가 들끓는 곳이다."},
	{"who": "", "text": "마을 어귀, 우물가에서 아이의 비명이 들렸다."},
	{"who": "마을 아이", "pic": "dutch_child_sick", "text": "아파… 아파요… 큰 쥐가… 팔을 물었어요…\n(아이가 퉁퉁 부은 팔을 내밀며 울음을 터뜨렸다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "역병을 옮기는 쥐다. 물린 자리부터 열이 오를 거다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "서휘, 아이를 안아요! 집으로 데려가서 눕혀야 해요.\n괜찮아, 금방 나을 거야. 내가 꼭 낫게 해 줄게."},
	{"bg": "dutch_child_room", "who": "", "text": "우물가 아이의 집, 지붕 밑 작은 다락방.\n창문은 꼭 닫혀 있었고, 방 안 공기가 무겁고 탁했다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "창문부터 열어요. 탁한 공기는 열을 더 올려요.\n이불은 한 겹만 덮고, 대야에 찬물 좀 떠다 줘요."},
	{"who": "", "text": "{alias}는 침대 맡에 앉아 아이의 가는 손목을 짚었다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(맥이 빠르고 가늘어… 물린 자리가 벌써 부어오르고 있어.\n오늘 밤을 넘기는 게 고비야.)"},
	{"who": "마을 아이", "pic": "dutch_child_sick", "text": "…엄마는요? 엄마도 아픈데…\n(아이가 아래층을 가리키며 울먹였다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "엄마는 이 의원님이 약을 줬다. 지금 자고 있어.\n너만 씩씩하면 된다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "상처를 소주로 씻을 거야. 많이 따가워.\n…서휘 손 꼭 잡고 있어. 하나, 둘, 셋!"},
	{"who": "마을 아이", "pic": "dutch_child_sick", "text": "으아앙…! 따가워요…!\n(아이가 서휘의 손을 꽉 움켜쥐었다.)"},
	{"who": "", "text": "서휘가 아이의 손을 감싸 쥐고, 낮은 목소리로 화란 자장가를 흥얼거렸다.\n{alias}는 그 틈에 짓이긴 쑥을 상처에 얹고 무명천으로 감았다."},
	{"who": "", "text": "부엌에서 탕약이 끓는 동안, 해가 지고 다락방 창으로 별이 떴다."},
	{"who": "마을 아이", "pic": "dutch_child_sick", "text": "…써요. 이거 너무 써요…\n(아이가 혀를 쏙 내밀고 얼굴을 잔뜩 찡그렸다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그럼 꿀 한 숟갈 넣어 줄게. 딱 한 모금만 더.\n…옳지, 잘했어. 우리 마을 아이들보다 훨씬 용감한데?"},
	{"who": "", "text": "{alias}는 밤새 젖은 수건을 갈아 주었다.\n새벽녘, 불덩이 같던 이마가 조금씩 식어 갔다."},
	{"who": "마을 아이", "pic": "dutch_child", "text": "…의원님, 이제 안 아파요.\n정말 다 나은 거예요? 고마워요, 동양 의원님.\n(아이가 이불을 걷고 일어나 앉아 {alias}의 손을 꼭 잡았다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…밤새 한숨도 안 잤군. 이번엔 네가 좀 누워라."},
	{"who": "앓는 여인", "pic": "dutch_sick_woman", "text": "…우리 아이를 살려 주셨군요.\n이 몸도 성치 않은데… 이 은혜를 어떻게 갚아야 할지…\n(여인이 {alias}의 손을 두 손으로 감싸고 몇 번이고 고개를 숙였다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "어머니도 환자예요. 이 탕약 드시고 푹 주무세요.\n아이는 저희가 볼게요.\n(탕약 그릇을 쥐여 주고, 두 손을 모아 뺨에 대며 자는 시늉을 했다.)"},
	{"bg": "holland", "who": "", "text": "이튿날 아침.\n어제 덧문을 닫았던 집들 앞에, 사람들이 줄을 서 있었다."},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "우물가 아이를 살렸다는 소문이 온 마을에 났소.\n덧문을 닫았던 사람들도 이제 의원님을 믿는다오.\n(빵집 주인이 문 앞에 줄 선 사람들을 턱짓으로 가리켰다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "덧문 닫았던 사람들도 이제 널 믿는다는군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "다행이에요. 무서울 땐 다 그래요."},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "…그리고, 어젯밤 서휘가 당신이 달인 탕약을 우리 꼬마한테도 갖다 먹였소.\n새벽에 열이 내렸소. 눈 뜨자마자 배고프다고 반죽 통부터 뒤지더이다.\n(빵집 주인이 제 이마에 손을 얹었다 떼며, 처음으로 웃어 보였다.)"},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "그 녀석 떠드는 소리를 다시 들을 줄은 몰랐소.\n(빵집 주인이 헛기침을 하며 눈가를 훔쳤다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…그 집 꼬마도 새벽에 열이 내렸단다.\n어젯밤 내가 네 탕약을 좀 갖다 먹였다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "정말 다행이에요! 그래도 사흘은 끓인 물만 먹이세요.\n반죽도 꼭 손을 씻고 만지게 하시고요."},
	{"who": "", "text": "서휘가 {alias}의 말을 화란말로 옮기자, 빵집 주인이 껄껄 웃었다."},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "허허, 우리 마누라보다 잔소리가 더 하시구려.\n…알겠소. 이 빵은 갚는 셈 치시오. 앞으로 아침마다 교실로 빵을 보내리다.\n(빵집 주인이 어깨를 으쓱하더니, 갓 구운 빵 한 덩이를 {alias}의 품에 안겼다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…이 마을에서 제일 고집 센 양반이다.\n나한테 빵을 판 것도 한 달이 지나서였지."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그럼 제가 서휘보다 훨씬 빨랐네요?"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…시끄럽다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "자, 한 분씩 들어오세요. 열 높은 분부터요.\n(손짓으로 줄 선 사람들을 하나씩 불러들였다.)"},
	{"who": "", "text": "그날 하루 {alias}는 서른 명 넘게 맥을 짚었다.\n서휘는 통역하랴, 물을 끓이랴, 쉴 틈이 없었다."},
	{"who": "", "text": "해 질 녘, 우물가 아이의 엄마가 아픈 몸을 이끌고 교실로 찾아왔다."},
	{"who": "우물가 아이 엄마", "pic": "dutch_sick_woman", "text": "의원님, 아직 묵을 데도 없으시지요?\n밤새 우리 아이를 지켜 주신 그 다락방, 이제 의원님 방으로 쓰세요.\n(아이 엄마가 지붕 밑 다락방 창을 가리키며, 열쇠 하나를 {alias}의 손에 쥐여 주었다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…그래도 될까요? 고맙습니다.\n그럼 밥값은 약으로 갚을게요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "(작게) …잘됐군. 교실에서 멀지 않은 집이다."},
	{"who": "", "text": "그날 밤부터, 지붕 밑 작은 다락방이 {alias}의 화란 집이 되었다."},
	{"bg": "dutch_classroom", "who": "", "text": "해가 지고 교실을 정리하는데, 마룻바닥 밑에서 찍찍거리는 소리가 쏟아져 나왔다.\n붉은 눈의 쥐 떼가 이부자리 사이로 줄지어 달렸다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "역병은 쥐가 옮겨요! 약만 달여서는 끝이 없어.\n서휘는 환자들 곁을 지켜요. 쥐는 제가 잡을게요!"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…조심해라. 놈들 굴은 학교 뒤 골목을 따라 마을 쪽으로 이어져 있다."},
	{"who": "", "text": "【목표】\n학교에서 다락방까지 이어진 골목을 지나며\n쥐굴 네 곳을 모두 막아라."},
]

## 쥐 떼를 소탕하며 다락방에 닿은 밤
const C7_NIGHT := [
	{"bg": "dutch_child_room", "who": "", "text": "쥐 굴을 모두 막고 다락방에 닿았을 때는, 밤이 깊어 있었다."},
	{"who": "", "text": "그때. 다락방 계단을 오르는 발소리와 함께, 문틈으로 등불 빛이 새어 들었다. 서휘였다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…자나?"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(문을 열며) 아직요. 이 밤에 웬일이에요, 서휘?"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "오늘 서른 명 넘게 맥을 짚었지.\n옆에서 보는 내가 다 숨이 차더군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "서휘도 하루 종일 말 옮기고 물 끓이느라 한 번도 못 앉았잖아요.\n둘이 했으니까 가능했죠."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "아니다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "이 마을에 온 뒤로, 나는 아이들 이마를 짚어 주는 것밖에 할 줄 몰랐다.\n열이 오르는 걸 보면서도… 아무것도 해 줄 수가 없었어."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "그런데 네가 온 첫날, 우물가 아이가 살았다.\n오늘은 마을 사람들이 제 발로 문을 열고 나왔고."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…다리 밑에서도 그랬지. 다친 다리 밑 아이들한테 부목을 대 주고, 찢긴 상처를 꿰매 준 것도 너였다.\n이번엔 바다 끝까지 와서 또 내가 가르치는 아이들을 살리는군. …정말 고맙다, 의원."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "오늘 맥 짚은 사람들이 하나둘 낫는다고 생각하면, 힘들어도 괜찮아요.\n…그리고 제 곁엔 서휘가 있잖아요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…그래. 네 곁엔 내가 있다.\n그러니 너무 무리하지 마라. …잘 자라."},
	{"who": "", "text": "서휘는 등불을 들고 다시 계단을 내려갔다."},
	{"bg": "seohwi_note_spring", "who": "", "text": "며칠 뒤, 저녁. 마을 학교에서 서휘의 쪽지가 왔다."},
	{"who": "서휘", "pic": "", "text": "(쪽지)\n\"열이 오른 아이들이 늘었다.\n오늘 밤은 학교에서 아이들 곁을 지키겠다.\""},
	{"bg": "dutch_child_room", "who": "{alias}", "pic": "hero_disguise", "text": "밤새 먹일 탕약을 더 달여 가야겠어.\n…서휘 저녁도 챙겨 가고."},
	{"who": "", "text": "【목표】\n탕약 바구니를 들고 밤길을 지나\n마을 학교까지 가라.", "end": true},
]

const C7_NIGHT_B := [
	{"who": "", "bg": "dutch_classroom", "text": "밤늦은 학교 교실.\n앓아누운 아이들 사이에서 서휘가 꾸벅꾸벅 졸고 있었다."},
	{"who": "", "text": "열이 내린 여자아이가 서휘의 손을 꼭 잡은 채 잠들어 있었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(다리 밑에서도, 바다 건너 여기서도…\n서휘는 늘 누군가의 아이들을 품고 있었구나.)"},
	{"who": "", "text": "탕약 바구니를 내려놓는 소리에, 서휘가 부스스 눈을 떴다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…왔나. 깜빡 졸았군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "깨우기 미안할 만큼 곤히 자던데요.\n그 아이, 서휘 손을 꼭 잡고 안 놓더라고요."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "저녁도 못 드셨죠?\n빵집 아저씨가 싸 준 빵이랑, 따끈한 수프 가져왔어요."},
	{"who": "", "text": "바구니 한쪽의 보자기를 풀자, 아직 김이 남은 수프 냄새가 교실에 퍼졌다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…아이들 먹이느라 나는 깜빡했군.\n(빵을 한 입 베어 물고) …따뜻하다."},
	{"who": "서휘", "pic": "seohwi_dutch_sad", "text": "(잠든 아이를 내려다보며) …나는 내 아버지처럼 떠도는 사람이 되기 싫었다.\n누군가 곁에 머물러 주는 사람이 되고 싶었지. 그때 그 다리 밑에서도."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "그리고… 처음 너를 봤을 때부터, 이상하게 네 곁에선 떠나고 싶지 않더군.\n…아니다. 피곤해서 헛소리를 하는군."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(가슴이… 왜 이렇게 뛰지.)",
		"choices": [{"text": "\"…헛소리 아니었으면 좋겠어요.\"", "set": "c7_honest"}, {"text": "말없이 담요를 덮어 준다", "set": ""}]},
	{"if": "c7_honest", "who": "서휘", "pic": "seohwi_dutch", "text": "…!\n오래 떠돌았는데… 이제야 머물 데를 찾은 것 같군."},
	{"bg": "holland", "who": "", "text": "이튿날 아침부터 학교 앞엔 마을 사람들이 줄을 섰다.\n{alias|은} 해가 중천에 뜰 때까지 쉬지 않고 맥을 짚었다."},
	{"who": "", "text": "줄이 겨우 줄어들 무렵,\n서휘가 손때 묻은 마을 명부를 들고 다가왔다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "오늘 온 사람들 이름을 맞춰 보니, 안 보이는 집이 몇 있다.\n골목 안쪽, 우물에서 먼 집들이지. 앓느라 여기까지 걸어오지도 못하는 거다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그럼 이번엔 우리가 찾아가요. 왕진이요.\n의원님이랑 북촌 골목을 돌던 것처럼요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "교실은 빵집 양반한테 잠깐 맡겨 두자. 탕약 나르는 건 그 양반이 제일 잘한다.\n…말은 내가 옮기마. 너는 맥만 짚어라."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "네! 앓는 집은 하나도 빼놓지 말아요."},
	{"who": "", "text": "【목표】\n서휘와 함께 마을 골목을 돌며\n앓는 마을 사람들을 돌봐라."},
]

const CH7_END := [
	{"bg": "holland_coast", "who": "", "text": "겨울 항구 창고 앞. 서휘가 무거운 보따리를 풀었다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "바닷가 큰 도시 의학교에서 구해 왔다. 해부서와 약학서다.\n네 스승이 보고 싶어 했다던 그 책이지."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "…이 귀한 걸 어떻게…"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "의원님 대신 배우러 왔다며. 빈손으로 돌려보낼 수는 없지."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그런데… 저는 화란 글자를 하나도 못 읽는걸요.\n이걸 어떻게 공부하죠?"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "그래서 내가 있는 거다.\n…겨울은 길다."},
	{"bg": "dutch_child_room", "who": "", "text": "그날 밤부터, 다락방 작은 탁자 위에 등잔 하나가 늦도록 꺼지지 않았다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "이건 '하르트'. 심장이다.\n여기 이 그림 보이지? 피가 이 네 개의 방을 돌아 온몸으로 나간다고 적혀 있다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "네 개의 방…! 의원님이 맥을 짚을 때마다\n'피는 쉬지 않고 돈다' 하셨는데, 이렇게 생긴 거였구나…"},
	{"who": "", "text": "{alias|은} 서휘가 읽어 주는 말을 조선 글로 받아 적고,\n허 의원이 그토록 보고 싶어 했던 그림들은 제 손으로 옮겨 그렸다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…그런데 이 '감초'는 화란 말로 뭐라고 해야 하지.\n여긴 그런 약재가 없어서 이름도 없다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그럼 이번엔 제가 가르쳐 줄게요.\n감초, 황기, 당귀… 써 보세요. 획은 이렇게."},
	{"who": "", "text": "서휘의 커다란 손이 붓을 쥐고 삐뚤빼뚤 획을 그었다.\n{alias|은} 저도 모르게 그 손등 위에 제 손을 겹쳐 붓끝을 바로잡았다."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "……"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "아, 미, 미안해요! 그냥 획이 자꾸 틀려서…"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…아니. 한 번만 더 잡아 줘라.\n이번엔 제대로 배울 테니."},
	{"who": "", "text": "창밖엔 소리 없이 눈이 쌓여 갔다.\n{alias}의 공책은 하루가 다르게 두꺼워졌고, 서휘의 조선 글씨도 조금씩 반듯해졌다."},
	{"who": "", "text": "어느 깊은 밤. 책장을 넘기던 서휘가 탁자에 엎드려 잠들어 있었다.\n{alias|은} 제 어깨에 걸친 담요를 벗어 가만히 덮어 주었다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(의원님. 이 겨울을 꼭 기억할게요.\n…이 사람과 함께 등잔불 아래서 배운 것들을.)"},
	{"bg": "holland", "who": "", "text": "그렇게 첫 겨울이 지나고, 화란에서의 두 번째 해가 흘러갔다."},
	{"who": "", "text": "봄이면 바닷가 모래언덕에서 약초를 캐고,\n여름이면 서휘와 함께 이웃 마을까지 왕진을 다녔다."},
	{"who": "", "text": "{alias}의 화란말은 날로 늘어, 어느새 빵집 아저씨와 값을 흥정할 만큼 되었고,\n서휘가 읽어 주던 해부서도 두 번째 겨울이 끝날 무렵엔 혼자 읽게 되었다."},
	{"who": "", "text": "이제는 서휘가 말을 옮겨 주지 않아도, 손짓 하나 없이\n마을 사람들과 웃으며 이야기를 나눌 수 있었다.", "end": true},
]

const EPILOGUE := [
	{"bg": "yakbang_calm", "who": "", "text": "그 뒤로도 봄은 몇 번이나 다시 찾아왔다."},
	{"ifnot": "wed_dogyeol", "who": "", "text": "남산 아래 약방 마당에 심은 살구나무가 지붕만큼 자라는 동안,\n약방에는 웃음소리가 하나둘 늘어 갔다."},
	{"ifnot": "wed_dogyeol", "who": "", "text": "어미를 닮은 딸이 먼저 태어나고, 이태 뒤엔 금빛 머리칼의 아들이 태어났다.\n서휘는 아이들을 안을 때마다 서툴게, 그러나 오래 웃었다."},
	{"if": "wed_dogyeol", "who": "", "text": "아비를 꼭 닮은 짙은 눈썹의 아들이 태어났다.\n윤도결은 순찰을 마치고 돌아오면 누구보다 먼저 아이부터 안아 올렸다."},
	{"if": "wed_dogyeol", "who": "", "text": "남산 아래 약방 마당에 심은 살구나무가 지붕만큼 자라는 동안,\n약방에는 그 아이의 웃음소리가 끊이지 않았다."},
	{"ifnot": "wed_dogyeol", "bg": "family", "who": "", "text": "남산 아래, 작은 한옥 한 채.\n대문 위에는 '허씨 약방'이라는 현판이 걸렸다."},
	{"if": "wed_dogyeol", "bg": "family_dogyeol", "who": "", "text": "남산 아래, 작은 한옥 한 채.\n대문 위에는 '허씨 약방'이라는 현판이 걸렸다."},
	{"ifnot": "wed_dogyeol", "who": "", "text": "마당엔 금빛 머리칼과 검은 머리칼의 아이들이 뛰어놀고,\n약방 안에선 오늘도 가난한 이에게 약값을 받지 않는다."},
	{"if": "wed_dogyeol", "who": "", "text": "마당엔 아비를 꼭 닮은 짙은 눈썹의 사내아이가 뛰어놀고,\n약방 안에선 오늘도 가난한 이에게 약값을 받지 않는다."},
	{"ifnot": "wed_dogyeol", "music": "darae_cheer", "who": "다래", "pose": "darae_adult", "text": "얘들아, 이모 왔다! 오늘은 도라지 캐러 가자!"},
	{"if": "wed_dogyeol", "music": "darae_cheer", "who": "다래", "pose": "darae_adult", "text": "꼬마 대장, 이모 왔다! 오늘은 도라지 캐러 가자!"},
	{"ifnot": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan", "text": "…아이들 눈이 꼭 제 아비를 닮았군. 웃는 얼굴은 어미를 닮았고.\n이 집 앞이 내 순찰 길이다. 무슨 일 있으면 불러라."},
	{"if": "wed_dogyeol", "who": "서휘", "text": "…저 녀석 눈썹이 꼭 제 아비를 닮았군. 웃는 얼굴은 어미를 닮았고.\n순찰 돌다 종종 들르마. 무슨 일 있으면 불러라."},
	{"ifnot": "wed_dogyeol", "who": "", "text": "해 질 녘, 마당에서 뛰놀던 딸아이가 대문 위 현판을 가리켰다."},
	{"ifnot": "wed_dogyeol", "who": "딸", "pose": "children", "text": "어머니, 저기 '허씨 약방'의 허씨는 누구예요?\n우리 집은 허씨가 아니잖아요."},
	{"ifnot": "wed_dogyeol", "who": "아들", "pose": "children", "text": "맞아! 아버지는 서씨고, 어머니는… 음, 어머니는 뭐더라?"},
	{"if": "wed_dogyeol", "who": "", "text": "해 질 녘, 아버지 목말을 타고 놀던 아들이 대문 위 현판을 가리켰다."},
	{"if": "wed_dogyeol", "who": "아들", "pose": "children", "text": "어머니, 저기 '허씨 약방'의 허씨는 누구예요?\n아버지는 윤씨고, 어머니는… 음, 어머니는 뭐더라?"},
	{"who": "{name}", "pose": "hero_adult", "text": "허 의원님은… 길가에 쓰러져 있던 일곱 살 어미를 업어 와서,\n딸처럼 보살피고 키워 주신 분이란다."},
	{"who": "{name}", "pose": "hero_adult", "text": "가난한 사람에게는 약값을 받지 않으셨고,\n한양 사람들 모두가 존경하던 훌륭한 의원님이셨지."},
	{"ifnot": "wed_dogyeol", "who": "딸", "pose": "children", "text": "그럼 어머니도 그분을 좋아했어요?"},
	{"if": "wed_dogyeol", "who": "아들", "pose": "children", "text": "그럼 어머니도 그분을 좋아했어요?"},
	{"who": "{name}", "pose": "hero_adult", "text": "…그럼. 세상 누구보다 존경했고,\n지금도 매일 그분이 그리워. 그래서 이 약방에 그분 이름을 걸어 둔 거란다."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pose": "seohwi", "text": "너희 어머니가 의원이 된 것도, 아버지가 어머니를 만난 것도…\n다 그 어른 덕분이란다. 그러니 우리 집 할아버지나 마찬가지지."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "네 어머니가 의원이 된 것도, 아버지가 어머니를 만난 것도…\n다 그 어른 덕분이란다. 아버지는 그 약방 앞에서 어머니를 처음 쫓았거든."},
	{"who": "아들", "pose": "children", "text": "그럼 허 할아버지한테 인사해야겠다!\n허 할아버지, 안녕하세요! 우리 잘 지내요!"},
	{"ifnot": "wed_dogyeol", "who": "", "text": "아이들의 맑은 목소리가 남산 위 노을 속으로 퍼져 나갔다."},
	{"if": "wed_dogyeol", "who": "", "text": "아이의 맑은 목소리가 남산 위 노을 속으로 퍼져 나갔다."},
	{"who": "{name}", "pose": "hero_adult", "text": "의원님. 저, 잘 지내고 있어요.\n의원님이 주신 마음, 이렇게 계속 이어 가고 있어요."},
	{"who": "", "text": "― 한양 숨바꼭질 · 완(完) ―\n\n끝까지 함께해 주셔서 고맙습니다."},
]

# ── 장별 길 위 대화 ─────────────────────────────────────
# ── v1.1 추가 이야기 ──
const CH1_AFTER_SHADOW := [
	{"bg": "namsan_night", "who": "", "text": "검은 사내가 비틀거리며 물러섰다.\n붉은 눈빛이 잠시 흐려지고, 사내는 제 가슴을 움켜쥐었다."},
	{"who": "검은 사내", "pose": "shadow", "text": "크윽… 이 몸이… 말을 듣지 않는구나.\n꼬마야, 백운 그 늙은이를 너무 믿지 마라. 흐흐흐…"},
	{"who": "", "text": "사내는 안개 속으로 비틀비틀 달아났다."},
	{"who": "{name}", "pose": "hero_surprised", "text": "(백운 할아버지를 믿지 말라니…\n무슨 소리지, 저 사람.)"},
	{"bg": "byeolchae_day", "who": "", "pose": "baegun", "text": "이튿날 아침. {name|은} 날이 밝자마자 백운 노인을 찾았다."},
	{"who": "{name}", "pose": "hero_sad", "text": "할아버지, 간밤에 검은 갓을 쓴 사내가 초당 앞에 나타났어요.\n의원님 목소리로… 의원님이 남긴 편지를 내놓으라고 했어요."},
	{"who": "백운", "pose": "baegun", "text": "……! 그 녀석이 여기까지 따라왔단 말이냐."},
	{"who": "{name}", "pose": "hero_sad", "text": "그리고… 할아버지를 너무 믿지 말라고 했어요."},
	{"who": "", "text": "백운 노인의 손이 잠시 멈췄다. 그러나 이내 허허, 하고 웃었다."},
	{"who": "백운", "pose": "baegun", "text": "제정신이 아닌 자의 말이다. 마음에 담아 두지 말거라.\n…그보다, 그 녀석이 허가의 몸으로 한양에 돌아가면 무슨 짓을 할지 모르겠구나."},
	{"who": "", "text": "백운 노인은 그 길로 짐을 꾸리기 시작했다."},
	{"who": "백운", "pose": "baegun", "text": "나는 먼저 한양에 가서 알아볼 일이 있다."},
	{"who": "백운", "pose": "baegun", "text": "너는 간밤 싸움으로 몸이 많이 상했다. 상처가 아물 때까지 푹 쉬었다가 뒤따라오너라.\n몸이 성해야 먼 길도 가고, 사람도 고치는 법이다."},
	{"who": "백운", "pose": "baegun", "text": "{name|아}. …우리 다래를 부탁한다.\n저 아이는 겉으론 씩씩해도 속은 여리단다. 네 곁에 두면 마음이 놓이겠구나."},
	{"who": "{name}", "pose": "hero", "text": "네, 할아버지. 다래는 제가 꼭 지킬게요."},
	{"who": "다래", "pose": "friend", "text": "할아버지! 내가 얘를 지키는 거거든요?"},
	{"who": "", "text": "백운 노인은 허허 웃으며 안개 낀 산길로 사라졌다.\n{name|은} 그 등이 보이지 않을 때까지 고개를 숙였다."},
	{"who": "", "pose": "hero_disguise", "text": "{name|은} 댕기를 풀고, 백운 노인이 내준 패랭이를 깊게 눌러 썼다.\n그날부터 {name|은} 사내아이 '{alias}'가 되었다."},
	{"who": "", "text": "― 제1장 「누명」 끝 ―"},
]

const C2_DG_FIGHT := [
	{"bg": "alley", "who": "", "text": "한양 도성 안, 종로 뒷골목. 야경을 도는 포졸들의 등불이 모퉁이를 돌아 나왔다.\n붉은 술 전립 사이로, 검은 철릭이 길을 막았다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "거기 서라, 약초꾼들. 야경 시각에 도성 골목을 아이 둘이 다니다니, 수상하구나.\n…가만, 사내아이치곤 손이 참 곱구나. 패랭이를 벗어 봐라."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(벗으면 끝이야…) 싫어요! 길 비켜 주세요!"},
	{"who": "윤도결", "pic": "jongsagwan", "text": "요즘 도성엔 허 의원 약방 사건 도망자를 찾는 방이 붙었다.\n열댓 살 난 계집아이라더군. …네 또래쯤 되겠지."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "저, 저는 사내예요! 약초 팔러 올라온 시골 약초꾼일 뿐이에요."},
	{"who": "다래", "pic": "friend_worried", "text": "마, 맞아요 나리! 얘는 제 사촌 동생이에요!"},
	{"who": "윤도결", "pic": "jongsagwan", "text": "약초 팔러 왔다는 녀석들이 장도 다 파한 야경 시각에, 짐도 없이 골목을 헤맨다라.\n…말이 많군. 패랭이를 벗기 싫다면,"},
	{"who": "윤도결", "pic": "jongsagwan_battle", "text": "그렇다면 힘으로 확인하겠다."},
]

const C2_DG_FLEE := [
	{"who": "", "text": "그때, 골목 끝에서 순라꾼의 딱따기 소리가 울렸다. 윤도결의 눈길이 잠깐 그쪽으로 쏠렸다.\n그 틈에 {alias}는 허리춤의 고춧가루 주머니를 힘껏 던졌다. 매운 연기가 골목을 덮었다.\n{alias}는 다래의 손을 잡고 골목 저편으로 내달렸다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "콜록… 고춧가루냐…!\n…놓쳤군. 저 녀석, 대체 정체가 뭐냐."},
]

const C3_DG_FIGHT := [
	{"bg": "stream", "who": "", "text": "청계천 다리 위.\n약재 꾸러미를 든 {alias} 앞을 포졸들이 에워쌌다."},
	{"who": "포졸", "pic": "pojol", "text": "나리! 이놈입니다, 패랭이 쓴 약초꾼!\n운종가에서 고춧가루를 뿌리고 달아난 바로 그 일행이랍니다."},
	{"who": "포졸", "pic": "pojol", "text": "검문소에서 놓친 놈도, 고갯길에서 놓친 놈도 이놈이었습지요.\n방에 붙은 약방 사건 도망자와 한패가 틀림없습니다!"},
	{"who": "윤도결", "pic": "jongsagwan_battle", "text": "…그랬군. 네가 바로 그 도망자였어.\n두 번이나 속았다. 세 번은 없다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "저는 아무 죄도 없어요!\n허 의원님을 해친 건 제가 아니에요. 진짜 범인은 따로 있다고요!"},
	{"who": "윤도결", "pic": "jongsagwan", "text": "죄가 없다면 포도청에 가서 밝히면 될 일이다.\n…도망치는 자의 말은 믿지 않는다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(지금 잡히면 의원님을 되찾을 사람이 아무도 없어…)\n…죄송해요, 나리. 아직은 잡힐 수 없어요!"},
	{"who": "윤도결", "pic": "jongsagwan_battle", "text": "…그 눈빛. 도망자치곤 꺾이지 않는군.\n좋다. 칼을 뽑아라. 아니, 주먹이라도."},
]

const C3_DG_AFTER := [
	{"who": "", "text": "{alias}는 포졸들 사이를 빠져나가 다리 밑으로 몸을 날렸다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "놓쳤군…\n도망자 주제에 발이 빠르구나. 다음엔 반드시 잡는다."},
]

const C3_SHADOW := [
	{"bg": "alley", "who": "", "text": "종로 뒷골목, 통금 인경이 울린 뒤.\n등불이 하나씩 꺼졌다."},
	{"who": "검은 사내", "pic": "shadow", "text": "흐흐… 냄새가 나는구나. 사내 옷을 입어도 약방 냄새는 못 감추지, 꼬마야."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…의원님!"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(대숲에서 본 그 붉은 눈…\n얼굴은 분명 의원님인데, 의원님이 아니야.)"},
	{"who": "검은 사내", "pic": "shadow", "text": "화엄골 대숲에서 날 쫓아낸 게 너였지. 꼬마야, 네 의원님은 이제 없다.\n허가 녀석의 몸은 아주 편하단다. 이 녀석이 평생 감춰 온 미움이 가득하거든."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "거짓말! 의원님은 누구도 미워하지 않으셨어!"},
	{"who": "검은 사내", "pic": "shadow", "text": "흐흐흐… 정말 그렇게 믿느냐? 그럼 와서 확인해 봐라, 꼬마야."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "의원님, 정신 차리세요…!\n의원님 몸에서 나가!"},
]

const C3_SHADOW_FLEE := [
	{"who": "", "text": "파루 종이 울리자, 사내는 몸을 비틀며 지붕 위로 뛰어올랐다."},
	{"who": "검은 사내", "pic": "shadow", "text": "크흐흐… 아직 밤은 길다. 다음엔 놓치지 않으마!"},
	{"who": "", "text": "검은 그림자는 기와지붕 너머로 사라졌다."},
]

const C4_MASK1 := [
	{"bg": "gunsan_port", "who": "", "text": "포구 뒷길. 은 궤짝을 실은 수레 곁에 삿갓 쓴 노인이 서 있었다."},
	{"who": "백운", "pic": "baegun_boss", "text": "…청안파의 서휘로구나. 그리고 그 꼬마 의원.\n내 돈길을 캐고 다니는 쥐새끼들이 있다더니."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "그 목소리… 백운 할아버지 맞죠?\n그날 밤 벽장 안에서 다 들었어요."},
	{"who": "백운", "pic": "baegun_boss", "text": "허허… 그 쥐새끼가 너였구나.\n패랭이를 씌워 줄 때부터 눈치 하나는 빠른 아이였지."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "왜 그러셨어요?\n다래는 할아버지가 세상에서 제일 좋은 의원이라고…"},
	{"who": "백운", "pic": "baegun_boss", "text": "다래 얘기는 꺼내지 마라.\n…그 아이는 아무것도 몰라도 된다."},
	{"who": "서휘", "pic": "seohwi_battle", "text": "대대장. 그 은 궤짝, 아이들한테 독을 팔게 해서 번 돈이지.\n한 푼도 산으로 못 가져가오."},
	{"who": "백운", "pic": "baegun_boss", "text": "서휘야, 너까지 이 늙은이를 막겠다는 게냐.\n좋다. 어디 한번 덤벼 보거라."},
]

const C4_MASK1_FLEE := [
	{"who": "", "text": "노인의 소매에서 흰 가루가 터졌다.\n매캐한 약 연기 속에서, 수레와 노인은 감쪽같이 사라졌다."},
	{"who": "서휘", "pic": "seohwi", "text": "연막약이군. …역시 약을 아는 자다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "할아버지는 약을 너무 잘 알아요. 그래서 더 무서워요.\n…그 손으로 다래 머리를 쓰다듬던 분인데."},
	{"who": "서휘", "pic": "seohwi", "text": "수레바퀴 자국이 남쪽으로 나 있다.\n…은이 어디로 흘러가는지, 포구 객주 장부부터 뒤져 보자."},
]

const C4_MASK2 := [
	{"bg": "jiri_foothill", "who": "", "text": "지리산 어귀, 화엄골로 드는 산길."},
	{"who": "백운", "pic": "baegun_boss", "text": "질긴 아이들이로구나. 여기서 돌아가거라.\n이 산은 너희가 들어올 곳이 아니다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "이 산은 다래의 고향이에요!\n할아버지가 그 고향에 뭘 숨겼는지, 제 눈으로 볼 거예요. 비켜 주세요!"},
]

const C4_MASK2_FLEE := [
	{"who": "", "text": "삿갓이 반쯤 찢겨 나갔다.\n노인은 얼굴을 가린 채 한 걸음 물러섰다."},
	{"who": "백운", "pic": "baegun_boss", "text": "…허가 놈 제자답구나.\n이 골짜기에 발을 들이면, 살아서는 못 나간다."},
	{"who": "", "text": "노인이 소매를 휘두르자, 비릿하고 달큰한 연기가 확 퍼졌다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "서휘, 숨 참아요! 만다라화 연기예요!"},
	{"who": "", "text": "그 순간 서휘가 {alias}를 등 뒤로 확 끌어당겨 감쌌다.\n{alias}는 서휘의 소매에 얼굴이 묻혔고, 연기는 서휘가 정면으로 뒤집어썼다."},
	{"who": "", "text": "연기가 걷혔을 때, 백운은 이미 자욱한 안개 속으로 사라진 뒤였다."},
	{"who": "서휘", "pic": "seohwi", "text": "콜록… 고약한 냄새군."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "서휘! 방금 그거 들이마셨죠?\n어지럽진 않아요? 눈 좀 봐요."},
	{"who": "서휘", "pic": "seohwi", "text": "…괜찮다. 잠깐 매웠을 뿐이야.\n그보다 놈이 달아났다. 쫓자. 놈의 소굴이 이 골짜기에 있다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(…괜찮다니 다행이지만. 만다라화는 늦게 도는 독인데.)"},
]

const C5_SHADOW := [
	{"bg": "palace_night", "who": "", "text": "궁궐 담장 아래, 달빛이 끊긴 길.\n장에서 구한 약재 보따리를 안고 내의원 약재 창고로 돌아가던 길, 등 뒤에서 낮은 웃음소리가 들렸다."},
	{"who": "검은 사내", "pic": "shadow", "text": "어의가 되었다지? 출세했구나, 꼬마야."},
	{"who": "{name}", "pic": "hero_girl", "text": "(이 목소리… 의원님…?)"},
	{"who": "검은 사내", "pic": "shadow", "text": "그 보따리에서 냄새가 난다. 환심단… 허가 놈을 깨우려는 약이로구나.\n역겹다. 당장 버려라!"},
	{"who": "{name}", "pic": "hero_girl_angry", "text": "의원님 몸을 빌려서 사람들을 해친 건 당신이잖아요."},
	{"who": "검은 사내", "pic": "shadow", "text": "해쳤다? 허가 놈이 평생 눌러 두던 걸 내가 꺼내 준 것뿐이다.\n그 늙은이도 속으로는 지쳐 있었던 게야."},
	{"who": "{name}", "pic": "hero_girl_angry", "text": "거짓말! 의원님은 지친 사람한테 먼저 손 내미는 분이에요.\n그런 분이 당신 같은 걸 바랐을 리 없어요."},
	{"who": "{name}", "pic": "hero_girl_angry", "text": "이 약은 절대 못 버려요.\n이걸로 반드시 의원님을 되찾을 거니까요!"},
	{"who": "검은 사내", "pic": "shadow", "text": "흐흐… 그럼 그 약을 쥔 손부터 꺾어 주마!"},
]

const C5_SHADOW_FLEE := [
	{"who": "검은 사내", "pic": "shadow", "text": "크윽…! 그 약 냄새만 맡아도 머리가… 허가 놈이 깨어난다…!"},
	{"who": "검은 사내", "pic": "shadow", "text": "…좋다, 꼬마야. 그믐밤, 허가의 약방으로 와라.\n모든 게 시작된 그곳에서 끝을 내 주마!"},
	{"who": "", "text": "사내는 담을 넘어 달아났다.\n담벼락엔 붉은 손톱자국이 길게 남아 있었다."},
	{"who": "", "text": "횃불을 든 윤도결이 골목 끝에서 달려왔다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "{name}! …다친 데는 없나? 손등이 긁혔잖아."},
	{"who": "{name}", "pic": "hero_girl", "text": "괜찮아요, 나리. 살짝 스친 거예요."},
	{"who": "윤도결", "pic": "jongsagwan_blush", "text": "괜찮긴. 혼자 그놈 앞에 서 있는 걸 보고 심장이 멎는 줄 알았다.\n…다음엔 반드시 날 먼저 불러라."},
	{"who": "{name}", "pic": "hero_girl", "text": "나리, 그 사내가 달아나면서\n그믐밤에 의원님 약방으로 오라고 했어요."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "그믐밤, 약방이라…\n놈이 판 함정일 수도 있다."},
	{"who": "{name}", "pic": "hero_girl", "text": "그래도 가야 해요.\n의원님을 되찾을 마지막 기회예요."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "…말린다고 들을 너였으면,\n애초에 여기까지 오지도 않았겠지."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "좋다. 그믐밤엔 나와 함께 가자.\n대신 약속해라. 혼자 먼저 뛰어들지 않겠다고."},
	{"who": "{name}", "pic": "hero_girl", "text": "…네, 약속할게요."},
]

const CH6F_INTRO := [
	{"bg": "yakbang_calm", "music": "lonely_night", "who": "", "text": "― 제6장 「작별」 ―"},
	{"who": "", "text": "허 의원의 사십구재가 지나도록, 약방 문은 굳게 닫혀 있었다.\n약을 달이려 화로 앞에 앉으면, 손이 떨려 약탕기를 쥘 수가 없었다."},
	{"who": "{name}", "pose": "hero_sad", "text": "(의원님을 되돌렸는데… 결국 못 살렸어.\n내가 약을 달인다고, 뭐가 달라져…)"},
	{"who": "다래", "pose": "friend_worried", "text": "{name|아}, 나야. 문 좀 열어 봐.\n…밥이라도 먹자. 응?"},
	{"who": "", "text": "{name|은} 대답하지 않았다. 다래의 발소리가 한참을 문 앞에 머물다 멀어졌다."},
	{"who": "", "text": "해 질 녘, 순찰을 돌던 윤도결이 닫힌 약방 앞에 멈춰 섰다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…포도청 문서는 다 정리됐다.\n허 의원님 일은, 네 탓이 아니다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "약재 몇 가지를 문 앞에 두고 간다.\n…다시 열게 되면, 쓰거라."},
	{"rain": true, "who": "", "text": "그날 밤, 비가 쏟아졌다.\n{name|은} 우산도 없이 약방을 나서, 정처 없이 빗속을 걸었다."},
	{"who": "", "text": "어둠 속, 멀찍이 뒤따르는 발소리가 있었다. 서휘였다."},
	{"who": "서휘", "pose": "seohwi_sad", "text": "…말 걸지 않겠다.\n그냥, 혼자 걷게 두기 싫었을 뿐이다."},
	{"who": "", "text": "【목표】\n비 내리는 밤길을 걸어라."},
]

## 비 내리는 밤길 맵을 지난 뒤: 다리 밑의 아이, 그리고 작별
const C6_RAIN := [
	{"bg": "stream", "rain": true, "music": "lonely_night", "who": "", "text": "다리 밑. 빗소리 사이로 가느다란 신음이 들렸다.\n열에 들뜬 아이 하나가 젖은 거적 위에 쓰러져 있었다."},
	{"who": "", "text": "생각보다 몸이 먼저 움직였다. {name|은} 아이의 이마를 짚고, 맥을 쥐었다.\n품에 남은 시호와 감초를 씹어 아이 입에 흘려 넣었다."},
	{"who": "", "text": "한참 뒤, 아이의 숨이 고르게 잦아들었다.\n아이를 찾아 헤매던 어머니가 달려와 아이를 끌어안고 몇 번이고 머리를 숙였다."},
	{"who": "{name}", "pose": "hero_sad", "text": "(…'병을 보기 전에 사람을 보거라.'\n의원님, 그 말씀… 아직 여기 있었네요.)"},
	{"rain": false, "who": "", "text": "언제부턴가 빗방울이 머리 위에서 멎어 있었다. 서휘가 말없이 우산을 기울이고 있었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…거봐라. 네 손은 아직 의원의 손이다."},
	{"who": "다래", "pose": "friend_worried", "text": "{name|아}! 찾았다…! 약방이 비어 있어서 얼마나 놀랐는지 알아?!"},
	{"who": "", "text": "등롱 불빛이 다가왔다. 순찰을 돌던 윤도결이었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "이 아이와 어미는 포도청이 집까지 데려다주겠다.\n…너는 오늘 할 일을 다 했다."},
	{"who": "", "text": "{name|은} 그제야 소리 내어 울었다. 허 의원이 떠난 뒤 처음이었다.\n다래가 달려와 말없이 {name|을} 꼭 끌어안았다. 빗소리가 그칠 때까지, 오래도록."},
	{"bg": "yakbang_day", "rain": false, "music": "yakbang_day", "who": "", "text": "이튿날 아침. 약방 문이 다시 열렸다.\n윤도결이 두고 간 약재 꾸러미로, {name|은} 오랜만에 약탕기에 불을 붙였다."},
	{"who": "", "text": "점심 무렵, 짐 보따리를 멘 서휘가 약방에 들렀다."},
	{"who": "서휘", "pose": "seohwi", "text": "…실은 화란 가는 배를 두 번이나 그냥 보냈다.\n문 닫힌 약방을 두고는, 발이 안 떨어지더군."},
	{"who": "서휘", "pose": "seohwi", "text": "이제 떠나도 되겠다.\n아버지의 나라, 바다 건너 화란(和蘭)으로."},
	{"who": "{name}", "pose": "hero_sad", "text": "서휘…! 정말 가는 거예요?"},
	{"who": "서휘", "pose": "seohwi", "text": "아버지가 나고 자란 땅을, 한 번은 내 눈으로 보고 싶다.\n…아이들도 이제 제 앞가림은 하니까."},
	{"who": "{name}", "pose": "hero_sad", "text": "…그동안 정말 고마웠어요.\n쫓기던 저를 몇 번이나 구해 주고, 절벽에서 떨어질 뻔했을 때도 붙잡아 주고."},
	{"who": "서휘", "pose": "seohwi", "text": "고마운 건 나다.\n네 덕에 아이들이 독 대신 떳떳한 밥을 먹게 됐으니."},
	{"who": "{name}", "pose": "hero_sad", "text": "솔직히… 많이 아쉬워요. 이제 좀 친해졌다 싶었는데.\n인연이 닿는다면, 꼭 다시 만나요. 바다 건너 어디서든."},
	{"who": "서휘", "pose": "seohwi", "text": "…그래. 그 약속, 잊지 않겠다.\n(아쉬운 건 나도 마찬가지다. …바보 같은 의원.)"},
	{"who": "", "text": "한 해가 지나기 전, 청심보명단에 상한 사람들이 모두 제 정신을 되찾았다.\n약방에는 다시 약 달이는 냄새가 가득했다."},
	{"who": "", "text": "어느 날, {name|은} 약방 맨 안쪽 서랍에서 기름종이에 싼 책 한 권을 찾아냈다.\n꼬부랑 서양 글씨 옆에, 허 의원의 붓글씨 번역이 빼곡히 적혀 있었다."},
	{"who": "", "text": "'화란 상인에게 얻은 해부서. 사람 몸속을 이리 자세히 그리다니.\n…언젠가 저 나라에 가서, 이 의술을 직접 배워 보고 싶구나.'"},
	{"who": "{name}", "pose": "hero", "text": "의원님이 끝내 못 가 본 곳… 화란.\n…의원님 대신, 제가 가서 배워 올게요."},
	{"who": "{name}", "pose": "hero", "text": "(…서휘도 그 나라에 있을까. 아니, 그건 핑계가 아니야.)"},
	{"who": "{name}", "pose": "hero", "text": "…이제 다시 걸을 수 있어요.\n의원님이 보지 못한 넓은 세상을, 의원님 대신 보고 싶어."},
	{"bg": "gangnyeong", "who": "", "text": "경복궁 강녕전. {name|은} 임금 앞에 엎드렸다."},
	{"who": "임금", "pose": "king", "text": "바다 건너 화란까지 의술을 배우러 가겠다고? 아니 된다.\n그대는 이 나라의 어의다. 궁을 비우는 것을 허락할 수 없노라."},
	{"who": "{name}", "pose": "hero_court", "text": "전하…"},
	{"who": "", "text": "그때, 뒤에 서 있던 포도대장 윤도결이 무릎을 꿇었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "전하, 신 포도대장 윤도결 감히 아뢰옵니다.\n저 아이는 누명을 쓰고도 끝내 백성을 먼저 살핀 의원이옵니다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "새장에 가두면 저 아이의 의술도 그 안에서 시들 것이옵니다.\n궁의 안위는 신이 목숨을 걸고 지키겠사오니, 부디 길을 열어 주시옵소서."},
	{"who": "임금", "pose": "king", "text": "…포도대장이 이토록 간곡히 청하는 것은 처음 보는구나.\n좋다. 다만 조건이 있다."},
	{"who": "임금", "pose": "king", "text": "궁에서 쓸 약을 넉넉히 지어 두고,\n그대의 의술을 이어받을 사람을 길러 놓고 떠나라."},
	{"who": "{name}", "pose": "hero_court", "text": "성은이 망극하옵니다, 전하!"},
	{"bg": "naeuiwon", "music": "yakbang_day", "who": "", "text": "그날부터 {name|은} 내의원 약방에서 밤낮으로 약을 빚었다.\n환심단, 우황청심환, 쌍화탕… 약장 서랍이 하나둘 가득 찼다."},
	{"who": "다래", "pose": "darae_court", "text": "{name|아}, 그럼 네 의술을 이어받을 사람은… 설마 나?"},
	{"who": "{name}", "pose": "hero_court", "text": "응. 약초 보는 눈은 네가 조선 제일이잖아.\n이제 약 짓는 법까지 배우면, 너는 진짜 의녀가 되는 거야."},
	{"who": "다래", "pose": "darae_court", "text": "…해 볼게. 너 없는 동안 궁은 내가 지킬게!"},
	{"who": "{name}", "pose": "hero_court", "text": "그럼 첫 수업은 산에서 하자.\n약초는 책보다 산에서 배우는 거라고, 의원님이 그러셨거든."},
	{"who": "", "text": "【목표】\n다래와 함께 북한산에 올라 약초를 가르치며\n산마루 약초밭까지 가라."},

]

const C6F_LESSON := [
	{"bg": "stream", "who": "", "text": "산 중턱 계곡. 다래가 바위틈의 풀 한 포기를 가리켰다."},
	{"who": "다래", "pic": "friend", "text": "이건 내가 알아! 도라지야. 근데 이걸 어떻게 약으로 써?"},
	{"who": "{name}", "pic": "hero", "text": "뿌리를 캐서 껍질을 벗기고 볕에 말려.\n기침과 가래에 좋아. 감초를 조금 넣어 달이면 쓴맛도 덜하고."},
	{"who": "다래", "pic": "friend_worried", "text": "그럼 이건? 할아버지가 독초라고 절대 만지지 말랬던 거."},
	{"who": "{name}", "pic": "hero", "text": "미치광이풀. 할아버지가 나한테도 처음 가르쳐 주신 거야.\n…좋은 의원은 약보다 독을 먼저 알아보는 사람이래."},
	{"who": "다래", "pic": "friend_worried", "text": "…할아버지 생각난다. 그 가르침만큼은 진짜였을 거야."},
	{"who": "", "potion": 2, "text": "(다래가 캔 약초로 약을 달였다: 약병 +2)"},
]

const C6_HILL := [
	{"bg": "mountain", "who": "", "text": "산마루로 오르는 길. 다래가 하얀 우산 모양 꽃을 가리켰다."},
	{"who": "다래", "pic": "friend", "text": "이건 냄새가 좋다. 이것도 약이야?"},
	{"who": "{name}", "pic": "hero", "text": "당귀야. 뿌리를 말려서 피를 보하는 데 써.\n몸이 차고 기운 없는 사람한테 좋아."},
	{"who": "다래", "pic": "friend_worried", "text": "그럼 저 옆에 꽃이 똑같이 생긴 건?"},
	{"who": "{name}", "pic": "hero", "text": "그건 독미나리야. 당귀랑 꼭 닮았지만 먹으면 큰일 나.\n줄기에 붉은 반점이 있는지 꼭 봐야 해."},
	{"who": "다래", "pic": "friend_worried", "text": "닮은 게 더 무섭네… 잊지 않을게."},
	{"who": "", "potion": 2, "text": "(다래가 캔 당귀로 약을 달였다: 약병 +2)"},
	{"who": "", "text": "산마루 양지바른 비탈. 둘은 해가 질 때까지 흙을 일구었다."},
	{"who": "{name}", "pose": "hero", "text": "약초는 해가 잘 드는 데 심고, 물은 흙이 마를 때만 줘.\n뿌리 약초는 삼 년은 기다려야 해. 조급하면 안 돼."},
	{"who": "다래", "pose": "friend", "text": "삼 년… 그럼 이 도라지가 다 자랄 때쯤엔 너도 돌아와 있겠다."},
	{"who": "{name}", "pose": "hero", "text": "응. 약속할게."},
	{"bg": "gangnyeong", "who": "", "text": "며칠 뒤, 경복궁 강녕전.\n{name|은} 다래와 나란히 임금 앞에 엎드렸다."},
	{"who": "{name}", "pose": "hero_court", "text": "전하, 분부하신 대로 궁에서 쓸 약을 넉넉히 지어 두었사옵니다.\n환심단의 처방, 약초 보는 법, 약 달이는 법까지… 제가 아는 모든 것을 다래에게 전하였사옵니다."},
	{"who": "다래", "pose": "darae_court", "text": "황공하옵니다, 전하.\n이제 궁 안 사람들의 약은 소녀가 책임지고 달이겠사옵니다."},
	{"who": "임금", "pose": "king", "text": "허허, 약속을 지켰구나.\n내의원 의관들도 다래의 솜씨를 칭찬하더구나. 더는 그대를 붙잡을 핑계가 없도다."},
	{"who": "임금", "pose": "king", "text": "어의 {name}. 세상을 보고 오너라.\n그리고 돌아와서, 그대가 본 넓은 세상의 의술로 이 나라 백성을 다시 고쳐 다오. 떠나는 것을 허락하노라."},
	{"who": "{name}", "pose": "hero_court", "text": "성은이 망극하옵니다, 전하.\n…반드시 돌아오겠사옵니다."},
	{"bg": "naeuiwon", "who": "", "text": "그날 저녁, 내의원 약방.\n떠난다는 소식을 들은 다래와 윤도결이 {name|을} 찾아와, 셋이 약장 앞에 둘러앉았다."},
	{"who": "다래", "pose": "darae_court", "text": "나리도 들으셨죠? {name|이} 진짜 떠난대요.\n…그러니까 떠나기 전에 우리 셋이 소풍 가요! 남산 꽃길에 진달래가 한창이래요!"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…소풍이라.\n그날은 아침 순찰만 서둘러 돌고 오겠다."},
	{"who": "{name}", "pose": "hero_court", "text": "그럼 도시락은 제가 쌀게요!\n의원님 댁에서 배운 녹두전, 오랜만에 부쳐 볼래요."},
	{"bg": "yakbang_calm", "who": "", "text": "소풍 전날 밤, 약방 부엌.\n{name|은} 주먹밥을 빚고, 녹두전을 부치고, 꿀에 잰 대추와 약과까지 보자기에 정성껏 쌌다."},
	{"who": "{name}", "pose": "hero", "text": "다래는 약과를 좋아하고, 나리는… 뭘 좋아하시려나.\n…녹두전을 좀 더 부쳐 둘까."},
	{"bg": "yakbang_day", "who": "", "text": "이튿날 아침. 약방 문을 두드린 건 다래가 아니라, 내의원 궁녀였다."},
	{"who": "궁녀", "text": "어의 나리, 다래 의녀님이 밤새 배앓이를 하셔서 오늘은 못 오신답니다.\n의관 나리들이 돌보고 계시니 걱정 말고, 꼭 소풍 다녀오시라고…"},
	{"who": "{name}", "pose": "hero_sad", "text": "다래가…? 하필 오늘…\n(셋이 가는 마지막 소풍이었는데.)"},
	{"who": "", "text": "그때 대문 밖에서 낯익은 발소리가 들렸다.\n아침 순찰을 마치고 곧장 달려온 윤도결이었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…다래는?"},
	{"who": "{name}", "pose": "hero_sad", "text": "밤새 배앓이를 해서 못 온대요.\n…나리만 괜찮으시다면, 둘이서라도 갈까요?"},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…나, 나는 괜찮다.\n도시락까지 쌌는데, 그냥 두기는 아깝지 않으냐."},
	{"who": "{name}", "pose": "hero", "text": "…그렇네요. 다래 몫까지 맛있게 먹고 와서 얘기해 줘야겠어요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…그럼, 남산 말고 데려가고 싶은 데가 있다."},
	{"who": "{name}", "pose": "hero_surprised", "text": "어디요?"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "인왕산 기슭, 숲 안쪽에 숨은 계곡이다.\n마음이 어지러운 날이면 혼자 가는 곳이지. …아무한테도 알려 준 적 없다."},
	{"who": "{name}", "pose": "hero", "text": "그런 곳을 저한테요? …좋아요, 가요!"},
	{"who": "", "text": "【목표】\n윤도결을 따라 인왕산 숲길을 올라\n그가 아끼는 숨은 계곡까지 가라."},
]

const CH6F_END := [
	{"bg": "dogyeol_valley", "music": "heart_flutter", "who": "", "text": "작은 폭포 소리가 골짜기를 채웠다. 물가의 진달래가 맑은 소 위로 꽃잎을 떨구었다."},
	{"who": "{name}", "pose": "hero_surprised", "text": "여기… 정말 예뻐요. 나리한테 이런 곳이 있었네요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "포도청 일이 버거운 날, 억울한 사람을 잡아 놓고 잠 못 이룬 날…\n여기 와서 물소리를 들었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…네 뒤를 쫓던 그 몇 달 동안에도, 몇 번이나 왔었지.\n누군가를 데려온 건 오늘이 처음이다."},
	{"who": "", "text": "물가 너럭바위 위에 돗자리를 펴고, {name|이} 보자기를 풀었다.\n주먹밥, 녹두전, 약과, 그리고 꿀에 잰 대추."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…이걸 다 네가 만들었나."},
	{"who": "{name}", "pose": "hero", "text": "셋이 먹으려고 쌌는데… 너무 많이 쌌나 봐요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "남기면 다래가 서운해할 테니, 다 먹어야겠군."},
	{"who": "", "text": "윤도결이 녹두전 한 장을 집어 한입 베어 물었다. 그러고는 한참 말이 없었다."},
	{"who": "{name}", "pose": "hero", "text": "…맛없어요?"},
	{"who": "윤도결", "pose": "jongsagwan_smile", "text": "아니. …맛있다. 이렇게 맛있는 건 처음 먹어 본다."},
	{"who": "{name}", "pose": "hero", "text": "정말요? 의원님 댁에서 명절마다 부치던 거예요.\n나리도 이런 말 하실 줄 아시네요."},
	{"who": "", "text": "폭포 소리 사이로 진달래 꽃잎이 흩날렸다.\n둘은 물가에 발을 담그고, 해가 기울도록 웃고 떠들었다."},
	{"who": "{name}", "pose": "hero", "text": "나리랑 처음 제대로 얘기한 게 청계천 둑이었죠.\n그땐 제가 물에 빠진 생쥐 꼴이었는데."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…그날 일은 꺼내지 마라."},
	{"who": "", "text": "{name|이} 소리 내어 웃자, 윤도결도 끝내 따라 웃고 말았다.\n그러다 문득, 윤도결의 웃음이 천천히 잦아들었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "{name}. …화란은 멀다.\n한 해가 될지, 두 해가 될지 아무도 모르지."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "순찰을 돌다 약방 앞을 지날 때마다, 그 안에 네가 없다는 걸 떠올리겠지.\n…오늘 같은 날이 다시 올 때까지, 나는 몇 번이고 그 앞을 지나갈 거다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "가지 말라고는 안 하겠다. 네 길이니까.\n…다만 꼭 돌아와라. 그 말 하나만, 지켜 다오."},
	{"who": "{name}", "pose": "hero", "text": "…네, 나리. 꼭 돌아올게요.\n그때는 제가 또 도시락 쌀게요. 이번보다 더 맛있게."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…약속이다. 잊지 마라."},
	{"who": "", "text": "해가 인왕산 너머로 넘어갈 때까지,\n둘은 너럭바위에서 쉽게 일어나지 못했다."},
	{"bg": "sungnyemun", "music": "sad_farewell", "who": "", "text": "그리고 마침내, 화란으로 떠나는 날이 밝았다."},
	{"who": "", "text": "새벽안개가 낮게 깔린 숭례문 앞.\n다래와 윤도결이 아쉬움을 감추지 못한 얼굴로 배웅을 나와 있었다."},
	{"who": "다래", "pose": "darae_court", "text": "{name|아}! 나 다 나았어!\n…근데 너희 둘이서만 맛있는 거 먹었다며?"},
	{"who": "{name}", "pose": "hero_disguise", "text": "네 몫 남겨 오려고 했는데…\n나리가 다 드셨어."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…남기면 서운해한다고 해서."},
	{"who": "다래", "pose": "darae_court", "text": "치, 치사해! 나만 쏙 빼고!\n…좋아. 그 대신 화란 다녀오면 나랑도 맛있는 거 먹으러 가는 거야. 약속!"},
	{"who": "{name}", "pose": "hero_disguise", "text": "응, 약속. 그땐 셋이 꼭 같이 가자."},
	{"who": "다래", "pose": "darae_court", "text": "바보야, 꼭, 꼭 돌아와야 해. 안 오면 내가 찾으러 간다!"},
	{"who": "", "text": "{name|은} 말없이 다래를 꼭 끌어안았다.\n다래가 {name}의 어깨에 얼굴을 묻고, 한참 동안 등을 토닥였다."},
	{"who": "{name}", "pose": "hero_disguise", "text": "…다녀올게, 다래야. 의원님 약방, 잘 부탁해."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…실은 따라가려 했다. 전하께 청도 올렸지.\n허나 포도대장이 도성을 비우면 한양의 밤을 지킬 사람이 없다며, 끝내 윤허하지 않으시더군."},
	{"who": "{name}", "pose": "hero_disguise", "text": "나리…\n그럼 나리가 지키는 한양이니까, 저도 마음 놓고 다녀올게요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…그 차림을 보니, 처음 너를 쫓던 때가 생각나는군.\n먼 길이다. 그 모습으로 무사히 다녀와라. 기다리고 있겠다, 네가 돌아올 때까지."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "화란 땅에 가면 말이 하나도 안 통할 거다.\n…받아라."},
	{"who": "", "text": "윤도결이 건넨 것은 손때 묻은 작은 쪽지였다.\n삐뚤빼뚤한 글씨로 낯선 말 몇 마디가 적혀 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "예전에 이 땅에 표류해 왔던 화란 사람들이 남긴 말이다. 포도청 옛 기록에서 옮겨 적었지.\n'고맙다', '아프다', '물', '의원'… 쓸 만한 것만 추렸다."},
	{"who": "{name}", "pose": "hero_disguise", "text": "나리… 이걸 언제 다 찾으셨어요?"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…밤마다 할 일이 없었을 뿐이다.\n잘 다녀와라."},
	{"who": "", "text": "{name|은} 쪽지를 품에 넣고 돌아서려다, 걸음을 멈췄다.\n그리고 다시 돌아와, 윤도결의 품에 안겼다."},
	{"who": "", "text": "윤도결은 잠시 굳은 듯 서 있었다.\n이윽고 두 팔이 천천히 {name|을} 감쌌다. 놓아주기 싫다는 듯, 점점 더 꽉."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…이러면, 보내기가 더 힘들어지잖나."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "한 해든 두 해든, 기다리마.\n그러니 아프지 말고… 반드시, 내 앞으로 돌아와라."},
	{"who": "{name}", "pose": "hero_disguise", "text": "…네, 나리. 반드시요."},
	{"who": "", "text": "윤도결의 팔이 마지막으로 한 번 더 조여들었다가, 천천히 풀렸다.\n그는 끝내 {name|이} 성문 밖 안개 속으로 사라질 때까지 그 자리를 떠나지 않았다."},
	{"who": "", "pose": "hero_disguise", "text": "두 번째 남장. 그리고 이번에는, 세상 끝까지.\n'{alias}'가 된 {name|은} 그렇게 한양을 떠났다."},
	{"who": "", "text": "― 제6장 「작별」 끝 ―"},
]

# ── 마지막 장 앞머리: 귀향 ─────────────────────────────
const C9_LEAVE := [
	{"bg": "holland_port", "who": "", "text": "― 마지막 장 「돌아오는 봄」 ―"},
	{"bg": "holland_port", "who": "", "text": "화란에서 맞는 두 번째 봄. 풍차 날개가 힘차게 돌고,\n마을 아이들이 튤립 꽃밭에서 뛰어놀았다."},
	{"who": "", "text": "풍차 아래 언덕. 둘은 나란히 앉아 돌아가는 날개를 바라보았다."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "있잖아요, 서휘. 한양에서 누명을 쓰고 쫓기던 때…\n세상에서 제일 불행한 아이가 나라고 생각했어요."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "그런데 그 일이 없었으면 다래랑 길을 떠나지도, 다리 밑에서 당신을 만나지도 못했겠죠.\n…이제는 그때 일이 고마워요. 그 길 끝에 당신이 있었으니까."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "…나도 그렇다. 평생 이 푸른 눈을 원망하며 살았는데,\n이 눈 덕에 화란까지 와서… 너를 다시 만났지."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "불행이라 여긴 길이, 돌아보니 전부 너에게 오는 길이었군."},
	{"if": "c7_honest", "who": "{alias}", "pic": "hero_disguise", "text": "…서휘. 그때 교실에서, 이제야 머물 데를 찾은 것 같다고 했죠?\n…그게 어디예요?"},
	{"ifnot": "c7_honest", "who": "{alias}", "pic": "hero_disguise", "text": "…서휘는 이제 어디로 갈 거예요?\n역병도 다 물러갔잖아요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…조금만 더 생각할 시간을 줘.\n이번엔 아무렇게나 정하고 싶지 않아."},
	{"who": "", "text": "풍차 날개가 돌아가는 소리 속에서, 둘은 해가 질 때까지 말없이 앉아 있었다."},
	{"who": "", "text": "이튿날 아침, 약장을 열어 보니 서랍마다 바닥이 드러나 있었다.\n긴 겨울 동안 마을 사람들을 돌보느라 약재를 다 써 버린 것이다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "카밀레도, 딱총나무꽃도 다 떨어졌네…\n서휘, 들판에 같이 가요. 봄 약초가 한창일 거예요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…그래. 바람이나 쐬지."},
	{"who": "", "text": "【목표】\n서휘와 함께 봄 들판과 바닷가 모래언덕을 돌며\n약초를 모아라."},
]

## 봄 들판 약초 맵을 지난 뒤: 모래언덕의 서휘 → 편지 → 결심
const C9_DUNE := [
	{"bg": "holland_coast", "who": "", "text": "약초 바구니가 가득 찼을 무렵, 돌아보니 서휘가 보이지 않았다."},
	{"who": "", "text": "바닷가 모래언덕 꼭대기.\n서휘가 혼자 서서 동쪽 바다를 바라보고 있었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "서휘? 여기서 뭐 해요?"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…저 바다 끝이 조선이겠지."},
	{"who": "서휘", "pic": "seohwi_dutch_sad", "text": "다리 밑 녀석들, 이번 겨울은 어떻게 났을까."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(…서휘는 벌써 마음속으로 바다를 건너고 있구나.)"},
	{"who": "", "text": "그 뒤로 서휘는 말수가 부쩍 줄었다.\n왕진을 따라나서면서도, 틈만 나면 항구 쪽 바다를 오래 바라보곤 했다."},
	{"who": "", "text": "그렇게 보름쯤 지났을 무렵, 조선에서 온 상선이 항구에 닻을 내렸다.\n선원 하나가 서휘를 찾아 꼬깃꼬깃한 편지 한 통을 건넸다."},
	{"bg": "heo_letter", "who": "밤톨(편지)", "text": "형님 잘 지내요? 밤톨이 에요.\n이 편지 장터 훈장님 한태 글 배워서 내가 직접 쓴거 에요!"},
	{"who": "밤톨(편지)", "text": "다들 짐꾼 이랑 목수 일 하면서 정직하게 사라요.\n콩알이는 대장깐 드러갓고, 막내도 이재 지 이름은 써요."},
	{"who": "밤톨(편지)", "text": "형님이 다리밋 아궁이에 두고간 솟, 아직 우리가 써요.\n겨울마다 거기다 죽 끄려서 나눠 머거요."},
	{"who": "밤톨(편지)", "text": "그런대 흑룡파 잔당이 요즘 또 장터 애들 괴롭혀요.\n우리끼리 막아 보는대 형님 만큼은 안되요."},
	{"who": "밤톨(편지)", "text": "형님 이스면 아무도 못 건드릴 텐대… 언제 와요?\n…보고십어요 형님."},
	{"bg": "holland_coast", "who": "서휘", "pic": "seohwi_dutch", "text": "…녀석. 맞춤법은 엉망인데, 글씨는 제법 늘었군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "밤톨이죠? …보고 싶겠어요."},
	{"who": "", "text": "그날부터 사흘 밤, 서휘의 방 등잔은 새벽까지 꺼지지 않았다.\n구겨진 편지를 펴고, 접고, 다시 펴는 소리가 문틈으로 새어 나왔다."},
	{"who": "서휘", "pic": "seohwi_dutch_sad", "text": "(평생 원망하던 아버지의 나라에 와 보니, 여기서도 나는 '동양 피가 섞인 놈'이었다.\n…그래서 알았다. 나를 키운 건 이 나라가 아니라, 청계천 다리 밑이었다는 걸.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "(조선은 아직 나 같은 놈한테 돌을 던지겠지.\n그래도 이번엔 도망치지 않는다. 다리 밑 아이들이 돌 맞지 않는 곳으로 만들겠다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…의원. 오래 생각했는데, 이제 정했다.\n조선으로 돌아가자. 내가 버리고 온 아이들이다. 이번엔 끝까지 책임지겠다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…응. 같이 가요."},
	{"bg": "captain_letter", "who": "", "text": "서휘는 그날로 바닷가 큰 항구에 머물던\n선장에게 편지를 띄웠다.\n열흘 뒤, 화란 글씨로 빼곡한 답장이 왔다. 서휘가 소리 내어 읽어 주었다."},
	{"who": "선장(편지)", "text": "다음 달 보름, 우리 배가 동쪽으로 떠나네. 마을 앞 항구에 들러 자네들을 태우지.\n마침 새로 들인 선의가 고향에 눌러앉아\n골치였는데, 잘됐군."},
	{"who": "", "text": "편지 맨 아래에만,\n삐뚤빼뚤한 조선 글씨가 적혀 있었다."},
	{"who": "얀(추신)", "text": "고, 마, 씁, 니, 다!"},
	{"bg": "holland_coast", "who": "서휘", "pic": "seohwi_dutch", "text": "…저 녀석, 몇 해 전 배에서 내가 가르쳐 준 조선말을\n아직 안 잊었군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "잊기는요. 화란까지 오는 뱃길 내내, 얀이 서툰 조선말로 통역해 줬어요.\n서휘한테 배운 말 덕분에 제가 살았다니까요."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그럼 떠나기 전에… 그동안 돌본 사람들한테 인사부터 하고 싶어요.\n마지막 왕진이에요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…같이 가지. 요즘 바닷가에 해적선이 자주 보인다더군."},
	{"who": "", "text": "【목표】\n떠나기 전, 그동안 돌본 마을 사람들을\n한 집씩 들르며 인사하라.", "end": true},
]

const C9_LEAVE2 := [
	{"bg": "holland", "who": "", "text": "튤립이 다 피었을 무렵, 약속한 배가 들어오는 날이 밝았다.\n둘은 떠날 채비를 마쳤다."},
	{"who": "", "text": "마을 어귀에 아이들이 쪼르르 몰려나와 있었다."},
	{"who": "마을 아이", "pic": "dutch_child", "text": "선생님, 진짜 가요?\n…동양 의원님이랑 꼭, 꼭 다시 와요. 약속!"},
	{"who": "", "text": "아이가 내민 것은 꽃밭에서 갓 꺾은 튤립 한 송이였다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "…응. 약속할게.\n이 꽃, 조선까지 잘 말려서 가져갈게."},
	{"who": "어부", "pic": "dutch_fisherman", "text": "동양 의원 양반! 이 팔뚝 좀 보시오, 다시 그물을 끌 수 있게 됐소.\n오늘 아침 잡은 청어요. 소금에 절였으니 배에서 드시오!"},
	{"who": "우물가 아이 엄마", "pic": "dutch_woman", "text": "의원님 덕에 우리 아이도, 나도 살았어요.\n…조선에 가서도 우리를 잊지 마세요."},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "뱃길이 길다던데, 가는 길에 드시오.\n딱딱한 비스킷이라 몇 달은 끄떡없을 거요. 서휘 몫은 반만 넣었소."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…왜 내 몫만 반이지."},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "처음 한 달 동안 당신한테 빵 한 덩이 안 팔던 버릇이 아직 남았나 보오! 허허.\n…농담이오. 나머지 반은 꿀 바른 걸로 따로 넣었소."},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "그리고 이건 밀랍 입힌 치즈요. 조선 사람들 입에도 맞을지 모르겠지만,\n몇 달 뱃길에도 끄떡없을 거요."},
	{"who": "풍차지기", "pic": "dutch_miller", "text": "늙은이가 줄 건 이것뿐이네. 내가 깎은 작은 풍차야.\n조선에서도 바람이 불 때마다 이 마을을 떠올려 주게."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "…할아버지 풍차 소리, 꼭 기억할게요.\n오래오래 건강하세요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "(다리 밑 아이들이 기다리는 곳으로 간다.\n…그리고 이 사람 곁에서, 이번엔 떠돌지 않고 머물겠다.)"},
	{"who": "", "text": "【목표】\n배웅 나온 마을 사람들 사이를 지나\n항구에 정박한 상선까지 가라."},
]

const C9_SHIP := [
	{"bg": "holland_port", "who": "", "text": "부두 끝, 돛 셋 달린 상선.\n갑판에서 낯익은 붉은 머리가 손을 흔들었다."},
	{"who": "얀", "pic": "redhair_sailor", "text": "의원님! 의원님! 얼마나 기다렸다고요!\n선장님, 의원님 왔어요!"},
	{"who": "선장", "pic": "dutch_captain", "text": "어서 오게, 선의. 두 해 만이구먼. 얼굴이 훤해졌어.\n이번 뱃길도 잘 부탁하네."},
	{"who": "선장", "pic": "dutch_captain", "text": "그런데 이것 보게, 이제 내 말을 다 알아듣는구먼!\n그때는 손짓 발짓에, 얀이 옆에서 진땀을 뺐는데."},
	{"who": "얀", "pic": "redhair_sailor", "text": "의원님 화란말, 이제 저보다 잘해요!\n…제 통역은 이제 필요 없겠네. 히잉."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "마을 아이들 가르치면서 저도 배웠어요.\n처음엔… 고향의 소중한 분이 떠나기 전에 적어 준 쪽지 몇 마디가 전부였지만요."},
	{"who": "얀", "pic": "redhair_sailor", "text": "소중한 분? 오오~ 누구요, 누구?"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "그, 그냥… 고마운 분이에요!\n이번엔 얀한테 조선말 마저 가르쳐 줄게요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "(…소중한 분이라. 누구지.)"},
	{"who": "얀", "pic": "redhair_sailor", "text": "그런데 옆에 이분… 금발에 동그란 안경…\n아! 그때 말한 그 조선말 하던 사내가 바로 당신이었구나!"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…몇 해 전 이 배에 탔었지. 그때 네가 돛대에서 떨어질 뻔한 것도 기억한다."},
	{"bg": "deck", "who": "", "text": "배가 항구를 벗어나 먼바다로 나선 날 저녁.\n{name}는 선실에서 패랭이를 벗고, 동여맨 머리를 풀었다."},
	{"who": "", "pic": "hero_adult_ribbon", "text": "긴 머리를 붉은 댕기로 묶고 갑판으로 나서자,\n바닷바람에 머리칼과 댕기가 함께 흩날렸다."},
	{"who": "선장", "pic": "dutch_captain", "text": "……이, 이게 누구야?\n우리 선의가… 처자였단 말인가!"},
	{"who": "", "text": "선장이 물고 있던 곰방대를 갑판에 툭 떨어뜨렸다."},
	{"who": "얀", "pic": "redhair_sailor_sad", "text": "의, 의원님이… 여자였어요?!\n석 달을 같은 배에서 지냈는데, 하나도 몰랐어요!"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "속여서 미안해요, 선장님, 얀.\n그땐 사내아이인 척해야만 했어요."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "…이제 숨을 일이 없으니까요.\n조선에는 {name}로 돌아가고 싶어서."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "……"},
	{"who": "얀", "pic": "redhair_sailor", "text": "…선생님, 숨은 쉬셔야죠. 넋이 나가셨어요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "시, 시끄럽다. …바람이 차서 그런 거다."},
]

const C9_PIRATE_PRE := [
	{"bg": "deck_night", "who": "", "text": "희망의 곶을 앞둔 밤, 검은 돛을 단 배가 다시 나타났다."},
	{"who": "해적 두목", "pic": "pirate_captain", "text": "크하하! 두 해 전 내 배를 망신 준 동양 의원 놈 아니냐!\n이번엔 갑판째로 바다에 처넣어 주마!\n(해적 두목이 칼끝으로 {name}를 가리키며 누런 이를 드러냈다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…이 사람한테 손대는 순간, 네가 먼저 바다에 빠질 거다."},
	{"who": "{name}", "pic": "hero_adult_tense", "text": "(두 해 전에도 이 사람을 이겼어.\n이번에도 질 수 없어…!)"},
]

const C9_PIRATE_POST := [
	{"who": "해적 두목", "pic": "pirate_captain", "text": "크윽… 두 해 전보다 더 독해졌구나…!\n후퇴다, 후퇴!\n(두목이 베인 팔을 감싸 쥐고, 부하들에게 배로 돌아가라고 손짓했다.)"},
	{"who": "", "text": "해적선이 어둠 속으로 사라지고, 선원들의 환호가 갑판을 울렸다."},
]

## 폭풍 뒤 고백 → 돌아오는 길 회상 → 압록강 → 허 의원 묘 → 숭례문(CH9_INTRO 뒷부분)
const C9_SEA_NIGHT := [
	{"bg": "deck_night", "who": "", "text": "화란을 떠나 한 달째 되는 밤. 잔잔한 바다 위, 갑판으로 별이 쏟아졌다."},
	{"music": "heart_flutter", "who": "서휘", "pose": "seohwi_dutch", "text": "…{name}. 이것 기억하나?"},
	{"who": "", "text": "서휘가 품에서 꺼낸 것은 낡은 무명천 조각이었다.\n다리 밑 소굴에서, {name}가 찢어진 서휘의 손등을 싸매 주었던 바로 그 천."},
	{"who": "{name}", "pose": "hero_adult_ribbon", "text": "…그걸 여태 가지고 있었어요?\n다 해져서 실밥이 다 풀렸는데."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "화란에서 몇 해를 사는 동안, 한 번도 버리지 못했다.\n아이들 상처를 싸맬 때마다 네 손이 떠올라서."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "버리려고 몇 번이나 꺼냈지.\n…그런데 그때마다 결국 다시 품에 넣게 되더군."},
	{"who": "{name}", "pose": "hero_adult_ribbon", "text": "(그 낡은 천 조각 하나를… 바다 건너까지 품고 다녔구나.)"},
	{"who": "{name}", "pose": "hero_adult_ribbon", "text": "…그날 손등 상처, 흉은 안 졌어요?\n제대로 꿰매지도 못하고 천으로만 싸맸었는데."},
	{"who": "", "text": "서휘가 말없이 손등을 내밀었다.\n별빛 아래, 희미한 흉터 한 줄이 남아 있었다."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "흉이 남아서 다행이다.\n덕분에 그날을 잊을 수가 없었으니."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "조선에 닿으면… 허 의원 어른 묘 앞에서 꼭 드리고 싶은 말이 있다."},
	{"who": "{name}", "pose": "hero_adult_ribbon", "text": "…무슨 말인데요? 궁금하게."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "그건 그때 하지. 어른께 먼저 여쭙는 게 순서니까."},
	{"who": "{name}", "pose": "hero_adult_ribbon", "text": "치, 치사해요. 그럼 저도 그때 대답할게요."},
	{"who": "서휘", "pose": "seohwi_dutch", "text": "…대답할 말이 벌써 정해져 있는 것처럼 말하는군."},
	{"who": "{name}", "pose": "hero_adult_ribbon", "text": "그, 그런 거 아니에요! 바람이 차서 그런 거예요!"},
	{"who": "", "text": "서휘가 낮게 웃었다. 잔잔한 파도 소리 위로,\n둘의 웃음소리가 별빛 사이로 흩어졌다."},
]

const C9_ISLAND_RET := [
	{"who": "", "bg": "island", "text": "바타비아. 물을 채우러 갈 때 들렀던 섬에 다시 닻을 내렸다.\n부두에 내리자마자 맨발의 아이 하나가 달려왔다."},
	{"who": "섬마을 아이", "pic": "island_child", "text": "의원님! 의원님! 저 기억해요?\n(아이가 제 배를 문지르며 아파하는 시늉을 하더니, 제 가슴을 콩콩 두드렸다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "(배 아팠던 동생… 아, 그때 그 아이구나!)\n그래, 기억하지!"},
	{"who": "섬마을 아이", "pic": "island_child", "text": "…어? 머리가 길어졌네? 의원님, 누나였어요?\n(아이가 {name}의 긴 머리채를 잡아 보더니 눈을 동그랗게 떴다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "후후, 들켰네. 그땐 사정이 있었어. 동생은 잘 지내?\n(입술에 손가락을 대고 웃은 뒤, 손바닥을 허리께에 대고 고개를 갸웃했다.)"},
	{"who": "섬마을 아이", "pic": "island_child", "text": "네! 이제 동생도 저만큼 컸어요. 물도 꼭 끓여 마셔요!\n(아이가 손을 제 어깨 높이까지 쭉 올리더니, 물 끓이는 시늉을 하며 마을 쪽을 가리켰다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "(동생이 저만큼 컸고… 물 끓여 마시라던 말을 온 마을이 지킨다는 거구나.)\n잘했어!"},
	{"if": "c7_gave", "who": "섬마을 아이", "pic": "island_child", "text": "그 부적, 아직 가지고 있어요?\n(아이가 제 목에 걸린 끈을 들어 보이더니, {name}의 가슴께를 가리켰다.)"},
	{"if": "c7_gave", "who": "{name}", "pic": "hero_adult_ribbon", "text": "그럼! 늘 품에 지니고 다녀.\n(품속에서 조개 부적을 꺼내 보이며 활짝 웃었다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…화란말도 조선말도 아닌데, 둘이 잘도 통하는군.\n네가 지나간 자리마다 이렇게 아이들이 웃고 있어."},
	{"who": "섬마을 아이", "pic": "island_child", "text": "……! 이, 이 키 큰 아저씨는 누구예요? 눈이 바다 색깔이야…\n(아이가 {name}의 등 뒤로 쏙 숨어 서휘를 힐끔거렸다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "무서운 사람 아니야. 나랑 같이 조선까지 가는 길동무야.\n(서휘의 팔을 툭 치며 생긋 웃어 보였다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "……. (서휘가 쭈그려 앉아 아이와 눈높이를 맞췄다.)"},
	{"who": "섬마을 아이", "pic": "island_child", "text": "…헤헤, 가까이서 보니까 하나도 안 무섭네. 이거 가져가요!\n(아이가 바구니에서 말린 열매를 꺼내 두 사람 손에 하나씩 쥐여 주었다.)"},
	{"who": "", "text": "(섬 아이의 말린 열매: 체력 회복 +10)", "heal": 10},
]

const C9_YANJING_RET := [
	{"bg": "port", "who": "", "text": "등주 부두.\n처음 화란 배에 올랐던 그 부두에, 배가 다시 닻을 내렸다."},
	{"who": "선장", "pic": "dutch_captain", "text": "갈 때도 올 때도 우리 배의 선의였지.\n이건 그동안의 품삯일세. 조선에 가거든 좋은 약방 차리게."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "선장님, 얀… 정말 고마웠어요.\n두 분 덕분에 서쪽 끝까지 갔다가 돌아올 수 있었어요."},
	{"who": "얀", "pic": "redhair_sailor", "text": "선생님! 의원님 잘 지켜 드려야 해요.\n…또 넋 놓고 쳐다보다가 바다에 빠지지 마시고요!"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "시, 시끄럽다. 어서 배로 돌아가라."},
	{"who": "", "text": "(선장의 품삯: 엽전 +20냥, 약병 +1)", "coin": 20, "potion": 1},
	{"bg": "yanjing", "who": "", "text": "다시 찾은 등주 포구 장터.\n시장 어귀에서 낯익은 노인이 손을 번쩍 들었다."},
	{"who": "노인", "pic": "yanjing_elder", "text": "아이고, 그때 가짜 인삼에서 날 구해 준 조선 의원 아니오!\n…아니, 그런데 그때 그 총각 의원이… 아가씨였소? 이 늙은이 눈이 삐었구먼!\n(노인이 {name}의 두 손을 덥석 잡고 흔들다가, 긴 머리를 보고 눈을 휘둥그레 떴다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "(반가워하시다가 갑자기 깜짝 놀라시네…\n무슨 말씀인지 하나도 모르겠어.)"},
	{"who": "", "text": "그때, 옆 가게에서 낯익은 얼굴이 머쓱하게 웃으며 나왔다.\n가짜 인삼을 팔던 바로 그 약재 상인이었다."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "허허, 또 만났구려, 조선 의원! 요즘은 진짜 인삼만 판다오.\n…영감 말이, 그때 그 총각 의원이 아가씨였냐고, 눈이 삐었다는구려. 허허, 나도 감쪽같이 속았소!"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "(상인이 서휘를 보고 머쓱하게 웃으며)\n그때 이 의원이 내 가짜 인삼을 단박에 알아보고, 혼자서 나한테 맞섰다오.\n허허, 덕분에 혼쭐이 났지."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…혼자서 장사꾼이랑 맞붙었다고?\n내가 없는 동안 무슨 무모한 짓을 한 거냐."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "할아버지 손주 약값이 걸린 일이었어요.\n가만히 보고만 있을 수 없었어요."},
	{"who": "노인", "pic": "yanjing_elder", "text": "그때 지킨 돈으로 손주 약을 지어 먹였지. 저 녀석 보시오!\n(노인이 시장 골목을 가리키며 엄지를 번쩍 치켜세웠다.)"},
	{"who": "", "text": "노인의 손주가 약재 자루를 메고 씩씩하게 시장 골목을 뛰어다니고 있었다."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "그때 지킨 돈으로 약을 지어 먹였더니,\n이젠 약재 짐을 저렇게 번쩍번쩍 나른다오."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "(갈 때 뿌린 작은 인연들이…\n돌아오는 길엔 꽃이 되어 있었네.)"},
	{"who": "노인", "pic": "yanjing_elder", "text": "그런데 이 금발 청년은 누구요? 처음 보는 얼굴인데.\n(노인이 서휘를 위아래로 훑어보더니, 눈을 가늘게 떴다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "영감이 이 금발 청년은 누구냐는구려.\n…허허, 나도 궁금하오. 그때 혼자 화란까지 간다더니, 둘이 되어 돌아오는구려."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "화란에 의술을 배우러 갔다가, 거기서 다시 만났어요.\n한양에서 함께 지내던 고향 사람이에요."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "허허, 그 먼 바다 끝에서 고향 사람을 만났구려. 인연이오, 인연.\n(상인이 노인에게 옮기자, 노인의 얼굴이 환하게 펴졌다.)"},
	{"who": "노인", "pic": "yanjing_elder", "text": "허허, 먼 데서 귀한 인연을 만났구먼! 잘됐소, 잘됐어.\n(노인이 서휘의 등을 두드리며 껄껄 웃었다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…고맙소, 어르신."},
	{"who": "노인", "pic": "yanjing_elder", "text": "자, 이건 손주 녀석이랑 산에서 캐다 말린 감초요. 조선 가는 길에 쓰시오.\n(노인이 감초 꾸러미를 {name}의 품에 안겨 주었다.)"},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "손주랑 산에서 캐다 말린 감초랍니다.\n조선 가는 길에 쓰라는구려."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "할아버지, 고맙습니다. 손주 녀석이랑 캔 거라니 더 귀하네요.\n(감초 꾸러미를 두 손으로 받쳐 들고 깊이 고개를 숙였다.)"},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "손주한테도 꼭 전해 주세요. 앞으로도 씩씩하게 크라고요."},
	{"who": "약재 상인", "pic": "cheong_merchant", "text": "(상인이 노인에게 무어라 옮기자, 노인이 껄껄 웃으며 {name}의 어깨를 두드렸다.)\n…영감이 그러는데, 조선 가서도 꼭 좋은 의원 되라는구려."},
	{"who": "", "text": "(노인의 선물: 약병 +1, 엽전 +3냥)", "potion": 1, "coin": 3},
]

const C9_FERRY_RET := [
	{"bg": "ferry", "who": "", "text": "마침내 압록강 나루.\n강 건너, 안개 너머로 조선의 산이 보였다."},
	{"who": "수문장", "pic": "sumunjang", "text": "멈춰라, 통행첩부터… 응? 이 얼굴…\n그때 그 고운 목소리의 조선 의원!"},
	{"if": "c7_calm", "who": "수문장", "pic": "sumunjang", "text": "…허허, 이번엔 아가씨로구먼! 어쩐지 손이 희더라니.\n그때 맥 짚어 준 덕에 요즘은 속이 하나도 안 쓰리오."},
	{"ifnot": "c7_calm", "who": "수문장", "pic": "sumunjang", "text": "…허허, 이번엔 아가씨로구먼! 어쩐지 손이 희더라니.\n그때 배 짚어 준 뒤로 체기 한 번 없이 잘 지내오."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "그때는 속여서 죄송했어요.\n사정이 있어서 사내로 다녀야 했거든요."},
	{"who": "수문장", "pic": "sumunjang", "text": "그 포도대장 서찰은 아직도 눈에 선하오.\n그리 귀한 보증은 처음이었거든."},
	{"who": "수문장", "pic": "sumunjang", "text": "그런데 옆에 이 금발 사내는 또 누구요?\n…화란 옷에 조선말이라. 허허, 별일이로세."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…이 사람 일행이오. 조선 사람이고.\n오래 떠나 있었을 뿐이오."},
	{"who": "수문장", "pic": "sumunjang", "text": "좋소, 건너가시오. 고향이 기다리오.\n…포도대장 나리께 안부나 전해 주시오."},
	{"who": "", "text": "(수문장의 배웅: 엽전 +4냥)", "coin": 4},
]

const C9_PORT_RET := [
	{"bg": "port", "who": "", "text": "다시 찾은 광주 항구.\n화란 상선이 짐을 내리는 동안, 잠시 부두에 머물렀다."},
	{"who": "얀", "pic": "redhair_sailor", "text": "의원님, 여기 기억나요? 제가 열병으로 저 부두에 누워 있던 데요.\n눈 떠 보니까 의원님이 제 이마에 물수건을 얹고 있었어요."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "기억하지. 열이 내리자마자\n'나, 얀. 조선말 조금 해요!' 했잖아."},
	{"who": "얀", "pic": "redhair_sailor", "text": "헤헤. 그때 제가 서휘 선생님 얘기 안 했으면…\n의원님, 그 바닷가 마을 못 찾아갔을지도 몰라요."},
	{"who": "얀", "pic": "redhair_sailor", "text": "그러니까 두 분 다시 만난 거, 반은 제 덕이에요!"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…반이나?"},
	{"who": "얀", "pic": "redhair_sailor", "text": "그럼요! 그러니까 조선 가서도 저 잊으면 안 돼요.\n두 분 다요!"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…잊을 리가 있나. 그 시끄러운 목소리를."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "후후. 얀, 우리 둘 다 절대 안 잊을게."},
	{"who": "얀", "pic": "redhair_sailor", "text": "약속이에요! …자, 짐 다 내리면 북쪽 등주로 올라가요.\n처음 의원님을 태운 그 부두요!"},
]

const C9_ARRIVE := [
	{"bg": "spring_path", "who": "", "text": "압록강을 건너 한 달 남짓. 마침내 도성 밖 산자락에 닿았다.\n저 산마루 너머가 한양이었다."},
	{"who": "{name}", "pic": "hero_adult_ribbon", "text": "서휘, 이 차림 그대로 고향 땅을 밟긴 좀 그래요.\n저 아래 마을 장터에 잠깐 다녀올게요."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…그럼 나도 들를 데가 있다.\n해 지기 전에 이 산길 어귀에서 다시 만나지."},
	{"who": "", "flag": "grown", "text": "{name|은} 산 아래 마을 포목전에 들러, 선장이 준 품삯으로 치마저고리 한 벌을 샀다.\n오래 입은 사내 옷은 곱게 개어 보따리 깊숙이 넣었다."},
	{"who": "", "text": "먼 바닷길을 돌아오는 사이,\n떠나던 날의 앳된 소녀는 어느새 의젓한 어른 의원이 되어 있었다."},
	{"who": "", "text": "해 질 녘, 산길 어귀.\n저만치서 쪽빛 도포 차림의 사내가 걸어왔다. 어깨에는 화란에서 쓰던 가죽 왕진 가방이 그대로 걸려 있었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…옷전 주인이 금발에 도포 입는 사람은 처음 본다며 한참을 웃더군."},
	{"who": "{name}", "pose": "hero_adult", "text": "후후, 잘 어울려요. 이제야 조선 사람 같네요."},
	{"who": "서휘", "pose": "seohwi", "text": "…원래 조선 사람이다.\n(서휘가 치마저고리 차림의 {name|을} 한참 바라보다가, 슬쩍 눈을 돌렸다.)"},
	{"who": "서휘", "pose": "seohwi", "text": "…너도. 그 옷, 잘 어울린다."},
	{"who": "{name}", "pose": "hero_adult", "text": "네? 방금 뭐라고…"},
	{"who": "서휘", "pose": "seohwi", "text": "…두 번은 안 한다."},
	{"who": "{name}", "pose": "hero_adult", "text": "서휘. 한양에 들어가기 전에… 먼저 들를 데가 있어요.\n허 의원님께 인사부터 드리고 싶어서."},
	{"who": "서휘", "pose": "seohwi", "text": "…그래. 나도 꼭 뵙고 싶었다. 앞장서라."},
	{"who": "", "text": "【목표】\n서휘와 함께 산길을 올라\n허 의원의 묘에 닿아라."},
]

## 허 의원 묘 산길 맵을 지난 뒤
const C9_GRAVE := [
	{"bg": "grave", "who": "", "text": "산길 끝, 볕 잘 드는 비탈.\n매화 꽃잎이 흩날리는 작은 봉분. 허 의원의 묘였다."},
	{"who": "", "text": "{name|은} 봉분 앞에 쪼그려 앉아, 자란 풀을 한 포기씩 뽑고 흙을 다독였다."},
	{"who": "{name}", "pose": "hero_adult", "text": "의원님, 다녀왔어요.\n의원님이 보고 싶어 하시던 넓은 세상, 끝까지 보고 왔어요."},
	{"who": "{name}", "pose": "hero_adult", "text": "바다 건너 마을에 역병이 돌았을 때요,\n무서워서 손이 떨렸는데… 의원님께 배운 대로 맥부터 짚었어요."},
	{"who": "{name}", "pose": "hero_adult", "text": "처음엔 아무도 문을 안 열어 줬는데,\n나중엔 그 마을 아이들이 저를 '의원님' 하고 따라다녔어요."},
	{"who": "{name}", "pose": "hero_adult", "text": "화란에서 가져온 튤립이에요. 말려서 오느라 좀 바랬지만…\n의원님 약방 마당에도 심어 볼게요."},
	{"who": "{name}", "pose": "hero_adult", "text": "…보고 싶었어요, 의원님.\n잘했다고, 한 번만 머리 쓰다듬어 주시면 좋을 텐데."},
	{"who": "", "text": "{name}의 목소리가 끝내 떨렸다."},
	{"music": "heart_flutter", "who": "", "text": "서휘가 말없이 다가와, 봉분 앞에 무릎을 꿇었다."},
	{"who": "서휘", "pose": "seohwi", "text": "허 의원 어른. 한때 당신이 키운 이 사람에게 독을 빚게 한 못난 놈입니다."},
	{"who": "서휘", "pose": "seohwi", "text": "그런 저를 이 사람은 몇 번이고 고쳐 주고, 바다 건너까지 찾아와 주었습니다.\n…이제 맹세합니다. 이 사람이 가는 길, 어디서든 지키겠습니다."},
	{"who": "{name}", "pose": "hero_adult", "text": "서휘…"},
	{"who": "", "text": "산들바람이 불어, 매화 꽃잎 하나가 서휘의 어깨에 내려앉았다."},
	{"who": "{name}", "pose": "hero_adult", "text": "…의원님이 고맙다고 하시는 것 같아요.\n의원님은 늘, 대답 대신 꽃잎을 떨구셨거든요."},
	{"who": "{name}", "pose": "hero_adult", "text": "의원님, 이제 한양으로 가요.\n의원님 약방, 제가 다시 열게요. 또 올게요."},
	{"who": "", "text": "두 사람은 봉분에 깊이 절을 올리고,\n한양으로 이어지는 산길을 천천히 내려갔다."},
]

## 돌아온 뒤: 임금 알현 → 다래의 장난 → 수표교에서 윤도결의 부탁 → 포도청 수련 맵
const C9_KING := [
	{"bg": "gangnyeong", "who": "", "text": "경복궁 강녕전.\n{name|은} 홀로 임금 앞에 엎드렸다."},
	{"who": "임금", "pose": "king", "text": "허허, {name}! 먼 길 무사히 잘 돌아왔구나.\n그동안 참으로 수고 많았다."},
	{"who": "임금", "pose": "king", "text": "바다 건너 화란이라니… 그곳에서 무슨 일이 있었는지 궁금하구나.\n어디 하나도 빼놓지 말고 들려주거라."},
	{"who": "{name}", "pose": "hero_adult", "text": "예, 전하. 역병이 도는 화란의 마을에서 아픈 아이들을 돌보았사옵니다.\n끓인 물과 깨끗한 손으로 병을 막는 서양의 법도 배워 왔사옵니다."},
	{"who": "임금", "pose": "king", "text": "허허, 듣기만 해도 가슴이 벅차구나. 그대는 이 나라의 보배로다.\n이제 편히 쉬며 한양의 봄을 누리거라."},
	{"who": "{name}", "pose": "hero_adult", "text": "전하의 깊은 배려에 감사드리옵니다.\n하오나 쉬기보다는, 이제부터 다시 궁에서 다래와 함께 내의원에 복귀하여\n전하와 백성을 살피겠사옵니다."},
	{"who": "임금", "pose": "king", "text": "허허, 역시 그대답구나. 내의원이 다시 든든해지겠어.\n좋다, 그리하거라."},
]

const C9_DARAE := [
	{"bg": "palace", "who": "", "text": "광화문을 나서자, 문 앞에서 기다리던 의녀 차림의 다래가 달려와 {name}의 두 볼을 잡아당겼다."},
	{"music": "darae_cheer", "who": "다래", "pose": "darae_adult", "text": "야, 이 바보야! 어제 숭례문에선 반가워서 말도 제대로 못 했는데…"},
	{"who": "다래", "pose": "darae_adult", "text": "너 없는 동안 이 다래님이 궁 안 약을 혼자 다 달였거든?\n고뿔에 체기에 대비마마 두통까지! 손목이 남아나질 않았어!"},
	{"who": "{name}", "pose": "hero_adult", "text": "아야야… 알았어, 알았어! 고생 많았어, 다래야."},
	{"who": "다래", "pose": "darae_adult", "text": "…사실은 많이 힘들었어. 밤에 혼자 약 달이다가,\n네가 있었으면 하고 몇 번이나 생각했는지 몰라."},
	{"who": "다래", "pose": "darae_adult", "text": "근데 이제 네가 와 줬으니까,\n둘이서 훨씬 더 많은 사람들을 낫게 해 줄 수 있겠다!"},
	{"who": "{name}", "pose": "hero_adult", "text": "응. 이번엔 혼자 두지 않을게. 같이 하자, 다래야."},
	{"who": "{name}", "pose": "hero_adult", "text": "다래야, 정말 고마워. 네가 궁을 지켜 줘서 마음 놓고 다녀올 수 있었어."},
	{"who": "다래", "pose": "darae_adult", "text": "…치. 그런 말 하면 울잖아, 바보야.\n…잘 왔어. 정말, 잘 돌아왔어."},
	{"who": "다래", "pose": "darae_adult", "text": "아, 그리고 도라지! 내일 아침에 꼭 캐러 가는 거다?\n삼 년이나 기다렸어. 이번엔 진짜 약속이야!"},
	{"who": "{name}", "pose": "hero_adult", "text": "응, 약속. 삼 년 전에 심은 그 뿌리,\n이번엔 같이 캐자."},
]

## 궁에서 나온 뒤: 윤도결의 부름
const C9_CALL := [
	{"who": "", "text": "다래와 헤어져 광화문을 나서려는데,\n포졸 하나가 숨을 몰아쉬며 달려왔다."},
	{"who": "포졸", "pose": "pojol", "text": "어의 나리! 포도대장 나리께서 오늘 밤 청계천 수표교로 오시랍니다.\n서휘 공도 함께 모시고 오라 하셨습니다."},
	{"who": "{name}", "pose": "hero_adult", "text": "나리가…? 어제 숭례문에선 아무 말씀 없으셨는데.\n무슨 일이지?"},
	{"who": "", "text": "서휘는 아침부터 허 의원의 옛 약방에 들러,\n오래 비어 있던 방을 치워 두겠다고 했다. {name|은} 그 길로 약방으로 향했다."},
	{"bg": "yakbang_calm", "who": "", "text": "허 의원의 옛 약방.\n먼지 쌓인 약장 서랍을 하나하나 닦던 서휘가 고개를 들었다."},
	{"who": "서휘", "pose": "seohwi", "text": "…왔나. 먼지만 두껍게 앉았을 뿐, 서랍 하나 빠진 데가 없더군.\n의원님이 쓰시던 약장 그대로다."},
	{"who": "서휘", "pose": "seohwi", "text": "…그런데 이상하다. 몇 해를 비워 둔 집인데 도둑 하나 든 흔적이 없어.\n누가 지켜 주지 않았으면 벌써 헐려서 남의 집이 됐을 거다."},
	{"who": "{name}", "pose": "hero_adult", "text": "정말… 누가 이렇게 지켜 주셨을까요."},
	{"who": "{name}", "pose": "hero_adult", "text": "서휘도, 혼자 이 먼지를 다 닦아 줘서 고마워요.\n…아, 그런데 서휘, 포도대장 나리가 오늘 밤 수표교로 우리 둘을 부르셨어요."},
	{"who": "서휘", "pose": "seohwi", "text": "…한밤에, 그것도 다리 위로라. 그 나리다운 부름이군.\n가 보자. 나도 그 사람한테 할 말이 있다."},
	{"who": "", "text": "【목표】\n서휘와 함께 밤길을 지나\n청계천 수표교까지 가라."},
]

const C9_BRIDGE := [
	{"bg": "stream", "who": "", "text": "청계천 수표교 위.\n등불을 든 윤도결이 다리 끝에서 둘을 기다리고 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "{name}. 네가 한양을 떠나 화란으로 간 그날부터, 돌아오기를 매일 기다렸다.\n…할 말이 많지만, 오늘은 이것만 주마."},
	{"who": "{name}", "pose": "hero_adult", "text": "나리가 없었으면 저는 누명을 쓴 채 끝났을 거예요.\n그 은혜는 평생 잊지 않을게요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "선물이다. 받아라."},
	{"who": "", "text": "윤도결이 내민 것은 누렇게 바랜 포도청 문서 한 장이었다.\n'약방의 수상한 계집아이가 돈궤를 털고 달아났다.' 그 새벽의 첫 보고서."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "네 누명이 처음 적힌 종이다. 이제 네 것이니,\n어떻게 할지는 네가 정해라."},
	{"who": "{name}", "pose": "hero_adult", "text": "…이건 이제 필요 없어요."},
	{"who": "", "text": "{name|은} 문서를 찢어 강물에 띄워 보냈다. 윤도결은 말없이 그 곁을 지켰다.\n종잇조각이 달빛을 받으며 천천히 흘러갔다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "서휘. 네가 곁에 있어 준 덕에 저 사람이 무사히 돌아왔다.\n…고맙다."},
	{"who": "서휘", "pose": "seohwi", "text": "…나리가 한양에서 지켜 온 만큼, 나도 바다에서 지켰을 뿐이다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그리고 하나 더. 청안파 아이들을 이끌던 그 솜씨, 이제 나라를 위해 써 보지 않겠나.\n포도청에 들어와라. 내가 직접 가르치겠다."},
	{"who": "서휘", "pose": "seohwi", "text": "한때 쫓기던 몸이 포졸이 된다라… 재밌군.\n받아들이지. 대신 봐주지는 마라."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "봐줄 생각 없다. 내일 새벽, 포도청 마당으로 와라."},
	{"who": "", "text": "윤도결이 떠나고, 서휘가 옛 생각에 이끌려 다리 아래로 내려섰다. {name}도 그 뒤를 따랐다.\n그 순간, 낯익은 다리 밑에서 누군가 짐을 내려놓고 멈춰 섰다."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "…형님? 서휘 형님!!"},
	{"who": "서휘", "pose": "seohwi", "text": "…밤톨이? 너, 많이 컸구나."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "형님 없는 동안 다들 짐꾼이랑 목수 일 하면서 정직하게 살았어요!\n…근데 흑룡파 잔당 놈들이 아직도 장터 애들을 괴롭혀요."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "그래도 이제 형님이 왔으니까, 아무 걱정 없어요!\n형님만 있으면 아무도 우리 못 건드리잖아요."},
	{"who": "서휘", "pose": "seohwi", "text": "…그래. 이번엔 어디 안 간다.\n그놈들은 내가 맡지."},
	{"who": "", "text": "밤톨의 코끝이 빨개지더니, 소매로 눈가를 벅벅 문질렀다."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "…흐엉, 형님…! 진짜죠? 이번엔 진짜 안 가는 거죠?\n훌쩍… 나 형님 기다리느라 얼마나…"},
	{"who": "서휘", "pose": "seohwi", "text": "…시끄럽다. 울지 마라, 사내 녀석이."},
	{"who": "", "text": "퉁명스러운 말과 달리, 서휘는 밤톨의 머리를 끌어당겨\n등을 두어 번 토닥여 주었다. 그 입가에는 웃음이 번져 있었다."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "(코를 훌쩍이다 서휘 어깨 너머를 보고) …어? 꼬마 의원!\n꼬마 의원도 같이 왔구나!"},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "우와, 키도 컸네… 이제 꼬마 의원이라고 부르면 안 되나?"},
	{"who": "{name}", "pose": "hero_adult", "text": "괜찮아, 그냥 그렇게 불러. 그게 더 좋아.\n밤톨이 너야말로 이제 어엿한 짐꾼이네. 서휘한테 보낸 편지, 나도 봤어. 글씨 많이 늘었더라."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "헤헤, 훈장님한테 매 맞아 가면서 배웠다고!\n…아, 꼬마 의원. 막내가 요즘 또 기침해. 시간 나면 한번 봐 줄래?"},
	{"who": "{name}", "pose": "hero_adult", "text": "그럼. 약방 다시 열면 제일 먼저 데려와.\n다른 애들도 다 같이 와. 한 사람씩 다 봐 줄게."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "응! 애들한테도 형님이랑 꼬마 의원 돌아왔다고 알려야지!"},
	{"who": "", "text": "밤톨이 신이 나서 다리 밑으로 뛰어갔다.\n물소리 사이로, 아이들의 환호성이 멀리까지 울려 퍼졌다."},
	{"bg": "yakbang_calm", "who": "", "text": "이튿날, 해가 뜨기 전.\n오래 비어 있던 약방 부뚜막에서 {name|은} 고약을 개고 있었다."},
	{"who": "{name}", "pose": "hero_adult", "text": "봐주지 말라고 했으니… 서휘는 첫날부터 멍투성이가 될 게 뻔해.\n나리도 한양에 돌아와서 제대로 인사 한 번 못 드렸고."},
	{"who": "", "text": "고약 두 통, 갓 지은 주먹밥 두 덩이.\n그리고 화란 빵집 주인이 싸 준 비스킷 꾸러미까지 보자기에 단단히 묶었다."},
	{"who": "{name}", "pose": "hero_adult", "text": "비스킷은… 나리 몫을 조금 더 넣어야지. 서휘는 화란에서 실컷 먹었으니까."},
	{"who": "", "text": "{name|은} 보자기를 하나 더 펼쳤다.\n뱃길 내내 상하지 말라고 밀랍을 입혀 온 화란 치즈 한 덩이와 남은 비스킷,\n그리고 다래가 좋아하는 약과 한 봉지."},
	{"who": "{name}", "pose": "hero_adult", "text": "이건 다래 몫. 포도청 들렀다가 곧장 산마루로 가야지.\n…늦으면 또 볼을 잡아당길 테니까."},
	{"who": "", "text": "【목표】\n두 사람에게 줄 보따리를 들고\n새벽 한양 거리를 지나 포도청까지 가라."},
]

## 포도청 가는 길 맵을 지난 뒤: 서휘의 첫 수련
const C9_DG_GATE := [
	{"bg": "podocheong", "who": "", "text": "서휘가 우물가로 멍든 팔을 씻으러 간 사이,\n윤도결이 대문까지 {name|을} 배웅했다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…어제는 제대로 인사도 못 했군.\n다시 보니, 정말 돌아왔구나."},
	{"who": "{name}", "pose": "hero_adult", "text": "네, 나리. 너무 늦었죠.\n기다리신다고 하셨는데."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "늦지 않았다. 매일 아침 순찰 길을 일부러 숭례문 쪽으로 돌았을 뿐이다.\n…버릇이 돼서, 쉽게 고쳐지지 않더군."},
	{"who": "{name}", "pose": "hero_adult", "text": "나리… 그때 전하 앞에서 무릎까지 꿇고 제 길을 열어 주셨잖아요.\n그 덕에 화란에서 아이들을 살릴 수 있었어요. 정말 고맙습니다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "길을 연 건 너다.\n나는 문을 조금 밀어 줬을 뿐이지."},
	{"who": "{name}", "pose": "hero_adult", "text": "그리고 나리, 약방 말인데요.\n몇 해나 비어 있었는데 약장 하나 축난 데 없이 그대로였어요."},
	{"who": "{name}", "pose": "hero_adult", "text": "서휘도 그러더라고요. 누가 지켜 주지 않았으면\n벌써 헐려서 남의 집이 됐을 거라고. …나리셨죠?"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…눈치는 여전하군.\n누가 헐고 들어서려는 걸, 포도청 일로 묶어서 비워 두게 했을 뿐이다."},
	{"who": "{name}", "pose": "hero_adult", "text": "역시… 나리, 저…"},
	{"who": "", "text": "윤도결이 한 걸음 다가와, {name|을} 짧게 끌어안았다.\n떠나던 날 숭례문에서처럼, 커다란 손이 등을 두어 번 토닥였다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…돌아와 줘서 고맙다. 그거면 됐다."},
	{"who": "", "text": "윤도결이 팔을 풀고 헛기침을 했다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "울지 마라. 아침 얻어먹은 값이다.\n…가 봐라. 대문 밖에서 누가 눈을 부라리고 기다리는 것 같으니."},
]

const C9_DORAJI_GO := [
	{"bg": "podocheong", "who": "", "text": "포도청 대문을 나서자, 담벼락 아래 다래가 바구니를 끼고 서 있었다."},
	{"who": "다래", "pose": "darae_casual", "text": "오늘 아침이라며! 새벽에 포도청 간다는 말은 없었거든?\n…뭐, 그래도 안 도망갔으니 봐준다. 가자, 산마루로!"},
	{"who": "", "text": "【목표】\n다래와 함께 산마루 양지바른 비탈까지 가라."},
]

const C9_DORAJI := [
	{"bg": "mountain", "who": "", "text": "산마루 양지바른 비탈. 삼 년 전 둘이 흙을 일구던 자리에,\n보랏빛 도라지꽃이 바람에 흔들리고 있었다."},
	{"who": "다래", "pose": "darae_casual", "text": "봐! 나 진짜 물은 흙 마를 때만 줬다?\n네가 그러라고 해서."},
	{"who": "{name}", "pose": "hero_adult", "text": "…삼 년 동안, 한 번도 안 빼먹고?"},
	{"who": "다래", "pose": "darae_casual", "text": "당연하지. 이게 다 자랄 때쯤엔 너도 돌아와 있을 거라고 했잖아.\n…이게 안 자라면 너도 안 올 것 같아서, 괜히 무섭더라."},
	{"who": "", "text": "둘은 손으로 흙을 헤쳤다.\n굵고 하얀 뿌리가 흙냄새와 함께 딸려 나왔다."},
	{"who": "{name}", "pose": "hero_adult", "text": "이만하면 약이 돼. 껍질 벗겨 볕에 말리고,\n감초 조금 넣어서 달이면—"},
	{"who": "다래", "pose": "darae_casual", "text": "—기침과 가래에 좋아. 쓴맛도 덜하고.\n…나도 다 외웠거든?"},
	{"who": "{name}", "pose": "hero_adult", "text": "다래야. 이 도라지, 약방 다시 열면\n약장 첫 칸에 넣자."},
	{"who": "다래", "pose": "darae_casual", "text": "좋아! 그럼 그 칸 이름은\n'삼 년 기다린 칸'이다?"},
	{"who": "다래", "pose": "darae_casual", "text": "…근데 {name|아}, 잊은 거 없지?\n화란 다녀오면 나랑 맛있는 거 먹기로 한 약속!"},
	{"who": "{name}", "pose": "hero_adult", "text": "잊을 리가 있어? 그래서 새벽에 다 싸 왔지.\n화란 빵집 아저씨가 싸 준 치즈랑 비스킷, 그리고 네가 좋아하는 약과."},
	{"who": "", "text": "둘은 도라지꽃 옆에 나란히 앉아 보자기를 풀었다.\n발아래로 봄볕에 반짝이는 한양이 내려다보였다."},
	{"who": "다래", "pose": "darae_casual", "text": "(치즈를 한 입 베어 물고) …뭐야 이거, 꼬릿한데 맛있어!\n삼 년 기다린 보람이 있네."},
	{"who": "다래", "pose": "darae_casual", "text": "다음엔 내가 살게. 국밥 말고 진짜 비싼 걸로!"},
	{"who": "", "text": "(다래와 캔 도라지로 약을 달였다: 약병 +2)", "potion": 2},
]

const C9_PODO := [
	{"bg": "podocheong", "who": "", "text": "포도청 대문을 들어서자, 마당에서 목검 부딪치는 소리가 울렸다.\n포졸 옷을 입은 서휘와 윤도결이 새벽 안개 속에서 맞서 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "봐주지 말라고 했지. 첫날이니 한 가지만 가르친다.\n포졸은 이기는 자가 아니다. 쓰러지지 않는 자다."},
	{"who": "", "text": "목검이 부딪치는 소리가 해가 뜰 때까지 이어졌다.\n서휘는 열 번 넘어졌고, 열 번 다시 일어났다."},
	{"who": "서휘", "pose": "seohwi_podo", "text": "…하아. 청안파 시절엔 맞기 전에 도망치는 게 먼저였는데.\n도망치지 않고 버티는 건… 생각보다 훨씬 어렵군."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그걸 첫날 깨달은 놈은 처음이다.\n…내일도 와라. 모레도."},
	{"who": "{name}", "pose": "hero_adult", "text": "두 분 다 거기까지요! 아침부터 드시고 하세요."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…{name}? 이 새벽에 여긴 어떻게…"},
	{"who": "{name}", "pose": "hero_adult", "text": "전해 드릴 게 있어서요. 고약이랑 주먹밥이에요.\n서휘는 첫날부터 멍들 줄 알았어요. 나리 것도 있고요. 화란 비스킷도 넣었어요."},
	{"who": "서휘", "pose": "seohwi_podo", "text": "…잠깐. 왜 나리 비스킷이 내 것보다 많지."},
	{"who": "{name}", "pose": "hero_adult", "text": "서휘는 화란에서 실컷 먹었잖아요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…잘 먹겠다. 누가 챙겨 준 아침은 참 오랜만이군.\n서휘. 비스킷 한 개는 나눠 주마. 오늘 열 번 일어난 값이다."},
	{"who": "", "text": "한 달 동안, 서휘는 하루도 빠지지 않고 새벽 마당에 섰다.\n그리고 처음으로 윤도결과 함께 장터 순찰을 나간 날이었다."},
	{"bg": "jangteo", "who": "", "text": "장터 골목 끝에서 아이 우는 소리가 났다.\n종로 왈패 둘이 엿 파는 아이의 좌판을 걷어차고 있었다."},
	{"who": "종로 왈패", "pose": "walpae", "text": "어라? 이 금발 눈깔은… 청안파 두목 아니냐?\n도망간 놈이 포졸 옷을 입고 나타났네! 하하!"},
	{"who": "서휘", "pose": "seohwi_podo", "text": "…도망간 게 아니라 돌아온 거다.\n그 아이 좌판, 원래대로 세워 놔라. 지금."},
	{"who": "", "text": "잔당이 주먹을 휘둘렀다. 서휘는 피하지 않고 받아 낸 뒤,\n새벽마다 배운 그대로 팔을 꺾어 땅에 눌렀다. 단 한 수였다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…내가 나설 틈도 없군.\n포박해라, 서 포졸. 네가 잡은 놈이다."},
	{"who": "밤톨", "pose": "bamtol_happy", "text": "형님!! 봤어요? 봤지, 얘들아?!\n우리 형님이 포졸이 돼서 왈패를 잡았어!"},
	{"who": "서휘", "pose": "seohwi_podo", "text": "…시끄럽다. 순찰 중이다.\n…그래도, 좌판 세우는 건 너희가 도와라."},
	{"who": "", "text": "그날 밤, 서휘는 멍든 팔을 하고 약방 문을 두드렸다."},
	{"bg": "yakbang_calm", "who": "{name}", "pose": "hero_adult", "text": "또 맞았어요? 한 달 내내 멍투성이네.\n…이리 와요. 고약 붙여 줄게요."},
	{"who": "서휘", "pose": "seohwi_podo", "text": "오늘은 맞기만 한 게 아니다. 처음으로… 누굴 지켰다.\n도망치지 않고. 네가 늘 하던 것처럼."},
	{"who": "{name}", "pose": "hero_adult", "text": "…알아요. 장터에 소문 다 났어요. 금발 포졸 나리가 아이들 좌판을 지켰다고.\n자랑스러워요, 서휘."},
]

const C9_SPAR_PRE := [
	{"bg": "podocheong", "who": "", "text": "순찰을 마친 저녁, 포도청 마당.\n윤도결이 환도를 들고 서 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "오늘 수련의 마지막이다. 나를 한 번이라도 쓰러뜨려 봐라."},
	{"who": "서휘", "pose": "seohwi_podo", "text": "…청안파 시절처럼 해도 되겠나?"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그래야 가르칠 맛이 나지."},
]

const C9_SPAR_POST := [
	{"who": "윤도결", "pose": "jongsagwan", "text": "…후. 이제 내가 가르칠 게 없군.\n내일부터 너는 포졸이 아니라 내 부장이다."},
	{"who": "서휘", "pose": "seohwi_podo", "text": "…고맙소, 스승님."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "스, 스승님은 무슨. …흠. 나쁘지 않군, 그 말."},
]

## 약방 다시 열기 → 혼례 → 추억 길
const C9_SHOP := [
	{"bg": "yakbang_calm", "who": "", "text": "낮에는 내의원, 해가 지면 북촌 어귀의 옛 약방.\n오래 비어 있던 허 의원의 약방에 다시 불이 켜졌다."},
	{"who": "", "text": "{name|은} 약장을 닦고, 당귀와 감초와 숙지황을 칸칸이 채웠다.\n열다섯 살 그날, 심부름으로 구해 왔던 바로 그 약재들이었다."},
	{"who": "다래", "pose": "darae_adult", "text": "말려 둔 도라지 가져왔어!\n'삼 년 기다린 칸'은 내가 채운다?"},
	{"who": "", "text": "서휘가 화란에서 가져온 가죽 왕진 가방을 약장 옆에 걸었다.\n조선의 약장과 화란의 가방이 나란히 놓였다."},
	{"who": "", "text": "약방 마당 한쪽에는, 카나리아에서 품고 온 용혈수 묘목을 심었다.\n바다 건너 마리아 할머니의 약이 조선 땅에 뿌리를 내렸다."},
	{"who": "{name}", "pose": "hero_adult", "text": "가난한 이에게는 약값을 받지 않습니다.\n…허 의원님이 늘 하시던 말씀이에요. 이 약방도 그렇게 할 거예요."},
	{"who": "", "text": "첫 손님이 문을 두드렸다. 얼굴을 보자 {name|은} 숨을 삼켰다.\n청심보명단에 무너졌다가, 환심단으로 겨우 돌아왔던 그 사내였다."},
	{"who": "백성", "pose": "addict_well", "text": "의원님… 그때 의원님 약 덕분에 사람답게 살고 있습니다.\n약방을 다시 연다기에, 첫 손님이 되고 싶었어요."},
	{"who": "{name}", "pose": "hero_adult", "text": "(의원님. 약방, 다시 열었어요.\n이번엔… 약보다 독을 먼저 알아보는 의원이 될게요.)"},
]

const CH9_INTRO := [
	{"bg": "sungnyemun", "who": "", "text": "― 마지막 장 「한양의 봄」 ―"},
	{"who": "", "text": "몇 해가 흘렀다.\n열다섯 살 소녀는 어느덧 단아한 아가씨가 되어 있었다."},
	{"bg": "jangteo", "who": "", "pose": "hero_adult", "text": "산을 내려온 {name|은}\n서휘와 함께 한양 숭례문을 들어섰다."},
	{"music": "darae_cheer", "who": "다래", "pose": "darae_adult", "text": "{name|아}아아!!\n진짜… 진짜 너야? 바보, 편지라도 좀 하지! 보고 싶었단 말이야!"},
	{"who": "{name}", "pose": "hero_adult", "text": "다래야! 나도 보고 싶었어.\n…서휘도 같이 왔어. 너도 아는 사람이지?"},
	{"who": "다래", "pose": "darae_adult", "text": "알지, 알다마다! 다리 밑 청안파 두목!\n…근데 그 쌀쌀맞던 사람이 왜 이렇게 순해졌어? {name|아}, 너 대체 무슨 약을 먹인 거야?"},
	{"who": "서휘", "pose": "seohwi", "text": "…오랜만이다, 다래. 여전히 시끄럽군."},
	{"who": "다래", "pose": "darae_adult", "text": "어머, 말하는 것 좀 봐! 몇 년 만에 만나서 한다는 소리가!\n…흥. 그래도 무사히 돌아와서 다행이네."},
	{"who": "다래", "pose": "darae_adult", "text": "아 맞다, 그 도라지 말이야! 올봄에 꽃이 피었어!\n너 돌아오면 같이 캐려고 아껴 뒀지!"},
	{"who": "다래", "pose": "darae_adult", "text": "…아, 근데 그 전에! 며칠 전에 도결 나리가 그러는데,\n의주 나루에서 네가 강을 건넜다는 기별이 포도청에 왔대."},
	{"who": "다래", "pose": "darae_adult", "text": "그 얘길 전하께서도 들으시고, 돌아오는 대로 입궐하라고 하셨대.\n도라지는 궁에 다녀와서 같이 캐자. 도망가면 안 돼!"},
	{"who": "", "text": "문 곁에는 포도대장 윤도결이 서 있었다.\n마치 그날부터 줄곧 거기 서 있었던 것처럼."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…돌아왔구나, {name}. 기다리겠다고 했었지.\n매일 아침 순찰 길을 일부러 이 문 앞으로 돌렸다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…서휘도 같이 왔군. 흠. 둘 다 무사해서 다행이다."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…하. 결국 그 푸른 눈이군.\n축하한다. 진심이다. …조금, 아니 아주 많이 아까울 뿐이다."},
	{"who": "서휘", "pose": "seohwi", "text": "고맙소, 포도대장 나리. 그대가 지켜 준 덕에 이 사람이 여기 있지."},
	{"bg": "wedding", "who": "", "text": "그해 가을, 허 의원의 옛 약방 마당에서 혼례가 열렸다.\n다래는 하루 종일 울다 웃다 했고, 윤도결은 맨 앞자리에서 끝까지 박수를 쳤다."},
	{"bg": "jangteo", "who": "", "text": "혼례 이튿날 아침. 서휘가 {name}의 손을 잡았다."},
	{"who": "서휘", "pose": "seohwi", "text": "우리가 처음 만난 길을, 다시 걸어 보자.\n그때는 서로 주먹을 겨눴지만, 이번엔 나란히."},
	{"who": "", "text": "【목표】\n서휘와 함께 추억이 깃든 한양 길을 걸어\n남산 아래 새 보금자리까지 가라."},
]

const C9_MEM := [
	{"bg": "stream_day", "who": "", "text": "볕 좋은 한낮, 청계천 수표교 아래.\n옛 왈패 소굴은 이제 아이들 글방이 되어 있었다."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pic": "seohwi", "text": "여기서 네가 처음 내 애체를 노렸지.\n…마지막 한 방에 애체가 비뚤어지고, 내가 한 걸음 물러섰다."},
	{"ifnot": "wed_dogyeol", "who": "{name}", "pic": "hero_adult", "text": "그땐 저도 놀랐어요. 사람을 때려 본 적이 한 번도 없었는데.\n다래를 지켜야 한다는 생각뿐이었거든요."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pic": "seohwi", "text": "그래서 졌지. 그날 알았다.\n등을 맡겨도 될 사람이라는 걸."},
	{"ifnot": "wed_dogyeol", "who": "{name}", "pic": "hero_adult", "text": "그날 밤 당신은 다래를 붙잡고 날 협박했죠.\n소굴의 의원이 되어 달라고."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pic": "seohwi", "text": "…협박이 아니라 거래였다.\n아이들이 열에 들떠 있었으니까."},
	{"ifnot": "wed_dogyeol", "who": "{name}", "pic": "hero_adult", "text": "알아요. 그래서 따라간 거예요.\n아이들 이마를 짚는 당신 손이… 떨리고 있었거든요."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pic": "seohwi", "text": "…그걸 봤나.\n평생 들키지 않을 줄 알았는데."},
	{"ifnot": "wed_dogyeol", "who": "", "text": "글방 창문으로 아이 하나가 고개를 쏙 내밀었다."},
	{"ifnot": "wed_dogyeol", "who": "글방 아이", "text": "우포도대장 나리다! 의원님도 같이 왔다!"},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pic": "seohwi", "text": "…여기선 대장 아니라니까. 글이나 읽어라.\n밤톨 훈장한테 이른다."},
	{"if": "wed_dogyeol", "who": "윤도결", "pic": "jongsagwan", "text": "이 다리 위였다. 비 오는 밤, 네가 강물로 뛰어든 게.\n…다시는 그런 꼴 안 본다."},
	{"if": "wed_dogyeol", "who": "{name}", "pic": "hero_adult", "text": "그때 나리가 뛰어들어 건져 줬잖아요.\n…그날부터였어요? 심장이 시끄러웠다는 거."},
	{"if": "wed_dogyeol", "who": "윤도결", "pic": "jongsagwan_blush", "text": "…그건 묻지 마라. 대장 체면이 있다."},
	{"if": "wed_dogyeol", "who": "{name}", "pic": "hero_adult", "text": "처음엔 정말 무서웠어요.\n빈 돈궤만 보고 저를 끝까지 쫓아오셨잖아요."},
	{"if": "wed_dogyeol", "who": "윤도결", "pic": "jongsagwan", "text": "…그 일은 평생 갚을 생각이다."},
	{"if": "wed_dogyeol", "who": "{name}", "pic": "hero_adult", "text": "벌써 다 갚으셨어요.\n떠날 땐 전하 앞에서 길을 열어 주시고, 돌아올 때까지 기다려 주셨잖아요."},
	{"if": "wed_dogyeol", "who": "윤도결", "pic": "jongsagwan_blush", "text": "…기다리겠다고 했으니까.\n나는 한 번 한 약속은 지킨다."},
	{"if": "wed_dogyeol", "who": "", "text": "글방 창문으로 아이 하나가 고개를 쏙 내밀었다."},
	{"if": "wed_dogyeol", "who": "글방 아이", "text": "포도대장 나리다! 의원님 손 잡고 있다!"},
	{"if": "wed_dogyeol", "who": "윤도결", "pic": "jongsagwan_blush", "text": "…글 읽어라. 대장 지나간다."},
	{"who": "", "text": "다리 밑에서 글 읽는 아이들의 소리가 냇물처럼 흘렀다."},
	{"who": "", "text": "둘은 아이들 글 읽는 소리를 뒤로하고, 나란히 남산 쪽으로 걸었다."},
]

const CH9_END := [
	{"ifnot": "wed_dogyeol", "bg": "new_home", "who": "", "text": "남산 아래 볕 잘 드는 언덕.\n혼례 전 여름 내내 서휘가 손수 고쳐 둔 작은 한옥이 둘을 기다리고 있었다."},
	{"if": "wed_dogyeol", "bg": "dogyeol_valley", "music": "heart_flutter", "who": "", "text": "추억 길 끝에서 윤도결이 걸음을 인왕산 쪽으로 돌렸다.\n떠나기 전날 둘이 도시락을 나눠 먹던, 그 숨은 계곡이었다."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "네가 화란에 있는 동안, 가끔 혼자 여기 왔다.\n이 바위에 앉아서… 네가 돌아오는 날을 셌지."},
	{"if": "wed_dogyeol", "who": "{name}", "pose": "hero_adult", "text": "나리 혼자만 알던 곳이라면서요."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_blush", "text": "이제 둘이 아는 곳이다.\n그리고 다음엔… 셋이 될지도 모르고."},
	{"if": "wed_dogyeol", "who": "", "text": "계곡물 소리 사이로, 윤도결의 귀가 또 붉어졌다."},
	{"if": "wed_dogyeol", "bg": "new_home", "who": "", "text": "남산 아래 볕 잘 드는 언덕.\n혼례 전 여름 내내 윤도결이 손수 고쳐 둔 작은 한옥이 둘을 기다리고 있었다."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pose": "seohwi", "text": "…떠돌던 놈한테 돌아올 집이 생겼군.\n마당 약초밭도, 아이들 뛰놀 자리도 다 마련해 뒀다."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "포도청에서 반 각이면 닿는 자리다.\n…비번 날마다 와서 마당 약초밭도 일궈 뒀다."},
	{"who": "{name}", "pose": "hero_adult", "text": "대문 위 현판도 벌써 걸어 뒀어요.\n누구 이름인지는… 들어가면서 보면 알 거예요."},
	{"bg": "podocheong", "who": "", "text": "그리고 몇 해가 흘렀다."},
	{"who": "", "text": "서휘는 공을 쌓아 도성 서쪽을 맡는 우포도대장이 되었다.\n윤도결은 좌포도대장으로, 둘은 나란히 도성의 밤을 지켰다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "오늘은 내 쪽에서 도적을 더 잡았다. 열둘이다."},
	{"who": "서휘", "pose": "seohwi_chief", "text": "숫자는 그쪽이 많지만, 거물은 내가 잡았지. 마포 밀수패 우두머리 하나."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…그건 내가 몰아 준 거다."},
	{"who": "{name}", "pose": "hero_adult", "text": "두 대장 나리, 또 싸우세요?\n약방에서 도시락 싸 왔으니까, 싸우지 말고 드세요."},
	{"ifnot": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_blush", "text": "…흠. 이 집 주먹밥은 여전히 맛있군."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_blush", "text": "…흠. 역시 내 아내 주먹밥이 제일이군."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pose": "seohwi_chief", "text": "내 아내 도시락이다. 천천히 먹어라, 대장 나리."},
	{"if": "wed_dogyeol", "who": "서휘", "pose": "seohwi_chief", "text": "아내 도시락이라고 아주 정신이 팔렸군.\n천천히 먹어, 대장 나리. 체한다."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "…부러우면 너도 장가를 가라.\n넌 반만 먹어라."}
]

const C3_HEUK := [
	{"bg": "alley", "who": "", "text": "흑룡파 왈패들이 꽁무니를 빼고 달아난 골목.\n서휘가 피 묻은 주먹을 털었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "가만있어 봐요. 손등 찢어졌잖아요."},
	{"who": "", "text": "{alias}는 서휘의 손에 고약을 바르고 무명천을 감아 주었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…이상해요. 아까 흑룡파한테 맞은 아이를 업고 뛰던 거 봤어요.\n마음은 따뜻한 사람 같은데… 왜 청안파에서 도둑질을 해요?"},
	{"who": "서휘", "pic": "seohwi", "text": "……"},
	{"who": "", "text": "서휘는 한참을 머뭇거리다, 애체를 고쳐 쓰며 입을 열었다."},
	{"who": "서휘", "pic": "seohwi_sad", "text": "이 눈 색깔 말이다. 화란 뱃사람이던 아비가 남기고 간 거지.\n어릴 땐 서당 문턱도 못 넘었다. '양귀(洋鬼) 새끼'라고 돌을 맞았지."},
	{"who": "서휘", "pic": "seohwi", "text": "품을 팔려 해도 아무도 써 주지 않더군. 배가 고파 떡 한 조각을 훔친 게 시작이었다.\n…그러다 보니, 나 같은 놈들이 하나둘 모여 청안파가 됐다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "…그랬구나. 미안해요, 함부로 물어서."},
	{"who": "서휘", "pic": "seohwi", "text": "사과할 건 없다. 처음으로 누가 '왜'냐고 물어봐 줬으니까.\n…다들 그냥 '역시 그럴 줄 알았다'고만 했지."},
	{"who": "", "text": "다리 밑 소굴로 돌아가는 서휘의 발걸음은 어쩐지 조금 가벼워 보였다."},
]

const C3_ORDER := [
	{"bg": "den", "who": "", "text": "그날 밤, 다리 밑 소굴.\n안쪽 방 휘장 너머에서 서휘를 부르는 낮은 목소리가 들려왔다."},
	{"who": "백운", "pose": "baegun_boss", "text": "서휘야. 새로 들인 의원 아이가 있다지."},
	{"who": "서휘", "pose": "seohwi", "text": "…예, 대대장님. 약방에서 일하던 아이입니다."},
	{"who": "백운", "pose": "baegun_boss", "text": "그 아이에게 자양강장 환약을 빚게 하거라.\n약재도 그 아이 손으로 직접 구해 오게 하고."},
	{"who": "서휘", "pose": "seohwi", "text": "…꼭 그 아이여야 합니까?"},
	{"who": "백운", "pose": "baegun_boss", "text": "묻지 말고 시키는 대로 하거라.\n약을 팔아 남는 것은 네 아이들 겨울 양식으로 쓰면 될 게다."},
	{"who": "서휘", "pose": "seohwi", "text": "…예, 대대장님."},
	{"who": "", "text": "안쪽 방을 나온 서휘가 붕대 감은 손으로 약탕관을 툭 건드렸다."},
	{"who": "서휘", "pose": "seohwi", "text": "의원, 너에게 맡길 일이 하나 있다. 대대장 어른께서 시키신 일이다.\n먹으면 기운이 펄펄 나는 자양강장 환약. 그걸 만들어 팔면 내가 거둔 아이들이 겨울을 난다."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "대대장 어른이요…?"},
	{"who": "서휘", "pose": "seohwi", "text": "우리 청안파 위의 어른이다. 얼굴은 나도 제대로 본 적 없지."},
	{"who": "{alias}", "pose": "hero_disguise_surprised", "text": "…처방은요? 무슨 약재를 얼마나 넣는지 알려 주셔야…"},
	{"who": "서휘", "pose": "seohwi", "text": "처방 같은 건 없다. 의원이라며?\n그 어른이 꼭 네 손으로 빚어야 한다더군. 약재도 직접 구해 오고."},
	{"who": "{alias}", "pose": "hero_disguise", "text": "(기운을 북돋는 약이라면… 인삼, 황기, 감초.\n의원님 어깨 너머로 본 것만으로 될까…)"},
	{"who": "", "text": "【목표】\n도성 밖 산기슭을 돌며\n인삼·황기·감초를 모두 구해 소굴로 돌아와라."},
]

const C7_SICK := [
	{"bg": "dutch_classroom", "who": "", "text": "마을 학교 교실은 앓는 아이들뿐 아니라 어른들로도 가득 찼다.\n{alias}와 서휘는 사흘 밤낮 탕약을 달여 날랐다."},
	{"who": "어부", "pic": "dutch_fisherman", "text": "동양 의원 양반… 당신 약 덕에 열이 내렸소.\n이제 내 발로 집에 갈 수 있겠어. 고맙소.\n(어부가 제 이마를 짚어 보이고는 엄지를 치켜세웠다.)"},
	{"who": "어부", "pic": "dutch_fisherman", "text": "그런데 말이오… 언덕 위 풍차지기 영감도 좀 봐 주시오.\n그 영감이 몸이 안 좋아진 뒤로 풍차가 멈춰서, 마을에 빵 구울 밀가루도 떨어져 가오.\n(어부가 언덕 위 멈춘 풍차를 가리키더니, 텅 빈 밀가루 자루를 털어 보였다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "언덕 위 풍차지기 영감이 앓아누워 풍차가 멈췄단다.\n마을에 밀가루가 떨어져 간다는군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "그 할아버지 약도 같이 달일게요.\n풍차가 다시 돌면… 마을도 다시 살아나겠죠."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "풍차는 저 해안 언덕 꼭대기에 있다.\n길이 험하니 같이 가자."},
	{"who": "", "text": "【목표】\n서휘와 함께 언덕을 올라\n멈춘 풍차의 풍차지기를 찾아가라."},
]

const C7_SICK_B := [
	{"bg": "dutch_mill_hut", "who": "", "text": "언덕 위, 멈춘 풍차 아래 작은 오두막.\n덥수룩한 수염의 노인이 느릿느릿 문을 열었다."},
	{"who": "풍차지기", "pic": "dutch_miller_cold", "text": "웬 동양 젊은이가 이 늙은이를 다 찾아왔나.\n(노인이 문틀에 기댄 채, {alias}를 위아래로 훑어보았다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "이 마을 의원이오, 영감님. 몸이 성치 않으시다길래 약을 가져왔소."},
	{"who": "풍차지기", "pic": "dutch_miller_cold", "text": "약은 됐네. 풍차도 나도 이제 다 낡았어.\n(노인이 손사래를 치며 문을 닫으려 했다.)"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…약은 됐다는군. 풍차도 자기도 다 낡았다고."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "잠깐만요! 서휘, 이렇게 전해 줘요.\n문밖까지 앓는 소리가 들렸다고요. 그대로 두면 큰일 난다고요."},
	{"who": "", "text": "서휘가 그 말을 옮기자, 노인이 콧방귀를 뀌었다."},
	{"who": "풍차지기", "pic": "dutch_miller_cold", "text": "흥, 늙으면 다 앓는 법이야.\n풍차를 돌릴 힘도 없는 늙은이가 약은 먹어 뭐 하나."},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "풍차 돌릴 힘도 없는데 약은 먹어 뭐 하냐는군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "풍차가 멈춰서 마을에 밀가루가 떨어져 간대요.\n할아버지가 일어나셔야 아이들이 빵을 먹어요."},
	{"who": "", "text": "서휘가 그 말을 화란말로 옮기자, 노인의 눈썹이 꿈틀했다."},
	{"who": "풍차지기", "pic": "dutch_miller_cold", "text": "…아이들 빵이라.\n(노인이 한참 동안 언덕 아래 마을을 내려다보았다.)\n…그 쓴 약, 정말 효험이 있나?"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "약이 정말 듣느냐고 묻는다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "우물가 아이도, 빵집 아이도 이 약 먹고 일어났어요.\n할아버지도 꼭 일어나실 거예요."},
	{"who": "풍차지기", "pic": "dutch_miller_cold", "text": "…허, 그 말엔 못 당하겠군. 한 사발 줘 보게.\n(노인이 못 이기겠다는 듯 끙 하고 문을 활짝 열고, 손을 내밀었다.)"},
	{"bg": "holland", "who": "", "text": "약초는 마을 여인들이 함께 다듬었다.\n앓아누웠던 우물가 아이의 어머니도 소매를 걷고 나섰다."},
	{"who": "우물가 아이 엄마", "pic": "dutch_woman", "text": "이제 저도 일어설 수 있어요.\n뿌리 다듬는 건 저희가 할 테니, 의원님은 약 달이는 데만 마음 쓰세요.\n(아이 엄마가 소매를 걷어붙이고, 약초 바구니를 제 앞으로 끌어당겼다.)"},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…고맙습니다. 한양 약방에서도 이렇게 다 같이 약초를 다듬었어요.\n어딜 가나 사람 사는 건 똑같네요."},
	{"bg": "holland", "who": "", "text": "풍차 언덕에서 약초를 캐 돌아오는 길. 서휘는 자꾸 걸음이 뒤처졌다.\n바구니를 든 손이 가늘게 떨리고 있었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "서휘, 얼굴이 왜 그래요? 땀이…"},
	{"who": "서휘", "pic": "seohwi_dutch", "text": "…햇볕 때문이다. 별것 아니야.\n오늘 캔 약초부터 달이자. 교실에 열 오른 아이가 둘이나 있어."},
	{"bg": "dutch_classroom", "who": "", "text": "그날 밤. 아이들에게 탕약을 다 먹이고 돌아서던 서휘가\n비틀거리더니 교실 바닥에 털썩 쓰러졌다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "서휘! 서휘!!"},
	{"who": "", "text": "이마가 불덩이였다. 소매를 걷자, 팔뚝에 붉은 반점이 번져 있었다.\n…며칠 전부터 감추고 있었던 것이다."},
	{"who": "서휘", "pic": "", "text": "…괜찮다. 아이들부터… 살펴라.\n나는… 아이들 다 낫고 나서 누워도 돼…"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "바보! 언제부터 이랬어요? 왜 말 안 했어요!\n지금은 당신이 환자예요. 의원 말 들어요!"},
	{"bg": "dutch_classroom", "who": "", "text": "{alias|은} 교실 한쪽에 서휘의 자리를 깔았다.\n우물가 아이의 엄마가 이불을 안고 달려왔다."},
	{"who": "우물가 아이 엄마", "pic": "dutch_woman", "text": "아이를 살려 준 분들이에요.\n이번엔 우리가 지킬 차례예요.\n(아이 엄마가 마을 사람들과 함께 서휘의 자리를 둘러쌌다.)"},
	{"who": "", "text": "첫날 밤, 열은 내리지 않았다.\n{alias}는 언덕에서 캐 온 약초를 달여 숟가락으로 조금씩 서휘의 입술을 적셨다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(맥이 너무 빨라… 아이들보다 훨씬 심해.\n쉬지도 않고 남의 집 아이들만 돌보다가…)"},
	{"who": "", "text": "이틀째. 약초가 바닥났다.\n밤새 끓인 탕약도 서휘의 열을 붙잡지 못했다."},
	{"who": "", "text": "그때, 교실 문을 두드리는 소리가 났다."},
	{"who": "풍차지기", "pic": "dutch_miller", "text": "(풍차 다락에서 오래 말린 약초 꾸러미를 내밀더니,\n자기 가슴을 두드리고 {alias}를 가리키며 고개를 끄덕였다.)"},
	{"who": "풍차지기", "pic": "dutch_miller", "text": "(…그때 받은 걸 이제 돌려준다는 듯이.)"},
	{"who": "빵집 주인", "pic": "dutch_baker", "text": "(김이 오르는 고깃국 냄비를 내려놓고,\n누워 있는 서휘와 {alias}를 번갈아 가리키며 숟가락질 시늉을 했다.\n…둘 다 먹으라는 뜻이었다.)"},
	{"who": "마을 아이", "pic": "dutch_child", "text": "(누워 있는 서휘를 걱정스럽게 바라보더니,\n물그릇을 들어 보이며 펄펄 끓는 솥을 가리켰다.\n…끓인 물은 자기들이 먹이겠다는 듯, 작은 주먹을 꼭 쥐었다.)"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "…고마워요. 모두, 정말 고마워요."},
	{"who": "", "text": "{alias}는 풍차지기의 약초를 달였다.\n통역해 줄 서휘가 누워 있어도, 마을 사람들은 손짓만으로 다 알아들었다."},
	{"who": "", "text": "사흘째 밤. 열이 가장 높이 오른 밤이었다.\n서휘가 눈을 감은 채 무언가를 중얼거렸다."},
	{"who": "서휘", "pic": "", "text": "…가지 마…\n아버지… 또 배 타고 가는 거야…? 이번엔… 언제 와…"},
	{"who": "서휘", "pic": "", "text": "…나는 안 갈 거야… 아무 데도…\n누가 기다리는 데서… 그냥… 살고 싶어…"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(떠도는 아버지를 기다리던 아이…\n그래서 이 사람은 늘, 누군가의 곁에 머물려고 했던 거구나.)"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "아무 데도 안 가요. 나도, 당신도.\n…그러니까 제발 돌아와요, 서휘."},
	{"who": "", "text": "{alias}는 서휘의 손을 두 손으로 감싸 쥐었다.\n젖은 수건을 갈고, 식은땀을 닦고, 탕약을 적시며—\n한 번도 그 손을 놓지 않았다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(의원은 울면 안 돼. 손이 떨리면 약을 못 달여.\n…그런데 무서워. 또 누군가를 잃을까 봐, 너무 무서워.)"},
	{"who": "", "text": "창밖이 희부옇게 밝아 올 무렵.\n거칠던 숨소리가, 아주 천천히 잦아들었다."},
	{"who": "", "text": "{alias}가 떨리는 손으로 이마를 짚었다.\n…열이 내려 있었다."},
	{"who": "서휘", "pic": "", "text": "…다리 밑 소굴에서도… 네가 이렇게 밤새 아이들 곁을 지켰지.\n이제야… 그 손이 얼마나 따뜻한지 알겠군."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…바보. 바보, 바보!\n사흘이에요. 사흘 동안 내가 얼마나… 얼마나…"},
	{"who": "", "text": "참았던 눈물이 그제야 터졌다.\n서휘는 아무 말 없이, 떨리는 그 손을 마주 잡아 주었다."},
	{"who": "서휘", "pic": "", "text": "…꿈에서 아버지 배를 봤다. 또 떠나는 뒷모습이었어.\n그런데 이번엔… 누가 내 손을 붙잡고 있더군. 놓지 않고."},
	{"who": "서휘", "pic": "", "text": "…밤새 이 손을 놓지 않았군."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "놓으면… 당신이 어디 가 버릴 것 같아서요."},
	{"who": "", "text": "며칠 뒤. 서휘가 누운 교실 문이 벌컥 열리고, 아이들이 우르르 몰려 들어왔다."},
	{"who": "마을 아이", "pic": "dutch_child", "text": "서휘 아저씨! 다 나았어요?\n우리가 그림 그려 왔어요! 이건 아저씨, 이건 의원님이에요!\n(아이들이 삐뚤빼뚤한 그림을 서휘 앞에 펼쳐 보였다.)"},
	{"who": "서휘", "pic": "", "text": "…아저씨가 아니라 선생님이라니까.\n그런데 왜 내 얼굴은 이렇게 찡그리고 있지."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "똑같은데요, 뭘.\n…봐요. 곁에 머무는 사람한테는 이렇게 사람들이 모여요."},
	{"who": "", "text": "그날 이후, 둘 사이엔 말하지 않아도 알 수 있는 무언가가 생겼다."},
	{"who": "", "text": "여름이 가고, 가을이 지나는 동안\n마을의 앓는 소리도 하나둘 잦아들었다."},
	{"bg": "dutch_child_room", "who": "", "text": "역병이 물러간 겨울.\n서휘는 바닷가 큰 도시에 볼일이 있다며\n며칠째 마을을 비웠다."},
	{"bg": "seohwi_note", "who": "", "text": "그러던 어느 아침,\n다락방 창틈에 쪽지 한 장이 끼워져 있었다."},
	{"who": "서휘", "pic": "", "text": "(쪽지)\n\"모레 해 질 녘, 항구 창고 앞으로 와 다오. 꼭 보여 줄 것이 있다."},
	{"who": "서휘", "pic": "", "text": "…겨울엔 항구 길에 해적 떼가 어슬렁거린다. 조심해서 와라.\""},
	{"bg": "dutch_child_room", "who": "{alias}", "pic": "hero_disguise", "text": "보여 줄 거라니… 뭘까.\n해적이든 뭐든, 가 봐야겠어."},
	{"who": "", "text": "【목표】\n해적들이 어슬렁거리는 겨울 바닷길을 지나\n서휘가 기다리는 항구 창고까지 가라."},
]

const C4_CASTLE := [
	{"bg": "castle", "who": "", "text": "산길을 올라 대숲을 빠져나오자, 화엄골 골짜기가 한눈에 들어왔다."},
	{"who": "", "text": "다래의 고향, 조용하던 산골 마을 위로—\n붉은 기와를 네 겹으로 올린 거대한 성이 우뚝 솟아 있었다."},
	{"who": "서휘", "pic": "seohwi", "text": "…장부에 적힌 은 수천 냥이 다 저기로 들어갔군.\n청심보명단으로 번 돈으로 제 성을 쌓다니."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "마을 사람들 말로는 사 층 꼭대기에 '백 노인'이 산대요.\n…층마다 지키는 자들이 있다고."},
	{"who": "", "text": "서휘가 잠시 말없이 눈가를 꾹 눌렀다."},
	{"who": "서휘", "pic": "seohwi", "text": "…한 층씩 올라가자."},
]

## 성문 앞: 만다라화 연기에 홀린 서휘와의 대결
const C4_GATE_PRE := [
	{"bg": "castle", "who": "", "text": "성문 앞 돌계단. 앞서 걷던 서휘가 갑자기 비틀거렸다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "서휘…? 괜찮아요?"},
	{"who": "", "text": "돌아선 서휘의 푸른 눈이 초점 없이 흐려져 있었다.\n칼자루를 쥔 손끝이 가늘게 떨리고 있었다."},
	{"who": "서휘", "pic": "seohwi_battle", "text": "…대대장님께… 가지 마라…\n아무도… 못 지나간다…"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(아까 그 연기…! 나를 감싸느라 서휘가 대신 들이마셨어.\n만다라화가 이제야 돈 거야.)"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "서휘, 저예요! 의원이에요! 정신 차려요!"},
	{"who": "서휘", "pic": "seohwi_battle", "text": "…의원…? …아니… 대대장님의… 길을… 막는 자…"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…어쩔 수 없어. 먼저 멈춰 세워야 해!\n조금만 참아요, 서휘. 금방 깨워 줄게요!"},
]

const C4_GATE_POST := [
	{"who": "", "text": "서휘가 무릎을 꿇자, {alias}는 재빨리 침을 놓고\n주막에서 밤새 빚어 둔 해독환을 입에 넣어 주었다."},
	{"who": "", "text": "한참 뒤, 흐릿하던 푸른 눈에 천천히 빛이 돌아왔다."},
	{"who": "서휘", "pic": "seohwi", "text": "…내가… 너한테 칼을 겨눈 건가."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "백운 할아버지 약 탓이에요. 서휘 잘못 아니에요."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…그리고 아까, 저 대신 연기 맞아 줘서 고마워요."},
	{"who": "서휘", "pic": "seohwi", "text": "…흥. 의원이 쓰러지면 누가 날 고치나."},
	{"who": "서휘", "pic": "seohwi", "text": "…저 안엔 이런 약이 가득하겠군.\n의원, 냄새가 이상하면 바로 말해라. 이번엔 나도 숨부터 참을 테니."},
	{"who": "", "text": "【목표】\n백운의 성 네 층을 차례로 올라\n꼭대기 천수각에 닿아라."},
]

const C4_F1_PRE := [
	{"bg": "vault", "who": "", "text": "성 1층, 대문 안쪽 창고.\n철퇴를 든 거구가 길을 막아섰다."},
	{"who": "성 문지기", "pic": "gatekeeper", "text": "백 노인 어르신 성에 쥐새끼가 둘 들어왔구나.\n여기서 돌아가면 다리 하나는 남겨 주마."},
]

const C4_F1_POST := [
	{"who": "성 문지기", "pic": "gatekeeper", "text": "크윽… 위층 놈들은… 나보다 훨씬 독하다…"},
]

const C4_F1 := [
	{"bg": "vault", "who": "", "text": "1층 창고엔 은궤와 곡식 섬이 천장까지 쌓여 있었다."},
	{"who": "서휘", "pic": "seohwi", "text": "성 하나 지키는 데 이렇게 많은 곡식이 필요할 리 없지.\n…살펴보자."},
	{"who": "", "text": "{alias}는 맨 앞 가마니의 새끼줄을 풀었다.\n겉에는 붉은 도장이 찍혀 있었다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "'구휼미(救恤米)'… 나라에서 굶는 백성한테 나눠 주라고 내린 쌀이에요.\n이게 왜 여기 있지?"},
	{"who": "", "text": "쌀을 한 움큼 쥐자,\n손가락 사이로 붉은 알갱이가 섞여 나왔다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "붉은 씨앗…!\n쌀 속에 섞어서 숨겨 나른 거예요."},
	{"who": "서휘", "pic": "seohwi", "text": "구휼미 수레라면 관문에서도 아무도 안 뒤지지.\n…머리를 썼군."},
	{"who": "", "text": "가마니 더미 뒤 궤짝에서\n손때 묻은 장부 한 권이 나왔다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "'열병 마을 구휼미 오십 섬 ― 반은 성으로, 반은 씨앗 섞어 한양으로.'\n…열병 마을이요? 우리가 밤새 아이들 돌봐 주던 그 마을…"},
	{"who": "서휘", "pic": "seohwi", "text": "굶는 마을엔 빈 가마니를 보내고,\n그 쌀로는 독을 실어 날랐다는 거다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "그래서 그 마을 아이들이 그렇게 약했던 거예요…\n먹을 게 없어서."},
	{"who": "서휘", "pic": "seohwi", "text": "굶는 사람들 입에서 빼앗은 쌀로 성을 쌓았군.\n장부는 챙겨라. 증거다."},
	{"who": "", "potion": 1, "text": "(창고 구석에서 쓸 만한 약재를 챙겼다: 약병 +1)"},
]

const C4_F2_PRE := [
	{"bg": "corridor", "who": "", "text": "성 3층, 독안개가 깔린 긴 회랑.\n검은 용 문신의 사내가 쇠사슬을 끌며 나타났다."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "기다렸다, 청안파. 골목에서 한 번, 소금 창고에서 한 번…\n세 번째는 없다. 백 노인 어르신이 네 목에 은 백 냥을 거셨거든."},
	{"who": "서휘", "pic": "seohwi_battle", "text": "은 백 냥이라. 그것도 청심보명단 팔아 번 돈이겠군.\n…흑룡파도 결국 그 노인 밑에서 꼬리를 흔들고 있었나."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "꼬리? 우린 값을 받고 일하는 장사치다.\n거둬 먹여 준 노인한테 등 돌리고 도망친 건 너 아니냐, 푸른 눈."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "아래층 공방 사람들 봤어요?\n저 독 때문에 사람들이 미쳐 가고 있다고요!"},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "약쟁이가 미치든 말든 내 알 바냐.\n노인네가 은을 주면 지키고, 안 주면 떠나면 그만이다."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "이번엔 회랑 가득 독안개까지 깔아 뒀다.\n숨 한 번 잘못 쉬면 그걸로 끝이야."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "서휘, 이거요! 박하 적신 천이에요.\n코랑 입을 가려요!"},
	{"who": "서휘", "pic": "seohwi_battle", "text": "…이걸 위해 밤을 샌 거였군.\n그래도 숨은 짧게. 오래 끌지 말자."},
]

const C4_F2_POST := [
	{"who": "", "text": "독안개가 걷히자,\n두목이 쇠사슬에 몸을 기댄 채 무릎을 꿇고 있었다."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "…크흑… 콜록… 세 번을… 다… 지다니…\n…노인네… 돈을 받은 게… 잘못…이었나…"},
	{"who": "서휘", "pic": "seohwi", "text": "은 백 냥에 목숨까지 걸 셈이었나."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "…흥… 하나만… 알려 주지…\n그 위… 천수각엔… 노인네가… 직접… 버티고 있다…"},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "…우리처럼… 돈으로 움직이는 놈이… 아니야…"},
	{"who": "", "text": "말을 마친 흑룡파 두목은 쇠사슬을 놓치며 회랑 바닥에 털썩 쓰러졌다."},
]

const C4_F2 := [
	{"who": "서휘", "pic": "seohwi", "text": "아이들을 납치해 이 성으로 팔아넘긴 것도…\n다 저 노인의 돈이었단 말이군. 이제야 끝냈다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "서휘… 괜찮아요?"},
	{"who": "서휘", "pic": "seohwi", "text": "괜찮다. 오히려 속이 시원해.\n이제 누구를 쳐야 할지 분명해졌으니까."},
]

const C4_F3_PRE := [
	{"bg": "corridor", "who": "", "text": "성 2층, 쓴 약 냄새가 진동하는 공방.\n눈이 풀린 일꾼들이 비틀거리며 다가왔다."},
	{"who": "중독된 일꾼", "pic": "addict", "text": "약… 약을 더… 노인 어르신이… 일하면 약을 준다고…"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(청심보명단… 내가 빚었던 그 약에 이 사람들이…)"},
	{"who": "서휘", "pic": "seohwi_battle", "text": "의원, 다치지 않게 제압만 하자.\n저들도 당한 사람들이다."},
]

const C4_F3_POST := [
	{"who": "", "text": "일꾼들이 하나둘 쓰러지듯 주저앉았다."},
]

const C4_F3 := [
	{"bg": "corridor", "who": "", "text": "공방 안쪽, 쇠사슬에 묶인 마을 사람들이\n붉은 씨앗을 맷돌에 갈아 반짝이는 붉은 가루를 만들고 있었다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "이 사람들, 다 화엄골 마을 사람들이에요…!\n약을 미끼로 붙잡아 두고 일을 시킨 거예요."},
	{"who": "서휘", "pic": "seohwi", "text": "…내가 건넨 그 붉은 가루가,\n여기서 이 사람들 손으로 만들어지고 있었군."},
	{"who": "", "text": "{alias}는 사슬을 풀고, 미리 달여 온 탕약과 해독환으로 사람들의 손목을 짚어 가며 약을 먹였다."},
	{"who": "마을 노인", "text": "고맙소, 젊은 의원…\n백 노인이 저리 변하기 전엔, 이 골짜기 사람들을 공짜로 고쳐 주던 분이었는데…"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(…약보다 독을 먼저 알아보라던 할아버지. 그 가르침은 진짜였는데…)"},
	{"who": "", "coin": 6, "potion": 1, "text": "(풀려난 사람들이 엽전과 약병을 건넸다)"},
]

const C4_F5_PRE := [
	{"bg": "cheonsugak", "who": "", "text": "성 4층, 천수각으로 오르는 마지막 계단참.\n삿갓 쓴 노인이 난간에 기대어 기다리고 있었다."},
	{"who": "삿갓 노인", "pic": "baegun_boss", "text": "세 번째로구나, 아이들아.\n허나 천수각 문턱은 한 발짝도 넘지 못한다."},
]

const C4_F5_POST := [
	{"who": "", "text": "노인은 비틀거리며 연막약을 터뜨리고, 천수각 안으로 몸을 숨겼다."},
	{"who": "", "text": "그때, 계단 아래에서 낯익은 발소리가 올라왔다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "…역시 여기 있었군, {name}.\n화엄골 마을 사람들이 성으로 끌려간다는 소문을 듣고 쫓아왔다."},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "포도대장 나리…!"},
	{"who": "윤도결", "pic": "jongsagwan", "text": "방금 그 삿갓 노인이 이 성의 주인인가."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "네. 청심보명단도, 흑룡파도, 의원님 일도…\n전부 저 노인한테서 시작된 거예요."},
	{"who": "서휘", "pic": "seohwi", "text": "…청심보명단에 들어간 붉은 씨앗. 삿갓 쓴 대대장한테 받아서, 이 아이 손에 쥐여 준 게 나다.\n그 약을 먹은 사람들이 하나둘 이상해졌지."},
	{"who": "서휘", "pic": "seohwi", "text": "나도 한때는 저 노인 밑에 있었다. 그건 부정하지 않겠다.\n…하지만 이대로는 안 된다. 내 손으로 저 노인을 잡으러 가겠다."},
	{"who": "윤도결", "pic": "jongsagwan", "text": "알고 있었다. 네가 청안파 서휘라는 것쯤은.\n포도청 문서에 네 이름이 몇 번이나 올랐는지 아나?"},
	{"who": "서휘", "pic": "seohwi", "text": "…그런데 왜 잡지 않았지?"},
	{"who": "윤도결", "pic": "jongsagwan", "text": "잡을 놈은 따로 있으니까. 지금은 저 위에 있는 노인이다.\n…나도 같이 가겠다. 포졸들은 성 아래에 세워 두었다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "(서휘와 포도대장 나리가… 한편이 되다니.)\n…가요. 셋이서 끝내요."},
]

const C4_F4 := [
	{"bg": "corridor", "who": "", "text": "그때, 아래층 계단에서 다급한 발소리가 들렸다."},
	{"who": "다래", "pic": "friend_worried", "text": "{alias}! 여기 있었구나!\n마을 사람들이 그러는데 할아버지가 이 성에 붙잡혀 계신다고…"},
	{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "다, 다래야…! 여긴 위험해. 아래에서 기다려."},
	{"who": "다래", "pic": "friend_worried", "text": "싫어! 할아버지를 구하러 온 거야. 나도 갈 거야!"},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(…할아버지가 붙잡힌 게 아니라, 이 성의 주인이라고… 어떻게 말하지.)"},
	{"who": "서휘", "pic": "seohwi", "text": "…의원. 말하지 않으면 더 큰 상처가 된다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "…위에 올라가면, 다 보게 될 거예요."},
]

const C3_HK1_PRE := [
	{"bg": "alley", "who": "", "text": "골목 끝 우물가.\n흑룡파 왈패들이 우는 아이들을 새끼줄로 엮어 끌고 가고 있었다."},
	{"who": "아이", "text": "놔요! 엄마한테 갈 거야!"},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "시끄럽다. 너희 같은 다리 밑 떨거지는 일할 데가 따로 있어.\n…어이, 청안파 서휘. 오랜만이군."},
	{"who": "서휘", "pic": "seohwi", "text": "흑룡파 두목… 이번엔 아이들까지 끌고 가나."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "끌고 가다니, 섭섭하게. 일자리를 주는 거다.\n산골에 가면 배불리 먹여 준다더라. 너희 다리 밑보다야 낫겠지?"},
	{"who": "서휘", "pic": "seohwi", "text": "배불리 먹여 주는 곳이면, 왜 새끼줄로 묶어서 끌고 가지?"},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "…말이 많군. 그 옆의 꼬맹이는 뭐냐? 새로 들인 청안파 졸개냐?"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "졸개 아니에요. 의원이에요.\n…그 아이, 발목이 퉁퉁 부었잖아요. 그 아이들 당장 놔줘요!"},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "의원? 흐하하! 좋다, 그럼 맞고 나서 네 몸부터 고쳐 봐라!"},
]

const C3_HK1_POST := [
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "쳇, 의원 나부랭이가 제법이군.\n오늘은 물러나 주지. 하지만 아이들은 또 데려간다. 값을 쳐주는 분이 계시거든."},
	{"who": "", "text": "두목은 쇠사슬을 거두고 골목 너머로 사라졌다.\n풀려난 아이들이 {alias}의 바짓가랑이에 매달려 울었다."},
	{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(값을 쳐주는 분…? 아이들을 대체 어디로 데려가는 거지.)"},
	{"who": "서휘", "pic": "seohwi", "text": "…놓쳤군. 아쉽지만 오늘은 아이들을 지킨 걸로 됐다."},
	{"who": "서휘", "pic": "seohwi", "text": "저놈은 '값을 쳐주는 분'이 있다고 했지. 돈줄이 있는 한 반드시 다시 움직인다.\n서두르지 말자, 의원. 조금 더 기다리면서 놈의 소굴을 찾아보자."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "…네. 다음엔 꼭 붙잡아요. 아이들이 또 끌려가기 전에."},
]

const C3_HK2_PRE := [
	{"bg": "salt_warehouse", "who": "", "text": "청계천 하류, 흑룡파가 숨어 지내는 낡은 소금 창고.\n안에서 아이들의 흐느낌이 새어 나왔다."},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "또 왔군, 청안파. 이번엔 놓치지 않는다.\n이 아이들은 오늘 밤 배에 실어 보낼 물건이다."},
	{"who": "서휘", "pic": "seohwi", "text": "아이를 물건이라 부르는 놈은 용서 못 한다."},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "배에 실어서… 그 아이들을 어디로 데려가려는 거예요?"},
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "알 것 없다!\n지난번엔 운이 좋았지만, 오늘은 안 봐준다!"},
]

const C3_HK2_POST := [
	{"who": "흑룡파 두목", "pic": "heukdu", "text": "크윽… 이번에도냐…!\n…두고 봐라. 백(白) 어르신 성에서 다시 만나면, 그땐 너희가 끝이다."},
	{"who": "", "text": "두목은 창고 뒷문으로 달아나 강물에 뛰어들었다."},
	{"who": "서휘", "pic": "seohwi", "text": "또 강으로 빠져나갔군. 질긴 놈이다.\n…하지만 이번엔 아이들을 전부 되찾았어. 그거면 충분해."},
	{"who": "서휘", "pic": "seohwi", "text": "'백 어르신의 성'이라… 놈은 결국 거기로 돌아갈 거다.\n지금 쫓아 봐야 놓칠 뿐이야. 때를 기다리며 그 성이 어디인지부터 알아내자."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "…알겠어요. 그때가 오면, 이번엔 끝까지 가요."},
]

const C3_HK2 := [
	{"bg": "salt_warehouse", "who": "", "text": "창고 구석, 열 명 남짓한 아이들이 서로 끌어안고 떨고 있었다."},
	{"who": "", "text": "{alias}는 하나하나 손목을 짚고, 다친 아이에겐 고약을 발라 주었다."},
	{"who": "아이", "text": "형아… 저 아저씨들이 그랬어요. 산골 성에 가면 하루 종일 쓴 약을 빻아야 한다고…"},
	{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(약을 빻는 성… 청심보명단을 만드는 곳일까?)"},
	{"who": "", "text": "그때, 창고 밖이 횃불로 환해졌다.\n소식을 듣고 달려온 부모들이 밤톨을 앞세우고 몰려와 있었다."},
	{"who": "어미", "text": "순이야…! 순이야아!"},
	{"who": "아이", "text": "엄마아…!"},
	{"who": "", "text": "아이가 맨발로 달려가 어미 품에 안겼다.\n여기저기서 이름을 부르는 소리와 울음이 한꺼번에 터졌다."},
	{"who": "밤톨", "pic": "bamtol", "text": "막내야! 이 바보… 형이 얼마나 찾았는데…!"},
	{"who": "막내", "text": "밤톨 형아… 무서웠어… 형아 올 줄 알았어…"},
	{"who": "", "text": "밤톨은 막내를 꼭 끌어안은 채, 소매로 연신 눈가를 훔쳤다."},
	{"who": "", "text": "아이 손목에 감긴 무명천을 본 사내 하나가 {alias}를 돌아보았다."},
	{"who": "밤톨", "pic": "bamtol_happy", "text": "우리 소굴 꼬마 의원이에요!\n다친 데도 벌써 다 싸매 줬어요."},
	{"who": "아이 아버지", "text": "의원 나리… 이 은혜를 어찌 갚습니까.\n다시는 이 녀석 얼굴을 못 보는 줄만 알았습니다."},
	{"who": "{alias}", "pic": "hero_disguise", "text": "다친 데는 고약을 발라 뒀어요.\n며칠은 따뜻한 데서 푹 재우세요."},
	{"who": "노파", "text": "가진 게 이것뿐이지만… 약값에 보태 쓰시구려."},
	{"who": "", "coin": 6, "potion": 1, "text": "(엽전 +6냥, 약병 +1)"},
	{"who": "", "text": "서휘는 멀찍이 서서, 그 모습을 오래도록 바라보았다."},
]

const TALKS := {
	2: [
		{"who": "엿장수", "pic": "yeotjangsu", "text": "어이 총각들! 지난번에 흘리고 간 엽전, 내가 주워 뒀지.\n…요새 한양에 '푸른 눈 왈패'가 설친대. 조심하라고.", "coin": 2},
		{"who": "물장수", "pic": "muljangsu", "text": "포도대장 나리가 이 길로 지나갔소.\n젊은 양반이 어찌나 꼼꼼한지, 장꾼 짐까지 다 뒤지더이다.", "coin": 1},
		{"who": "약재 상인", "pic": "yakjae", "text": "만다라 씨앗을 찾는 이가 요새 부쩍 늘었어.\n그게 약이 아니라 독이란 걸 모르는 건지…", "potion": 1},
		{"who": "주막 주모", "pic": "jumo", "text": "아이고, 사내아이가 손이 참 곱기도 하지.\n…농담이야, 농담! 이 대추차나 한 병 챙겨 가.", "potion": 1},
	],
	3: [
		{"who": "밤톨", "pic": "bamtol", "text": "꼬마 의원, 이거 얼마 안 되지만 받아.\n내가 심부름해서 번 거야!", "coin": 3},
		{"who": "약재 상인", "pic": "yakjae", "text": "청심보명단? 요새 그거 없어서 못 판다던데.\n그런데 그걸 먹은 사람들 눈빛이 영 이상해.", "potion": 1},
		{"who": "주막 주모", "pic": "jumo", "text": "우리 바깥양반도 그 환약을 먹더니 밤마다 머리를 싸매.\n의원 양반, 뭐 좋은 약 없수?", "coin": 2},
		{"who": "엿장수", "pic": "yeotjangsu", "text": "청계천 다리 밑 푸른 눈 대장 말이야.\n고아들 밥은 다 그 양반이 먹인다더라. 나쁜 놈인지 좋은 놈인지 원.", "coin": 2},
	],
	4: [
		{"who": "물장수", "pic": "muljangsu", "text": "남쪽으로 가는 은 수레를 봤수.\n삿갓 쓴 노인이 앞장을 섰는데, 꼭 신선 같더이다.", "coin": 2},
		{"who": "주막 주모", "pic": "jumo", "text": "같이 다니는 그 푸른 눈 총각, 의외로 다정하네?\n네 국밥이 뜨거울까 봐 후후 불어 식혀서 건네주던데. 자, 가는 길에 쌍화차 한 병.", "potion": 1},
		{"who": "약재 상인", "pic": "yakjae", "text": "화엄골 백운 노인? 요 몇 해 사이 큰 부자가 됐다는 소문이 있지.\n약초만 캐서 그리 될 리가 없는데…", "potion": 1},
		{"who": "엿장수", "pic": "yeotjangsu", "text": "포도청 포졸들이 그쪽들 찾는다고 장터를 다 뒤지고 갔어요.\n다들 조심해요.", "coin": 2},
	],
	5: [
		{"who": "백성", "pic": "addict", "text": "어의 나으리… 청심보명단 끊은 뒤로 머리가 덜 아파요.\n고맙습니다… 정말 고맙습니다…", "coin": 2},
		{"who": "약재 상인", "pic": "yakjae", "text": "어의 나으리라니, 정말 대단해!\n환심단에 쓸 감초는 내가 제일 좋은 걸로 골라 뒀어.", "potion": 1},
		{"who": "주막 주모", "pic": "jumo", "text": "궁에 들어가더니 얼굴이 폈네!\n참, 포도대장 나리랑 푸른 눈 총각 중에 누가 좋아?", "potion": 1},
		{"who": "엿장수", "pic": "yeotjangsu", "text": "엿 사려~ 어의 나으리 단골 엿이오~!\n요즘 그 소문으로 장사가 잘돼서, 이건 고맙다는 뜻이오!", "coin": 3},
	],
}

## 바다 위(배 안) 대화 칸 — 사람 그림 없이 대화·설명만
const SEA_TALKS := [
	{"who": "얀", "pic": "redhair_sailor", "text": "의원님, 갈매기가 제 모자를 물어 갔다가 돛대 꼭대기에 걸어 놨어요!\n…올라가서 찾아왔는데, 망대 구석에 누가 숨겨 둔 엽전 꾸러미가 있지 뭐예요!\n선장님이 의원님 몫도 나눠 드리래요.\n(얀이 돛대 꼭대기를 가리키더니, 엽전 꾸러미를 흔들어 보이며 히죽 웃었다.)", "coin": 2},
	{"who": "선장", "pic": "dutch_captain", "text": "바람이 좋군. 이대로면 예정보다 빨리 닿겠어.\n선의 양반, 이걸로 약상자 좀 채워 두게.\n(선장이 부푼 돛을 가리키며 흡족하게 웃더니, 약병 하나를 건넸다.)", "potion": 1},
	{"who": "얀", "pic": "redhair_sailor", "text": "의원님 나라 말 하나만 더 가르쳐 주세요! 선원들이 앓을 때 전해 드리려고요.\n\"배가… 아, 파, 요!\" 맞죠? 헤헤, 이제 저도 통역할 수 있어요!\n(얀이 제 배를 감싸 쥐고 잔뜩 찡그린 얼굴을 해 보였다.)", "potion": 1},
]
const SEA_TALKS_HOME := [
	{"who": "얀", "pic": "redhair_sailor", "text": "서휘 선생님이 뱃멀미 하시는 거 처음 봐요!\n…쉿, 제가 말했다고 하지 마세요.", "potion": 1},
]

const TALKS_EXTRA := {
	6: [
		{"who": "다래", "pic": "friend", "text": "이건 당귀지? 냄새가 달큰해!\n…맞혔다! 상으로 이건 내가 들고 갈게.", "coin": 2},
		{"who": "약초꾼", "pic": "yakjae", "text": "어의 나으리가 산에 다 오시고!\n이 위 산마루는 볕이 좋아 약초밭으로 그만이오.", "potion": 1},
		{"who": "다래", "pic": "friend", "text": "{name|아}, 손 다쳤지? 쑥 짓이겨서 붙여 줄게.\n…봐, 나도 이제 할 줄 알아.", "potion": 1},
		{"who": "엿장수", "pic": "yeotjangsu", "text": "산 위까지 엿 팔러 왔어요!\n궁녀님, 어의님 덕에 오늘 엿판 다 팔았어요. 이건 길삯에 보태세요!", "coin": 3},
	],
	7: [
		{"who": "붉은 머리 선원", "pic": "redhair_sailor", "text": "이 바다는 처음이오? 배멀미엔 생강이 제일이라오.\n자, 한 조각 씹어 두시오.\n(선원이 제 배를 문지르며 우웩 하는 시늉을 하더니, 생강 한 조각을 내밀고 씹는 흉내를 냈다.)", "potion": 1},
		{"who": "화란 선장", "pic": "dutch_captain", "text": "조선에서 온 의원이라고? 우리 배에도 의원이 없어 걱정이었지.\n가는 길 뱃삯에 보태시오.\n(선장이 약 보따리를 가리키며 엄지를 세우더니, 엽전 몇 닢을 손에 쥐여 주었다.)", "coin": 3},
		{"who": "붉은 머리 선원", "pic": "redhair_sailor", "text": "남쪽 바다엔 해적선이 자주 나온다오.\n돛에 검은 깃발이 보이면 바로 갑판 아래로 숨으시오!\n(선원이 수평선을 가리키며 깃발을 흔드는 시늉을 하더니, 갑판 아래 뚜껑을 손가락으로 두드렸다.)", "coin": 2},
		{"who": "화란 선장", "pic": "dutch_captain", "text": "물은 꼭 끓여 마시게. 긴 뱃길엔 물이 사람을 잡는다네.\n이 약병은 우리 배의 비상약일세. 가져가게.\n(선장이 물통을 가리키고 손바닥으로 불을 지피는 시늉을 하더니, 작은 약병 하나를 건넸다.)", "potion": 1},
	],
	8: [
		{"who": "마을 아이", "pic": "dutch_child", "text": "동양 의원님, 우리 엄마도 살려 주세요…!\n(아이가 {alias}의 소매를 붙잡고 오두막 쪽을 가리켰다.)", "potion": 1},
		{"who": "서휘", "pic": "seohwi_dutch", "text": "저 집 아이는 어제 열이 내렸다.\n…고맙다. 네가 와 줘서.", "coin": 3},
		{"who": "빵집 주인", "pic": "dutch_baker", "text": "우리 집 사과즙이오. 한 병 받아 두시오.\n이 마을의 은인이니까.\n(빵집 주인이 작은 병을 내밀며 제 가슴을 툭툭 쳤다.)", "potion": 1},
		{"who": "약초꾼", "text": "언덕 너머 풍차 옆에 쓴 풀이 많소. 열병에 쓴다더군.\n(약초꾼이 언덕 너머 풍차를 가리키고, 쓴 걸 씹은 듯 얼굴을 찡그려 보였다.)", "coin": 2},
	],
	9: [
		{"who": "엿장수", "pic": "yeotjangsu", "text": "어어, 그때 그 사내아이 의원이…! 아가씨였어요?!\n…어쩐지 손이 곱더라니!", "coin": 3},
		{"who": "주막 주모", "pic": "jumo", "text": "이 헛간 기억나? 둘이 국밥 먹고 숨어 있던 데.\n오늘은 신랑이랑 왔네? 이 식혜 한 병, 공짜야!", "potion": 1},
		{"who": "밤톨", "pic": "bamtol_happy", "text": "형님! 그리고 꼬마 의원!\n저희 이제 다 짐꾼이랑 목수 일 해요. 집 지으실 때 꼭 부르세요!", "coin": 4},
		{"who": "물장수", "pic": "muljangsu", "text": "청계천에 뛰어들던 그 아이가 아가씨였다니.\n포도대장 나리가 따라 뛰어든 것도 다 이유가 있었구먼!"},
		{"who": "약재 상인", "pic": "yakjae", "text": "허 의원님 약방을 다시 연다고?\n감초는 평생 내가 대 주지!", "potion": 1},
	],
}

const ALL := {
	"C3_HK1_PRE": C3_HK1_PRE, "C3_HK1_POST": C3_HK1_POST, "C3_HK2_PRE": C3_HK2_PRE, "C3_HK2_POST": C3_HK2_POST, "C3_HK2": C3_HK2,
	"C4_CASTLE": C4_CASTLE, "C4_F1_PRE": C4_F1_PRE, "C4_F1_POST": C4_F1_POST, "C4_F1": C4_F1, "C4_F2_PRE": C4_F2_PRE, "C4_F2_POST": C4_F2_POST, "C4_F2": C4_F2, "C4_F3_PRE": C4_F3_PRE, "C4_F3_POST": C4_F3_POST, "C4_F3": C4_F3, "C4_F5_PRE": C4_F5_PRE, "C4_F5_POST": C4_F5_POST, "C4_F4": C4_F4,
	"C7_SICK": C7_SICK, "C7_SICK_B": C7_SICK_B,
	"C3_HEUK": C3_HEUK,
	"CH1_AFTER_SHADOW": CH1_AFTER_SHADOW, "C2_DG_FIGHT": C2_DG_FIGHT, "C2_DG_FLEE": C2_DG_FLEE, "C3_DG_FIGHT": C3_DG_FIGHT, "C3_DG_AFTER": C3_DG_AFTER, "C3_GLOOM": C3_GLOOM, "C3_SHADOW": C3_SHADOW, "C3_SHADOW_FLEE": C3_SHADOW_FLEE, "C4_MASK1": C4_MASK1, "C4_MASK1_FLEE": C4_MASK1_FLEE, "C4_MASK2": C4_MASK2, "C4_MASK2_FLEE": C4_MASK2_FLEE, "C5_SHADOW": C5_SHADOW, "C5_SHADOW_FLEE": C5_SHADOW_FLEE, "CH6F_INTRO": CH6F_INTRO, "C6_RAIN": C6_RAIN, "C6F_LESSON": C6F_LESSON, "C6_HILL": C6_HILL, "CH6F_END": CH6F_END, "C9_LEAVE": C9_LEAVE, "C9_SHIP": C9_SHIP, "C9_DUNE": C9_DUNE, "C9_LEAVE2": C9_LEAVE2, "C9_SEA_NIGHT": C9_SEA_NIGHT, "C9_ISLAND_RET": C9_ISLAND_RET, "C9_YANJING_RET": C9_YANJING_RET, "C9_FERRY_RET": C9_FERRY_RET, "C9_PORT_RET": C9_PORT_RET, "C9_ARRIVE": C9_ARRIVE, "C9_PIRATE_PRE": C9_PIRATE_PRE, "C9_PIRATE_POST": C9_PIRATE_POST, "C9_SPAR_PRE": C9_SPAR_PRE, "C4_GATE_PRE": C4_GATE_PRE, "C4_GATE_POST": C4_GATE_POST, "C9_SPAR_POST": C9_SPAR_POST, "CH9_INTRO": CH9_INTRO, "C9_MEM": C9_MEM, "CH9_END": CH9_END, "C10_CLUE": C10_CLUE, "C10_CHOICE": C10_CHOICE, "C10_WED": C10_WED, "C10_JEONG1_PRE": C10_JEONG1_PRE, "C10_JEONG1_POST": C10_JEONG1_POST, "C10_JEONG_PRE": C10_JEONG_PRE, "C10_JEONG_POST": C10_JEONG_POST,
	"CH2_INTRO": CH2_INTRO, "C2_DOGYEOL": C2_DOGYEOL, "C4_PLAGUE": C4_PLAGUE, "C4_RAINY": C4_RAINY, "CH2_GOAL": CH2_GOAL, "CH2_END": CH2_END,
	"CH3_INTRO": CH3_INTRO, "C3_DOGYEOL": C3_DOGYEOL, "C3_CHASE": C3_CHASE, "C3_NEWDEN": C3_NEWDEN, "C3_TRUTH": C3_TRUTH, "C3_BREW": C3_BREW, "C3_BOSS": C3_BOSS, "C3_BOSS_WIN": C3_BOSS_WIN, "CH3_END": CH3_END,
	"CH4_INTRO": CH4_INTRO, "C4_STREAM": C4_STREAM, "C4_CLUE": C4_CLUE, "C4_PREP": C4_PREP, "CH4_GOAL": CH4_GOAL, "CH4_END": CH4_END, "CH4_AFTER_DUEL": CH4_AFTER_DUEL,
	"CH5_INTRO": CH5_INTRO, "CH5_PALACE": CH5_PALACE, "CH5_SUMMON": CH5_SUMMON, "CH5_REUNION": CH5_REUNION, "C5_LESSON_END": C5_LESSON_END, "C5_HEAL": C5_HEAL, "C5_SEOHWI": C5_SEOHWI, "C5_HASUO": C5_HASUO,
	"CH6_INTRO": CH6_INTRO, "C6_STORM": C6_STORM, "C7_FERRY": C7_FERRY, "C7_YANJING_PRE": C7_YANJING_PRE, "C7_YANJING_POST": C7_YANJING_POST, "C7_PORT_PRE": C7_PORT_PRE, "C7_SEA_PRE": C7_SEA_PRE, "C7_PORT": C7_PORT, "C7_ISLAND": C7_ISLAND, "C7_ISLAND_PRE": C7_ISLAND_PRE, "C7_CANARY_PRE": C7_CANARY_PRE, "C7_CANARY": C7_CANARY, "C9_CANARY_RET": C9_CANARY_RET, "C7_PIRATE_PRE": C7_PIRATE_PRE, "C7_PIRATE_POST": C7_PIRATE_POST, "CH6_END": CH6_END,
	"CH7_INTRO": CH7_INTRO, "C7_MEET": C7_MEET, "C7_MID": C7_MID, "C7_NIGHT_B": C7_NIGHT_B, "C7_NIGHT": C7_NIGHT, "CH7_END": CH7_END, "EPILOGUE": EPILOGUE, "C5_DOGYEOL": C5_DOGYEOL, "CH5_GOAL": CH5_GOAL, "CH5_END": CH5_END,
}

## 장마다 보드의 적 이름을 바꿔 끼움
const ENEMY_MAP := {
	3: {"walpae": "rival", "pojol": "pojol"},
	4: {"walpae": "sanjeok", "pojol": "pojol"},
	5: {"walpae": "mob", "pojol": "walpae"},
	6: {"walpae": "sanjeok", "pojol": "sanjeok"},
	7: {"walpae": "haejeok", "pojol": "haejeok"},
	8: {"walpae": "rat", "pojol": "rat"},
	9: {"walpae": "walpae", "pojol": "walpae"},
}

## 전투를 거드는 동료
## 함께 다니는 동료의 한마디 (전투에는 끼어들지 않고 대화로만 함께한다)
const COMPANION := {
	"heo": {"name": "허 의원", "pic": "heo",
		"start": ["천천히 가자. 골목마다 아는 얼굴이 있으니.", "왕진 보따리는 챙겼느냐? 그럼 가자."],
		"pre_me": ["의원님은 뒤로 물러나 계세요. 제가 막을게요!", "의원님, 제 뒤에 계세요!"],
		"pre": ["…허허, 이젠 네가 나를 지키는구나. 조심해라.", "다치지 마라. 약은 내가 챙겨 두마."],
		"post": ["다친 데는 없느냐. …손 이리 다오, 내가 봐 주마.", "허허, 언제 이리 컸누."],
		"herb": ["그 풀은 잎 뒷면을 보거라. 솜털이 있으면 제대로 된 거다.", "좋은 약초구나. 뿌리째 말고 반만 캐라. 내년에도 나게."],
		"trap": ["발밑 조심해라, 얘야.", "서두르지 마라. 길은 도망가지 않는다."]},
	"seohwi": {"name": "서휘", "pic": "seohwi",
		"start_nl": ["이 골목은 내가 안다. 앓는 집부터 차례로 돌자.", "우물에서 먼 집부터 가자. 거기가 제일 심하다.", "덧문 닫힌 집도 있을 거다. …내가 먼저 두드리지."],
		"patient": ["이 사람, 사흘째 열이 안 내린다는군. 물도 못 넘긴다고 한다.", "어디가 아프냐고 물었다. 머리가 깨질 것 같고, 온몸이 쑤신다는구나.", "아이들 밥도 못 해 줬다며 울먹인다. …잘 봐 줘라.", "고맙다고, 동양 의원님 손이 따뜻하다고 한다."],
		"start": ["길 잃지 말고 따라와라.", "이 길은 처음이군. …내 옆에서 떨어지지 마라.", "천천히 가도 된다. 대신 두리번거리진 말고."],
		"pre_me": ["이 녀석은 내가 처리할게. 서휘, 뒤에서 다른 패거리가 오는지 봐 줘.", "앞은 내가 맡을게요. 서휘는 뒤를 부탁해요!", "내가 상대할게. 혹시 숨어 있는 놈 있으면 알려 줘요."],
		"pre": ["…알았다. 뒤는 내가 막는다. 등 돌리지 말고 앞만 봐라.", "맡겨라. 한 놈도 네 등 뒤로 못 간다.", "좋다. 뒤쪽 골목은 내가 지킨다."],
		"post": ["다친 데는 없나? …없으면 됐다.", "…숨 좀 고르고 가자. 서두를 것 없다.", "손 이리 줘 봐라. …긁힌 것뿐이군. 다행이다.", "그새 많이 늘었군. 소굴에 처음 왔을 때랑은 딴사람이다.", "의원 손으로 그렇게 싸울 줄이야. …대단하군."],
		"herb": ["좋은 약초군. 잘 챙겨 둬라.", "그건 비싸게 팔리는 거다. …아니, 네 약방에 쓰겠지."],
		"trap": ["조심해라!", "…발밑을 봐라, 의원."]},
	"dogyeol": {"name": "윤도결", "pic": "jongsagwan",
		"start": ["내 곁에서 떨어지지 마라.", "이 근방은 수상한 놈들이 많다. 조심해라."],
		"pre_me": ["나리, 여긴 제가 맡을게요. 나리는 뒤를 지켜 주세요.", "제가 상대할게요. 놈들 패거리가 더 숨어 있을지 몰라요, 나리!"],
		"pre": ["…좋다. 한 놈도 네 뒤로 보내지 않겠다.", "알겠다. 뒤는 내가 막는다."],
		"post": ["…다치진 않았나. 다행이다.", "그 솜씨면 포도청에서도 데려가고 싶어 하겠군. …농담이다.", "숨이 차 보이는군. 잠깐 쉬었다 가자.", "무리하지 마라. 네가 다치면… 곤란하다. 의원이 없으면 말이다."],
		"herb": ["약초인가. 넌 그런 걸 잘도 찾는군."],
		"trap": ["조심해라!"]},
	"darae_flee": {"name": "다래", "pic": "friend",
		"start": ["할아버지 계신 화엄골까지 조금만 더 가면 돼!", "포졸 보이면 내 뒤로 숨어. 이 길은 내가 잘 알아!"],
		"pre_me": ["다래야, 저 사람은 내가 상대할게. 넌 뒤에 숨어 있어!", "내가 막을게! 다래는 포졸 오나 봐 줘."],
		"pre": ["응! 수상한 사람 오면 바로 고춧가루 뿌릴게!", "조심해! 나도 고춧가루 준비할게!"],
		"post": ["휴, 따돌렸다! 괜찮아? 안 다쳤어?", "잘했어! 이제 얼른 가자, 누가 또 쫓아오기 전에.", "심장 떨어지는 줄 알았네… 우리 진짜 무사한 거지?"],
		"herb": ["그거 좋은 약초야! 챙겨 가자!", "그 약초, 할아버지가 귀하다고 했던 거다!"],
		"trap": ["조심해!", "어머, 괜찮아?!"]},
	"darae_disguise": {"name": "다래", "pic": "friend",
		"start": ["한양까지 조금만 더! 걸음걸이도 사내아이처럼, 알았지?", "포졸 보이면 고개 숙여. 패랭이 깊이 눌러 쓰고!"],
		"pre_me": ["다래야, 저 사람은 내가 상대할게. 넌 뒤에 숨어 있어!", "내가 막을게! 다래는 포졸 오나 봐 줘."],
		"pre": ["응! 여차하면 고춧가루 뿌릴게!", "조심해! 목소리 낮추는 거 잊지 말고!"],
		"post": ["휴, 안 들켰다! 괜찮아? 안 다쳤어?", "잘했어! 얼른 가자, 누가 또 보기 전에.", "심장 떨어지는 줄 알았네… 진짜 사내아이 같았어."],
		"herb": ["그거 좋은 약초야! 챙겨 가자!", "그 약초, 할아버지가 귀하다고 했던 거다!"],
		"trap": ["조심해!", "어머, 괜찮아?!"]},
	"darae": {"name": "다래", "pic": "friend",
		"start": ["오늘은 어떤 약초 캘까?", "같이 가니까 하나도 안 무섭다!"],
		"pre_me": ["다래야, 저 사람은 내가 상대할게. 넌 뒤에서 주변 좀 살펴 줘.", "내가 막을게! 다래는 뒤에 수상한 사람 없나 봐 줘."],
		"pre": ["응! 수상한 사람 오면 바로 고춧가루 뿌릴게!", "알았어! 뒤는 내가 볼게!"],
		"post": ["괜찮아? 안 다쳤어? …휴, 다행이다.", "어디 보자, 긁힌 데는 없지? 내가 약초 발라 줄게.", "아이고, 나 다리가 다 후들거려. 우리 조금만 쉬었다 가자.", "이마에 땀 좀 봐. 자, 물 마시고 가자."],
		"herb": ["와, 그거 좋은 거야!", "그 약초, 할아버지가 귀하다고 했던 거다!"],
		"trap": ["조심해!", "어머, 괜찮아?!"]},
}

const ALLIES := {
	"seohwi": {"name": "서휘", "dmg": 7, "line": "서휘의 일격!"},
	"dogyeol": {"name": "윤도결", "dmg": 6, "block": 4, "line": "윤도결이 막아선다!"},
	"darae": {"name": "다래", "dmg": 4, "block": 3, "line": "다래의 고춧가루 공격!"},
}

## 아직 그림이 없어 도트로 대신하는 인물 (진짜 그림이 오면 여기서 지운다)
const PLACEHOLDERS := []

# ── 두 번째 밤: 허 의원의 편지 · 유배 섬 · 대비마마 · 정 의관 ─────────────
const C10_LETTER := [
	{"bg": "yakbang_calm", "music": "lonely_night", "who": "", "text": "며칠 뒤, 문을 닫은 밤의 약방.\n{name|은} 맨 아래 약장 서랍을 닦다가 손을 멈췄다. 서랍 바닥이 이중으로 되어 있었다."},
	{"who": "", "text": "등잔 불빛 아래, {name|은} 숨을 고르고 조심스레 서랍 바닥을 들어 올렸다."},
	{"bg": "heo_letter", "who": "", "text": "숨은 칸 안에는 누렇게 바랜 편지 한 통이 들어 있었다.\n겉봉에는 낯익은 붓글씨. ― '내 딸에게.'"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "…의원님 글씨야."},
	{"who": "허 의원", "pic": "", "text": "(편지) {name|아}. 네가 이 글을 읽는다면, 나는 끝내 너에게 직접 말하지 못한 것이겠지.\n그날 내가 삼킨 말부터 적으마."},
	{"bg": "flash_plague", "who": "", "text": "(편지) 네 부모는 내 동문이었다. 역병이 번진 마을에 누구도 들어가지 않을 때,\n둘은 약 보따리를 지고 제 발로 그 마을에 들어갔다."},
	{"who": "", "text": "(편지) 나도 따라가겠다 해 놓고, 두려워서 차일피일 미뤘다. 그렇게 한 달이 흘렀다.\n뒤늦게 마을에 들어섰을 때 두 사람은 이미 세상을 떠난 뒤였고, 나는 마을 어귀에서 약 바구니를 든 너만 찾아냈다."},
	{"bg": "flash_carried", "who": "", "text": "(편지) 눈 오는 길을 너를 업고 걸으며 맹세했다.\n이 아이만큼은 지키겠다고. 그리고 다시는 두려움 따위에 지지 않겠다고."},
	{"bg": "heo_letter", "who": "", "text": "(편지) 흑심단은 거기서 시작되었다. 친구를 버린 내 안의 두려움과 미움을 떼어 내고 싶었다.\n…떼어 낸 검은 것이 결국 나를 삼킬 줄도 모르고."},
	{"who": "", "text": "(편지) 환심단 처방은 지하 책장에 남겼다. 그러나 흑심단 만드는 책장 일부가 청나라 쪽으로 흘러간 걸 알았다."},
	{"who": "", "text": "청 약재와 섞이면 지금의 환심단으로는 되돌릴 수 없을 게다."},
	{"who": "", "text": "(편지) 이 서랍 바닥 밑, 한 겹 더 아래에 청으로 흘러간 책장의 나머지를 숨겨 두었다.\n청 상인들과 거래하던 백운 스승님께 보여 드려라. 스승님이라면 어떤 청 약재가 섞였을지 아실 게다."},
	{"who": "허 의원", "pic": "", "text": "(편지) 길에서 거둔 아이라 한 말, 평생 후회했다.\n너는 내 친구의 딸이고… 내 딸이다. 미안하다. 그리고 고맙다."},
	{"bg": "yakbang_calm", "who": "", "text": "{name|은} 서랍 바닥을 한 겹 더 들어 올렸다.\n가장자리가 검게 그을린, 반쯤 타 버린 처방 한 장이 나왔다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "(흑심단 처방… 불길 속에서 이것만 건지셨구나.)"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "…의원님.\n저도 이제 알아요. 화란에서 아이들을 살린 거… 어머니 아버지가 못다 한 일을 제가 이어 간 거였네요."},
	{"who": "", "text": "그때 약방 문이 벌컥 열렸다. 등불을 든 다래였다."},
	{"music": "darae_cheer", "who": "다래", "pose": "darae_adult", "text": "{name|아}, 아직 안 잤…\n…너 울었어? 무슨 일이야?"},
	{"who": "", "text": "{name|은} 편지를 보여 주었다. 다래는 '백운'이라는 이름에서 한참 눈을 떼지 못했다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "다래야. 나, 백운 할아버님을 찾아가 봐야겠어.\n청나라 약재가 섞인 독을 아시는 분은 그분뿐이래."},
	{"who": "다래", "pose": "darae_adult", "text": "…할아버지, 남쪽 섬에 유배 가신 지 삼 년째야.\n나… 한 번도 못 갔어. 무서워서. 미워서."},
	{"who": "다래", "pose": "darae_adult", "text": "그런데… 이번엔 나도 용기 내 볼게. 언제까지 피하기만 할 순 없잖아.\n{name|아}. …나도 같이 가도 돼?"},
	{"who": "{name}", "pose": "hero_adult", "text": "당연하지. 이번엔 혼자 두지 않는다고 했잖아."},
	{"who": "", "text": "【목표】\n다래와 함께 남쪽 바다를 건너\n백운이 유배된 섬의 초가까지 가라."},
]

const C10_EXILE := [
	{"bg": "exile_hut", "music": "lonely_night", "who": "", "text": "바닷가 언덕 위, 낡은 초가 한 채.\n싸리 울타리 안 작은 약초밭에서, 백발의 노인이 허리를 굽히고 있었다."},
	{"who": "백운", "pose": "baegun_exile", "text": "…다래냐.\n허허… 꿈인 줄 알았구나. 이 늙은이를 보러 올 줄은."},
	{"who": "다래", "pose": "darae_adult_cry", "text": "보러 온 거 아니야!\n할아버지 때문에… 할아버지가 판 약 때문에 사람들이 죽었어! 미쳐 갔다고!"},
	{"who": "다래", "pose": "darae_adult_cry", "text": "나는 그 사람들 약을 달이면서 매일 생각했어. 이건 우리 할아버지가 한 짓이다…\n…근데 왜, 왜 아직도 할아버지가 보고 싶은 건데!"},
	{"who": "백운", "pose": "baegun_exile", "text": "……."},
	{"who": "백운", "pose": "baegun_exile", "text": "변명은 않으마. 나는 셈을 했고, 그 셈 끝에 사람이 있다는 걸 잊었다.\n여기서 삼 년, 매일 그 얼굴들을 셌다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "선생님. 허 의원님의 편지와 처방 조각을 가져왔어요.\n청나라 약재가 섞인 흑심단의 독은 선생님만 아신다고."},
	{"who": "", "text": "{name|이} 반쯤 불탄 처방 조각을 내밀자, 백운의 손이 떨렸다.\n\"…허가 놈 글씨로구나.\" 그는 조각을 한참 들여다보더니, 방구석 낡은 약궤에서 얇은 서책 한 권을 꺼냈다."},
	{"who": "백운", "pose": "baegun_exile_cry", "text": "…허가 놈. 끝까지 나를 스승이라 부르는구나.\n청심보명단에 쓴 청나라 약재, 그 독을 푸는 법이다. 죄를 지은 손으로 배운 것이지."},
	{"who": "백운", "pose": "baegun_exile_cry", "text": "환심단에 용뇌(龍腦)를 더하거라.\n조선 땅에선 구하기 어렵고, 청 상선으로만 들어온다."},
	{"who": "백운", "pose": "baegun_exile_cry", "text": "다래야. 이것만은 네 손으로 받아 다오.\n내가 망친 것을 되돌리는 일에… 내 손녀의 손이 닿았으면 한다."},
	{"who": "다래", "pose": "darae_adult_cry", "text": "…바보 할아버지.\n이거 받는다고 용서하는 거 아니야. …내년에도, 그다음 해에도 와서 계속 혼낼 거야."},
	{"who": "백운", "pose": "baegun_exile_cry", "text": "허허… 그래. 그래 다오. 매해 혼나러, 이 늙은이가 살아 있으마."},
]

## 마포 나루: 등주 약재 상인에게 용뇌를 얻다
const C10_YONGNOE := [
	{"bg": "ferry", "music": "yakbang_day", "who": "", "text": "마포 나루. 붉은 돛을 단 청 상선 앞에서\n낯익은 사내가 짐을 부리고 있었다."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "아니, 또 만났구려! 등주에서 헤어진 지 얼마나 됐다고,\n한양에서 다 보는구먼."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "어르신…! 등주에서 뵙던…\n혹시, 용뇌 있으세요? 사람을 살릴 약에 꼭 필요해요."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "용뇌라… 청에서도 금값인 물건인데.\n마침 이번 배에 조금 실어 왔소."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "공짜로 주긴 아까운 물건이라…\n대신 내 부탁 하나만 들어주시오."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "이번엔 청에 진짜 고려 인삼을 들고 가고 싶소. 가짜 팔던 놈 눈을 누가 믿겠소.\n의원 양반이 골라 준 거라면 믿을 수 있지. 진짜 고려 인삼 다섯 뿌리만 구해 주시오."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "진짜 고려 인삼 다섯 뿌리요…\n마포 장터 약재전이라면 있을 거예요. 제가 골라 올게요."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "허허, 기다리겠소. 용뇌는 그때 내 드리리다."},
	{"who": "", "text": "【목표】\n마포 장터 약재전을 돌며 진짜 고려 인삼 다섯 뿌리를 구해\n청 상선으로 돌아와라."},
]

const C10_YONGNOE2 := [
	{"bg": "ferry", "music": "yakbang_day", "who": "", "text": "{name|이} 내민 인삼 다섯 뿌리를\n상인이 하나하나 이리저리 들여다보았다."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "다섯 뿌리 모두 잔뿌리 끝까지 멀쩡하고, 향이 코를 찌르는구먼.\n…이게 진짜지."},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "약속대로요. (상인이 작은 비단 봉지를 내밀었다)\n이 정도면 환약 몇 알, 탕약 며칠 치는 될 거요."},
	{"who": "", "text": "(용뇌 한 봉지를 얻었다)"},
	{"who": "약재 상인", "pose": "cheong_merchant", "text": "그런데 의원 양반, 요즘 조선 내의원 사람 하나가\n청나라 약재 중에 독한 것들만 골라 몰래 사 간다오. 마포 뒤쪽 창고를 빌려 쓴다던데… 조심하시오."},
	{"bg": "jumak_street", "music": "lonely_night", "who": "", "text": "그날부터 {name|은} 나루 앞 주막의 작은 방에 머물렀다.\n허 의원의 환심단 처방에 백운의 해독법대로 용뇌를 더해, 갈고 또 갈았다."},
	{"who": "", "text": "허 의원의 처방과 백운의 해독법이 한 알 안에서 섞였다.\n새 환심단 세 알. {name|은} 그것을 무명천에 싸서 품 깊숙이 넣었다."},
	{"who": "", "text": "밤마다 창 너머 마포 뒤쪽 창고에서 희미한 불빛이 켜졌다 꺼졌다.\n정 의관은 아직 저 어둠 어딘가에서 검은 약을 빚고 있었다."},
	{"who": "", "text": "닷새째, 보름날 저녁.\n어스름이 내린 주막 앞으로 윤도결이 걸어왔다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "약은 빚었느냐."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "네, 나리. 용뇌를 더한 새 환심단, 세 알 빚어 뒀어요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…좋다. 보름달이 뜨기 전에 창고를 친다.\n내 뒤에서 떨어지지 마라."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "네. 이번엔 끝까지 가요, 나리."},
	{"who": "", "text": "【목표】\n윤도결과 함께\n마포 나루 청 상인 창고까지 가라."},
]

const C10_PODO_RET := [
	{"bg": "podocheong", "who": "", "text": "포도청. 윤도결이 기다리고 있었다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "나리, 대비마마 약에 든 건 의원님의 흑심단만이 아니에요. 청나라 약재가 더해졌어요.\n그런 약재를 다룰 수 있는 사람은 궁 안에서도 몇 안 돼요."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "대비마마께 다시 약을 올려야 해요. 그런데 용뇌가 없으면…"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "지금 대비전은 정 의관이 틀어쥐고 있다. 다래와 한패라며 너도 들이지 말라더군.\n정 의관의 죄를 밝혀야 대비전 문이 열린다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…그리고 네 말이 맞다면 더 분명하군. 대비전 탕약이 지나간 곳은 단 하나, 내의원 약재 창고다.\n밤에 몰래 들어가 뒤진다. …정 의관, 그자가 오늘 유난히 서둘렀다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "{name}, 같이 가자.\n약재를 알아보는 건 너다."},
	{"bg": "palace_night", "music": "dread_shadow", "who": "", "text": "그날 밤, 인경이 울리고 궁궐의 불이 하나둘 꺼졌다.\n윤도결이 순찰 패를 내보이자, 서쪽 쪽문이 소리 없이 열렸다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "숙직 내관들은 순찰을 핑계로 다른 전각으로 돌려 놨다.\n오래는 못 간다. 날이 밝기 전에 나와야 한다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "…낮엔 어의라고 대문으로 드나들던 궁인데,\n이렇게 쪽문으로 숨어들게 될 줄은 몰랐어요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "지금은 어의가 아니라 정 의관이 들이지 말라는 사람이다.\n들키면 너도 다래 옆방 신세다. 내 뒤에서 떨어지지 마라."},
	{"who": "", "text": "회랑을 따라 몇 걸음 옮겼을 때, 윤도결이 손을 들어 {name|을} 멈춰 세웠다.\n내의원 쪽 처마 위로, 검은 그림자 몇이 소리 없이 움직이고 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…궁의 군사가 아니다. 복면을 썼군.\n내의원 창고 쪽으로 사람을 세워 둔 모양이다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "한밤에 약재 창고를 지키게 할 사람이라면…\n정 의관밖에 없겠죠."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "그만큼 숨길 게 있다는 뜻이에요.\n대비마마도, 다래도 이 밤이 지나기 전에 꼭 구해야 해요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "부딪치면 소리가 난다. 피할 수 있으면 피하고,\n막아서면 소리 지르기 전에 끝낸다. …가자."},
	{"who": "", "text": "【목표】\n윤도결과 함께 밤의 궁궐에 숨어들어\n내의원 약재 창고에서 흑심단의 단서를 찾아라."},
]

## 유배 섬을 떠나며
const C10_BACK := [
	{"bg": "ferry", "who": "", "text": "섬 나루를 떠나 뭍으로 건너가는 작은 배 위.\n다래는 백운의 서책을 꼭 끌어안고 있었다."},
	{"who": "다래", "pose": "darae_adult", "text": "…{name|아}, 우리 얼른 궁으로 돌아가자.\n대비마마 탕약, 며칠이나 다른 사람 손에 맡겨 뒀잖아."},
	{"who": "", "text": "【목표】\n다래와 함께\n궁으로 돌아가라."},
]

const C10_FALL := [
	{"bg": "daebi_room", "music": "dread_shadow", "who": "", "text": "섬에서 돌아온 이튿날 새벽. 대비전에 곡소리 같은 비명이 울렸다.\n대비마마가 탕약을 드신 뒤 쓰러지셨다는 것이었다."},
	{"who": "대비", "pose": "daebi_ill", "text": "…머리가… 머리 속에서 검은 것이 들끓는구나…"},
	{"who": "", "text": "대비전 안은 이미 허둥대는 내의원 의관들로 가득했다.\n그 가운데, 대비전 탕약 일을 함께 맡아 온 의관 정가가 약사발을 들고 서 있었다."},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "어의 나리, 오셨습니까! 마마께서 아침 탕약을 반쯤 드시고는 그대로…\n이 약사발 좀 보아 주십시오."},
	{"who": "", "text": "{name|은} 정 의관이 내민 약사발을 받아 들었다."},
	{"who": "", "text": "{name|은} 약사발 바닥에 남은 찌꺼기를 혀끝에 대 보았다.\n달콤한 감초 맛 뒤로… 비린 쇠 냄새. 잊을 수 없는 그 냄새였다."},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "(흑심단…! 의원님과 함께 사라진 줄 알았는데…)"},
	{"who": "", "text": "{name|은} 품에 지니고 있던 환심단 두 알 가운데 한 알,\n허 의원님을 되돌렸던 바로 그 약을 급히 달여 올렸다."},
	{"who": "", "text": "거칠던 숨이 조금 가라앉더니, 대비마마가 힘겹게 눈을 뜨셨다.\n하지만 눈빛은 아직 흐릿했다."},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "(반밖에 안 들어…! 의원님 때 흑심단이 아니야. 무언가 더 섞였어.\n…백운 선생님 말씀대로, 청나라 약재가 더해진 거야. 용뇌가 있어야 해.)"},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "마마, 내의원 의관 정가 아뢰옵니다. 송구하오나 이 탕약을 달인 자는 의녀 다래이옵니다.\n게다가 다래는 바로 어제, 청심보명단을 팔던 역적 백운을 만나고 왔다 하옵니다."},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "(정…? 이 목소리… 어디서 들었더라.\n…아니야, 내의원 의관이니 오가다 들었겠지.)"},
	{"who": "다래", "pose": "darae_adult_court_cry", "text": "아니야! 내가 그런 거 아니야!\n대비마마 약은 내가 밤새 지켜보며 달였어! 누가… 누가 넣은 거야!"},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "역적의 손녀가 역적의 약을 넣었사옵니다.\n이보다 분명한 일이 어디 있겠사옵니까."},
	{"who": "대비", "pose": "daebi_ill", "text": "…역적의… 손녀라…\n저 아이를… 당장… 옥에 가두어라…"},
	{"who": "", "text": "그 말을 끝으로 대비마마는 다시 정신을 잃으셨다."},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "들으셨지요? 마마의 명이시오.\n의금부는 무엇을 하는가! 당장 끌어내라!"},
	{"who": "", "text": "그때, 문 앞을 막아선 사람이 있었다. 포도대장 윤도결이었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "멈춰라. 마마의 명이니 옥에는 가두겠다.\n하지만 증거는 약사발 하나와, 할아버지가 누구냐는 것뿐이다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "3년 전 나도 빈 돈궤만 보고 {name|을} 쫓았다.\n같은 잘못은 두 번 하지 않는다."},
	{"music": "dread_shadow", "who": "윤도결", "pose": "jongsagwan", "text": "다래는 의금부 옥에 두되, 아무도 손대지 못하게 한다.\n증거가 나올 때까지 이 사건은 포도청이 맡는다."},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "…나리."},
	{"bg": "uigeumbu", "music": "lonely_night", "who": "", "text": "그날 밤, 의금부 옥사. 달빛이 창살 사이로 가늘게 떨어졌다."},
	{"who": "다래", "pose": "darae_prison", "text": "{name|아}… 나 정말 아니야.\n할아버지 일 때문에 다들 날 그렇게 볼 거라는 거, 알고 있었어. 그래도…"},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "알아. 나도 똑같이 쫓겨 봤잖아.\n그때 네가 고춧가루 한 줌으로 날 구해 줬지. 이번엔 내 차례야."},
	{"who": "다래", "pose": "darae_prison", "text": "…바보. 빨리 와. 여기 밥 진짜 맛없단 말이야."},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "다래야, 대비마마 약엔 용뇌가 있어야 해. 그런데 용뇌는 청에서도 금값이라 한양 약재전엔 없어.\n…그러니 먼저 누가 흑심단을 넣었는지부터 밝힐게."},
	{"who": "다래", "pose": "darae_prison", "text": "흑심단을 만든 사람을 쫓는다고? …위험해."},
	{"who": "{name}", "pose": "hero_adult_court_tense", "text": "혼자 무작정 뛰어들진 않을게. 날이 밝으면 포도청에 가서 나리께 도움을 청할 거야.\n금방 올게. 그때까지 대비마마 숨이 고르게 버텨 주시기만 하면 돼."},
	{"who": "", "text": "【목표】\n다래의 누명을 벗길 증거를 찾아\n새벽 포도청까지 가라."},
]

const C10_JEONG1_PRE := [
	{"bg": "naeuiwon", "music": "dread_shadow", "who": "", "text": "내의원 약재 창고. 등잔 하나만 깜박이는 어둠 속, 수백 칸 약장이 벽을 메우고 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…여기. 정 의관 이름이 붙은 서랍만 자물쇠가 새것이군."},
	{"who": "", "text": "서랍 안에는 검은 환약이 든 작은 병, 그리고 낯익은 필체의 찢어진 책장들.\n그 순간, 등 뒤에서 문이 닫혔다."},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "…역시 오셨군, 어의 나리. 냄새 하나는 잘 맡는구려.\n그 서랍에서 손 떼라."},
	{"who": "", "text": "윤도결이 말없이 {name}의 앞을 막아서며 환도 자루에 손을 얹었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "손을 떼야 할 쪽은 당신이다, 정 의관.\n한밤에 남의 서랍을 지키러 나온 걸 보니, 이 안에 든 게 퍽 소중한 모양이군."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "(허 의원님의 책장… '그거 좋군.'\n그 그믐밤, 소굴 안쪽 방에 앉아 있던 '정 나리'…!)"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "백운 할아버지한테서 그 책장을 산 사람이… 정 의관님이었군요."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "의원님 책장… 흑심단 만드는 법이에요. 왜 이게 정 의관님한테 있어요?\n왜 그랬어요. 대비마마께, 그리고 다래에게."},
	{"who": "정 의관", "pose": "jeong_uigwan_angry", "text": "왜냐고? 나는 서른 해를 내의원에서 약을 달였다! 그런데 어의 자리는\n왈패 소굴에서 굴러먹던 약방 계집아이가 차지했지."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그 계집아이가 역병 마을에서 사람을 살리는 동안,\n당신은 이 창고에서 무엇을 했지."},
	{"who": "정 의관", "pose": "jeong_uigwan_angry", "text": "게다가 그 동무라는 연줄 하나로,\n지리산 산골 계집까지 대비전 탕약을 달이더군!"},
	{"who": "정 의관", "pose": "jeong_uigwan_angry", "text": "역적의 손녀가 죄를 쓰면, 그 동무인 어의도 함께 물러나겠지.\n그러면 내의원은 다시 제자리를 찾는 게다!"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "고작 자리 하나 때문에 대비마마의 목숨을 걸고, 죄 없는 의녀를 옥에 넣었단 말이냐.\n…자백은 그걸로 충분하다."},
	{"who": "정 의관", "pose": "jeong_uigwan_angry", "text": "허가 놈이 남긴 흑심단 비방, 나는 진작 손에 넣어 이 한양에서 빚어 왔지.\n거기에 청에서 들여온 독한 약재 몇 가지를 더했다. 허가 놈 것보다 훨씬 진하게!"},
	{"who": "", "text": "정 의관이 검은 환약을 한 움큼 삼켰다.\n관복이 먹물처럼 검게 물들고, 두 눈이 붉게 번뜩였다."},
	{"who": "정 의관", "pose": "jeong_shadow", "text": "흐흐흐… 냄새가 나는구나. 허가 놈이 거둔 계집아이.\n허가 놈이 남긴 밤을, 내가 이어 주마!"},
	{"who": "윤도결", "pose": "jongsagwan", "text": "물러서라, {name}! 저건 사람이 아니다!"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "아니에요, 나리. 저 약은 제가 알아요.\n의원님을 되돌렸던 것처럼, 저 사람도 멈춰 세울 수 있어요."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "(그 웃음… 그날 밤 약방의 검은 사내와 똑같아.)\n…이번엔 도망치지 않아요. 여기서 끝내요!"},
]

const C10_JEONG1_POST := [
	{"bg": "naeuiwon", "music": "dread_shadow", "who": "정 의관", "pose": "jeong_shadow", "text": "크윽…!"},
	{"who": "", "text": "정 의관이 무릎을 꿇었다.\n{name|은} 품에서 무명천을 풀어, 마지막 남은 환심단 한 알을 꺼냈다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "의원님의 약이에요.\n…삼켜요!"},
	{"who": "", "text": "환심단이 목을 넘어가자, 정 의관을 덮던 검은 연기가 절반쯤 걷혔다.\n붉게 번뜩이던 눈빛도 반쯤 흐려졌다. …그러나 거기까지였다."},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "…이, 이건…\n허가의…"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "(반밖에 안 들어…!\n대비마마 때랑 똑같아. 의원님 약만으로는 안 돼.)"},
	{"who": "", "text": "그 틈에 정 의관은 떨리는 손으로 소매 속 검은 환약을 한 움큼 털어 넣었다.\n걷히던 연기가 다시 거세게 피어올랐다."},
	{"who": "정 의관", "pose": "jeong_shadow", "text": "흐흐… 반쪽짜리 약으로 나를 되돌리겠다고? 허가 놈의 약으론 어림없다.\n네가 한 알을 먹이면, 나는 열 알을 삼키면 그만이지!"},
	{"who": "", "text": "정 의관은 검은 연기를 휘감은 채 창살을 부수고 어둠 속으로 사라졌다.\n윤도결이 뒤쫓았지만, 담장 너머로 그림자조차 남지 않았다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "…놓쳤다. 저건 사람의 걸음이 아니군."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "(용뇌를 더한 환심단이 있어야 해. 그리고 저 사람이 더 삼킬 흑심단을 끊어 내야 해.\n…그래야 끝까지 들어.)"},
]

const C10_CLUE := [
	{"bg": "naeuiwon", "music": "dread_shadow", "who": "", "text": "정 의관이 버리고 간 서랍에는 장부 한 권이 남아 있었다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "'마포 나루, 청 상인에게서 약재 값 은 백 냥'.\n흑심단에 더할 청나라 약재를 이자가 몰래 사들인 기록이다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "그리고 마지막 줄… '보름날 밤, 마포 창고에서 남은 흑심단을 모두 빚는다.'\n보름은 닷새 뒤다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "마포 나루에 청 상선이 들어와 있다는 거예요…!\n그럼 용뇌도 거기서 구할 수 있어요."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "흑심단이 남아 있는 한, 환심단을 먹여도 또 삼켜 버릴 거예요.\n의원님이 만드신 검은 것은… 이번엔 제 손으로 끝낼 거예요."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "장부와 흑심단 병은 포졸을 시켜 서휘에게 보낸다.\n증거가 사라지면 다래의 누명도 못 벗긴다."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "포졸을 풀면 소문이 먼저 마포에 닿는다. 그자가 눈치채고 달아나면 끝이다.\n보름날 밤엔 너와 나, 둘이서만 간다. {name}, 너는 그 전에 용뇌를 구해 새 약을 빚어 두어라."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "네, 나리. 보름 전까지 꼭 빚어 둘게요."},
	{"who": "", "text": "【목표】\n홀로 마포 나루로 가서\n청 상선을 찾아 용뇌를 구하라."},
]

const C10_JEONG_PRE := [
	{"bg": "mapo_warehouse", "music": "dread_shadow", "who": "", "text": "청나라 글씨가 적힌 약재 궤짝이 쌓인 창고 안쪽.\n검게 그을린 약솥과 빚다 만 검은 환약들이 바닥에 널려 있었다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "여기서 흑심단을 빚었던 거야…!"},
	{"who": "정 의관", "pose": "jeong_shadow", "text": "흐흐흐… 또 왔느냐, 어의 나리. 오늘도 포도대장을 달고 왔구나.\n남은 흑심단은 전부 내 배 속에 넣었다. 이번엔 끝장을 내주마!"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "이번엔 달라요. 의원님의 약과, 백운 선생님의 해독법이 다 여기 있어요.\n나리, 마지막이에요!"},
]

const C10_JEONG_POST := [
	{"bg": "mapo_warehouse", "music": "sad_farewell", "who": "정 의관", "pose": "jeong_shadow", "text": "크으윽…! 아직… 아직 끝나지 않았다…!"},
	{"who": "", "text": "{name|은} 품에서 무명천에 싼 환약 한 알을 꺼냈다.\n마포 나루 주막에서 용뇌를 더해 미리 빚어 둔 새 환심단이었다."},
	{"who": "", "text": "{name|은} 무릎 꿇은 정 의관의 입에 새 환심단을 밀어 넣었다."},
	{"who": "정 의관", "pose": "jeong_shadow", "text": "크윽…! 이, 이건…! 안 돼… 힘이… 빠져나간다…"},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "이번엔 용뇌가 들었어요. 남은 흑심단도 방금 다 삼켰다고 하셨죠.\n이제 더 삼킬 것도 없어요."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "떼어 낸 검은 것은 사라지지 않아요. 더 큰 미움이 되어 돌아올 뿐.\n그러니까… 돌려놓는 거예요. 원래 있던 자리로."},
	{"who": "", "text": "검은 연기가 모두 걷히자, 정 의관은\n힘이 다 빠진 듯 바닥에 털썩 주저앉았다."},
	{"who": "정 의관", "pose": "jeong_uigwan", "text": "…서른 해. 나도 처음엔… 아픈 사람을 살리고 싶어서 의관이 되었는데.\n언제부터 남의 자리만 시샘하게 됐을까."},
	{"who": "윤도결", "pose": "jongsagwan", "text": "장부, 책장, 흑심단 병, 그리고 지금 네 입으로 한 말.\n이제야 증거가 말하는군. 포도대장 윤도결이다. 정 의관, 너를 포박한다."},
	{"who": "", "text": "윤도결이 포승줄을 단단히 감았다.\n다래의 누명을 벗길 증거도, 진짜 죄인도 이제 모두 그의 손에 있었다."},
]

## 정 의관 사건 뒤 · 혼례 전: 결혼 상대 고르기 (마음 점수 없이 이 선택 하나로 정해진다)
const C10_CHOICE := [
	{"bg": "yakbang_calm", "music": "heart_flutter", "who": "", "text": "대비마마가 자리에서 일어나신 그날 밤.\n문 닫은 약방 마당으로, 두 사람이 차례로 찾아왔다."},
	{"who": "서휘", "pose": "seohwi", "text": "{name}. 오래전부터 하려던 말이 있다. 이제야 하겠다."},
	{"who": "서휘", "pose": "seohwi", "text": "평생 네 곁에 머물게 해 다오.\n떠돌기만 하던 놈이, 처음으로 머물고 싶은 곳이 생겼다."},
	{"who": "", "text": "그때, 대문께에서 헛기침 소리가 났다. 윤도결이었다."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "…서휘가 먼저 왔군. 그래도 이번엔 끝까지 말하겠다.\n그날 결전 전에, 끝내 삼켰던 말이다."},
	{"who": "윤도결", "pose": "jongsagwan_blush", "text": "증거 없이 너를 쫓던 그 새벽부터, 너만 보면 심장이 시끄러웠다.\n물에서 너를 건진 날도, 네가 바다를 건너간 날도."},
	{"who": "윤도결", "pose": "jongsagwan_smile", "text": "{name}. 내 곁에 있어 다오.\n이번엔 쫓지 않고, 나란히 걷겠다."},
	{"who": "{name}", "pose": "hero_adult_tense", "text": "(두 사람 모두… 내 목숨을 몇 번이나 구해 준 사람들.\n그리고 내 마음이 향하는 곳은…)",
		"choices": [{"text": "서휘의 손을 잡는다", "set": "wed_seohwi"}, {"text": "윤도결의 손을 잡는다", "set": "wed_dogyeol"}]},
	{"if": "wed_seohwi", "who": "{name}", "pose": "hero_adult", "text": "서휘. 이번엔 내가 붙잡을게요.\n다시는 혼자 떠돌지 마요."},
	{"if": "wed_seohwi", "who": "서휘", "pose": "seohwi", "text": "…그래. 이제 여기가, 내가 돌아올 곳이다."},
	{"if": "wed_seohwi", "who": "윤도결", "pose": "jongsagwan_blush", "text": "…하. 결국 그 푸른 눈이군.\n축하한다. 진심이다. …조금, 아니 아주 많이 아까울 뿐이다."},
	{"if": "wed_seohwi", "who": "서휘", "pose": "seohwi", "text": "고맙소, 포도대장 나리. 그대가 지켜 준 덕에 이 사람이 여기 있지."},
	{"if": "wed_seohwi", "who": "윤도결", "pose": "jongsagwan", "text": "서휘. 그 사람을 잘 부탁한다.\n내가 지켜 주고 싶었지만… 그 사람이 고른 건 너다."},
	{"if": "wed_dogyeol", "who": "{name}", "pose": "hero_adult", "text": "나리. 이번엔 제가 나리를 쫓아갈게요.\n…도망가지 마세요."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "…도망은 네 특기였지.\n이번엔 내가 잡혔구나."},
	{"if": "wed_dogyeol", "who": "서휘", "pose": "seohwi", "text": "…역시, 그렇게 되는군.\n괜찮다. 돌아올 곳은 이미 찾았으니까. 이번엔 친구로 곁에 있겠다."},
	{"if": "wed_dogyeol", "who": "서휘", "pose": "seohwi", "text": "포도대장 나리. 그 사람 울리면,\n다래 고춧가루보다 매운 걸 보게 될 거다."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan", "text": "…명심하지. 평생."},
]

## 혼례 뒤 추억 길 (고른 사람에 따라)
const C10_WED := [
	{"ifnot": "wed_dogyeol", "bg": "wedding", "who": "", "text": "그해 가을, 허 의원의 옛 약방 마당에서 혼례가 열렸다.\n다래는 하루 종일 울다 웃다 했고, 윤도결은 맨 앞자리에서 끝까지 박수를 쳤다."},
	{"if": "wed_dogyeol", "bg": "wedding_dogyeol", "who": "", "text": "그해 가을, 허 의원의 옛 약방 마당에서 혼례가 열렸다.\n다래는 하루 종일 울다 웃다 했고, 서휘는 맨 앞자리에서 끝까지 박수를 쳤다."},
	{"if": "wed_dogyeol", "who": "", "text": "엄하기로 이름난 포도대장은, 혼례 내내 귀까지 붉었다."},
	{"who": "", "text": "마당 한쪽에서는 짐꾼 차림의 청안파 아이들이 잔칫상을 나르며 목청껏 축하를 외쳤다."},
	{"ifnot": "wed_dogyeol", "who": "밤톨", "pose": "bamtol_happy", "text": "형님! 형수님! 이제 진짜 형수님이라고 불러도 되죠?!\n…형님 장가가는 날을 다 보네. 흐엉…"},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pose": "seohwi", "text": "…울지 말라고 했지. 오늘은 웃어라, 밤톨아."},
	{"if": "wed_dogyeol", "who": "밤톨", "pose": "bamtol_happy", "text": "꼬마 의원, 축하해!\n포도대장 나리, 우리 꼬마 의원 울리면 청안파가 가만 안 있어요!"},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "…명심하마."},
	{"ifnot": "wed_dogyeol", "bg": "jangteo", "who": "", "text": "혼례 이튿날 아침. 서휘가 {name}의 손을 잡았다."},
	{"ifnot": "wed_dogyeol", "who": "서휘", "pose": "seohwi", "text": "우리가 처음 만난 길을, 다시 걸어 보자.\n그때는 서로 주먹을 겨눴지만, 이번엔 나란히."},
	{"ifnot": "wed_dogyeol", "who": "", "text": "【목표】\n서휘와 함께 추억이 깃든 한양 길을 걸어\n남산 아래 새 보금자리까지 가라."},
	{"if": "wed_dogyeol", "bg": "jangteo", "who": "", "text": "혼례 이튿날 아침. 윤도결이 {name}의 손을 잡았다."},
	{"if": "wed_dogyeol", "who": "윤도결", "pose": "jongsagwan_smile", "text": "우리가 처음 만난 길을 다시 걸어 보지 않겠느냐.\n그때는 내가 너를 쫓았지만, 이번엔 나란히."},
	{"if": "wed_dogyeol", "who": "", "text": "【목표】\n윤도결과 함께 추억이 깃든 한양 길을 걸어\n남산 아래 새 보금자리까지 가라."},
]

const C10_CURE := [
	{"bg": "uigeumbu", "music": "darae_cheer", "who": "", "text": "이튿날 아침, 의금부 옥사의 문이 열렸다."},
	{"who": "다래", "pose": "darae_prison", "text": "…{name|아}? 끝났어? 진짜?"},
	{"who": "{name}", "pose": "hero_adult_court", "text": "응. 끝났어. 늦어서 미안해. …밥 진짜 맛없었지?"},
	{"who": "다래", "pose": "darae_prison", "text": "바보야아…! 진짜, 진짜 맛없었단 말이야…!\n…고마워. 와 줘서."},
	{"bg": "daebi_room", "music": "palace", "who": "", "text": "대비전. {name|과} 다래가 용뇌를 더한 새 환심단으로 달인 탕약을 드신 지 사흘.\n대비마마의 얼굴에 다시 혈색이 돌았다."},
	{"who": "대비", "pose": "daebi_smile", "text": "어의, 그리고 의녀 다래. 그대들 덕에 이 늙은이가 다시 아침 볕을 보는구나."},
	{"who": "대비", "pose": "daebi_smile", "text": "…다래야, 정신이 흐린 중에 내가 너를 옥에 가두라 하였다지.\n죄 없는 아이를 그리 모질게 대했구나. 미안하다."},
	{"who": "대비", "pose": "daebi_smile", "text": "그런데도 원망 한마디 않았다지. …고맙다."},
	{"who": "다래", "pose": "darae_court", "text": "화, 황공하옵니다, 마마!\n…원망은 했사옵니다. 밥이 너무 맛없어서요."},
	{"who": "대비", "pose": "daebi_smile", "text": "호호호… 그래, 그래. 오늘 수라는 그대들과 함께 들어야겠구나."},
	{"who": "", "text": "그날 낮, 대비전에 열두 첩 수라상이 차려졌다.\n윤기 흐르는 흰 쌀밥과 맑은 장국, 갈비찜과 신선로,\n갖은 전과 나물, 그리고 상 한가운데 수북이 쌓인 약과와 다식."},
	{"who": "대비", "pose": "daebi_smile", "text": "옥사 밥이 그리 맛없었다니, 오늘은 실컷 들거라."},
	{"who": "다래", "pose": "darae_court", "text": "마, 마마…! (다래가 약과를 한입 베어 물더니 눈물을 글썽였다.)\n…맛있어요. 정말, 정말 맛있어요."},
	{"who": "{name}", "pose": "hero_adult_court", "text": "(다래가 다시 웃는다. …이걸로 됐어.)"},
	{"who": "대비", "pose": "daebi_smile", "text": "{name|아}, 그대도 들거라.\n동무의 누명을 벗기려 마포 나루까지 내달렸다지."},
	{"who": "대비", "pose": "daebi_smile", "text": "다래야, 좋은 동무를 두었구나.\n제 일처럼 발 벗고 나서 주는 동무는, 평생을 살아도 얻기 어려운 법이니라."},
	{"who": "다래", "pose": "darae_court", "text": "…네, 마마. 저도 알아요.\n제가 살면서 제일 잘한 일이, 얘랑 동무 된 거예요."},
	{"who": "{name}", "pose": "hero_adult_court", "text": "…저도 그래요, 마마.\n다래가 곁에 있어 줘서, 여기까지 올 수 있었어요."},
	{"who": "", "text": "대비마마가 두 사람을 번갈아 바라보며, 흡족한 듯 천천히 고개를 끄덕였다."},
	{"who": "", "text": "수라상을 물릴 무렵, 내관 하나가 종종걸음으로 대비전에 들었다."},
	{"who": "내관", "text": "어의 나리, 의녀 다래. 전하께서 강녕전으로 드시랍니다."},
	{"who": "대비", "pose": "daebi_smile", "text": "주상이 기다리겠구나. 어서 가 보거라."},
	{"bg": "gangnyeong", "who": "임금", "pose": "king", "text": "어의 {name}, 의녀 다래, 포도대장 윤도결, 그리고 부장 서휘.\n그대들이 아니었으면 과인은 어머니를 잃고, 죄 없는 자를 벌할 뻔하였다."},
	{"who": "임금", "pose": "king", "text": "의녀 다래의 누명은 깨끗이 씻겼느니라.\n오늘부터 다시 내의원으로 돌아와, 어의와 함께 궁 안의 약을 돌보라."},
	{"who": "다래", "pose": "darae_court", "text": "화, 황공하옵니다, 전하!\n{name|아}, 들었어? 우리 또 같이 약 달일 수 있어! 할아버지한테 편지 써야겠다!"},
	{"who": "{name}", "pose": "hero_adult_court", "text": "(아버지, 어머니, 그리고 의원님.\n떼어 낸 검은 것은 이제 어디로도 가지 않아요. 우리가 되돌렸으니까.)"},
]
