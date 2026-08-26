import json
from path import Path

base_path = Path(
    "C:\\Users\\Stephen A Toon\\AppData\\Local\\Firaxis Games\\"
    "Sid Meier's Civilization VI\\Civ6LogBackups"
)
copy_path = Path(__file__).parent / "Civ6LogBackups"
data_path = Path(__file__).parent / "data.json"


def clean_entries_in_base_files():
    with data_path.open() as open_file:
        data = json.load(open_file)
    for file in base_path.files("*.log"):
        new_file = copy_path / file.name
        if not new_file.is_file():
            file.copy(new_file)
        new_contents = []
        with file.open(encoding="utf-8") as open_file:
            original_contents = open_file.readlines()
        for line in original_contents:
            if line.startswith("Runtime Error:"):
                new_contents.append(line)
            if not line.startswith("EventTesting"):
                continue
            if "===" in line:
                continue
            if "[" in line and "] " in line:
                line_start = line.split("[", 1)[0]
                line_end = line.split("] ", 1)[1]
                parsed_line = line_start + line_end
            else:
                parsed_line = line
            event_group, event_info, _, __, arguments = parsed_line.split(": ", 4)
            event_type, event_name = event_info.split(".")
            if event_name not in data.get(event_group, {}).get(event_type, {}):
                new_contents.append(line)
        with file.open("w") as open_file:
            open_file.writelines(new_contents)

if __name__ == "__main__":
    clean_entries_in_base_files()
