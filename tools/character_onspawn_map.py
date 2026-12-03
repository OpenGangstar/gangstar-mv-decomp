"""Closed sole-input map ownership for the OnSpawn normal experiment.

No linker runs here. This zero-credit map evidence does not register a caller,
prove complete context, or replace original-object/linked-byte validation.
"""

import hashlib
import re

from .local_string_map import MapProvenance, _block


PROFILE = "miami-character-onspawn-v1"
INPUT_OBJECT = "character-onspawn.o"
SELECTED = "_ZN9Character7OnSpawnEv"
INPUT = ".text." + SELECTED
OUTPUT = ".character_onspawn"


def validate_map(map_bytes):
    """Require canonical basename/CWD ownership of all selected 152 bytes."""
    if type(map_bytes) is not bytes:
        raise ValueError("OnSpawn map requires original bytes")
    try:
        text = map_bytes.decode("utf-8")
    except UnicodeDecodeError as error:
        raise ValueError("OnSpawn map is not UTF-8") from error
    if "\0" in text or text.count("Linker script and memory map") != 1:
        raise ValueError("OnSpawn map marker is missing or ambiguous")
    lines = text.splitlines()
    headers = [index for index, line in enumerate(lines)
               if re.match(re.escape(OUTPUT) + r"(?:\s|$)", line)]
    if len(headers) != 1:
        raise ValueError("OnSpawn map requires one selected output")
    selector = INPUT_OBJECT + "(" + INPUT + ")"
    if sum(line.strip() == selector for line in lines) != 1:
        raise ValueError("OnSpawn map input selector must be unique")
    contribution = _block(lines, headers[0], OUTPUT, INPUT, 0x31067c, 152,
                          input_object=INPUT_OBJECT, code_output=OUTPUT,
                          filename_output=".dynamic", demangled="Character::OnSpawn()")
    occurrences = [line for line in lines if line.strip() == selector
                   or re.match(re.escape(INPUT) + r"(?:\s|$)", line.lstrip())]
    if len(occurrences) != 2:
        raise ValueError("OnSpawn selected input appears outside its sole contribution")
    return MapProvenance(1, PROFILE, hashlib.sha256(map_bytes).hexdigest(),
                         INPUT_OBJECT, (contribution,))
