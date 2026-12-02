"""Compare instruction shape for uniquely named ARM function pairs."""

import json
import re
from difflib import SequenceMatcher

from .branch_fingerprint import mapped_functions
from .project import digest

IMMEDIATE = re.compile(r"#-?(?:0x[0-9a-f]+|[0-9]+)\b")
MIN_INSTRUCTIONS = 8
MAX_SEQUENCE_CELLS = 1_000_000


def shape(decoder, data, start, isa, regions, edge_target):
    instructions = []
    for (begin, mode), (end, _) in zip(regions, regions[1:]):
        if mode == "data":
            continue
        if mode != isa:
            return None
        address = start + begin
        for insn in decoder.disasm(data[begin:end], address):
            if insn.address != address:
                return None
            instructions.append(insn)
            address += insn.size
        if address != start + end:
            return None
    if len(instructions) < MIN_INSTRUCTIONS:
        return None

    positions = {insn.address: index for index, insn in enumerate(instructions)}
    tokens = []
    for insn in instructions:
        operands = IMMEDIATE.sub("#?", insn.op_str)
        destination = edge_target(insn)
        edge = None
        if destination is not None:
            if start <= destination < start + len(data):
                if destination not in positions:
                    return None
                edge = positions[destination]
            else:
                edge = "external"
        tokens.append((insn.mnemonic, operands, edge))
    return tokens


def score(source, target, threshold):
    if source == target:
        return "shape", 1.0
    if len(source) * len(target) > MAX_SEQUENCE_CELLS:
        return None, None
    if 2 * min(len(source), len(target)) / (len(source) + len(target)) < threshold:
        return None, None
    # SequenceMatcher can depend on direction. Report their mean so that
    # reversing the same pair retains the score.
    forward = SequenceMatcher(None, source, target, autojunk=False).ratio()
    reverse = SequenceMatcher(None, target, source, autojunk=False).ratio()
    similarity = (forward + reverse) / 2
    return ("similar" if similarity >= threshold else None), round(similarity, 6)


def annotate(rows, source_elf, source, target_elf, target, threshold):
    try:
        import capstone
        from capstone.arm import ARM_OP_IMM
    except ImportError as error:
        raise ValueError("instruction shape requires the optional Capstone 5 Python package") from error
    decoders = {isa: capstone.Cs(capstone.CS_ARCH_ARM, mode) for isa, mode in
                (("arm", capstone.CS_MODE_ARM), ("thumb", capstone.CS_MODE_THUMB))}
    for decoder in decoders.values():
        decoder.detail = True

    def edge_target(insn):
        if (capstone.CS_GRP_JUMP in insn.groups or capstone.CS_GRP_CALL in insn.groups):
            operands = insn.operands
            if operands and operands[-1].type == ARM_OP_IMM:
                return operands[-1].imm & 0xffffffff
        return None

    pairs = [(row, row["source_candidates"][0], row["target"]) for row in rows
             if row["classification"] == "symbol"
             and source[row["source_candidates"][0]].isa == target[row["target"]].isa]

    def shapes(elf, functions, indices):
        chosen = {id(functions[index]): index for index in indices}
        return {chosen[id(fn)]: shape(decoders[fn.isa], data, start, fn.isa, regions, edge_target)
                for fn, start, data, regions in
                mapped_functions(elf, (functions[index] for index in chosen.values()))}

    source_shapes = shapes(source_elf, source, {a for _, a, _ in pairs})
    target_shapes = shapes(target_elf, target, {b for _, _, b in pairs})
    for row, a, b in pairs:
        left, right = source_shapes.get(a), target_shapes.get(b)
        if left is None or right is None:
            continue
        label, similarity = score(left, right, threshold)
        row["instruction_shape"] = {
            "source_instructions": len(left),
            "target_instructions": len(right),
            "source_sha256": digest(json.dumps(left, separators=(",", ":")).encode()),
            "target_sha256": digest(json.dumps(right, separators=(",", ":")).encode()),
            "similarity": similarity,
        }
        if label:
            row["classification"] = label
            row["evidence"] = "instruction_shape_and_symbol"
    return capstone.__version__
