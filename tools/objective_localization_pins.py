"""Closed measurement constants for the Objective caller. No filesystem paths to private evidence."""

MODE = 'miami_objective_localization_v1'

PROFILE = 'miami-objective-localization-v1'

SOURCE = 'src/game/ui/MenuWidget.cpp'

CONTEXT = 'config/android-arm-objective-localization-context.json'

UNIT = 'objective-update-localization'

NAME = '_ZN7Widgets9Objective18UpdateLocalizationEv'

SOURCE_SHA = '007ad346eb8d58cf1a30822c42547b4c662a9e19941f13b7f66cca3214621104'

CONTEXT_SHA = '2afc13960defc2892c53a62199130778066f848617cea63d1d8c6f5e0bfe5520'

FLAGS = ['-O2',
 '-march=armv5te',
 '-mthumb',
 '-fPIC',
 '-ffunction-sections',
 '-fdata-sections',
 '-fno-exceptions',
 '-fno-unwind-tables',
 '-fno-asynchronous-unwind-tables',
 '-mtune=xscale']

EXTERNAL = {'_ZN10MenuWidget18UpdateLocalizationEv': {'address': '0x35e02d',
                                           'size': 2,
                                           'sha256': 'c7dfbb7d02759eacb64dbc916c1bb6f21eabaff1c1032ea5c9176abf7fd28df8'},
 '_ZN11MenuManager11getInstanceEv': {'address': '0x355edd',
                                     'size': 84,
                                     'sha256': 'd853537d0a422821f2b2c9bfa69b425adbe21c083cfbb2eda7ae770ed906299a'},
 '_ZN11Application11GetInstanceEv': {'address': '0x282409',
                                     'size': 20,
                                     'sha256': 'ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7'},
 '_ZNK13StringManager9getStringEi': {'address': '0x366971',
                                     'size': 84,
                                     'sha256': '0b8693130d497f7ebbc497f35eca75a385f42dbad9f4179ba98a1087dd7189c4'},
 '_ZN8RenderFX7SetTextEPKcS1_b': {'address': '0x3b19d9',
                                  'size': 26,
                                  'sha256': '72fad97df12f3d0683cd04b2a73b12b12afb4800912f786f8bf9695bbe857373'}}

CALLS = ((4, '_ZN10MenuWidget18UpdateLocalizationEv'),
 (8, '_ZN11MenuManager11getInstanceEv'),
 (12, '_ZN11Application11GetInstanceEv'),
 (34, '_ZNK13StringManager9getStringEi'),
 (48, '_ZN8RenderFX7SetTextEPKcS1_b'),
 (58, '_ZNK13StringManager9getStringEi'),
 (72, '_ZN8RenderFX7SetTextEPKcS1_b'))

POOLS = ({'role': 'text',
  'address': '0x5c3e00',
  'input': '.rodata._ZL17objectiveTextPath',
  'output': '.objective_text_path',
  'size': 24,
  'alignment': 4,
  'string_size': 21,
  'padding_size': 3,
  'sha256': '7f1e3af8fabbe71d15b14672a732f03fc883b284be56576bf92dc22eb584d6d5',
  'anchor': '.LANCHOR0',
  'owner': '_ZL17objectiveTextPath'},
 {'role': 'button',
  'address': '0x5c3e18',
  'input': '.rodata._ZL19objectiveButtonPath',
  'output': '.objective_button_path',
  'size': 36,
  'alignment': 4,
  'string_size': 34,
  'padding_size': 2,
  'sha256': '392b166813d72b07b10548c2403736684f7506e0aea2fef4700c7fa419cdbac6',
  'anchor': '.LANCHOR1',
  'owner': '_ZL19objectiveButtonPath'})

RET_SHA = 'a737e3edf47361f7db174c52e35b4d8c7537cd5e8e9197519f3ef62346d77f49'

OBJECT_CODE_SHA = '0a2d1e07f77022c8c36da286977d1f095954992033395e41162037d2381792ac'

PROVEN_SEED_GLOBAL_SHA = 'd19a807e56f156e309629f1fa8dcf0c61c5c3e74fae9ddf7aaae386dd9987868'
