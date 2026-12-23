
"""Build configured ARM units and verify them against the selected retail ELF."""

import os
import json
import re
import subprocess

from .attribution import attribute_symbols
from .elf import EM_ARM, ET_EXEC, ET_REL, SHN_ABS, SHT_PROGBITS, ElfFile
from .achievement_update_rule import MODE as ACHIEVEMENT_UPDATE_RULE_MODE, SELECTED as ACHIEVEMENT_UPDATE_RULE
from .achievement_update_stat import MODE as ACHIEVEMENT_UPDATE_STAT_MODE, SELECTED as ACHIEVEMENT_UPDATE_STAT
from .level_object_drop import MODE as LEVEL_OBJECT_DROP_MODE
from .load_spawn_points import MODE as LOAD_SPAWN_POINTS_MODE, SELECTED as LOAD_SPAWN_POINTS
from .objective_localization_pins import MODE as OBJECTIVE_LOCALIZATION_MODE
from .warmup_family import MODE as WARMUP_FAMILY_MODE, SELECTED as WARMUP_FAMILY, REQUIRED as WARMUP_REQUIRED
from .warmup_family import family_set_allowed as warmup_family_set_allowed
from .soundfade_clean import MODE as SOUNDFADE_CLEAN_MODE, SELECTED as SOUNDFADE_CLEAN
from .car_sounds_unregister import MODE as CAR_SOUNDS_UNREGISTER_MODE, SELECTED as CAR_SOUNDS_UNREGISTER
from .character_free_blood import MODE as CHARACTER_FREE_BLOOD_MODE, SELECTED as CHARACTER_FREE_BLOOD
from .side_mission_next_timer import MODE as SIDE_MISSION_NEXT_TIMER_MODE, SELECTED as SIDE_MISSION_NEXT_TIMER
from .metatype_factory import MODE as METATYPE_FACTORY_MODE, SELECTED as METATYPE_FACTORY
from .stream_write_stream import MODE as STREAM_WRITE_STREAM_MODE, SELECTED as STREAM_WRITE_STREAM
from .load_metatypes import MODE as LOAD_METATYPES_MODE, SELECTED as LOAD_METATYPES
from .spawn_npc_position import MODE as SPAWN_NPC_POSITION_MODE, SELECTED as SPAWN_NPC_POSITION
from .scene_node_pool_name import MODE as SCENE_NODE_POOL_NAME_MODE, SELECTED as SCENE_NODE_POOL_NAME
from .buffer_stream_operations import (RESERVE_MODE as BUFFER_STREAM_RESERVE_MODE,
                                       READ_STRING_MODE as BUFFER_STREAM_READ_STRING_MODE,
                                       MODE_SYMBOLS as BUFFER_STREAM_OPERATION_SYMBOLS)
from .hud_blink import MODE as HUD_BLINK_MODE, SELECTED as HUD_BLINK
from .file_stream_exists import MODE as FILE_STREAM_EXISTS_MODE, SELECTED as FILE_STREAM_EXISTS
from .file_stream_load import MODE as FILE_STREAM_LOAD_MODE, SELECTED as FILE_STREAM_LOAD
from .file_manager_constructors import MODE as FILE_MANAGER_CTORS_MODE, SELECTED as FILE_MANAGER_CONSTRUCTORS
from .character_remove_collisions import MODE as REMOVE_COLLISIONS_MODE, REMOVE as REMOVE_COLLISIONS
from .character_blood_puddle_objects import MODE as CHARACTER_BLOOD_PUDDLE_MODE, SELECTED as CHARACTER_BLOOD_PUDDLE_SYMBOLS
from .hit_warning_constructors import MODE as HIT_WARNING_CTORS_MODE, SELECTED as HIT_WARNING_CONSTRUCTORS
from .hit_warning_destructors import MODE as HIT_WARNING_DTORS_MODE, SELECTED as HIT_WARNING_DESTRUCTORS
from .mission_condition_be_quick_destructors import MODE as BE_QUICK_DTORS_MODE, SELECTED as BE_QUICK_DESTRUCTORS
from .weapon_destructors import MODE as WEAPON_DTORS_MODE, SELECTED as WEAPON_DESTRUCTORS, VTABLE as WEAPON_DTOR_TABLE
from .mission_condition_protect_car_destructors import MODE as PROTECT_CAR_DTORS_MODE, SELECTED as PROTECT_CAR_DESTRUCTORS, VTABLE as PROTECT_CAR_DTOR_TABLE
from .hud_element_destructors import MODE as HUD_ELEMENT_DTORS_MODE, SELECTED as HUD_ELEMENT_DESTRUCTORS
from .item_setup_scene_node import MODE as ITEM_SETUP_SCENE_NODE_MODE, SELECTED as ITEM_SETUP_SCENE_NODE
from .achievements_localization import MODE as ACHIEVEMENTS_LOCALIZATION_MODE, SELECTED as ACHIEVEMENTS_LOCALIZATION
from .menu_focus import MODE as MENU_FOCUS_MODE, SELECTED as MENU_FOCUS_FAMILY
from .got_generic import MODE as GENERIC_GOT_MODE, MODES as GENERIC_MODES, TU_MODE
from .thumb_calls import (binding_assembly, binding_specs, retail_bindings, validate_object,
                          validate_record, validate_linked_arm_calls)
from .project import (
    BUILD, CONFIG, ROOT, address, assert_relocation_free, digest, relocation_sites,
    select, symbol_bytes, relocations,
)

SYMBOL_NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
MAPPING_NAME = re.compile(r"\$([adt])(?:\..*)?\Z")
GOT_MODE = "miami_got_v1"
LOCAL_STRING_MODE = "miami_local_string_v1"
VEHICLE_LOCAL_STRING_MODE = "miami_vehicle_local_string_v1"
APPLICATION_INSTANCE_MODE = "miami_application_instance_v1"
DRIVING_HUD_SHOW_MODE = "miami_driving_hud_show_v1"
RACE_RESET_MODE = "miami_race_reset_v1"
FOLLOW_CAMERA_UPDATE_MODE = "miami_follow_camera_update_v1"
CAMERA_INIT_MODE = "miami_camera_init_v1"
CAMERA_MANAGER_UPDATE_MODE = "miami_camera_manager_update_v1"
CHARACTER_ONSPAWN_MODE = "miami_character_onspawn_v1"
MENU_MANAGER_CTOR_MODE = "miami_menu_manager_ctor_v1"
STATISTICS_CONSTRUCTORS_MODE = "miami_statistics_constructors_v1"
BUFFER_STREAM_CTOR_MODE = "miami_buffer_stream_ctors_v1"
LOCAL_STRING_MODES = (LOCAL_STRING_MODE, VEHICLE_LOCAL_STRING_MODE)
CONTEXT_MODES = (GOT_MODE, *LOCAL_STRING_MODES, APPLICATION_INSTANCE_MODE, DRIVING_HUD_SHOW_MODE, RACE_RESET_MODE, FOLLOW_CAMERA_UPDATE_MODE, CAMERA_INIT_MODE, CAMERA_MANAGER_UPDATE_MODE, CHARACTER_ONSPAWN_MODE, MENU_MANAGER_CTOR_MODE, LEVEL_OBJECT_DROP_MODE, OBJECTIVE_LOCALIZATION_MODE, STATISTICS_CONSTRUCTORS_MODE, BUFFER_STREAM_CTOR_MODE, ACHIEVEMENT_UPDATE_RULE_MODE, ACHIEVEMENT_UPDATE_STAT_MODE, LOAD_SPAWN_POINTS_MODE, WARMUP_FAMILY_MODE, CAR_SOUNDS_UNREGISTER_MODE, SOUNDFADE_CLEAN_MODE, CHARACTER_FREE_BLOOD_MODE, SIDE_MISSION_NEXT_TIMER_MODE, METATYPE_FACTORY_MODE, STREAM_WRITE_STREAM_MODE, LOAD_METATYPES_MODE, SPAWN_NPC_POSITION_MODE, SCENE_NODE_POOL_NAME_MODE, *BUFFER_STREAM_OPERATION_SYMBOLS, HUD_BLINK_MODE, FILE_STREAM_LOAD_MODE, FILE_STREAM_EXISTS_MODE, FILE_MANAGER_CTORS_MODE, CHARACTER_BLOOD_PUDDLE_MODE, REMOVE_COLLISIONS_MODE, HIT_WARNING_CTORS_MODE, HIT_WARNING_DTORS_MODE, BE_QUICK_DTORS_MODE, WEAPON_DTORS_MODE, PROTECT_CAR_DTORS_MODE, HUD_ELEMENT_DTORS_MODE, ITEM_SETUP_SCENE_NODE_MODE, ACHIEVEMENTS_LOCALIZATION_MODE, MENU_FOCUS_MODE, GENERIC_GOT_MODE, TU_MODE)


def verification_mode(spec):
    mode = spec.get("verification_mode", "default")
    from .statistics_constructor_calls import SELECTED as STATISTICS_SYMBOLS
    owned = set(spec.get("symbols", ())) & set(STATISTICS_SYMBOLS)
    if (owned and mode not in (STATISTICS_CONSTRUCTORS_MODE, TU_MODE)) or (mode == STATISTICS_CONSTRUCTORS_MODE and owned != set(STATISTICS_SYMBOLS)):
        raise ValueError("Statistics constructors require their complete dedicated verification profile")
    owns_achievement = ACHIEVEMENT_UPDATE_RULE in spec.get("symbols", ())
    if owns_achievement != (mode == ACHIEVEMENT_UPDATE_RULE_MODE) and not (owns_achievement and mode == TU_MODE):
        raise ValueError("Achievement updateRule requires its dedicated verification profile")
    owns_stat = ACHIEVEMENT_UPDATE_STAT in spec.get("symbols", ())
    if owns_stat != (mode == ACHIEVEMENT_UPDATE_STAT_MODE) and not (owns_stat and mode == TU_MODE):
        raise ValueError("Achievement updateStat requires its dedicated verification profile")
    if ((LOAD_SPAWN_POINTS in spec.get("symbols", ())) != (mode == LOAD_SPAWN_POINTS_MODE)
            and not (LOAD_SPAWN_POINTS in spec.get("symbols", ()) and mode == TU_MODE)):
        raise ValueError("LoadSpawnPoints requires its dedicated verification profile")
    # got-tools-v3.7.3: Item/NPC WarmUp stay in the closed family profile, whose selection must be a
    # pinned variant. Vehicle::WarmUp may leave it, but only for a per-TU (miami_tu_v1) unit.
    warmup = set(spec.get("symbols", ())) & set(WARMUP_FAMILY)
    if ((warmup & set(WARMUP_REQUIRED) and mode != WARMUP_FAMILY_MODE)
            or (warmup - set(WARMUP_REQUIRED) and mode not in (WARMUP_FAMILY_MODE, TU_MODE))
            or (mode == WARMUP_FAMILY_MODE and not warmup_family_set_allowed(warmup))):
        raise ValueError("The WarmUp family methods require their complete dedicated verification profile "
                         "(Vehicle::WarmUp may instead be selected by a miami_tu_v1 unit)")
    selected_symbols = set(spec.get("symbols", ()))
    # got-tools-v3.7.7: a guarded bespoke profile retires into a miami_tu_v1 unit. The guards yield
    # to TU mode only when the TU unit selects the whole family (check_absorbed_families); the
    # repository rules refuse the TU unit while the profile unit still exists (duplicate selections,
    # and tu_rules' coexist check), so the profile unit and its coexist line go in the same change.
    check_absorbed_families(selected_symbols, mode)
    owns_file_manager_ctors = selected_symbols & set(FILE_MANAGER_CONSTRUCTORS)
    if ((owns_file_manager_ctors and mode not in (FILE_MANAGER_CTORS_MODE, TU_MODE))
            or (mode == FILE_MANAGER_CTORS_MODE and selected_symbols != set(FILE_MANAGER_CONSTRUCTORS))):
        raise ValueError("FileManager constructors require their complete dedicated verification profile")
    if ((REMOVE_COLLISIONS in selected_symbols and mode not in (REMOVE_COLLISIONS_MODE, TU_MODE))
            or (mode == REMOVE_COLLISIONS_MODE and selected_symbols != {REMOVE_COLLISIONS})):
        raise ValueError("Character::removeCollisions requires its dedicated single-symbol GOT context")
    owns_character_blood_puddle = selected_symbols & set(CHARACTER_BLOOD_PUDDLE_SYMBOLS)
    if ((owns_character_blood_puddle and mode not in (CHARACTER_BLOOD_PUDDLE_MODE, TU_MODE))
            or (mode == CHARACTER_BLOOD_PUDDLE_MODE and selected_symbols != set(CHARACTER_BLOOD_PUDDLE_SYMBOLS))):
        raise ValueError("Character blood-puddle helpers require their complete dedicated verification profile")
    owns_hit_warning_ctors = selected_symbols & set(HIT_WARNING_CONSTRUCTORS)
    if ((owns_hit_warning_ctors and mode not in (HIT_WARNING_CTORS_MODE, TU_MODE))
            or (mode == HIT_WARNING_CTORS_MODE and selected_symbols != set(HIT_WARNING_CONSTRUCTORS))):
        raise ValueError("HitWarning constructors require their complete dedicated verification profile")
    owns_hit_warning_dtors = selected_symbols & set(HIT_WARNING_DESTRUCTORS)
    if ((owns_hit_warning_dtors and mode not in (HIT_WARNING_DTORS_MODE, TU_MODE))
            or (mode == HIT_WARNING_DTORS_MODE and selected_symbols != set(HIT_WARNING_DESTRUCTORS))):
        raise ValueError("HitWarning destructors require their complete dedicated verification profile")
    owns_hud_element_dtors = selected_symbols & set(HUD_ELEMENT_DESTRUCTORS)
    if ((owns_hud_element_dtors and mode not in (HUD_ELEMENT_DTORS_MODE, TU_MODE))
            or (mode == HUD_ELEMENT_DTORS_MODE and selected_symbols != set(HUD_ELEMENT_DESTRUCTORS))):
        raise ValueError("HudElement destructors require their complete dedicated verification profile")
    owns_be_quick = selected_symbols & set(BE_QUICK_DESTRUCTORS)
    if (owns_be_quick and mode not in (BE_QUICK_DTORS_MODE, TU_MODE)) or (mode == BE_QUICK_DTORS_MODE and selected_symbols != set(BE_QUICK_DESTRUCTORS)):
        raise ValueError("BeQuick destructors require their complete dedicated verification profile")
    if WEAPON_DTOR_TABLE in selected_symbols:
        raise ValueError("Weapon table is uncredited link context")
    owns_weapon = selected_symbols & set(WEAPON_DESTRUCTORS)
    if (owns_weapon and mode not in (WEAPON_DTORS_MODE, TU_MODE)) or (mode == WEAPON_DTORS_MODE and selected_symbols != set(WEAPON_DESTRUCTORS)):
        raise ValueError("Weapon destructors require their complete dedicated verification profile")
    if PROTECT_CAR_DTOR_TABLE in selected_symbols:
        raise ValueError("ProtectCar table is uncredited link context")
    owns_protect_car = selected_symbols & set(PROTECT_CAR_DESTRUCTORS)
    if (owns_protect_car and mode not in (PROTECT_CAR_DTORS_MODE, TU_MODE)) or (mode == PROTECT_CAR_DTORS_MODE and selected_symbols != set(PROTECT_CAR_DESTRUCTORS)):
        raise ValueError("ProtectCar destructors require their complete dedicated verification profile")
    owns_menu_focus = selected_symbols & set(MENU_FOCUS_FAMILY)
    if ((owns_menu_focus and mode not in (MENU_FOCUS_MODE, TU_MODE))
            or (mode == MENU_FOCUS_MODE and selected_symbols != set(MENU_FOCUS_FAMILY))):
        raise ValueError("Menu focus methods require their complete dedicated verification profile")
    for symbol, dedicated_mode, label in (
            (SOUNDFADE_CLEAN, SOUNDFADE_CLEAN_MODE, "SoundFade Clean"),
            (CAR_SOUNDS_UNREGISTER, CAR_SOUNDS_UNREGISTER_MODE, "CarSounds UnregisterCallbacks"),
            (CHARACTER_FREE_BLOOD, CHARACTER_FREE_BLOOD_MODE, "Character freeBloodObjects"),
            (SIDE_MISSION_NEXT_TIMER, SIDE_MISSION_NEXT_TIMER_MODE, "SideMission next timer"),
            (METATYPE_FACTORY, METATYPE_FACTORY_MODE, "GameObject metatype factory"),
            (STREAM_WRITE_STREAM, STREAM_WRITE_STREAM_MODE, "Stream copy"),
            (LOAD_METATYPES, LOAD_METATYPES_MODE, "LoadMetatypes"),
            (SPAWN_NPC_POSITION, SPAWN_NPC_POSITION_MODE, "Positional NPC spawn"),
            (SCENE_NODE_POOL_NAME, SCENE_NODE_POOL_NAME_MODE, "Scene-node pool-name lookup"),
            (BUFFER_STREAM_OPERATION_SYMBOLS[BUFFER_STREAM_RESERVE_MODE], BUFFER_STREAM_RESERVE_MODE, "BufferStream ReserveBuffer"),
            (BUFFER_STREAM_OPERATION_SYMBOLS[BUFFER_STREAM_READ_STRING_MODE], BUFFER_STREAM_READ_STRING_MODE, "BufferStream ReadString"),
            (HUD_BLINK, HUD_BLINK_MODE, "HUD blink"),
            (FILE_STREAM_LOAD, FILE_STREAM_LOAD_MODE, "FileStream Load"),
            (FILE_STREAM_EXISTS, FILE_STREAM_EXISTS_MODE, "FileStream Exist"),
            (ITEM_SETUP_SCENE_NODE, ITEM_SETUP_SCENE_NODE_MODE, "Item setupSceneNode"),
            (ACHIEVEMENTS_LOCALIZATION, ACHIEVEMENTS_LOCALIZATION_MODE, "Achievements UpdateLocalization")):
        if ((symbol in selected_symbols and mode not in (dedicated_mode, TU_MODE))
                or (mode == dedicated_mode and selected_symbols != {symbol})):
            raise ValueError(f"{label} requires its dedicated verification profile")
    if mode not in ("default", *CONTEXT_MODES):
        raise ValueError("unknown verification mode")
    if mode in GENERIC_MODES:
        from .got_generic import validate_spec as validate_generic_spec
        validate_generic_spec(spec)
    if mode == "default" and any(key in spec for key in
            ("context", "context_sha256", "external_globals", "local_strings")):
        raise ValueError("GOT context requires its explicit verification mode")
    return mode


def guarded_families():
    """got-tools-v3.7.7: every guarded bespoke profile family, (label, symbols, dedicated mode)."""
    from .statistics_constructor_calls import SELECTED as STATISTICS_SYMBOLS
    families = [("Statistics constructors", STATISTICS_SYMBOLS, STATISTICS_CONSTRUCTORS_MODE),
                ("Achievement updateRule", (ACHIEVEMENT_UPDATE_RULE,), ACHIEVEMENT_UPDATE_RULE_MODE),
                ("Achievement updateStat", (ACHIEVEMENT_UPDATE_STAT,), ACHIEVEMENT_UPDATE_STAT_MODE),
                ("LoadSpawnPoints", (LOAD_SPAWN_POINTS,), LOAD_SPAWN_POINTS_MODE),
                ("FileManager constructors", FILE_MANAGER_CONSTRUCTORS, FILE_MANAGER_CTORS_MODE),
                ("Character::removeCollisions", (REMOVE_COLLISIONS,), REMOVE_COLLISIONS_MODE),
                ("Character blood-puddle helpers", CHARACTER_BLOOD_PUDDLE_SYMBOLS, CHARACTER_BLOOD_PUDDLE_MODE),
                ("HitWarning constructors", HIT_WARNING_CONSTRUCTORS, HIT_WARNING_CTORS_MODE),
                ("HitWarning destructors", HIT_WARNING_DESTRUCTORS, HIT_WARNING_DTORS_MODE),
                ("HudElement destructors", HUD_ELEMENT_DESTRUCTORS, HUD_ELEMENT_DTORS_MODE),
                ("BeQuick destructors", BE_QUICK_DESTRUCTORS, BE_QUICK_DTORS_MODE),
                ("Weapon destructors", WEAPON_DESTRUCTORS, WEAPON_DTORS_MODE),
                ("ProtectCar destructors", PROTECT_CAR_DESTRUCTORS, PROTECT_CAR_DTORS_MODE),
                ("Menu focus methods", MENU_FOCUS_FAMILY, MENU_FOCUS_MODE)]
    families += [(label, (symbol,), dedicated) for symbol, dedicated, label in SINGLE_SYMBOL_PROFILES()]
    return [(label, frozenset(symbols), dedicated) for label, symbols, dedicated in families]


def SINGLE_SYMBOL_PROFILES():
    return ((SOUNDFADE_CLEAN, SOUNDFADE_CLEAN_MODE, "SoundFade Clean"),
            (CAR_SOUNDS_UNREGISTER, CAR_SOUNDS_UNREGISTER_MODE, "CarSounds UnregisterCallbacks"),
            (CHARACTER_FREE_BLOOD, CHARACTER_FREE_BLOOD_MODE, "Character freeBloodObjects"),
            (SIDE_MISSION_NEXT_TIMER, SIDE_MISSION_NEXT_TIMER_MODE, "SideMission next timer"),
            (METATYPE_FACTORY, METATYPE_FACTORY_MODE, "GameObject metatype factory"),
            (STREAM_WRITE_STREAM, STREAM_WRITE_STREAM_MODE, "Stream copy"),
            (LOAD_METATYPES, LOAD_METATYPES_MODE, "LoadMetatypes"),
            (SPAWN_NPC_POSITION, SPAWN_NPC_POSITION_MODE, "Positional NPC spawn"),
            (SCENE_NODE_POOL_NAME, SCENE_NODE_POOL_NAME_MODE, "Scene-node pool-name lookup"),
            (BUFFER_STREAM_OPERATION_SYMBOLS[BUFFER_STREAM_RESERVE_MODE], BUFFER_STREAM_RESERVE_MODE,
             "BufferStream ReserveBuffer"),
            (BUFFER_STREAM_OPERATION_SYMBOLS[BUFFER_STREAM_READ_STRING_MODE], BUFFER_STREAM_READ_STRING_MODE,
             "BufferStream ReadString"),
            (HUD_BLINK, HUD_BLINK_MODE, "HUD blink"),
            (FILE_STREAM_LOAD, FILE_STREAM_LOAD_MODE, "FileStream Load"),
            (FILE_STREAM_EXISTS, FILE_STREAM_EXISTS_MODE, "FileStream Exist"),
            (ITEM_SETUP_SCENE_NODE, ITEM_SETUP_SCENE_NODE_MODE, "Item setupSceneNode"),
            (ACHIEVEMENTS_LOCALIZATION, ACHIEVEMENTS_LOCALIZATION_MODE, "Achievements UpdateLocalization"))


def check_absorbed_families(selected_symbols, mode):
    """A miami_tu_v1 unit that selects any symbol of a guarded family selects all of it."""
    if mode != TU_MODE:
        return
    for label, symbols, _ in guarded_families():
        if selected_symbols & symbols and not symbols <= selected_symbols:
            raise ValueError(f"{label}: a miami_tu_v1 unit absorbing a guarded profile must select all of it; "
                             f"missing {', '.join(sorted(symbols - selected_symbols)[:5])}")


PARAM_VALUE = re.compile(r"[a-z][a-z0-9-]*=[0-9]+")


def check_unit_source(spec, tool):
    """Every mode: compiler flags pass the generic profile, and the unit's own preprocessed
    source holds no inline assembly and no precompiled-header input."""
    from .check_repository import check_inline_assembly
    from .got_generic import check_flags
    flags, plain, index = spec["flags"], [], 0
    while index < len(flags):
        flag = flags[index]
        if flag == "--param" and index + 1 < len(flags) and PARAM_VALUE.fullmatch(flags[index + 1]):
            index += 2
            continue
        if flag == "-x" and index + 1 < len(flags) and flags[index + 1] in ("c", "c++"):
            index += 2
            continue
        plain.append(flag)
        index += 1
    check_flags(plain)
    source = ROOT / spec["source"]
    expanded = tool("gcc", *flags, "-E", "-P", source, capture_output=True, text=True).stdout
    check_inline_assembly(spec["source"], expanded)
    deps = tool("gcc", *flags, "-M", source, capture_output=True, text=True).stdout
    if ".gch" in deps.lower():
        raise ValueError(f"{spec['source']}: precompiled headers are not allowed as unit inputs")


def got_manifest(spec):
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import record_fields
        return record_fields(spec)
    if verification_mode(spec) == MENU_FOCUS_MODE:
        from .menu_focus import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == ITEM_SETUP_SCENE_NODE_MODE:
        from .item_setup_scene_node import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == ACHIEVEMENTS_LOCALIZATION_MODE:
        from .achievements_localization import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) in BUFFER_STREAM_OPERATION_SYMBOLS:
        from .buffer_stream_operations import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == HUD_BLINK_MODE:
        from .hud_blink import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == FILE_STREAM_LOAD_MODE:
        from .file_stream_load import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == FILE_STREAM_EXISTS_MODE:
        from .file_stream_exists import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == REMOVE_COLLISIONS_MODE:
        from .character_remove_collisions import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == CHARACTER_BLOOD_PUDDLE_MODE:
        from .character_blood_puddle_objects import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == HIT_WARNING_CTORS_MODE:
        from .hit_warning_constructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == BE_QUICK_DTORS_MODE:
        from .mission_condition_be_quick_destructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == WEAPON_DTORS_MODE:
        from .weapon_destructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == PROTECT_CAR_DTORS_MODE:
        from .mission_condition_protect_car_destructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == HIT_WARNING_DTORS_MODE:
        from .hit_warning_destructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == HUD_ELEMENT_DTORS_MODE:
        from .hud_element_destructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == FILE_MANAGER_CTORS_MODE:
        from .file_manager_constructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == LOAD_METATYPES_MODE:
        from .load_metatypes import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == SPAWN_NPC_POSITION_MODE:
        from .spawn_npc_position import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == SCENE_NODE_POOL_NAME_MODE:
        from .scene_node_pool_name import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == METATYPE_FACTORY_MODE:
        from .metatype_factory import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == STREAM_WRITE_STREAM_MODE:
        from .stream_write_stream import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == SOUNDFADE_CLEAN_MODE:
        from .soundfade_clean import read_manifest
        return read_manifest(spec)
    if verification_mode(spec) == CAR_SOUNDS_UNREGISTER_MODE:
        from .car_sounds_unregister import read_manifest
        return read_manifest(spec)
    if verification_mode(spec) == CHARACTER_FREE_BLOOD_MODE:
        from .character_free_blood import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == SIDE_MISSION_NEXT_TIMER_MODE:
        from .side_mission_next_timer import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == WARMUP_FAMILY_MODE:
        from .warmup_family import read_manifest
        return read_manifest(spec)
    if verification_mode(spec) == LOAD_SPAWN_POINTS_MODE:
        from .load_spawn_points import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == ACHIEVEMENT_UPDATE_RULE_MODE:
        from .achievement_update_rule import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == ACHIEVEMENT_UPDATE_STAT_MODE:
        from .achievement_update_stat import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == MENU_MANAGER_CTOR_MODE:
        from .menu_manager_ctor import read_context
        return read_context(spec)
    if verification_mode(spec) == LEVEL_OBJECT_DROP_MODE:
        from .level_object_drop import read_manifest
        return read_manifest(spec)
    if verification_mode(spec) == OBJECTIVE_LOCALIZATION_MODE:
        from .objective_localization import read_manifest
        return read_manifest(spec)
    if verification_mode(spec) == STATISTICS_CONSTRUCTORS_MODE:
        from .statistics_constructor_context import validate_spec
        return validate_spec(spec)
    from .got_context import (PROFILE, LOCAL_STRING_PROFILE, VEHICLE_LOCAL_STRING_PROFILE,
                              APPLICATION_INSTANCE_PROFILE, DRIVING_HUD_SHOW_PROFILE, RACE_RESET_PROFILE, FOLLOW_CAMERA_UPDATE_PROFILE, CAMERA_INIT_PROFILE, CAMERA_MANAGER_UPDATE_PROFILE, CHARACTER_ONSPAWN_PROFILE)
    mode = verification_mode(spec)
    if mode == BUFFER_STREAM_CTOR_MODE:
        from .buffer_stream_ctor import read_context
        return read_context(spec)
    profile, filename = {
        GOT_MODE: (PROFILE, "config/android-arm-got-context.json"),
        LOCAL_STRING_MODE: (LOCAL_STRING_PROFILE, "config/android-arm-local-string-context.json"),
        VEHICLE_LOCAL_STRING_MODE: (VEHICLE_LOCAL_STRING_PROFILE, "config/android-arm-vehicle-local-string-context.json"),
        APPLICATION_INSTANCE_MODE: (APPLICATION_INSTANCE_PROFILE, "config/android-arm-application-instance-context.json"),
        DRIVING_HUD_SHOW_MODE: (DRIVING_HUD_SHOW_PROFILE, "config/android-arm-driving-hud-show-context.json"),
        RACE_RESET_MODE: (RACE_RESET_PROFILE, "config/android-arm-race-reset-context.json"),
        FOLLOW_CAMERA_UPDATE_MODE: (FOLLOW_CAMERA_UPDATE_PROFILE, "config/android-arm-follow-camera-update-context.json"),
        CAMERA_INIT_MODE: (CAMERA_INIT_PROFILE, "config/android-arm-camera-init-context.json"),
        CAMERA_MANAGER_UPDATE_MODE: (CAMERA_MANAGER_UPDATE_PROFILE, "config/android-arm-camera-manager-update-context.json"),
        CHARACTER_ONSPAWN_MODE: (CHARACTER_ONSPAWN_PROFILE, "config/android-arm-character-onspawn-context.json"),
    }.get(mode, (PROFILE, "config/android-arm-got-context.json"))
    if (mode not in CONTEXT_MODES or spec.get("context") != filename
            or not isinstance(spec.get("context_sha256"), str)
            or not re.fullmatch("[0-9a-f]{64}", spec["context_sha256"])):
        raise ValueError("GOT mode requires the versioned pinned context record")
    if mode == CHARACTER_ONSPAWN_MODE:
        from .nobits_globals import _same_typed
        from .character_onspawn_calls import SELECTED
        if not _same_typed(spec.get("symbols"), {SELECTED: {"kind": "code", "address": "0x31067d"}}):
            raise ValueError("OnSpawn selected schema differs")
    if mode == FOLLOW_CAMERA_UPDATE_MODE:
        from .nobits_globals import _same_typed
        from .follow_camera_update_calls import SELECTED
        if not _same_typed(spec.get("symbols"), {SELECTED: {"kind": "code", "address": "0x352c79"}}):
            raise ValueError("FollowCamera selected schema differs")
    if mode == CAMERA_INIT_MODE:
        from .nobits_globals import _same_typed
        from .camera_init_calls import SELECTED
        if not _same_typed(spec.get("symbols"), {SELECTED: {"kind": "code", "address": "0x350075"}}):
            raise ValueError("Camera initialization selected schema differs")
    if mode == CAMERA_MANAGER_UPDATE_MODE:
        from .nobits_globals import _same_typed
        from .camera_manager_update_calls import SELECTED
        if not _same_typed(spec.get("symbols"), {SELECTED: {"kind": "code", "address": "0x3512e5"}}):
            raise ValueError("CameraManager update selected schema differs")
    raw = (ROOT / spec["context"]).read_bytes()
    if digest(raw) != spec["context_sha256"]:
        raise ValueError("GOT context record SHA-256 differs from configuration")
    manifest = json.loads(raw)
    if (not isinstance(manifest, dict) or manifest.get("profile") != profile["name"]
            or manifest.get("retail", {}).get("sha256") != CONFIG["retail_sha256"]
            or manifest.get("credit") != {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
            or spec.get("external_globals") != manifest.get("external_globals")
            or set(spec["symbols"]) != set(profile["selected"])):
        raise ValueError("GOT configuration and context evidence disagree")
    for name, entry in spec["symbols"].items():
        if entry["kind"] != "code" or int(entry["address"], 0) != profile["selected"][name]["address"]:
            raise ValueError("GOT selected code differs from the researched profile")
    if mode == CHARACTER_ONSPAWN_MODE:
        from .nobits_globals import _same_typed
        from .initialized_mutable_globals import GLOBAL, validate_descriptor
        from .character_onspawn_calls import EXTERNAL_FUNCTIONS, SOURCE_PATH, REQUIRED_FLAGS, CONTEXT_FILE_SHA256
        if (set(spec) != {"source", "flags", "symbols", "external_functions", "external_globals",
                          "verification_mode", "context", "context_sha256"}
                or not _same_typed(spec.get("source"), SOURCE_PATH)
                or not _same_typed(spec.get("flags"), REQUIRED_FLAGS)
                or spec.get("context_sha256") != CONTEXT_FILE_SHA256
                or set(spec.get("external_globals", {})) != {GLOBAL}
                or not _same_typed(spec.get("external_functions"), EXTERNAL_FUNCTIONS)
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})):
            raise ValueError("OnSpawn configuration differs from its closed caller profile")
        validate_descriptor(GLOBAL, spec["external_globals"][GLOBAL])
    if mode == FOLLOW_CAMERA_UPDATE_MODE:
        from .nobits_globals import validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE, _same_typed
        from .follow_camera_update_calls import EXTERNAL_FUNCTIONS, SOURCE_PATH, REQUIRED_FLAGS, CONTEXT_FILE_SHA256
        if (set(spec) != {"source", "flags", "symbols", "external_functions", "external_globals",
                          "verification_mode", "context", "context_sha256"}
                or not _same_typed(spec.get("source"), SOURCE_PATH) or not _same_typed(spec.get("flags"), REQUIRED_FLAGS)
                or spec.get("context_sha256") != CONTEXT_FILE_SHA256
                or set(spec.get("external_globals", {})) != {CAMERA_GLOBAL}
                or not _same_typed(spec.get("external_functions"), EXTERNAL_FUNCTIONS)
                or "local_strings" in spec
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})):
            raise ValueError("FollowCamera update configuration differs from its closed caller profile")
        validate_descriptor(CAMERA_GLOBAL, spec["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    if mode == CAMERA_INIT_MODE:
        from .nobits_globals import validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE, _same_typed
        from .camera_init_calls import EXTERNAL_FUNCTIONS, SOURCE_PATH, REQUIRED_FLAGS, CONTEXT_FILE_SHA256
        if (set(spec) != {"source", "flags", "symbols", "external_functions", "external_globals",
                          "verification_mode", "context", "context_sha256"}
                or not _same_typed(spec.get("source"), SOURCE_PATH) or not _same_typed(spec.get("flags"), REQUIRED_FLAGS)
                or spec.get("context_sha256") != CONTEXT_FILE_SHA256
                or set(spec.get("external_globals", {})) != {CAMERA_GLOBAL}
                or not _same_typed(spec.get("external_functions"), EXTERNAL_FUNCTIONS)
                or "local_strings" in spec
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})):
            raise ValueError("Camera initialization configuration differs from its closed caller profile")
        validate_descriptor(CAMERA_GLOBAL, spec["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    if mode == CAMERA_MANAGER_UPDATE_MODE:
        from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE, _same_typed
        from .camera_manager_update_calls import EXTERNAL_FUNCTIONS, SOURCE_PATH, REQUIRED_FLAGS, CONTEXT_FILE_SHA256
        if (set(spec) != {"source", "flags", "symbols", "external_functions", "external_globals",
                          "verification_mode", "context", "context_sha256"}
                or not _same_typed(spec.get("source"), SOURCE_PATH) or not _same_typed(spec.get("flags"), REQUIRED_FLAGS)
                or spec.get("context_sha256") != CONTEXT_FILE_SHA256
                or set(spec.get("external_globals", {})) != {PLAYER_GLOBAL}
                or not _same_typed(spec.get("external_functions"), EXTERNAL_FUNCTIONS)
                or "local_strings" in spec
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})):
            raise ValueError("CameraManager update configuration differs from its closed caller profile")
        validate_descriptor(PLAYER_GLOBAL, spec["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if mode == RACE_RESET_MODE:
        from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE, _same_typed
        from .race_reset_calls import EXTERNAL_FUNCTIONS
        if (set(spec.get("external_globals", {})) != {PLAYER_GLOBAL}
                or not _same_typed(spec.get("external_functions"), EXTERNAL_FUNCTIONS)
                or "local_strings" in spec
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})):
            raise ValueError("Race configuration differs from its closed caller profile")
        validate_descriptor(PLAYER_GLOBAL, spec["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if mode == DRIVING_HUD_SHOW_MODE:
        from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE, _same_typed
        from .driving_hud_show_calls import EXTERNAL_FUNCTIONS
        if (set(spec.get("external_globals", {})) != {PLAYER_GLOBAL}
                or not _same_typed(spec.get("external_functions"), EXTERNAL_FUNCTIONS)
                or "local_strings" in spec
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})):
            raise ValueError("Driving configuration differs from its closed caller profile")
        validate_descriptor(PLAYER_GLOBAL, spec["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if mode == APPLICATION_INSTANCE_MODE:
        from .nobits_globals import validate_descriptor
        if (set(spec.get("external_globals", {})) != {"gApplication"}
                or "external_functions" in spec or "local_strings" in spec
                or json.dumps(manifest.get("credit"), sort_keys=True) !=
                   json.dumps({"code_bytes": 0, "data_bytes": 0, "complete_units": 0}, sort_keys=True)):
            raise ValueError("singleton configuration differs from its closed no-call profile")
        validate_descriptor("gApplication", spec["external_globals"]["gApplication"])
    if mode in LOCAL_STRING_MODES:
        from .local_string_calls import FUNCTION_PINS, VEHICLE_FUNCTION_PINS
        expected_pins = VEHICLE_FUNCTION_PINS if mode == VEHICLE_LOCAL_STRING_MODE else FUNCTION_PINS
        if (json.dumps(manifest.get("credit"), sort_keys=True) !=
                json.dumps({"code_bytes": 0, "data_bytes": 0, "complete_units": 0}, sort_keys=True)
                or json.dumps(manifest.get("local_strings"), sort_keys=True) !=
                json.dumps(profile["local_strings"], sort_keys=True)
                or spec.get("external_globals") != {}
                or spec.get("external_functions") != expected_pins
                or "local_strings" in spec):
            raise ValueError("local-string configuration differs from registered code/owned literal profile")
    return manifest


def validate_got_retail(retail, spec):
    if verification_mode(spec) == MENU_MANAGER_CTOR_MODE:
        from .menu_manager_ctor import base_context, read_context, verify_live
        record = read_context(spec)
        verify_live(retail, spec, record, base_context(record))
        return record
    if verification_mode(spec) == BUFFER_STREAM_CTOR_MODE:
        from .buffer_stream_ctor import validate_live
        return validate_live(retail, spec)
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import validate_retail as validate_generic_retail
        return validate_generic_retail(retail, spec)
    from .retail_got import normalize_relocations, _read
    manifest = got_manifest(spec)
    if verification_mode(spec) == MENU_FOCUS_MODE:
        from .menu_focus import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == ITEM_SETUP_SCENE_NODE_MODE:
        from .item_setup_scene_node import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == ACHIEVEMENTS_LOCALIZATION_MODE:
        from .achievements_localization import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) in BUFFER_STREAM_OPERATION_SYMBOLS:
        from .buffer_stream_operations import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == HUD_BLINK_MODE:
        from .hud_blink import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == FILE_STREAM_LOAD_MODE:
        from .file_stream_load import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == FILE_STREAM_EXISTS_MODE:
        from .file_stream_exists import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == REMOVE_COLLISIONS_MODE:
        from .character_remove_collisions import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == CHARACTER_BLOOD_PUDDLE_MODE:
        from .character_blood_puddle_objects import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == HIT_WARNING_CTORS_MODE:
        from .hit_warning_constructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == BE_QUICK_DTORS_MODE:
        from .mission_condition_be_quick_destructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == WEAPON_DTORS_MODE:
        from .weapon_destructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == PROTECT_CAR_DTORS_MODE:
        from .mission_condition_protect_car_destructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == HIT_WARNING_DTORS_MODE:
        from .hit_warning_destructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == HUD_ELEMENT_DTORS_MODE:
        from .hud_element_destructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == FILE_MANAGER_CTORS_MODE:
        from .file_manager_constructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == LEVEL_OBJECT_DROP_MODE:
        from .level_object_drop import validate_retail
        validate_retail(retail, manifest)
        return manifest
    if verification_mode(spec) == OBJECTIVE_LOCALIZATION_MODE:
        from .objective_localization import validate_retail
        validate_retail(retail, manifest)
        return manifest
    if verification_mode(spec) == STATISTICS_CONSTRUCTORS_MODE:
        from .statistics_constructor_context import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == ACHIEVEMENT_UPDATE_RULE_MODE:
        from .achievement_update_rule import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == ACHIEVEMENT_UPDATE_STAT_MODE:
        from .achievement_update_stat import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == LOAD_SPAWN_POINTS_MODE:
        from .load_spawn_points import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == WARMUP_FAMILY_MODE:
        from .warmup_family import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == SOUNDFADE_CLEAN_MODE:
        from .soundfade_clean import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == CAR_SOUNDS_UNREGISTER_MODE:
        from .car_sounds_unregister import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == CHARACTER_FREE_BLOOD_MODE:
        from .character_free_blood import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == SIDE_MISSION_NEXT_TIMER_MODE:
        from .side_mission_next_timer import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == METATYPE_FACTORY_MODE:
        from .metatype_factory import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == STREAM_WRITE_STREAM_MODE:
        from .stream_write_stream import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == LOAD_METATYPES_MODE:
        from .load_metatypes import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == SPAWN_NPC_POSITION_MODE:
        from .spawn_npc_position import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == SCENE_NODE_POOL_NAME_MODE:
        from .scene_node_pool_name import validate_retail
        return validate_retail(retail, spec, manifest)
    for name, entry in spec["external_globals"].items():
        if verification_mode(spec) == CHARACTER_ONSPAWN_MODE:
            from .initialized_mutable_globals import describe_global
            from .nobits_globals import _same_typed
            if not _same_typed(describe_global(retail, name), entry):
                raise ValueError(f"{name}: initialized-mutable retail identity differs")
            continue
        if verification_mode(spec) == FOLLOW_CAMERA_UPDATE_MODE:
            from .nobits_globals import describe_global, CAMERA_PROFILE
            if describe_global(retail, name, profile=CAMERA_PROFILE) != entry:
                raise ValueError(f"{name}: Camera NOBITS retail identity differs")
            continue
        if verification_mode(spec) == CAMERA_INIT_MODE:
            from .nobits_globals import describe_global, CAMERA_PROFILE
            if describe_global(retail, name, profile=CAMERA_PROFILE) != entry:
                raise ValueError(f"{name}: Camera NOBITS retail identity differs")
            continue
        if verification_mode(spec) == CAMERA_MANAGER_UPDATE_MODE:
            from .nobits_globals import describe_global, PLAYER_PROFILE
            if describe_global(retail, name, profile=PLAYER_PROFILE) != entry:
                raise ValueError(f"{name}: Camera NOBITS retail identity differs")
            continue
        if verification_mode(spec) in (DRIVING_HUD_SHOW_MODE, RACE_RESET_MODE):
            from .nobits_globals import describe_global, PLAYER_PROFILE
            if describe_global(retail, name, profile=PLAYER_PROFILE) != entry:
                raise ValueError(f"{name}: Driving NOBITS retail identity differs")
            continue
        if verification_mode(spec) == APPLICATION_INSTANCE_MODE:
            from .nobits_globals import describe_global
            if describe_global(retail, name) != entry:
                raise ValueError(f"{name}: singleton NOBITS retail identity differs")
            continue
        symbol = select(retail, name, int(entry["address"], 0), kind="data")
        actual = {"address": hex(symbol.st_value), "size": symbol.st_size,
                  "sha256": digest(symbol_bytes(retail, symbol)), "binding": symbol.st_bind,
                  "type": symbol.st_type, "visibility": symbol.st_other,
                  "relocations": normalize_relocations(retail, symbol.st_value, symbol.st_size)}
        if actual != entry:
            raise ValueError(f"{name}: external global differs from pinned retail evidence")
    if verification_mode(spec) in LOCAL_STRING_MODES:
        for descriptor in manifest["local_strings"].values():
            start, size = int(descriptor["address"], 0), descriptor["size"]
            raw = _read(retail, start, size)
            section = retail.section_for_address(start)
            string_size = descriptor.get("string_size", size)
            padding = bytes.fromhex(descriptor.get("padding_hex", ""))
            if (section is None or section.name != ".rodata" or section.sh_type != SHT_PROGBITS or not section.is_alloc
                    or section.is_nobits or section.sh_flags & 5
                    or start + size > section.sh_addr + section.sh_size
                    or digest(raw) != descriptor["sha256"] or retail.data.count(raw) != 1
                    or string_size + descriptor.get("padding_size", 0) != size
                    or len(padding) != descriptor.get("padding_size", 0) or raw[string_size:] != padding
                    or digest(raw[:string_size]) != descriptor.get("string_sha256", descriptor["sha256"])
                    or retail.data.count(raw[:string_size]) != 1
                    or raw[string_size-1:string_size] != b"\0" or b"\0" in raw[:string_size-1]
                    or normalize_relocations(retail, start, size)):
                raise ValueError("local filename differs from pinned retail span/ownership")
    return manifest


def unit_record_validator(spec):
    """validate_unit_record bound to one unit, for callers with many records of it."""
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import record_checker
        return record_checker(spec)
    return lambda record: validate_unit_record(spec, record)


def validate_unit_record(spec, record):
    mode = verification_mode(spec)
    if mode == MENU_MANAGER_CTOR_MODE:
        from .menu_manager_ctor import validate_unit_record as validate_menu_manager_record
        return validate_menu_manager_record(spec, record)
    if mode == BUFFER_STREAM_CTOR_MODE:
        from .buffer_stream_ctor import validate_unit_record as validate_ctor_record
        return validate_ctor_record(spec, record)
    if mode not in CONTEXT_MODES:
        return validate_record(spec, record)
    if mode in GENERIC_MODES:
        from .got_generic import check_record as check_generic_record
        return check_generic_record(spec, record)
    manifest = got_manifest(spec)
    if mode == MENU_FOCUS_MODE:
        from .menu_focus import validate_unit_record as validate_menu_focus_record
        return validate_menu_focus_record(spec, record, manifest)
    if mode == ITEM_SETUP_SCENE_NODE_MODE:
        from .item_setup_scene_node import validate_unit_record as validate_item_setup_record
        return validate_item_setup_record(spec, record, manifest)
    if mode == ACHIEVEMENTS_LOCALIZATION_MODE:
        from .achievements_localization import validate_unit_record as validate_achievements_localization_record
        return validate_achievements_localization_record(spec, record, manifest)
    if mode in BUFFER_STREAM_OPERATION_SYMBOLS:
        from .buffer_stream_operations import validate_unit_record as validate_buffer_operation_record
        return validate_buffer_operation_record(spec, record, manifest)
    if mode == HUD_BLINK_MODE:
        from .hud_blink import validate_unit_record as validate_hud_blink_record
        return validate_hud_blink_record(spec, record, manifest)
    if mode == FILE_STREAM_LOAD_MODE:
        from .file_stream_load import validate_unit_record as validate_file_stream_record
        return validate_file_stream_record(spec, record, manifest)
    if mode == FILE_STREAM_EXISTS_MODE:
        from .file_stream_exists import validate_unit_record as validate_file_stream_exists_record
        return validate_file_stream_exists_record(spec, record, manifest)
    if mode == REMOVE_COLLISIONS_MODE:
        from .character_remove_collisions import validate_unit_record as validate_remove_collisions_record
        return validate_remove_collisions_record(spec, record, manifest)
    if mode == CHARACTER_BLOOD_PUDDLE_MODE:
        from .character_blood_puddle_objects import validate_unit_record as validate_character_blood_puddle_record
        return validate_character_blood_puddle_record(spec, record, manifest)
    if mode == HIT_WARNING_CTORS_MODE:
        from .hit_warning_constructors import validate_unit_record as validate_hit_warning_record
        return validate_hit_warning_record(spec, record, manifest)
    if mode == BE_QUICK_DTORS_MODE:
        from .mission_condition_be_quick_destructors import validate_unit_record as validate_be_quick_record
        return validate_be_quick_record(spec, record, manifest)
    if mode == WEAPON_DTORS_MODE:
        from .weapon_destructors import validate_unit_record as validate_weapon_record
        return validate_weapon_record(spec, record, manifest)
    if mode == PROTECT_CAR_DTORS_MODE:
        from .mission_condition_protect_car_destructors import validate_unit_record as validate_protect_car_record
        return validate_protect_car_record(spec, record, manifest)
    if mode == HIT_WARNING_DTORS_MODE:
        from .hit_warning_destructors import validate_unit_record as validate_hit_warning_dtors_record
        return validate_hit_warning_dtors_record(spec, record, manifest)
    if mode == HUD_ELEMENT_DTORS_MODE:
        from .hud_element_destructors import validate_unit_record as validate_hud_element_dtors_record
        return validate_hud_element_dtors_record(spec, record, manifest)
    if mode == FILE_MANAGER_CTORS_MODE:
        from .file_manager_constructors import validate_unit_record as validate_file_manager_record
        return validate_file_manager_record(spec, record, manifest)
    if mode == STATISTICS_CONSTRUCTORS_MODE:
        from .statistics_constructor_context import validate_unit_record as validate_statistics_record
        return validate_statistics_record(spec, record, manifest)
    if mode == ACHIEVEMENT_UPDATE_RULE_MODE:
        from .achievement_update_rule import validate_unit_record as validate_achievement_record
        return validate_achievement_record(spec, record, manifest)
    if mode == ACHIEVEMENT_UPDATE_STAT_MODE:
        from .achievement_update_stat import validate_unit_record as validate_stat_record
        return validate_stat_record(spec, record, manifest)
    if mode == LOAD_SPAWN_POINTS_MODE:
        from .load_spawn_points import validate_unit_record as validate_spawn_points_record
        return validate_spawn_points_record(spec, record, manifest)
    if mode == WARMUP_FAMILY_MODE:
        from .warmup_family import check_record
        return check_record(spec, record, manifest)
    if mode == SOUNDFADE_CLEAN_MODE:
        from .soundfade_clean import check_record
        return check_record(spec, record, manifest)
    if mode == CAR_SOUNDS_UNREGISTER_MODE:
        from .car_sounds_unregister import check_record
        return check_record(spec, record, manifest)
    if mode == CHARACTER_FREE_BLOOD_MODE:
        from .character_free_blood import check_record
        return check_record(spec, record, manifest)
    if mode == SIDE_MISSION_NEXT_TIMER_MODE:
        from .side_mission_next_timer import check_record
        return check_record(spec, record, manifest)
    if mode == METATYPE_FACTORY_MODE:
        from .metatype_factory import validate_unit_record as validate_factory_record
        return validate_factory_record(spec, record, manifest)
    if mode == STREAM_WRITE_STREAM_MODE:
        from .stream_write_stream import check_record
        return check_record(spec, record, manifest)
    if mode == LOAD_METATYPES_MODE:
        from .load_metatypes import validate_unit_record as validate_metatypes_record
        return validate_metatypes_record(spec, record, manifest)
    if mode == SPAWN_NPC_POSITION_MODE:
        from .spawn_npc_position import check_record
        return check_record(spec, record, manifest)
    if mode == SCENE_NODE_POOL_NAME_MODE:
        from .scene_node_pool_name import validate_unit_record as validate_pool_name_record
        return validate_pool_name_record(spec, record, manifest)
    entries = binding_specs(spec)
    if mode == LEVEL_OBJECT_DROP_MODE:
        from .level_object_drop import check_record
        check_record(spec, record, entries)
        return entries
    if mode == OBJECTIVE_LOCALIZATION_MODE:
        from .objective_localization import check_record
        return check_record(spec, manifest, record, entries)
    tag = "local_string_got_linked_code" if mode in LOCAL_STRING_MODES else "got_linked_code"
    if mode == CHARACTER_ONSPAWN_MODE:
        from .nobits_globals import _same_typed
        from .initialized_mutable_globals import GLOBAL, validate_descriptor
        expected = {"verification": tag, "external_functions": entries,
                    "external_globals": spec["external_globals"], "context_sha256": spec["context_sha256"],
                    "context_profile": manifest["profile"]}
        if not all(_same_typed(record.get(key), value) for key, value in expected.items()):
            raise ValueError("OnSpawn verification record typed metadata differs")
        validate_descriptor(GLOBAL, record["external_globals"][GLOBAL])
    if mode == FOLLOW_CAMERA_UPDATE_MODE:
        from .nobits_globals import _same_typed, validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE
        expected = {"verification": tag, "external_functions": entries,
                    "external_globals": spec["external_globals"], "context_sha256": spec["context_sha256"],
                    "context_profile": manifest["profile"]}
        if not all(_same_typed(record.get(key), value) for key, value in expected.items()):
            raise ValueError("FollowCamera verification record typed metadata differs")
        validate_descriptor(CAMERA_GLOBAL, record["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    if mode == CAMERA_INIT_MODE:
        from .nobits_globals import _same_typed, validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE
        expected = {"verification": tag, "external_functions": entries,
                    "external_globals": spec["external_globals"], "context_sha256": spec["context_sha256"],
                    "context_profile": manifest["profile"]}
        if not all(_same_typed(record.get(key), value) for key, value in expected.items()):
            raise ValueError("Camera initialization verification record typed metadata differs")
        validate_descriptor(CAMERA_GLOBAL, record["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    if mode == CAMERA_MANAGER_UPDATE_MODE:
        from .nobits_globals import _same_typed, validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE
        expected = {"verification": tag, "external_functions": entries,
                    "external_globals": spec["external_globals"], "context_sha256": spec["context_sha256"],
                    "context_profile": manifest["profile"]}
        if not all(_same_typed(record.get(key), value) for key, value in expected.items()):
            raise ValueError("CameraManager update verification record typed metadata differs")
        validate_descriptor(PLAYER_GLOBAL, record["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if (record.get("verification") != tag
            or record.get("external_functions") != entries
            or record.get("external_globals") != spec["external_globals"]
            or record.get("context_sha256") != spec["context_sha256"]
            or record.get("context_profile") != manifest["profile"]):
        raise ValueError("GOT verification record disagrees with configuration/context")
    if mode in LOCAL_STRING_MODES and json.dumps(record.get("local_strings"), sort_keys=True) != json.dumps(
            manifest["local_strings"], sort_keys=True):
        raise ValueError("local-string record disagrees with pinned literal context")
    return entries


def tool(name, *args, **kwargs):
    command = os.environ.get("ARM_PREFIX", "arm-eabi-") + name
    return subprocess.run([command, *map(str, args)], check=True, **kwargs)


def check_compiler():
    version = tool("gcc", "-dumpversion", capture_output=True, text=True).stdout.strip()
    if version != "4.4.0":
        raise ValueError(f"expected GCC 4.4.0, found {version!r}")


def checked_elf(path, file_type):
    elf = ElfFile.load(str(path))
    if elf.e_machine != EM_ARM or elf.e_type != file_type:
        raise ValueError(f"{path}: unexpected ELF machine or type")
    return elf


def asm_symbol(elf, symbol):
    """Emit a local reference slice with ARM/Thumb/data mapping symbols."""
    name = symbol.name
    if not SYMBOL_NAME.fullmatch(name):
        raise ValueError(f"{name}: unsupported assembler symbol name")
    data = symbol_bytes(elf, symbol)
    section = elf.sections[symbol.st_shndx]
    flags = "ax" if symbol.is_func else "aw" if section.sh_flags & 1 else "a"
    mode = "t" if symbol.is_thumb else "a" if symbol.is_func else "d"
    start = address(symbol)
    mappings = {0: mode}
    if symbol.is_func:
        for marker in elf.symbols:
            match = MAPPING_NAME.fullmatch(marker.name) if marker.table == ".symtab" else None
            if match and marker.st_shndx == symbol.st_shndx and start < marker.st_value < start + len(data):
                mappings[marker.st_value - start] = match[1]
    lines = [
        f'.section {section.name}.{name},"{flags}",%progbits',
        f".balign {4 if not symbol.is_thumb or start % 4 == 0 else 2}",
        f".global {name}",
        f".type {name},%{'function' if symbol.is_func else 'object'}",
    ]
    if symbol.is_thumb:
        lines.extend((".thumb", ".thumb_func"))
    elif symbol.is_func:
        # Slices are concatenated into one source; reset the state a previous Thumb slice set,
        # or GNU as marks this ARM function (e.g. a _ZThn ARM thunk) as Thumb.
        lines.append(".arm")
    lines.append(f"{name}:")
    edges = sorted(mappings) + [len(data)]
    for begin, end in zip(edges, edges[1:]):
        lines.append(f"${mappings[begin]}.{name}.{begin}:")
        for offset in range(begin, end, 16):
            lines.append(".byte " + ",".join(hex(b) for b in data[offset:min(end, offset + 16)]))
    lines.append(f".size {name}, .-{name}")
    return "\n".join(lines) + "\n"


def assemble_reference(asm, output, architecture):
    # GNU as 2.19 marks raw byte directives as data. Replace its mapping
    # symbols with the original modes recorded by asm_symbol().
    raw = output.with_suffix(".raw.o")
    tool("as", architecture, "-o", raw, asm)
    tool("objcopy", "--strip-symbol=$a", "--strip-symbol=$t", "--strip-symbol=$d", raw, output)
    elf = checked_elf(output, ET_REL)
    for symbol in elf.defined_symbols(".symtab"):
        if (0 < symbol.st_shndx < len(elf.sections) and elf.sections[symbol.st_shndx].is_exec
                and (match := MAPPING_NAME.fullmatch(symbol.name))):
            tool("objcopy", "--redefine-sym", f"{symbol.name}=${match[1]}", output)


def link_object(obj, output, placements, *, bindings=None):
    script = output.with_suffix(".ld")
    script.write_text(
        "SECTIONS {\n" + "".join(
            f"  {section} 0x{location:x} : {{ KEEP(*({section})) }}\n"
            for section, location in sorted(placements.items(), key=lambda item: item[1])
        ) + "}\n",
        encoding="ascii",
    )
    arguments = []
    if bindings:
        asm = output.with_suffix(".bindings.s")
        binding_obj = output.with_suffix(".bindings.o")
        asm.write_text(binding_assembly(bindings), encoding="ascii")
        arm_code = any("arm_code" in entry for entry in bindings.values())
        tool("as", "-march=armv5te", *(["-meabi=5"] if arm_code else []), "-o", binding_obj, asm)
        declarations = checked_elf(binding_obj, ET_REL)
        if any(section.is_alloc and section.sh_size for section in declarations.sections):
            raise ValueError("external Thumb bindings must contain no allocated bytes")
        if arm_code:
            public = [s for s in declarations.defined_symbols(".symtab") if s.st_bind > 0]
            if (declarations.e_flags != 0x05000000 or list(relocations(declarations))
                    or len(public) != len(bindings) or {s.name for s in public} != set(bindings)
                    or any((s.st_size, s.st_bind, s.st_type, s.st_other) != (0, 1, 2, 0)
                           for s in public)):
                raise ValueError("defined ARM binding metadata must be exact zero-byte EABI5 declarations")
        for name, entry in bindings.items():
            symbol, = (s for s in declarations.defined_symbols(".symtab") if s.name == name)
            if (symbol.st_shndx != SHN_ABS or not symbol.is_func
                    or symbol.is_thumb != bool(int(entry["address"], 0) & 1)
                    or symbol.st_value != int(entry["address"], 0)):
                raise ValueError(f"{name}: invalid absolute function declaration")
        arguments = [binding_obj, "--gc-sections"]
    tool("ld", "-T", script, "-o", output, obj, *arguments)
    return checked_elf(output, ET_EXEC)


def retail_records(elf):
    records = {}
    attribution = attribute_symbols(elf)
    indices = {id(symbol): index for index, symbol in enumerate(
        s for s in elf.symbols if s.table == ".symtab")}
    sites = relocation_sites(elf)
    for unit, spec in CONFIG["units"].items():
        records[unit] = {}
        mode = verification_mode(spec)
        manifest = validate_got_retail(elf, spec) if mode in CONTEXT_MODES else None
        if mode in GENERIC_MODES:
            # validate_got_retail has proven every binding (Thumb, PLT and ARM-mode) live.
            from .got_generic import external_bindings, record_fields
            dependencies = external_bindings(spec)
            fields = record_fields(spec)  # derived from the unit alone, so once per unit
        else:
            dependencies = retail_bindings(elf, spec)
        for name, entry in spec["symbols"].items():
            symbol = select(elf, name, int(entry["address"], 0), kind=entry["kind"])
            assert_relocation_free(elf, symbol, sites)
            data = symbol_bytes(elf, symbol)
            section_name = elf.sections[symbol.st_shndx].name
            allowed = [".text"] if entry["kind"] == "code" else CONFIG["stored_data_sections"]
            if section_name not in allowed:
                raise ValueError(f"{name}: unexpected retail section {section_name}")
            assigned = attribution[indices[id(symbol)]]
            origin = "game" if assigned.area not in ("libraries", "unassigned") else assigned.area
            records[unit][name] = {
                "origin": origin,
                "section": section_name, "size": len(data), "sha256": digest(data),
            }
            if mode in GENERIC_MODES:
                records[unit][name].update(fields)
            elif mode in CONTEXT_MODES:
                records[unit][name].update(
                    verification=("local_string_got_linked_code" if mode in LOCAL_STRING_MODES else "got_linked_code"), external_functions=dependencies,
                    external_globals=spec["external_globals"], context_sha256=spec["context_sha256"],
                    context_profile=manifest["profile"])
                if mode in LOCAL_STRING_MODES:
                    records[unit][name]["local_strings"] = manifest["local_strings"]
            elif dependencies:
                records[unit][name].update(verification="linked_code", external_functions=dependencies)
    return records


def prepare_targets(elf, out=BUILD):
    for unit, spec in CONFIG["units"].items():
        target = out / "target" / f"{unit}.o"
        target.parent.mkdir(parents=True, exist_ok=True)
        if verification_mode(spec) == BE_QUICK_DTORS_MODE:
            from .mission_condition_be_quick_destructors import prepare_diagnostic_target
            prepare_diagnostic_target(elf, target, spec, tool=tool, asm_symbol=asm_symbol)
            continue
        if verification_mode(spec) == WEAPON_DTORS_MODE:
            from .weapon_destructors import prepare_diagnostic_target
            prepare_diagnostic_target(elf, target, spec, tool=tool, asm_symbol=asm_symbol)
            continue
        if verification_mode(spec) == PROTECT_CAR_DTORS_MODE:
            from .mission_condition_protect_car_destructors import prepare_diagnostic_target
            prepare_diagnostic_target(elf, target, spec, tool=tool, asm_symbol=asm_symbol)
            continue
        if verification_mode(spec) == HIT_WARNING_DTORS_MODE:
            from .hit_warning_destructors import prepare_diagnostic_target
            prepare_diagnostic_target(elf, target, spec, tool=tool, asm_symbol=asm_symbol)
            continue
        if verification_mode(spec) == HUD_ELEMENT_DTORS_MODE:
            from .hud_element_destructors import prepare_diagnostic_target
            prepare_diagnostic_target(elf, target, spec, tool=tool, asm_symbol=asm_symbol)
            continue
        asm = target.with_suffix(".s")
        asm.write_text(
            "".join(asm_symbol(elf, select(elf, name, int(entry["address"], 0), kind=entry["kind"]))
                    for name, entry in spec["symbols"].items()),
            encoding="ascii",
        )
        architecture, = (flag for flag in spec["flags"] if flag.startswith("-march="))
        assemble_reference(asm, target, architecture)
        reference = checked_elf(target, ET_REL)
        for name, entry in spec["symbols"].items():
            original = select(elf, name, int(entry["address"], 0), kind=entry["kind"])
            copied = select(reference, name, kind=entry["kind"])
            if original.is_thumb != copied.is_thumb or symbol_bytes(elf, original) != symbol_bytes(reference, copied):
                raise ValueError(f"{name}: generated reference object differs")


def check_bytes(name, stage, actual, record, expected=None):
    actual_hash = digest(actual)
    if len(actual) == record["size"] and actual_hash == record["sha256"]:
        return
    prefix = f"{name}: {stage} bytes differ from retail"
    if expected is None:
        raise ValueError(
            f"{prefix}; expected {record['size']} bytes (SHA-256 {record['sha256']}), "
            f"got {len(actual)} bytes (SHA-256 {actual_hash})"
        )
    reference = expected()
    for offset, (want, got) in enumerate(zip(reference, actual)):
        if want != got:
            raise ValueError(
                f"{prefix} at +0x{offset:x}: expected 0x{want:02x}, got 0x{got:02x} "
                f"(expected size {len(reference)}, actual size {len(actual)})"
            )
    raise ValueError(f"{prefix}; expected size {len(reference)}, actual size {len(actual)}")


def verify(records, out=BUILD, *, retail=None):
    check_compiler()

    def check(name, entry, image, symbol, record, stage):
        def reference():
            original = select(retail, name, int(entry["address"], 0), kind=entry["kind"])
            return symbol_bytes(retail, original)

        check_bytes(name, stage, symbol_bytes(image, symbol), record,
                    reference if retail is not None else None)

    for unit, spec in CONFIG["units"].items():
        mode = verification_mode(spec)
        if mode == LEVEL_OBJECT_DROP_MODE:
            got_manifest(spec)
        if mode in (OBJECTIVE_LOCALIZATION_MODE, ACHIEVEMENT_UPDATE_RULE_MODE, ACHIEVEMENT_UPDATE_STAT_MODE, LOAD_SPAWN_POINTS_MODE, WARMUP_FAMILY_MODE, CAR_SOUNDS_UNREGISTER_MODE, SOUNDFADE_CLEAN_MODE, CHARACTER_FREE_BLOOD_MODE, SIDE_MISSION_NEXT_TIMER_MODE, METATYPE_FACTORY_MODE, STREAM_WRITE_STREAM_MODE, LOAD_METATYPES_MODE, SPAWN_NPC_POSITION_MODE, SCENE_NODE_POOL_NAME_MODE, *BUFFER_STREAM_OPERATION_SYMBOLS, HUD_BLINK_MODE, FILE_STREAM_LOAD_MODE, FILE_STREAM_EXISTS_MODE, FILE_MANAGER_CTORS_MODE, CHARACTER_BLOOD_PUDDLE_MODE, REMOVE_COLLISIONS_MODE, HIT_WARNING_CTORS_MODE, HIT_WARNING_DTORS_MODE, BE_QUICK_DTORS_MODE, WEAPON_DTORS_MODE, PROTECT_CAR_DTORS_MODE, HUD_ELEMENT_DTORS_MODE, ITEM_SETUP_SCENE_NODE_MODE, ACHIEVEMENTS_LOCALIZATION_MODE, MENU_FOCUS_MODE):
            got_manifest(spec)
        obj = out / "base" / f"{unit}.o"
        obj.parent.mkdir(parents=True, exist_ok=True)
        check_unit_source(spec, tool)
        if mode == STATISTICS_CONSTRUCTORS_MODE:
            from .statistics_constructor_context import compile_original
            compile_original(obj, spec, tool=tool)
        elif mode == BUFFER_STREAM_CTOR_MODE:
            from .buffer_stream_ctor import compile_candidate
            compile_candidate(spec, obj, tool=tool)
        else:
            tool("gcc", *spec["flags"], "-c", ROOT / spec["source"], "-o", obj)
        compiled = checked_elf(obj, ET_REL)
        sites = relocation_sites(compiled)
        placements = {}
        if mode in GENERIC_MODES:
            from .got_generic import external_bindings
            from .got_generic import object_symbol_name
            bindings = external_bindings(spec)
        else:
            object_symbol_name = lambda image, spec, name: name
            bindings = binding_specs(spec)
        arm_code = any("arm_code" in entry for entry in bindings.values())
        if arm_code and mode != "default":
            raise ValueError("defined ARM callees require a separately registered GOT caller profile")
        selected = []
        validate = unit_record_validator(spec)
        for name, entry in spec["symbols"].items():
            symbol = select(compiled, object_symbol_name(compiled, spec, name), kind=entry["kind"])
            record = records[unit][name]
            validate(record)
            if not bindings and mode not in CONTEXT_MODES:
                assert_relocation_free(compiled, symbol, sites)
            expected_address = int(entry["address"], 0)
            if symbol.is_func and bool(expected_address & 1) != symbol.is_thumb:
                raise ValueError(f"{name}: compiled instruction mode differs from retail")
            if bindings or mode in CONTEXT_MODES:
                if symbol.st_size != record["size"]:
                    raise ValueError(f"{name}: compiled size differs from retail")
                selected.append(symbol)
            else:
                check(name, entry, compiled, symbol, record, "compiled")
            if mode in GENERIC_MODES:
                continue  # placements come from got_generic.selected_layout below
            section = compiled.sections[symbol.st_shndx].name
            if not SYMBOL_NAME.fullmatch(section) or section in placements or address(symbol) != 0:
                raise ValueError(f"{name}: expected a distinct input section starting at its symbol")
            placements[section] = expected_address - int(symbol.is_thumb)
        if mode in GENERIC_MODES:
            from .got_generic import selected_layout
            layout = selected_layout(compiled, spec)[0].values()
            if not all(SYMBOL_NAME.fullmatch(row[0]) for row in layout):
                raise ValueError("generic GOT: unsupported selected section name")
            placements = {row[0]: row[1] for row in layout}

        if mode == MENU_MANAGER_CTOR_MODE:
            from .menu_manager_ctor import build_link as build_menu_manager_ctors
            linked = build_menu_manager_ctors(obj, out / "base" / f"{unit}.elf", placements,
                                              spec, tool=tool, retail=retail)
        elif mode == LEVEL_OBJECT_DROP_MODE:
            from .level_object_drop_context import build_context as build_level_object_context
            manifest = validate_got_retail(retail, spec) if retail is not None else got_manifest(spec)
            linked = build_level_object_context(obj, out / "base" / f"{unit}.elf", placements,
                                                manifest, tool=tool, retail=retail)
        elif mode == OBJECTIVE_LOCALIZATION_MODE:
            from .objective_localization_context import build_context as build_objective_context
            manifest = validate_got_retail(retail, spec) if retail is not None else got_manifest(spec)
            linked = build_objective_context(obj, out / "base" / f"{unit}.elf", placements,
                                             manifest, tool=tool, retail=retail)
        elif mode == STATISTICS_CONSTRUCTORS_MODE:
            from .statistics_constructor_context import build_context as build_statistics_context
            linked = build_statistics_context(obj, out / "base" / f"{unit}.elf", spec, got_manifest(spec), tool=tool, retail=retail)
        elif mode == ACHIEVEMENT_UPDATE_RULE_MODE:
            from .achievement_update_rule import build_context as build_achievement_context
            linked = build_achievement_context(obj, out / "base" / f"{unit}.elf", spec, tool=tool, retail=retail)
        elif mode == ACHIEVEMENT_UPDATE_STAT_MODE:
            from .achievement_update_stat import build_context as build_stat_context
            linked = build_stat_context(obj, out / "base" / f"{unit}.elf", spec, tool=tool, retail=retail)
        elif mode == LOAD_SPAWN_POINTS_MODE:
            from .load_spawn_points import build_context as build_spawn_points_context
            linked = build_spawn_points_context(obj, out / "base" / f"{unit}.elf", spec, tool=tool, retail=retail)
        elif mode == WARMUP_FAMILY_MODE:
            from .warmup_family import build_context as build_warmup_context
            linked = build_warmup_context(obj, out / "base" / f"{unit}.elf", placements,
                                          spec, tool=tool, retail=retail)
        elif mode == SOUNDFADE_CLEAN_MODE:
            from .soundfade_clean import build_context as build_soundfade_context
            linked = build_soundfade_context(obj, out / "base" / f"{unit}.elf", placements,
                                             spec, tool=tool, retail=retail)
        elif mode == CAR_SOUNDS_UNREGISTER_MODE:
            from .car_sounds_unregister import build_context as build_car_sounds_context
            linked = build_car_sounds_context(obj, out / "base" / f"{unit}.elf", placements,
                                             spec, tool=tool, retail=retail)
        elif mode == CHARACTER_FREE_BLOOD_MODE:
            from .character_free_blood import build_context as build_character_blood_context
            linked = build_character_blood_context(obj, out / "base" / f"{unit}.elf", placements,
                                                  spec, tool=tool, retail=retail)
        elif mode == SIDE_MISSION_NEXT_TIMER_MODE:
            from .side_mission_next_timer import build_context as build_side_mission_timer_context
            linked = build_side_mission_timer_context(obj, out / "base" / f"{unit}.elf", placements,
                                                     spec, tool=tool, retail=retail)
        elif mode == METATYPE_FACTORY_MODE:
            from .metatype_factory import build_context as build_metatype_factory_context
            linked = build_metatype_factory_context(obj, out / "base" / f"{unit}.elf",
                                                   spec, tool=tool, retail=retail)
        elif mode == STREAM_WRITE_STREAM_MODE:
            from .stream_write_stream import build_context as build_stream_write_context
            linked = build_stream_write_context(obj, out / "base" / f"{unit}.elf", placements,
                                               spec, tool=tool, retail=retail)
        elif mode == LOAD_METATYPES_MODE:
            from .load_metatypes import build_context as build_metatypes_context
            linked = build_metatypes_context(obj, out / "base" / f"{unit}.elf",
                                             spec, tool=tool, retail=retail)
        elif mode == SPAWN_NPC_POSITION_MODE:
            from .spawn_npc_position import build_context as build_spawn_npc_position_context
            linked = build_spawn_npc_position_context(obj, out / "base" / f"{unit}.elf", placements,
                                                      spec, tool=tool, retail=retail)
        elif mode == SCENE_NODE_POOL_NAME_MODE:
            from .scene_node_pool_name import build_context as build_pool_name_context
            linked = build_pool_name_context(obj, out / "base" / f"{unit}.elf",
                                             spec, tool=tool, retail=retail)
        elif mode == MENU_FOCUS_MODE:
            from .menu_focus import build_context as build_menu_focus_context
            linked = build_menu_focus_context(obj, out / "base" / f"{unit}.elf",
                                             spec, tool=tool, retail=retail)
        elif mode == ITEM_SETUP_SCENE_NODE_MODE:
            from .item_setup_scene_node import build_context as build_item_setup_context
            linked = build_item_setup_context(obj, out / "base" / f"{unit}.elf",
                                            spec, tool=tool, retail=retail)
        elif mode == ACHIEVEMENTS_LOCALIZATION_MODE:
            from .achievements_localization import build_context as build_achievements_localization_context
            linked = build_achievements_localization_context(obj, out / "base" / f"{unit}.elf",
                                                            spec, tool=tool, retail=retail)
        elif mode in BUFFER_STREAM_OPERATION_SYMBOLS:
            from .buffer_stream_operations import build_context as build_buffer_operation_context
            linked = build_buffer_operation_context(obj, out / "base" / f"{unit}.elf",
                                                    spec, tool=tool, retail=retail)
        elif mode == HUD_BLINK_MODE:
            from .hud_blink import build_context as build_hud_blink_context
            linked = build_hud_blink_context(obj, out / "base" / f"{unit}.elf",
                                           spec, tool=tool, retail=retail)
        elif mode == FILE_STREAM_LOAD_MODE:
            from .file_stream_load import build_context as build_file_stream_context
            linked = build_file_stream_context(obj, out / "base" / f"{unit}.elf",
                                              spec, tool=tool, retail=retail)
        elif mode == FILE_STREAM_EXISTS_MODE:
            from .file_stream_exists import build_context as build_exists_context
            linked = build_exists_context(obj, out / "base" / f"{unit}.elf",
                                          spec, tool=tool, retail=retail)
        elif mode == FILE_MANAGER_CTORS_MODE:
            from .file_manager_constructors import build_context as build_file_manager_context
            linked = build_file_manager_context(obj, out / "base" / f"{unit}.elf",
                                               spec, tool=tool, retail=retail)
        elif mode == REMOVE_COLLISIONS_MODE:
            from .character_remove_collisions import build_context as build_remove_collisions_context
            linked = build_remove_collisions_context(obj, out / "base" / f"{unit}.elf",
                                                          spec, tool=tool, retail=retail)
        elif mode == CHARACTER_BLOOD_PUDDLE_MODE:
            from .character_blood_puddle_objects import build_context as build_character_blood_puddle_context
            linked = build_character_blood_puddle_context(obj, out / "base" / f"{unit}.elf",
                                                          spec, tool=tool, retail=retail)
        elif mode == HIT_WARNING_CTORS_MODE:
            from .hit_warning_constructors import build_context as build_hit_warning_context
            linked = build_hit_warning_context(obj, out / "base" / f"{unit}.elf",
                                               spec, tool=tool, retail=retail)
        elif mode == BE_QUICK_DTORS_MODE:
            from .mission_condition_be_quick_destructors import build_context as build_be_quick_context
            linked = build_be_quick_context(obj, out / "base" / f"{unit}.elf",
                                            spec, tool=tool, retail=retail)
        elif mode == WEAPON_DTORS_MODE:
            from .weapon_destructors import build_context as build_weapon_context
            linked = build_weapon_context(obj, out / "base" / f"{unit}.elf",
                                            spec, tool=tool, retail=retail)
        elif mode == PROTECT_CAR_DTORS_MODE:
            from .mission_condition_protect_car_destructors import build_context as build_protect_car_context
            linked = build_protect_car_context(obj, out / "base" / f"{unit}.elf",
                                            spec, tool=tool, retail=retail)
        elif mode == HIT_WARNING_DTORS_MODE:
            from .hit_warning_destructors import build_context as build_hit_warning_dtors_context
            linked = build_hit_warning_dtors_context(obj, out / "base" / f"{unit}.elf",
                                                     spec, tool=tool, retail=retail)
        elif mode == HUD_ELEMENT_DTORS_MODE:
            from .hud_element_destructors import build_context as build_hud_element_dtors_context
            linked = build_hud_element_dtors_context(obj, out / "base" / f"{unit}.elf",
                                                     spec, tool=tool, retail=retail)
        elif mode == BUFFER_STREAM_CTOR_MODE:
            from .buffer_stream_ctor import build_link
            linked = build_link(obj, out / "base" / f"{unit}.elf", placements,
                                spec, tool=tool, retail=retail)
        elif mode in GENERIC_MODES:
            from .got_generic import build_context as build_generic_context
            linked = build_generic_context(obj, out / "base" / f"{unit}.elf", placements, spec,
                                           records[unit], tool=tool, retail=retail)
        elif mode in CONTEXT_MODES:
            from .got_calls import validate_object as validate_got_object
            from .got_build import build_context
            manifest = got_manifest(spec)
            if mode in LOCAL_STRING_MODES:
                from .local_string_calls import validate_object as validate_local_object, VEHICLE_PROFILE
                validate_local_object(compiled, selected, bindings,
                                      **({"profile": VEHICLE_PROFILE} if mode == VEHICLE_LOCAL_STRING_MODE else {}))
            elif mode == APPLICATION_INSTANCE_MODE:
                from .application_instance_calls import validate_object as validate_instance_object
                validate_instance_object(compiled, selected, bindings, spec["external_globals"])
            elif mode == CHARACTER_ONSPAWN_MODE:
                from .character_onspawn_calls import validate_object as validate_spawn_object
                validate_spawn_object(compiled, selected, bindings, spec["external_globals"])
            elif mode == FOLLOW_CAMERA_UPDATE_MODE:
                from .follow_camera_update_calls import validate_object as validate_follow_object
                validate_follow_object(compiled, selected, bindings, spec["external_globals"])
            elif mode == CAMERA_INIT_MODE:
                from .camera_init_calls import validate_object as validate_follow_object
                validate_follow_object(compiled, selected, bindings, spec["external_globals"])
            elif mode == CAMERA_MANAGER_UPDATE_MODE:
                from .camera_manager_update_calls import validate_object as validate_follow_object
                validate_follow_object(compiled, selected, bindings, spec["external_globals"])
            elif mode == RACE_RESET_MODE:
                from .race_reset_calls import validate_object as validate_race_object
                validate_race_object(compiled, selected, bindings, spec["external_globals"])
            elif mode == DRIVING_HUD_SHOW_MODE:
                from .driving_hud_show_calls import validate_object as validate_driving_object
                validate_driving_object(compiled, selected, bindings, spec["external_globals"])
            else:
                validate_got_object(compiled, selected, bindings, spec["external_globals"])
            if retail is not None:
                retail_bindings(retail, spec)
                validate_got_retail(retail, spec)
            linked = build_context(obj, out / "base" / f"{unit}.elf", placements,
                                   manifest, tool=tool, retail=retail,
                                   **({"profile": manifest["profile"]} if mode in (*LOCAL_STRING_MODES, APPLICATION_INSTANCE_MODE, DRIVING_HUD_SHOW_MODE, RACE_RESET_MODE, FOLLOW_CAMERA_UPDATE_MODE, CAMERA_INIT_MODE, CAMERA_MANAGER_UPDATE_MODE, CHARACTER_ONSPAWN_MODE) else {}))
        else:
            if bindings:
                validate_object(compiled, selected, bindings, allow_self_calls=True)
                if retail is not None:
                    retail_bindings(retail, spec)
            linked = link_object(obj, out / "base" / f"{unit}.elf", placements, bindings=bindings)
            if bindings:
                from .self_calls import validate_linked as validate_linked_self_calls
                validate_linked_self_calls(compiled, selected, bindings, linked)
        if arm_code:
            validate_linked_arm_calls(compiled, selected, bindings, linked)
        linked_sites = relocation_sites(linked)
        for name, entry in spec["symbols"].items():
            symbol = select(linked, object_symbol_name(linked, spec, name), int(entry["address"], 0), kind=entry["kind"])
            assert_relocation_free(linked, symbol, linked_sites)
            check(name, entry, linked, symbol, records[unit][name], "linked")
            stage = ("GOT object/context validated; linked bytes exact" if mode in CONTEXT_MODES else
                     "object relocations validated; linked bytes exact" if bindings else "compiled and linked")
            print(f"OK {name}: {symbol.st_size} bytes at {entry['address']} ({stage})")
        if mode == BE_QUICK_DTORS_MODE:
            from .mission_condition_be_quick_destructors import prepare_diagnostic_view
            prepare_diagnostic_view(linked, out / "base" / f"{unit}.objdiff.elf", spec, tool=tool)
        elif mode == WEAPON_DTORS_MODE:
            from .weapon_destructors import prepare_diagnostic_view
            prepare_diagnostic_view(linked, out / "base" / f"{unit}.objdiff.elf", spec, tool=tool)
        elif mode == PROTECT_CAR_DTORS_MODE:
            from .mission_condition_protect_car_destructors import prepare_diagnostic_view
            prepare_diagnostic_view(linked, out / "base" / f"{unit}.objdiff.elf", spec, tool=tool)
        elif mode == HIT_WARNING_DTORS_MODE:
            from .hit_warning_destructors import prepare_diagnostic_view
            prepare_diagnostic_view(linked, out / "base" / f"{unit}.objdiff.elf", spec, tool=tool)
        elif mode == HUD_ELEMENT_DTORS_MODE:
            from .hud_element_destructors import prepare_diagnostic_view
            prepare_diagnostic_view(linked, out / "base" / f"{unit}.objdiff.elf", spec, tool=tool)
        elif mode in CONTEXT_MODES:
            from .objdiff_view import linked_symbol_view
            linked_symbol_view(linked, out / "base" / f"{unit}.objdiff.elf",
                               spec["symbols"], tool=tool, companions=spec.get("section_companions", ()),
                               linked_names={name: object_symbol_name(linked, spec, name) for name in spec["symbols"]})
        elif all(entry["kind"] == "data" for entry in spec["symbols"].values()):
            from .objdiff_view import linked_symbol_view
            linked_symbol_view(linked, out / "base" / f"{unit}.objdiff.elf",
                               spec["symbols"], tool=tool, kind="data")
