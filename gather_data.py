import json
from collections import defaultdict
from time import time
from path import Path

base_path = Path(
    "C:\\Users\\Stephen A Toon\\AppData\\Local\\Firaxis Games\\"
    "Sid Meier's Civilization VI\\Civ6LogBackups"
)
data_path = Path(__file__).parent / "found_data.json"

data = defaultdict(
    lambda: defaultdict(
        lambda: defaultdict(
            lambda: defaultdict(int)
        )
    )
)


def gather_data(refresh_data=False):
    global data
    if refresh_data or not data_path.is_file():
        refresh_all_data()
    else:
        with data_path.open() as open_file:
            data = json.load(open_file)


def refresh_all_data():
    for file in base_path.files("*.log"):
        with file.open() as open_file:
            contents = open_file.read()
        for line in contents.splitlines():
            if not line.startswith("EventTesting"):
                continue
            if "===" in line:
                continue
            if "[" in line and "] " in line:
                line_start = line.split("[", 1)[0]
                line_end = line.split("] ", 1)[1]
                line = line_start + line_end
            event_group, event_info, _, __, arguments = line.split(": ", 4)
            event_type, event_name = event_info.split(".")
            data[event_group][event_type][event_name][arguments] += 1
    with data_path.open("w") as open_file:
        json.dump(data, open_file, indent=2)


#EventTesting: LuaEvents.NewGameInitialized: Turn: 1, Arguments: None given
#EventTesting: [13:42:21] LuaEvents.NewGameInitialized: Turn: 1, Arguments: None given


def test_data(refresh_data=False):
    exclude_list = [
        "CityAddedToMap",
    ]
    if refresh_data:
        expose_data = defaultdict(list)
        for k1, v1 in data.items():
            for k2, v2 in sorted(v1.items()):
                for k3, v3 in sorted(v2.items()):
                    if k3 in exclude_list:
                        continue
                    count = sum(v3.values())
                    expose_data[len(v3)].append(
                        f"{k1} -> {k2} -> {k3} ({count})"
                    )
        n = 0
        for k, v in sorted(expose_data.items(), reverse=True):
            for i in v:
                if n < 20:
                    print(f"{k}: {i}")
                n += 1
    else:
        for i, (k, v) in enumerate(
            data["EventTesting"]["Events"]["DiplomacyMeetMajors"].items()
        ):
            # if ", 7: 0" in k:
            #     continue
            if i < 20:
                print(k)
                # print(f"{v} -> {k}")


if __name__ == "__main__":
    # refresh = False
    refresh = True
    start = time()
    gather_data(refresh)
    end = time()
    print(f"Total time: {end - start} seconds")
    test_data(refresh)

"""
2323: EventTesting -> GameEvents -> BuildingConstructed (2605)
1371: EventTesting -> GameEvents -> OnDistrictConstructed (1552)
1084: EventTesting_UI_Interface -> LuaEvents -> StrategicView_MapPlacement_AddDistrictPlacementShadowHexes (1099)
1041: EventTesting_UI_Interface -> LuaEvents -> OnRaisePopupInGame (1054)
1007: EventTesting -> Events -> UnitCommandStarted (1441)
1001: EventTesting_UI_Interface -> Events -> UnitCommandStarted (1425)
975: EventTesting -> Events -> ResearchCompleted (2345)
975: EventTesting_UI_Interface -> Events -> ResearchCompleted (2330)
959: EventTesting -> Events -> RandomEventOccurred (1020)
954: EventTesting_UI_Interface -> Events -> RandomEventOccurred (1016)
785: EventTesting -> Events -> FeatureRemovedFromMap (1365)
783: EventTesting -> Events -> UnitEmbarkedStateChanged (1548)
782: EventTesting_UI_Interface -> Events -> FeatureRemovedFromMap (1362)
779: EventTesting_UI_Interface -> Events -> UnitEmbarkedStateChanged (1545)
769: EventTesting -> Events -> UnitAbilityLost (1020)
766: EventTesting_UI_Interface -> Events -> UnitAbilityLost (1013)
757: EventTesting -> Events -> NaturalWonderRevealed (917)
757: EventTesting_UI_Interface -> Events -> NaturalWonderRevealed (917)
693: EventTesting -> GameEvents -> OnCivicCulturevated (1930)
660: EventTesting -> Events -> CivicCompleted (1846)
"""
