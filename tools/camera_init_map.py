"""Closed map ownership proof for the Camera initialization selected96-byte input.

Reuse the existing GNU ld 2.19 input/output row parser. No linker or byte
transformation runs here, and the map grants no independent game credit.
"""

import hashlib
import re

from .local_string_map import MapProvenance, _block


PROFILE = "miami-camera-init-v1"
INPUT_OBJECT = "camera-init.o"
SELECTED = "_ZN6Camera4initEP11LevelObjecti"
OUTPUT = ".camera_init"
INPUT = ".text." + SELECTED


def validate_map(map_bytes):
    if type(map_bytes) is not bytes:
        raise ValueError("Camera initialization map requires original bytes")
    try:
        text = map_bytes.decode("utf-8")
    except UnicodeDecodeError as error:
        raise ValueError("Camera initialization map is not UTF-8") from error
    if "\0" in text or text.count("Linker script and memory map") != 1:
        raise ValueError("Camera initialization map marker is missing or ambiguous")
    lines = text.splitlines()
    headers = [index for index, line in enumerate(lines)
               if re.match(re.escape(OUTPUT) + r"(?:\s|$)", line)]
    if len(headers) != 1:
        raise ValueError("Camera initialization map requires one selected output")
    selector = INPUT_OBJECT + "(" + INPUT + ")"
    if sum(line.strip() == selector for line in lines) != 1:
        raise ValueError("Camera initialization input selector must be unique")
    contribution = _block(lines, headers[0], OUTPUT, INPUT, 0x350074, 96,
                          input_object=INPUT_OBJECT, code_output=OUTPUT,
                          filename_output=".dynamic", demangled="Camera::init(LevelObject*, int)")
    # The selected section may occur only in its selector and sole contribution,
    # which may be an inline or continued GNU ld row. A second output placement
    # or discarded copy is not evidence of unique input ownership.
    occurrences = [line for line in lines if line.strip() == selector
                   or re.match(re.escape(INPUT) + r"(?:\s|$)", line.lstrip())]
    if len(occurrences) != 2:
        raise ValueError("Camera initialization selected input appears outside its one contribution")
    return MapProvenance(1, PROFILE, hashlib.sha256(map_bytes).hexdigest(),
                         INPUT_OBJECT, (contribution,))
