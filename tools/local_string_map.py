"""Closed GNU ld 2.19 map proof for Spawn's two selected input sections.

No linker is invoked and no game/data credit follows from this evidence.
The caller must bind these map bytes to the real link and separately verify
the original object, complete linked code/literal and full GOT context.
"""

from dataclasses import dataclass
import hashlib
import re

PROFILE = "miami-local-string-v1"
INPUT_OBJECT = "structs-spawnpoint-read.o"
SELECTED = "_ZN7Structs10SpawnPoint4ReadER10DataStream"
HEX = r"0x[0-9a-fA-F]+"
EXPECTED = ((".spawn_read", ".text." + SELECTED, 0x29dd94, 108),
            (".spawn_filename", ".rodata.str1.4", 0x5b91cc, 76))

VEHICLE_PROFILE = "miami-vehicle-local-string-v1"
VEHICLE_INPUT_OBJECT = "structs-vehicle-read.o"
VEHICLE_SELECTED = "_ZN7Structs7Vehicle4ReadER10DataStream"
VEHICLE_EXPECTED = ((".vehicle_read", ".text." + VEHICLE_SELECTED, 0x29df78, 464),
                    (".vehicle_filename", ".rodata.str1.4", 0x5b9218, 68))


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


def validate_map(map_bytes, *, profile=PROFILE):
    """Return immutable, zero-credit evidence for the exact canonical input.

    Only observed inline/continued ld2.19 output and input row forms are
    supported. Other output sections are outside this helper's proof. Unknown
    rows, fills, extra contributors and aliases in selected blocks reject.
    """
    _require(type(profile) is str and type(map_bytes) is bytes,
             "unsupported map profile or input type")
    if profile == PROFILE:
        input_object, expected, demangled = INPUT_OBJECT, EXPECTED, "Structs::SpawnPoint::Read(DataStream&)"
        excluded = VEHICLE_EXPECTED
    elif profile == VEHICLE_PROFILE:
        input_object, expected, demangled = VEHICLE_INPUT_OBJECT, VEHICLE_EXPECTED, "Structs::Vehicle::Read(DataStream&)"
        excluded = EXPECTED
    else:
        raise ValueError("unsupported map profile or input type")
    try:
        text = map_bytes.decode("utf-8")
    except UnicodeDecodeError as error:
        raise ValueError("map is not valid UTF-8 text") from error
    _require("\0" not in text and text.count("Linker script and memory map") == 1,
             "map marker missing/ambiguous or NUL text")
    lines = text.splitlines()
    _require(not any(re.match(re.escape(output) + r"(?:\s|$)", line)
                     for output, *_ in excluded for line in lines),
             "mixed selected map profiles")
    contributions = []
    for output, input_section, address, size in expected:
        starts = [i for i, line in enumerate(lines)
                  if re.match(re.escape(output) + r"(?:\s|$)", line)]
        _require(len(starts) == 1, "missing or duplicate selected output section")
        contributions.append(_block(lines, starts[0], output, input_section, address, size,
            input_object=input_object, code_output=expected[0][0],
            filename_output=expected[1][0], demangled=demangled))
    return MapProvenance(1, profile, hashlib.sha256(map_bytes).hexdigest(),
                         input_object, tuple(contributions))
