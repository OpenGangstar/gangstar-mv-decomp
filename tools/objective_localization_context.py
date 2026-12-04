"""Normal context build and retail-free replay for the dedicated Objective unit."""
import json
import os
from pathlib import Path
import re
import shutil
from tempfile import TemporaryDirectory

from . import retail_got
from .character_onspawn_context import SEEDS, measure_seed_objects
from .elf import EM_ARM, ET_DYN, ElfFile
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .objective_localization import CREDIT, INPUT, START, require, validate_manifest_bytes, validate_object, validate_retail
from .objective_localization_linked import OUTPUTS, validate_linked
from .objective_localization_pins import CONTEXT, CONTEXT_SHA, EXTERNAL, PROFILE, SOURCE, SOURCE_SHA, UNIT
from .project import ROOT, digest, retail_blob


def context_sources(manifest, dsos, retail=None):
    """Rebuild exactly the four known seed/metadata sources and placement script."""
    expected_dsos = []
    for path,(name,sha) in zip(dsos,retail_got.DSO_PINS,strict=True):
        elf = ElfFile.load(str(path))
        require(elf.e_type == ET_DYN and elf.e_machine == EM_ARM and elf.e_flags >> 24 in (4,5)
                and elf.soname() == name and digest(elf.data) == sha,"Objective selected a different Android DSO")
        expected_dsos.append({"name":name,"sha256":sha,"size":len(elf.data)})
    require(_same_typed(manifest["dsos"],expected_dsos),"Objective DSO order or record differs")
    if retail is not None:
        validate_retail(retail,manifest)
        joined = retail_got._inventory_tables(retail)
        keys = ("got","plt","global_references","plt_imports","imports")
        require(all(_same_typed(manifest[key],value) for key,value in zip(keys,joined,strict=True))
                and retail.needed_libraries() == [row["name"] for row in expected_dsos],
                "Objective live retail GOT/PLT/import context differs")
        declarations = [s for s in reversed(retail.symbols) if s.table == ".symtab" and s.st_bind > 0
                        and not s.is_undefined and s.name not in (*manifest["selected"],"_GLOBAL_OFFSET_TABLE_")]
        _,named = retail_got._named_globals(retail)
        for kind in (1,2):
            declarations.extend(named[row["name"]][1] for row in sorted(manifest["imports"],key=lambda row:row["name"])
                                if row["type"] == kind)
        columns = retail_got.SYMBOL_FIELDS
        rows = [[retail_got.symbol_metadata(s)[key] for key in columns] for s in declarations]
        require(_same_typed(manifest["context_symbols"],rows) and
                _same_typed(manifest["context_symbol_fields"],columns),"Objective live context declarations differ")
    sources = retail_got._render_sources(manifest)
    script = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }"]
    script.extend(f' {output} {address:#x} : {{ "{UNIT}.o"({section}) }}'
                  for output,section,address,_,_ in OUTPUTS)
    script += [" .dynamic 0x673aa0 : { *(.dynamic) }"," .got 0x673b88 : { *(.got.plt) *(.got) }",
               " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
               " .hash 0xc00000 : { *(.hash) }"," .dynsym : { *(.dynsym) }",
               " .dynstr : { *(.dynstr) }"," .rel.dyn : { *(.rel.dyn) }",
               " .rel.plt : { *(.rel.plt) }","}"]
    sources["linker_script"] = ("context.ld","\n".join(script)+"\n")
    for role,(name,source) in sources.items():
        raw = source.encode("ascii")
        require(_same_typed(manifest["generated_sources"][role],{"name":name,"size":len(raw),
                                                                "sha256":digest(raw)}),
                f"Objective generated source/linker script differs for {role}")
    return sources


def build_context(obj, output, placements, manifest, *, tool, retail=None):
    obj, output = Path(obj).resolve(), Path(output).resolve()
    require(obj.name == UNIT+".o" and placements == {INPUT:START},"Objective canonical input name/placement differs")
    original = ElfFile.load(str(obj))
    validate_object(original,EXTERNAL)
    context_path, source_path = ROOT/CONTEXT, ROOT/SOURCE
    context = validate_manifest_bytes(context_path.read_bytes())
    require(_same_typed(manifest,context) and digest(source_path.read_bytes()) == SOURCE_SHA,
            "Objective parsed and actual source/context inputs differ")
    binaries = {toolname:_binary(toolname) for toolname in ("gcc","as","ld")}
    dsos = _dsos(binaries["gcc"])
    inputs = [obj,context_path,source_path,*binaries.values(),*dsos]
    if retail is not None:
        retail_path = Path(retail.path)
        require(retail_blob(retail_path) == retail.data,"Objective parsed and actual retail inputs differ")
        inputs.append(retail_path)
    require(output not in {path.resolve() for path in inputs} and
            (not output.exists() or not any(output.samefile(path) for path in inputs)),
            "Protected input aliases the Objective output")
    pins = _hashes(inputs)
    require(pins[str(obj)] == digest(original.data) and pins[str(context_path)] == CONTEXT_SHA
            and pins[str(source_path)] == SOURCE_SHA,"Objective original parsed/file pins differ")
    sources = context_sources(context,dsos,retail)
    output.parent.mkdir(parents=True,exist_ok=True)
    with TemporaryDirectory(prefix="objective-",dir=output.parent) as work:
        directory = Path(work)
        canonical = directory/obj.name
        canonical.write_bytes(original.data)
        paths = {}
        for role,(name,body) in sources.items():
            paths[role] = directory/name
            paths[role].write_bytes(body.encode("ascii"))
        pins.update(_hashes([canonical,*paths.values()]))
        require(pins[str(canonical)] == pins[str(obj)],"Copied canonical Objective object differs from compiler output")
        commands = []

        def invoke(name,*args):
            _unchanged(pins)
            semantic_args = list(map(str,args))
            result = tool(name,*semantic_args,cwd=directory,capture_output=True,text=True)
            executable = shutil.which(os.fspath(result.args[0]))
            require(executable is not None and Path(executable).resolve() == binaries[name]
                    and result.returncode == 0 and list(map(str,result.args[1:])) == semantic_args,
                    f"Unexpected Objective {name} invocation or failure")
            _unchanged(pins)
            commands.append({"tool":name,"argv":list(map(str,result.args)),"cwd":str(directory),
                             "stdout":result.stdout,"stderr":result.stderr})
            return result.stdout

        for name in ("as","ld"):
            result = invoke(name,"--version").splitlines()
            require(result and re.search(r"\b2\.19(?:\D|$)",result[0]),"Objective requires GNU binutils 2.19")
        objects = {}
        for role in ("global_source","import_source"):
            path = paths[role]
            objects[role] = path.with_suffix(".o")
            invoke("gcc",*retail_got.HARNESS_FLAGS,"-c",path,"-o",objects[role].name)
            pins.update(_hashes([objects[role]]))
        global_seed, import_seed = (ElfFile.load(str(objects[key])) for key in ("global_source","import_source"))
        require(_same_typed(measure_seed_objects(global_seed,import_seed),SEEDS),"Original Objective seed objects differ")
        got_names = {row["name"] for row in context["global_references"]}
        for role,late in (("early_metadata",False),("late_metadata",True)):
            path = paths[role]
            objects[role] = path.with_suffix(".o")
            invoke("as","-march=armv5te","-meabi=5","-o",objects[role].name,path)
            pins.update(_hashes([objects[role]]))
            _metadata_object(objects[role], [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        require(pins[str(objects["global_source"])] == digest(global_seed.data)
                and pins[str(objects["import_source"])] == digest(import_seed.data),"Objective parsed seed/file pins differ")
        linked_path, map_path = directory/"objective-normal.elf", directory/"context.map"
        invoke("ld","-shared","-Bsymbolic","-L",dsos[0].parent,"-rpath-link",dsos[0].parent,
               "-T",paths["linker_script"],"-Map",map_path.name,"-o",linked_path.name,objects["early_metadata"].name,
               *dsos,objects["global_source"].name,objects["import_source"].name,canonical.name,objects["late_metadata"].name)
        linked_pins = _hashes([linked_path,map_path])
        proof = validate_linked(context,linked_path,map_path,global_seed,import_seed)
        _unchanged(pins)
        _unchanged(linked_pins)
        require(proof["normal_elf_sha256"] == linked_pins[str(linked_path)]
                and proof["map"]["sha256"] == linked_pins[str(map_path)],
                "Validated Objective linker output is not the recorded original")
        raw_map = map_path.read_bytes()
        require(digest(raw_map) == proof["map"]["sha256"],"Objective map changed before retaining provenance")
        os.replace(linked_path,output)
        linked = ElfFile.load(str(output))
        require(digest(linked.data) == proof["normal_elf_sha256"],"Objective normal output changed after publication")
        artifacts = output.with_suffix(".context")
        artifacts.mkdir(exist_ok=True)
        (artifacts/"context.map").write_bytes(raw_map)
        provenance = {"profile":PROFILE,"commands":commands,"inputs":pins,"proof":proof,"credit":CREDIT}
        (artifacts/"provenance.json").write_text(json.dumps(provenance,indent=2)+"\n",encoding="ascii")
        return linked
