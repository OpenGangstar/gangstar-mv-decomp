"""Make a byte-preserving selected-symbol view for objdiff diagnostics.

Objdiff 3.8.1 cannot parse the complete GOT context image or its relocatable
GOTPC input. This view removes unrelated sections/symbols from a separate
copy. View section names/addresses are normalized for object comparison;
instruction and literal bytes are never relocated or rewritten.
Verification and game credit always use the original compiler/linker
images; this diagnostic is never an input to matching verification.
"""

import json
from pathlib import Path

from .elf import ElfFile
from .project import address, digest, select, symbol_bytes


def linked_symbol_view(image, output, names, *, tool, kind="code"):
    if type(kind) is not str or kind not in ("code", "data"):
        raise ValueError("objdiff view requires code or data symbols")
    source, output = Path(image.path).resolve(), Path(output).resolve()
    provenance_path = output.with_suffix(".json").resolve()
    paths = (source, output, provenance_path)
    if any(left == right or (left.exists() and right.exists() and left.samefile(right))
           for index, left in enumerate(paths) for right in paths[index + 1:]):
        raise ValueError("objdiff view, provenance and verified image paths must be distinct")
    names = tuple(names)
    if not names or len(set(names)) != len(names):
        raise ValueError("objdiff view requires distinct selected symbols")
    symbols = [select(image, name, kind=kind) for name in names]
    prefix = ".text." if kind == "code" else ".data."
    sections = {image.sections[symbol.st_shndx].name for symbol in symbols}
    if len(sections) != len(symbols):
        raise ValueError("objdiff view requires one selected function per section")
    original_hash = digest(source.read_bytes())
    if original_hash != digest(image.data):
        raise ValueError("linked image changed before preparing objdiff view")
    arguments = [*[f"--only-section={name}" for name in sorted(sections)], "--strip-all",
                 *[f"--rename-section={image.sections[symbol.st_shndx].name}={prefix}{symbol.name}"
                   for symbol in symbols],
                 *[f"--change-section-address={name}=0" for name in sorted(sections)],
                 *[f"--keep-symbol={name}" for name in names],
                 *[f"--keep-symbol={marker}" for marker in
                   (("$t", "$d") if kind == "code" else ("$d",))], source, output]
    tool("objcopy", *arguments)
    if digest(source.read_bytes()) != original_hash:
        raise ValueError("objdiff preparation changed the original linked image")
    view = ElfFile.load(str(output))
    if (view.e_machine, view.e_type, view.e_flags) != (image.e_machine, image.e_type, image.e_flags):
        raise ValueError("objdiff view changed the linked ABI header")
    selected_sections = {}
    for original in symbols:
        copied = select(view, original.name, int(original.is_thumb), kind=kind)
        if (view.sections[copied.st_shndx].name != prefix + original.name
                or view.sections[copied.st_shndx].sh_addr != 0):
            raise ValueError("objdiff view section does not name its selected function")
        selected_sections.setdefault(copied.st_shndx, []).append(
            (address(copied), address(copied) + copied.st_size))
        if (copied.st_size != original.st_size or copied.is_thumb != original.is_thumb
                or symbol_bytes(view, copied) != symbol_bytes(image, original)):
            raise ValueError(f"objdiff view changed selected linked {kind}")
    if any(section.is_alloc and section.sh_size and section.index not in selected_sections
           for section in view.sections):
        raise ValueError("objdiff view retains unrelated allocated payload")
    for index, spans in selected_sections.items():
        section = view.sections[index]
        cursor = section.sh_addr
        for start, end in sorted(spans):
            if start != cursor:
                raise ValueError("objdiff selected section contains a gap or overlap")
            cursor = end
        if cursor != section.sh_addr + section.sh_size:
            raise ValueError("objdiff selected section contains unrelated bytes")
    provenance = {"purpose": "diagnostic_only_no_credit", "source": source.name,
                  "section_addresses": "zero_based_for_objdiff_only",
                  "source_sha256": original_hash, "view_sha256": digest(view.data),
                  "symbols": [{"name": symbol.name, "address": hex(symbol.st_value),
                               "size": symbol.st_size, "sha256": digest(symbol_bytes(image, symbol))}
                              for symbol in symbols]}
    if kind == "data":
        provenance["kind"] = "data"
    provenance_path.write_text(json.dumps(provenance, indent=2) + "\n", encoding="utf-8")
    if digest(source.read_bytes()) != original_hash or digest(output.read_bytes()) != digest(view.data):
        raise ValueError("objdiff provenance changed an image")
    return view
