"""Closed map ownership proof for the singleton's selected twenty-byte input.

Only the GNU ld 2.19 input/output row forms parsed below are supported. No
linker or byte transformation runs here, and the map grants no independent
game credit.
"""

from dataclasses import dataclass
import hashlib
import re


PROFILE = "miami-application-instance-v1"
INPUT_OBJECT = "application-instance.o"
SELECTED = "_ZN11Application11GetInstanceEv"
OUTPUT = ".application_instance"
INPUT = ".text." + SELECTED
HEX = r"0x[0-9a-fA-F]+"


@dataclass(frozen=True)
class SectionContribution:
    output_section: str
    output_address: int
    output_size: int
    input_object: str
    input_section: str
    input_address: int
    input_size: int
    selector: str


@dataclass(frozen=True)
class ZeroCredit:
    code_bytes: int = 0
    data_bytes: int = 0
    complete_units: int = 0


@dataclass(frozen=True)
class MapProvenance:
    schema_version: int
    profile: str
    map_sha256: str
    input_object: str
    sections: tuple[SectionContribution, ...]
    credit: ZeroCredit = ZeroCredit()


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _block(lines, index, output, input_section, address, size, *, input_object,
           code_output, filename_output, demangled):
    header = re.fullmatch(re.escape(output) + rf"(?:\s+({HEX})\s+({HEX}))?\s*", lines[index])
    _require(header is not None, "unknown selected output header shape")
    cursor = index + 1
    if header.group(1) is None:
        _require(cursor < len(lines), "missing continued output extent")
        extent = re.fullmatch(rf"\s+({HEX})\s+({HEX})\s*", lines[cursor])
        _require(extent is not None, "unknown continued output extent")
        cursor += 1
    else:
        extent = header
    _require((int(extent.group(1), 16), int(extent.group(2), 16)) == (address, size),
             "selected output address or extent differs")
    selector = input_object + "(" + input_section + ")"
    selector_count = contribution_count = symbol_count = 0
    pending = False
    while cursor < len(lines):
        line = lines[cursor]
        if line and not line[0].isspace():
            following = filename_output if output == code_output else ".dynamic"
            _require(re.match(re.escape(following) + r"(?:\s|$)", line) is not None,
                     "unknown selected block transition")
            break
        cursor += 1
        if not line.strip():
            _require(not pending, "blank gap inside continued input contribution")
            continue
        if pending:
            contribution = re.fullmatch(rf"\s+({HEX})\s+({HEX})\s+(\S+)\s*", line)
            _require(contribution is not None, "unknown continued input contribution")
            pending = False
        elif line.strip() == selector:
            selector_count += 1
            _require(selector_count == 1 and contribution_count == 0,
                     "duplicate or misplaced selected input selector")
            continue
        elif line.strip() == input_section:
            _require(selector_count == 1 and contribution_count == 0,
                     "duplicate or unselected input contribution")
            pending = True
            continue
        else:
            contribution = re.fullmatch(re.escape(" " + input_section)
                + rf"\s+({HEX})\s+({HEX})\s+(\S+)\s*", line)
            if contribution is None:
                # GNU ld emits the one demangled public symbol on a separate
                # line; a retained temporary label may similarly be present.
                label = demangled if output == code_output else ".LC0"
                match = re.fullmatch(rf"\s+({HEX})\s+" + re.escape(label) + r"\s*", line)
                _require(match is not None and int(match.group(1), 16) == address
                         and contribution_count == 1 and symbol_count == 0,
                         "unknown map row, fill, gap or extra contributor")
                symbol_count += 1
                continue
        _require(selector_count == 1 and contribution_count == 0
                 and (int(contribution.group(1), 16), int(contribution.group(2), 16),
                      contribution.group(3)) == (address, size, input_object),
                 "selected input identity, address or complete extent differs")
        contribution_count += 1
    _require(not pending and selector_count == 1 and contribution_count == 1
             and (output != code_output or symbol_count == 1),
             "incomplete selected output ownership proof")
    return SectionContribution(output, address, size, input_object, input_section,
                               address, size, selector)


def validate_map(map_bytes):
    if type(map_bytes) is not bytes:
        raise ValueError("singleton map requires original bytes")
    try:
        text = map_bytes.decode("utf-8")
    except UnicodeDecodeError as error:
        raise ValueError("singleton map is not UTF-8") from error
    if "\0" in text or text.count("Linker script and memory map") != 1:
        raise ValueError("singleton map marker is missing or ambiguous")
    lines = text.splitlines()
    headers = [index for index, line in enumerate(lines)
               if re.match(re.escape(OUTPUT) + r"(?:\s|$)", line)]
    if len(headers) != 1:
        raise ValueError("singleton map requires one selected output")
    selector = INPUT_OBJECT + "(" + INPUT + ")"
    if sum(line.strip() == selector for line in lines) != 1:
        raise ValueError("singleton input selector must be unique")
    contribution = _block(lines, headers[0], OUTPUT, INPUT, 0x282408, 20,
                          input_object=INPUT_OBJECT, code_output=OUTPUT,
                          filename_output=".dynamic", demangled="Application::GetInstance()")
    # The selected section may occur only in its selector and sole contribution,
    # which may be an inline or continued GNU ld row. A second output placement
    # or discarded copy is not evidence of unique input ownership.
    occurrences = [line for line in lines if line.strip() == selector
                   or re.match(re.escape(INPUT) + r"(?:\s|$)", line.lstrip())]
    if len(occurrences) != 2:
        raise ValueError("singleton selected input appears outside its one contribution")
    return MapProvenance(1, PROFILE, hashlib.sha256(map_bytes).hexdigest(),
                         INPUT_OBJECT, (contribution,))
