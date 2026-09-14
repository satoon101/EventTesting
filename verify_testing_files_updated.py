import json
from path import Path

base_path = Path(__file__).parent
data_path = base_path / "data.json"
gameplay_path = base_path / "scripts" / "Gameplay" / "EventTesting.lua"
ui_path = base_path / "scripts" / "UI" / "EventTesting_UI_Interface.lua"

excluded_events = []


def verify_testing_files_updated():
    with data_path.open() as open_file:
        data = json.load(open_file)

    with gameplay_path.open() as open_file:
        gameplay_contents = open_file.read()

    with ui_path.open() as open_file:
        ui_contents = open_file.read()

    for k1, v1 in data.items():
        contents = gameplay_contents if k1 == "EventTesting" else ui_contents
        for k2, v2 in v1.items():
            for k3 in v2.keys():
                if k3 in excluded_events:
                    continue
                if f"{k2}.{k3}.Add(" in contents:
                    print(f"{k1} -> {k2}.{k3}")


if __name__ == "__main__":
    verify_testing_files_updated()
