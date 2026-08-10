from contextlib import suppress
from path import Path

base_path = Path(
    "E:\\Program Files\\Steam\\steamapps\\common\\Sid Meier's Civilization VI"
)


def find_event_in_base_files(event_name):
    for file in base_path.walkfiles("*.lua"):
        file_name_printed = False
        with suppress(Exception):
            with file.open(encoding="utf-8") as open_file:
                contents = open_file.read()
            for line in contents.splitlines():
                if event_name in line:
                    if not file_name_printed:
                        print(file.replace(base_path, ""))
                        file_name_printed = True
                    print(f"    {line}")


if __name__ == "__main__":
    find_event_in_base_files(".DiplomacyMeet.Add")
