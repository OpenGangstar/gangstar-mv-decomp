# Function research registry

Record active ownership before parallel work. A symbol has one active
owner. The coordinator updates assignments and reviews submitted evidence.

The following selected experiments were merged through PR #8 and are
included in current main-branch progress.

| Symbol | Retail symbol value | Source | Owner | Status | Evidence |
| --- | --- | --- | --- | --- | --- |
| Vehicle::getLeftEjectAnimation() | 0x346511 | Vehicle.cpp | none active | COMPLETED | PR #8, four matched body bytes |
| Vehicle::getRightEjectAnimation() | 0x346515 | Vehicle.cpp | none active | COMPLETED | PR #8, four matched body bytes |
| GS3DStuff::OptimizeHierarchy(glitch::scene::ISceneNode*) | 0x28eac5 | GS3DStuff.cpp | none active | COMPLETED | PR #13, four matched body bytes |
| Vehicle::getMarkerType() | 0x335c61 | Vehicle.cpp | none active | COMPLETED | PR #14, six verified body bytes |
| World::GetGameObjectByName(GameObject**, int&, char const*) | 0x2b4509 | World.cpp | none active | COMPLETED | PR #14, four verified body bytes |
| TouchScreenWin32 boundary getters (four) | 0x3682d9 through 0x3682e5 | TouchScreenWin32.cpp | none active | COMPLETED | PR #16, sixteen verified body bytes |
| HudElement flag queries (three) | 0x2b82fd, 0x2b8305, 0x2b8339 | HudElement.cpp | none active | COMPLETED | PR #18, 24 verified body bytes |
| HudElement flag setters (three) | 0x2b82f1, 0x2b830d, 0x2b8341 | HudElement.cpp | none active | COMPLETED | PR #19, 58 verified body bytes |
| HudElement hide/reset/touch state (three) | 0x2b82e1, 0x2b8ed9, 0x2ba969 | HudElement.cpp | coordinator | COMPLETED | docs/matches/HudElement-flags.md, 32 verified body bytes |

[PR #8](https://github.com/OpenGangstar/gangstar-mv-decomp/pull/8) records
the selected accessor pair. Return types, complete class layout and unwind
metadata remain unresolved. Other functions are unassigned.

Use AVAILABLE, ASSIGNED, IN_PROGRESS, REVIEW, COMPLETED and BLOCKED as
workflow statuses. These statuses describe research work. Game match credit
comes from verified evidence and generated progress.

## Worker assignments

All first and second assignments below were submitted and independently
compiled, linked and checked with objdiff by the coordinator. Exact source
provenance, addresses, classifications and hashes are recorded in
[the function database](docs/matches/cross-game-functions.json).
No unresolved byte differences remain in this batch; type/layout limits
are preserved in each function evidence document.

| Worker | Retail function(s) | Scope | Status | Verification / dependencies |
| --- | --- | --- | --- | --- |
| worker_1 | IHud::isVisible 0x2b48a5; IHud::isWalkingHud 0x2b48a9; CWalkingHud::isWalkingHud 0x2b7b15 | hud interfaces | COMPLETED | Coordinator object+linked and objdiff verified; WCH exact candidates; MCP context and target byte verification required |
| worker_2 | StateBase::isDrawable 0x28e731 | ai state base | COMPLETED | Coordinator object+linked and objdiff verified; WCH exact candidate; MCP context and target byte verification required |
| worker_3 | IsSoundPlayingStub 0x36a1f1; PlayStub 0x36a1f5 | audio stubs | COMPLETED | Coordinator object+linked and objdiff verified; WCH exact candidates; MCP context and target byte verification required |
| worker_4 | CustomSkyBoxSceneNode::getType 0x2dcf05 | rendering sky box | COMPLETED | Coordinator object+linked and objdiff verified; WCH exact candidate; MCP context and target byte verification required |

### Next worker assignments

| Worker | Retail functions | Scope | Status | Verification / dependencies |
| --- | --- | --- | --- | --- |
| worker_2 | MenuManager::setRepairCost 0x3548f9; getRepairCost 0x3548fd | UI repair cost | COMPLETED | Coordinator object+linked and objdiff verified; WCH exact candidates; MCP context and independent target verification required |
| worker_3 | SoundFade::GetNbRemainingFades 0x36a2b9; GetState 0x36a2bd; GetVolume 0x36a2c1 | audio fade accessors | COMPLETED | Coordinator object+linked and objdiff verified; WCH exact candidates; MCP layout research and independent target verification required |

### Next cycle after PR #20

| Worker | Retail functions | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | AnimObject::Unload 0x363011; SetPosition 0x3630d9; ChangeAnim 0x3630e1 | sprite animation | COMPLETED | Coordinator byte/link and objdiff verified; see per-function docs |
| worker_2 | MenuManager::setTutorialIds 0x3548d9; isInGameMenu 0x354985; getCharAutoLineFeed 0x35499d; getMapMode 0x357b49 | UI manager | COMPLETED | Coordinator verified; see MenuManager-state-accessors.md |
| worker_3 | Stream::Close 0x36a061; BufferStream::Tell 0x368fc9 | stream accessors | COMPLETED | Coordinator verified; see Stream-close-BufferStream-tell.md |
| worker_4 | FileManager::_GetNumMappings 0x2818e5; _GetDvdName 0x281905; _Debug_GetMaxFileCount 0x2819f5 | file manager | COMPLETED | Coordinator verified; see FileManager-index-queries.md |

| worker_2 | Mission::setTextToPrint 0x2e4c85; getCurrentMessage 0x2e4cb5; getState 0x2e4d51 | mission accessors | COMPLETED | Coordinator verified; see Mission-message-state.md |

### Next research cycle

| Worker | Retail functions | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | LevelObject::getMaxHealth 0x29f49d; getHealth 0x29f4a1; getSkinMesh 0x29f4d1 | world object accessors | COMPLETED | PR #22 merged; coordinator exact object/link and 100% objdiff; LevelObject-base-queries.md |
| worker_3 | TargetMarker::init 0x2bf055 | HUD marker | COMPLETED | PR #22 merged; coordinator exact object/link and 100% objdiff; TargetMarker-init.md |
| worker_4 | Persistence::Block::Size 0x2ca661; Persistence::SetDataStream 0x2ca6c5 | persistence accessors | COMPLETED | PR #22 merged; coordinator exact object/link and 100% objdiff; Persistence-block-stream.md |

### Reuse cycle after PR #21

| Worker | Retail function(s) | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | HudElement::blink 0x2ba939 | HUD blinking | COMPLETED | PR #23 merged; coordinator exact object/link and 100% objdiff; per-function evidence in docs/matches/ |
| worker_2 | Widgets::Shop::Reset 0x35e14d | shop UI | COMPLETED | PR #23 merged; coordinator exact object/link and 100% objdiff; per-function evidence in docs/matches/ |
| worker_4 | CarSoundCallbacks::operator= 0x36a289 | audio callback copy | COMPLETED | PR #23 merged; coordinator exact object/link and 100% objdiff; per-function evidence in docs/matches/ |
| worker_3 | Stream::Write(char) 0x36a085 | stream write | COMPLETED | PR #23 merged; coordinator exact object/link and 100% objdiff; per-function evidence in docs/matches/ |

### Next reuse investigations

| Worker | Retail function(s) | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | GSGameloftLogo::dtor 0x29a0f1 | app logo cleanup | COMPLETED | PR #24 merged; coordinator exact object/link bytes and 100% objdiff; per-function evidence in docs/matches/ |
| worker_2 | AccelerometerBase::clear 0x368615 | input samples | COMPLETED | PR #24 merged; coordinator exact object/link bytes and 100% objdiff; per-function evidence in docs/matches/ |
| worker_4 | ASpriteData constructors 0x365431 / 0x365445 | sprite data | COMPLETED | PR #24 merged; coordinator exact object/link bytes and 100% objdiff; per-function evidence in docs/matches/ |

### Larger reuse analysis

| Worker | Retail function | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_2 | SlideControl::processTouch 0x2be241 | touch input, 668 bytes | REVIEW | docs/matches/SlideControl-processTouch-research.md; zero-credit semantic proposal, dependencies and Ghidra boundary error documented |
| worker_4 | Widgets::Shop::UpdateLocalization 0x360e09 | shop localization, 336 bytes | REVIEW | nonmatching/ui/ShopUpdateLocalization.md; uncompiled candidate, zero credit; Thumb/ARM-PLT/GOT dependencies unresolved |

### External call verification

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | Selected-function relocation/link verification design | shared-tool research | REVIEW | docs/RELOCATION-LINK-RESEARCH.md; first Thumb-call stage implemented; ARM/PLT/GOT stages remain proposed |
| coordinator | AnimObject::Load 0x363019 and external Thumb-call verification | characters / tools | COMPLETED | PR #25 merged; exact linked8-byte Load; canonical object-call validation; objdiff linked-image100%; docs/matches/AnimObject-Load.md |
| worker_4 | Thumb-call validation regression fixtures | tests | REVIEW | Seven tests including real GCC/ld fixture, canonical addends and uncredited compiler padding; all50 repository tests pass with ARM fixtures |
| worker_1 | External Thumb-call verifier review | tools | REVIEW | Canonical-addend finding fixed; symbol-bounded padding proof independently reviewed |
| worker_2 | AnimObject::SetAnim 0x3630ed / 0x363115 | characters | COMPLETED | PR #25 merged; coordinator exact linked40/14bytes, validated calls and100% objdiff; docs/matches/AnimObject-SetAnim.md |

### ARM PLT verification and related reuse

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Validated ARM PLT bindings for Thumb callers | tools | REVIEW | Pinned entry/hash, decoded GOT/import and overlap checks; synthetic interworking fixture and full66-function retail record pass |
| worker_1 | ARM PLT binding research and review | tools research | REVIEW | Actual ELF/MCP import proof; overlapping-relocation finding fixed with fixtures |
| worker_2 | AnimObject::Reset 0x363021 and Restart 0x3630e5 | characters | REVIEW | Coordinator exact32/6byte object and linked bodies; docs/matches/AnimObject-Reset-Restart.md |
| worker_4 | AnimObject::Draw 0x363201 | characters | REVIEW | Coordinator exact84-byte linked body, validated calls and100% linked objdiff; docs/matches/AnimObject-Draw.md |
| worker_3 | AnimObject::IsAnimOver(float) 0x363141 | characters | REVIEW | Coordinator exact128-byte linked body and50.0literal, validated calls; docs/matches/AnimObject-is-animation-over.md |

### Playback reuse after PR #26

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | AnimObject::UpdateFrame(float) 0x36329d | characters,140bytes | REVIEW | Coordinator exact retail body and linked objdiff100%; per-function MCP/provenance evidence in docs/matches/ |
| worker_2 | FSelect 0x362ff5; PlayPolicy_Onetime 0x36300d | playback helpers,22/4bytes | REVIEW | Coordinator exact retail body and linked objdiff100%; per-function MCP/provenance evidence in docs/matches/ |
| worker_3 | PlayPolicy_Loop 0x363255 | playback helper,72bytes | REVIEW | Coordinator exact retail body and linked objdiff100%; per-function MCP/provenance evidence in docs/matches/ |
| worker_4 | AnimObject::Update(int) 0x363329 | characters,20bytes | REVIEW | Coordinator exact retail body and linked objdiff100%; per-function MCP/provenance evidence in docs/matches/ |

### ASprite reuse and GOT research after PR #27

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | Miami GOT context and constructor proving target | linker research | NONMATCHING CONTEXT | Five bounded experiments reproduced PLT and both constructor bodies; complete GOT differs at 14 words; no credit |
| worker_2 | ASprite::GetAnimDuration 0x3638d5 | sprite timing,88bytes | NONMATCHING | Six candidates; retained 94-byte byte-decoding source and exact differences |
| worker_3 | ASprite::GetAFrame 0x36392d | sprite selection,114bytes | NONMATCHING | Six candidates; retained 116-byte packed-record source and exact differences |
| worker_4 | ASprite::PaintAFrame 0x364825 | sprite painting,76bytes | NONMATCHING | Six candidates; 76-byte linked body differs at +8; no credit |
| coordinator | GOT hash traversal diagnostic | linker experiment | NONMATCHING CONTEXT | Seven colliding symbol pairs identified; --hash-size=65521 is clamped to 32749 and leaves all 14 word mismatches |
| coordinator | HudElement::getTouchRegion 0x2ba8b9; SetElemRegion 0x2ba8cd | HUD rectangle,18/12bytes | VERIFIED | Fresh live MCP; full object and linked retail equality; objdiff 100%; nonconst getter and hidden result-pointer ABI retained |

### Reactivated research after HUD touch-region verification

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | GOT symbol insertion and hash growth | read-only linker diagnosis | ACTIVE | Explain colliding-pair order from actual inputs and binutils behavior; request a compiler gate before any new experiment |
| worker_3 | DataStream::ReadUnsignedShort 0x369625; ReadShort 0x369659 | persistence,50/12bytes | VERIFIED | Fresh complete MCP; exact retail body/linked bytes and objdiff 100%; signed wrapper uses validated external Thumb call |
| worker_4 | AnalogStick::switchMode 0x2b8401; reset 0x2b8409 | input/HUD,6/20bytes | VERIFIED | Fresh complete MCP; exact retail object/linked bytes and objdiff 100%; unrelated byte candidates retain ambiguity and earn no credit |
| worker_4 | TouchScreenBase::clear 0x36723d; clearTouchPoint 0x3672ed | input,24/16bytes | VERIFIED | Complete MCP, exact object/linked retail verification and objdiff 100%; coordinator integration verified |
| worker_3 | DataStream::Seek 0x369601; Tell const 0x36960d | persistence,12/12bytes | VERIFIED | Complete MCP, exact object/linked retail verification and object objdiff 100%; additional linked-report parser limit documented |

### Production GOT verification support

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | tools/retail_got.py and tests/test_retail_got.py | reproducible context generation | REVIEWED | Sources and typed metadata derived from pinned retail, selected objects and seven real DSOs; recorded replay independently tested |
| worker_3 | tools/got_calls.py and tests/test_got_calls.py | strict constructor object roles | REVIEWED | Separate opt-in C1/C2 profile, canonical REL10/25/26 checks and negative fixtures; existing Thumb-call allowlist preserved |
| worker_4 | tools/got_context.py and tests/test_got_context.py | linked GOT/PLT context proof | REVIEWED | Full pinned context, normalized relocations/imports and selected constructor extents; no slot-only shortcut or context credit |
| worker_4 | tools/got_build.py and tests/test_got_build.py | fixed link orchestration | REVIEWED | Immutable input hashes, pinned DSOs, normal EABI5 assembly and exact manifest replay |

### Constructor verification and queued reader work

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |

| coordinator | AnimObject C1 0x363041; C2 0x36306d | characters,44/44bytes | VERIFIED, MERGED | Complete live MCP refreshed; strict object roles and complete EABI5 context; original linked bytes exact; diagnostic objdiff100% |
| worker_1 | DataStream::ReadInt 0x369665; ReadFloat 0x3696a5 | persistence,62/58bytes | VERIFIED, MERGED | Three candidates; ordinary source with xscale/no-tree-reassoc; complete raw/linked equality; coordinator record confirms both |
| worker_3 | DataStream byte-reader trio 0x36991d/0x36992d/0x36993d | persistence,14/14/16bytes | VERIFIED, MERGED | Complete MCP and pinned Stream::Read helper; exact linked bytes; coordinator record confirms selected extents |
| worker_4 | DataStream byte writers 0x3698b5/0x3698c5 | persistence,14/14bytes | VERIFIED, MERGED | Complete MCP and pinned Stream::Write helper; exact linked bytes; coordinator record confirms selected extents |

### Record readers and shared stream ABI research

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | Structs::GameObjectBasic::Read 0x29db55; SpawnPoint::Read 0x29dd95 | record readers,108/108bytes | BASIC VERIFIED, SPAWN DIAGNOSTIC ONLY | Pinned WCH matched counterparts; full Miami context required before source; no shared header edits |
| worker_4 | Structs::SVector3::Read 0x29db0d; Marker::Read 0x29dbc1; Item::Read 0x29dbdd; Rocket::Read 0x29dc01 | related record readers,32/28/36/68bytes | VERIFIED, INTEGRATING | Pinned WCH matched counterparts; stage tightly related candidates using independent external helper pins |
| worker_3 | Stream/DataStream class and vtable reconciliation | read-only ABI research | COMPLETE | docs/STREAM-DATASTREAM-ABI.md records actual slots, fields, extents, ownership evidence and unresolved declarations; no data credit or shared type installation |

### Record-reader integration and continued stream research

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Basic, SVector3, Marker, Item, Rocket readers | core,272bytes | VERIFIED, MERGED | Complete MCP; exact linked extents; independent reciprocal review; prior 90 matches preserved by full retail gates |
| worker_3 | DataStream::WriteInt 0x369755; WriteFloat 0x369791 | persistence,60/60bytes | VERIFIED, MERGED | Four bounded candidates; exact raw/linked extents; legacy aliasing limits documented |
| worker_1 | SpawnPoint local-string GOT verification design | verification research | ACTIVE | Single ordinary object diagnostic; R25/R24 context unsupported; zero credit pending strict linked proof |
| worker_4 | Structs::Checkpoint::Read 0x29e235; SceneCamera::Read 0x29e265 | core,46/56bytes | VERIFIED, INTEGRATING | Fresh MCP and WCH matched leads; no compiler until gate |
| worker_3 | DataStream::Peek2 0x3697e9; Peek4 0x369819 | persistence,48/60bytes | VERIFIED, INTEGRATING | Fresh MCP and WCH matched leads; no compiler until gate |

### Spatial readers, peeks and entity records

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Checkpoint, SceneCamera, Peek2, Peek4 and Weapon | core/persistence,392bytes | VERIFIED, MERGED | Full fresh MCP and independent selected-byte/dependency reviews; complete retail record and build required |
| worker_4 | Structs::Weapon::Read 0x29e17d | core,182bytes | VERIFIED, MERGED | First candidate; 21 canonical external calls; weak definition; complete linked bytes exact |
| worker_4 | Structs::Vehicle::Read 0x29df79 | core,464bytes | RESEARCH ONLY | Full MCP; local-string GOT context unsupported; no compiler or matching credit |
| worker_3 | DataStream::WriteShort 0x369725; WriteUTF 0x369891 | persistence,46/36bytes | VERIFIED, INTEGRATING | Fresh MCP and strlen ARM PLT/import evidence; source preparation; no compiler until gate |
| worker_1 | SpawnPoint local-string normal-link experiment | verification research | PREPARING | Reviewed strict design in docs/SPAWN-LOCAL-STRING-VERIFICATION-DESIGN.md; unchanged source/object/pool; no active match credit |

### NPC reader, remaining stream writers and local-string verification

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | NPC, WriteShort and WriteUTF | core/persistence,322bytes | INTEGRATING | Full live MCP, retail boundaries and ABI context; complete record/build gates required |
| worker_4 | Structs::NPC::Read 0x29de31 | core,240bytes | VERIFIED, INTEGRATING | First candidate; weak definition; 27 canonical direct calls; complete linked equality |
| worker_3 | DataStream::WriteShort 0x369725; WriteUTF 0x369891 | persistence,46/36bytes | VERIFIED, INTEGRATING | Four short-write candidates; UTF first compile; pinned strlen ARM PLT and Short dependency |
| worker_1 | SpawnPoint registered object-stage verifier | tooling | ACTIVE | New isolated module and negative fixtures; existing constructor profile unchanged; no game credit |
| worker_3 | Spawn production integration audit | read-only tooling research | ACTIVE | Narrow additive build/context/record/CI replay changes; preserve prior constructor evidence |
| worker_4 | Spawn normal-link proof and writer review | read-only verification | ACTIVE | Candidate2 exact108-byte code,76-byte pool and full GOT/PLT context; .L label discarded normally; no production acceptance |

### Registered SpawnPoint local-string verification

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | SpawnPoint::Read 0x29dd95 | core,108bytes | VERIFIED, INTEGRATING | Closed object/consumer/pool/map profile; normal fixed link; full context and original selected bytes exact; stronger provenance checks; 178 tests passed |
| worker_1 | Owned-literal object proof, generator/replay and map proof | tooling | REVIEWED | Closed metadata/source/object/DSO pins, negative fixtures and actual live/replay/map smoke; constructor records unchanged |
| worker_3 | Spawn context and mode boundaries | tooling | REVIEWED | Full context and local section/consumer proof; strict integer-zero credit, PROGBITS ownership and surviving STT_SECTION fixtures |
| worker_4 | Spawn orchestration and independent review | tooling | REVIEWED | Canonical basename/CWD, immutable snapshots/map/output, failure fixtures; all previous game matches preserved |
| worker_3 | Vehicle object and normal-link research | core,464bytes | RESEARCH EXACT, ZERO CREDIT | One unchanged object and one link; 68-byte pool includes 66-byte filename + 2 zero padding bytes; full context/body exact but no registered production profile |
| worker_4 | Mission96/WorldDescriptor56 and BlockWeapon54/52 | serialization,258bytes | VERIFIED, QUEUED | Complete MCP, actual linked bytes and reciprocal review; later integration |

### Vehicle production verification

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Vehicle::Read 0x29df79 | core, 464 bytes | VERIFIED, INTEGRATING | Registered 47-role object proof; exact 66+2 pool partition; full normal context/link/map and immutable provenance; prior profiles unchanged |
| worker_1 | Shared closed object and generator profiles | tooling | REVIEWED | Prior defaults/evidence preserved; Vehicle live/replay and independently derived digest/source pins; actual object smoke |
| worker_3 | Vehicle linked-context and mode boundaries | tooling | REVIEWED | Distinct closed descriptor, actual PC98/92 consumers, strict prefix/padding/metadata and cross-profile rejection |
| worker_4 | Vehicle map/build fixtures and integration review | tooling | REVIEWED | Exact canonical464/68 contributions, basename/CWD, immutable snapshots/failure cases and old settings/context equality |

### ASpriteData endian-swap reuse queue

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_3 | ASpriteData::Swap 0x3659a9; Frame::Swap 0x36580d | rendering, 1066/410 bytes | SOURCE PREPARED | Full fresh MCP, exact ELF boundaries and local constant; separate units with ordinary pinned helper imports; confirmed AFrame byte stride9 |
| worker_4 | Image::Swap 0x3656a1; Module::Swap 0x365599 | rendering, 184/234 bytes | SOURCE PREPARED | Matched WCH leads, fresh context and bytewise record variants; queued compiler gate after root clone |
| worker_1 | FModule::Swap 0x36545d; Anim::Swap 0x365759; AFrame::Swap 0x3654e5 | rendering, 136/180/178 bytes | SOURCE PREPARATION | Fresh context; partial record prefixes and source-supported alias/inline flags; queued compiler gate |


### Endian swaps and serialization integration

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Image, Frame, FModule, Anim, AFrame swaps; Mission, WorldDescriptor, BlockWeapon read/write | 9 functions, 1,346 bytes | VERIFIED, INTEGRATING | Complete retail record preserves 107 previous matches; total 116 functions and 4,576 code bytes; independent source and exact-byte reviews passed |
| worker_3 | ASpriteData::Swap 0x3659a9 | rendering, 1,066 bytes | NONMATCHING | Six candidates; best full linked extent differs at 30 bytes; ordinary source retained; zero credit |
| worker_4 | ASpriteData::Module::Swap 0x365599 | rendering, 234 bytes | NONMATCHING | Five candidates; three distinct source forms reproduce identical unmatched output; object objdiff 89.5812%; no successful linked proof; zero credit |
| worker_3 | ASprite const GetAnim, GetAFrame(int), GetFrame, GetFModule, GetModule | rendering, 74 bytes | SOURCE PREPARATION | Fresh MCP and pinned WCH implementations; distinct from prior GetAFrame(int,int) near match; no compiler gate yet |
| worker_1 | AchievementManager::recordJump, recordDrift, recordVehicleSpeed, recordBadgesEscaped | meta, 48 bytes | RESEARCH | Exact pending symbols at 0x2cd23d/0x2cd249/0x2cd28d/0x2cd4d1; pinned matched WCH leads; fresh MCP before source; no compiler gate yet |
| worker_4 | Nine exact and two near-match database records | provenance | ACTIVE | Independent record-swap review passed; source hashes, exact evidence and zero-credit limitations |


### Accessors, achievement counters and serializer siblings

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Nine endian/serialization functions from previous batch | 1,346 bytes | MERGED | PR #38 merged at 8ee652db0a2719e42697172f1cfa194dfb18e95a after full retail record/build, 241 tests, independent review, clean-clone replay and PR CI; post-merge CI 46890430685 and full 8,045-function/228-unit artifact passed |
| worker_3 | ASprite const getters: GetAnim(int), GetAFrame(int), GetFrame(int), GetFModule(int), GetModule(int) | rendering, 74 bytes | COMPILING | Sole compiler gate after root clean-clone termination; full fresh MCP, independent source/layout review and five exact retail extents |
| worker_1 | AchievementManager::recordJump(int), recordDrift(int), recordVehicleSpeed(int), recordBadgesEscaped(int) | meta, 48 bytes | SOURCE PREPARED | Fresh MCP and full helper pins; Miami Drift omits WCH increment43 and Badges uses21 rather than22; independent review passed; next serialized gate |
| worker_4 | SaveGame BlockV3D and BlockAmmo Read/Write | persistence, 144 bytes | SOURCE PREPARED | Four 36-byte methods at 0x2cb555/0x2cb579/0x2cb59d/0x2cb5c1; fresh MCP, actual float register ABI and partial vtable-prefix review; compiler gate pending |


All thirteen selected functions above now have isolated exact byte evidence:
getters 74 bytes in original objects and linked symbols; achievement wrappers
48 and serializer siblings 144 linked bytes after strict ordinary-call and
helper fingerprint validation. Independent reviews passed. The coordinator
holds the compiler gate for complete retail record/build integration.

### Larger cross-game reuse investigations

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| worker_1 | Vehicle::setSpeed() 0x347989 | vehicles, 980 bytes | RESEARCH | Pending game function, unique pinned matched WCH Vehicle.cpp lead; full fresh MCP and layout/dependency assessment before source; no compiler |
| worker_3 | AnalogStick::processTouch(long) 0x2b8749 | input, 932 bytes | RESEARCH | Pending game function, pinned matched WCH AnalogStick.cpp lead; assess globals, ABI and available verification modes; no compiler |
| worker_4 | StringManager::loadPackSheet(unsigned,unsigned) 0x366595 | core, 986 bytes | RESEARCH | Pending game function, pinned matched WCH StringManager.cpp lead; full fresh MCP and concrete context requirements; no compiler |


The thirteen-function integration passes full retail record/build and all
241 tests with required ARM fixtures. Coverage is 129/8,045 functions and
4,842/918,742 code bytes, with zero data and complete-unit credit. Previous
116 matches and all three closed context descriptors remain unchanged.
Independent integration review found no actionable issues. Clean-clone replay
and PR CI remain the final publication gates.


### Registered singleton and NOBITS prerequisite

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Application::GetInstance 0x282409 | app, 20 bytes | VERIFIED, INTEGRATING | First ordinary object; strict REL25/26 roles; full normal GOT/PLT/context and canonical map; full record 130 functions / 4,862 bytes; rebuild/gates pending |
| worker_3 | Singleton original-object and ABI evidence | verification | REVIEWED | Complete MCP, actual20-byte object, t0/d12 mappings and two exact relocation roles; no helpers or allocated data |
| worker_4 | gApplication typed NOBITS identity and replay boundaries | verification | REVIEWED | Exact four-byte symbol and BSS metadata; no synthetic payload/hash or runtime state; independent complete source/context pin regeneration |
| worker_1 | Defined ARM __aeabi_f2uiz/__fixunssfsi prerequisite | verification tooling | PREPARED | Separate reviewed closed-profile prototype and ordinary GCC/as/ld fixture prove both BLX alignments; root production hook/integration deferred; zero Vehicle credit |

AnalogStick932, Vehicle980 and StringManager986 remain research targets with
zero credit. The new singleton registration accepts no arbitrary globals or
larger caller profiles. Compiler access remains serialized through the root.


Full retail record and rebuild pass at 130/8,045 functions and 4,862/918,742
code bytes. All 283 tests pass with required ARM comparison fixtures, plus
repository and generated-progress checks. All 71 preceding unit definitions
and evidence records, three context descriptors and 134 database rows remain
unchanged. The complete report retains all 8,045 functions across 228 source
units, with zero game-data and complete-unit credit. Clean-clone replay and
PR CI remain the final publication gates.


### Defined ARM caller integration and next reconstructions

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Singleton/NOBITS production registration | app, 20 bytes | MERGED | PR #40 merged at 77e8c676a3d70a401801f9a00e13cf3a1c4222c3; PR and post-merge CI/artifact plus retail-free clone passed; 130 functions / 4,862 bytes |
| coordinator | Defined ARM call production integration | verification tooling | ACTIVE | Mandatory post-link hook, zero-allocation EABI5 declarations and required real compiler CI fixture; both actual BLX alignments pass; strict observed entry-flag correction reviewed next |
| worker_1 | lerpColor(glitch::video::SColor&, const SColor&, const SColor&, float) 0x31e14d | rendering, 196 bytes | RESEARCH, COMPILER GATE | Actual DayTime.cpp game ownership; fresh full 78-instruction/20-call context, no GOT/BSS; normalized WCH counterpart search before source/claims; bounded ordinary candidate proof required |
| worker_4 | Vehicle::setSpeed() 0x347989 | vehicles, 980 bytes | SOURCE PREPARATION | Source ownership transferred from worker_1; independent full-byte/related ABI context supplements truncated Ghidra flow; separate three-BSS/ARM/GOT profile still required; no compiler or credit |
| worker_3 | Defined ARM integration review | read-only verification | ACTIVE | Production hook, exact metadata, default-mode boundary and EABI5 entry-presence variants; no compiler |

The defined ARM runtime helper, all compiler fixtures and larger unverified
functions receive zero game matching credit. Compiler access stays serialized;
only worker_1 owns the next bounded color probe gate.


### ARM prerequisite validation and HUD reuse queue

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Defined ARM default-caller support | tooling | VERIFIED, INTEGRATING | Mandatory post-link hook and actual production binding/link fixture; 300 required-ARM tests and retail rebuild pass; 130 existing matches / 4,862 bytes preserved |
| worker_1 | DayTime lerpColor 0x31e14d | rendering, 196 bytes | NONMATCHING | Three identical188-byte objects; raw79.23077%; no link or credit; normalized WCH signature absence independently checked |
| worker_4 | Vehicle::setSpeed 0x347989 | vehicles, 980 bytes | NONMATCHING | Six completed hypotheses, best932; originalR25 objdiff unsupported/no score; no linked proof; zero credit; environment-only retry recorded |
| worker_1 | CDrivingHud::hide 0x2b4c41 | hud, 312 bytes | VERIFIED, QUEUED | Complete original object/link and objdiff100; observed show-key declaration avoids class metadata; independent review passed |
| worker_3 | CCameraHud::hide 0x2b4ab5; CSniperHud::hide 0x2b81ed | hud, 216+216 bytes | VERIFIED, QUEUED | First candidate exact object/link/objdiff100 each; no dependencies or class data; reciprocal review passed |
| worker_4 | CWalkingHud::hide 0x2b7d31 | hud, 200 bytes | VERIFIED, QUEUED | First source exact object/link/objdiff100 after unchanged environment retry; isolated evidence only until integration |

All compiler processes are terminal. The coordinator owns the next clean-clone
gate. The four HUD probes total 944 bytes and remain outside active units
until separately recorded, reviewed and published. Seven preserved near matches
earn zero credit. The overarching matching goal remains active.


### HUD visibility production integration

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | ARM interworking tooling and two bounded near candidates | tooling/research | MERGED | PR #41 merged f917f71a9abb7448e6e2415b2ebd2b6166197991; PR/post-merge CI and full report passed; no extra game credit |
| coordinator | Four HUD hides plus three HUD shows | hud, seven functions / 2,058 bytes | VERIFIED, INTEGRATING | Full retail record/build: 137 functions / 6,920 bytes; all 300 required ARM tests pass; no dependency/data/metadata credit; independent original-byte and source reviews |
| worker_1 | CDrivingHud::show at 0x2b4f35, 664 bytes | hud | SOURCE PREPARED | One PlayerBSS/globalGOT profile needed; realhide keydecl and shared 64-bit flag evidence; no activeunit/objectcredit |
| worker_3 | Trail::ModifyLife at 0x2e1cc5, 82 bytes | world | BOUNDED COMPILER RESEARCH | Fresh fullMCP, signedlife24/stride28/count16/points36; three normalPLThelpers; serialized nextprobe gate |
| worker_4 | HitWarning::update at 0x2ba469, 72 bytes | combat | SOURCE PREPARED | Fresh 72-byte code and complete helper context and doubleABI, promoted 0.51f constant; no compiler yet |

The seven current HUD functions are one visibility batch. All four prior
closed contexts and 130 preceding matches remain intact. SceneNodeManager
blood cleanup needs a separate mixed file-backed/NOBITS registration; its
88-byte research remains zero-credit. Clean-clone and CI gates precede merge.


### Lifetime timer integration and next reconstruction queue

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Seven HUD visibility methods | hud, 2,058 bytes | MERGED | PR #42 at f0c4ef07935184ec67979f37f615d995381b854e; retail build, required tests, clone, PR/post-merge CI and full report passed |
| coordinator | Trail::ModifyLife 0x2e1cc5/82 and HitWarning::update 0x2ba469/72 | world/hud | VERIFIED, INTEGRATING | Full retail record 139 functions / 7,074 bytes; original relocation roles and normal linked exact; raw scores 95.26316/96.25%, linked 100% |
| worker_1 | CDrivingHud::show 0x2b4f35/664 | hud | ORIGINAL OBJECT RESEARCH | First object 664 bytes, six canonical relocation roles, two nonrelocation bytes differ; no accepted Player NOBITS/GOT profile or linked credit |
| worker_3 | Trail::Update 0x2e2431/264 | world | ACTIVE, COMPILER GATE | Fresh complete MCP, map-buffer/RAII and dispatch context; ordinary default-call proposal; own-worktree bounded research |
| worker_4 | CHudManager::regUpdatableComponents 0x2b6375/170 | hud | RESERVED, MCP RESEARCH | Unique pinned matched WCH reference; complete actual dependencies and layout before source; no compiler gate yet |

Compiler access is serialized. Character blood cleanup and HitWarning
destructor research require unregistered global/vtable contexts and earn
zero credit. All existing source/evidence and closed contexts are preserved.


Coordinator validation: all 300 tests pass with required ARM comparison
fixtures. Full retail rebuild passes at 139/8,045 functions, 7,074/918,742
code bytes and zero game-data bytes. Repository and generated-progress
checks pass. Independent original-object, linked-byte and provenance review
found no actionable issues. Retail-free clean-clone and CI are publication
gates and are reported separately when executed.


### HUD update registration family

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Trail lifetime and HitWarning timers | 154 bytes | MERGED | PR #43 at a8557777b3a197de25c87aed96d98391c8c55888; 300 required tests, retail build, clone, PR and post-merge CI/full report passed; 139 functions / 7,074 bytes |
| coordinator | CHudManager register/unregister updatable components | hud, 170+170 bytes | INTEGRATING | Both first candidates strict original-call validation and normal linked exact; raw98.75%, linked100%; no metadata/data credit; independent review passed |
| worker_1 | CDrivingHud::show 0x2b4f35/664 | hud | BOUNDED ORIGINAL OBJECT RESEARCH | Two prior same-object candidates differ at two comparison constants; third condition-order hypothesis terminal, diagnostic pending; no accepted global profile or linked credit |
| worker_3 | Trail::Update 0x2e2431/264 | world | NONMATCHING RESEARCH | Five bounded candidates; best264 size with differing block layout, raw79.379036%, linked81.879036%; zero credit; new evidence required before further iteration |
| worker_4 | HUD pair complete-object evidence | read-only verification | COMPLETE | All 34 canonical call roles, two complete170-byte linked extents and two outside alignment tails separately recorded |

Compiler gate belongs to the coordinator for production record, regression,
retail rebuild and clone verification. Existing matches and contexts remain
unchanged. The overarching matching objective remains active.


### Driving HUD context and bounded research queue

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | HUD update registration pair | hud, 340 bytes | MERGED | PR #44 at 3ecc270f711fe5cb41395ba1e68cc404289b63d6; full retail builds, 300 required tests, clone, PR/post-merge CI and complete report passed; 141 functions / 7,414 bytes |
| coordinator | CDrivingHud::show 0x2b4f35/664 and GameObjectManager::spawnNPC 0x29ee7d/286 | hud/world | VERIFIED, INTEGRATING | Full retail record/build 143 functions / 8,364 bytes; 329 required tests and independent original/context/provenance reviews pass; old 81 units and four contexts preserved |
| worker_4 | CHudManager drawable register/unregister 0x2b6571/300 and 0x2b6421/300 | hud | NONMATCHING, BOUND COMPLETE | Four valid hypotheses, two loop comparison bytes differ in each; raw 99.41606%, linked 99.89051%; source and database preserved, no active unit or credit |
| worker_3 | Trail::Update 0x2e2431/264 | world | NONMATCHING, BOUND COMPLETE | Six hypotheses; best normal 264-byte body differs in 231 bytes, raw 79.379036%, linked 81.879036%; separate original/preserved source hashes, zero credit |
| worker_4 | TouchScreenBase::isRegionPressed 0x3674a9/148 | input | NONMATCHING, BOUND COMPLETE | Three source forms and one independently pinned WCH no-alias flag test retain the same high-register differences; zero credit; separate research publication pending |
| worker_4 | SideMission::calculateTime 0x2e41a5/212 | missions | SOURCE PREPARED | Fresh full memory and mapped decode supplement truncated Ghidra flow; invisible-reference vector arguments, exact math constants and nine strict PLT imports established; no compiler run |

The coordinator's current database and this latest queue are authoritative
for ownership. Worker worktrees can contain older registry snapshots.
Compiler access is exclusive; the coordinator owns the clean-clone and
publication gates. Both isolated Driving live/replay runs already pass. Research
prototypes and near matches earn no game, data or complete-unit credit.


The full retail rebuild and all 329 required ARM tests pass. New credit is
950 bytes across two functions. Near matches and external context remain
uncredited. Clean-clone and CI gates precede merge.


### Mission timing and spawn primitive integration

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Driving HUD context and NPC spawning | hud/world, 950 bytes | MERGED | PR #45 at b202767c9ebc8cd4b612cadbfeb98300b4a79861; 329 required tests, retail/clone builds, exact-head CI and post-merge CI/full report passed; 143 functions / 8,364 bytes |
| coordinator | SideMission::calculateTime 0x2e41a5/212; GameObjectManager::SpawnGameObject 0x29ee51/42 | missions/world | VERIFIED, INTEGRATING | Both first candidates complete normal-linked exact; full retail record 145 functions / 8,618 bytes; 329 required tests pass; retail rebuild and publication gates follow |
| coordinator | Trail::Update 0x2e2431/264; TouchScreenBase::isRegionPressed 0x3674a9/148 | world/input | NONMATCHING, PRESERVED | Six Trail and four Touch hypotheses closed; exact source/flags/provenance and separate original/preserved hashes prepared for commit with zero credit and no active units |
| worker_1 | Current two-match/two-near integration | independent verification | REVIEWING | Prior 83 unit settings/evidence, five contexts and 152 database rows must remain unchanged |
| worker_3 | VehicleCamera::init 0x354611/356 | core | RESERVED, MCP RESEARCH | Full actual virtual vector-return ABI, layouts, callees and pinned WCH per-unit configuration before source; no compiler |
| worker_4 | SideMission::calculateMoney 0x2e4105/160 and isInCheckpointRange 0x2e401d/152 | missions | SOURCE PREPARED | Real indirect vector ABI; checkpoint hidden-result getter and signed radius at76 independently established; no compiler |

The coordinator owns the exclusive compiler gate for full record, regression,
retail rebuild and clean-clone verification. All prior verified extents and
context profiles remain preserved. Near-match scores are diagnostic only.


Coordinator validation: full retail record and rebuild pass at 145/8,045
functions, 8,618/918,742 code bytes and zero game-data bytes. All 329 tests
pass with required ARM comparison fixtures. Independent integration review
confirms all 83 prior unit settings/evidence, five context files and 152
earlier database records remain unchanged. Near-source comment-only changes
and their immutable original source hashes are explicitly distinguished.
Repository, clean-clone and CI publication gates are recorded separately
when executed. Confirmed facts were appended through live MCP and read back.


### Vehicle-camera and mission-distance integration

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Mission timing and object spawn primitive | 254 bytes | MERGED | PR #46 at 377977c96bf9c8fd6b503b6886d83d15047a2fec; all 329 required tests, retail/clone builds, exact-head and post-merge CI/full artifact passed; 145 functions / 8,618 bytes |
| coordinator | Camera init356/goToSide354 and mission money160/range152 | core/missions, 1,022 bytes | VERIFIED, INTEGRATING | Full record 149 functions / 9,640 bytes; 329 tests pass; retail rebuild and clone/publication gates pending; original/context peer reviews passed |
| worker_1 | Race::reset 0x2e715d/276 | meta | SOURCE PREPARED, OBJECT RESEARCH QUEUED | Fresh Player secondary Character+4, real opponent Stop164/getVehicle268, marker disable172 and menu enum context; closed Driving mode cannot accept this caller |
| worker_3 | VehicleCamera::updatePosition 0x353d9d/472 | core | ISOLATED EXACT, QUEUED | First candidate normal-linked472 exact; 39 original calls and true degree literal; independent review and registration pending |
| worker_4 | Checkpoint::Update 0x31dcad/196 | missions | SOURCE PREPARED | Full hidden-result/reference getter distinction and ushort flags4 context; no compiler yet |

The coordinator's full record, all 329 required tests and retail rebuild
are terminal and passing at 149 functions / 9,640 bytes. The coordinator
retains the exclusive compiler gate for clean-clone verification. All
subsequent isolated candidates remain outside active units until reviewed
and independently registered. No near-match or external-context credit is
added by this batch.

### Camera-position integration and active research

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Camera init/goToSide and mission money/range | core/missions, 1,022 bytes | MERGED | PR #47 at 7fcbcb535fbec5b4c1b8d60618f0768fbfbd06cd; 329 required tests, full retail and clone builds, exact-head and post-merge CI/full artifact passed; 149 functions / 9,640 bytes |
| coordinator | VehicleCamera::updatePosition 0x353d9d/472 | core | VERIFIED, INTEGRATING | Root full record/rebuild pass at 150 functions / 10,112 bytes; all 329 required ARM tests pass; original-object and generated-evidence reviews passed; clone/publication gates follow |
| worker_1 | Race::reset 0x2e715d/276 | meta | ACTIVE, NORMAL-LINK RESEARCH | Original object matches all 224 non-relocation bytes; isolated new closed-context proposal under audit; no normal proof or credit yet |
| coordinator | VehicleCamera::update 0x354221/1004 | core | NONMATCHING, PRESERVED | Three distinct candidates; best source, complete provenance and original/linked diagnostics retained; zero credit |
| worker_3 | VehicleCamera::getFacing 0x353f75/188 | core | RESERVED, MCP RESEARCH | Fresh complete target and pinned WCH context required before reconstruction; no compiler grant |
| worker_4 | Checkpoint::Update 0x31dcad/196 | missions | ACTIVE, NONMATCHING | Four candidates tested; no-reorder candidate reaches 196 bytes but normal bytes differ; next branch-layout hypothesis requires fresh evidence and compiler grant |

Each active target has one owner. Compiler access remains exclusive and is
granted explicitly by the coordinator. Research-only context proposals and
near matches remain outside active verification units and earn zero credit.

### Camera-facing and Race verification follow-up

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Camera positioning472 and preserved update1004 | core | MERGED | PR #48 at 84fc14d258cab59b2299282da470e8dffff443ef; retail/clone builds, 329 required tests, exact-head and post-merge CI/full artifact passed; 150 functions / 10,112 bytes |
| coordinator | Race::reset 0x2e715d/276 | meta | VERIFIED, INTEGRATING | New closed profile, canonical LF metadata and full normal/context proofs passed; root full record/build at 153 functions / 10,716 bytes; 359 required ARM tests pass; clone/publication pending |
| coordinator | VehicleCamera::getFacing 0x353f75/188 | core | VERIFIED, INTEGRATING | First candidate complete normal-linked exact; independent ABI/object/source review and root full gates passed; clone/publication pending |
| coordinator | VehicleCamera::updateAngles 0x354031/140 | core | VERIFIED, INTEGRATING | Actual dynamic dimensions and 13 original calls verified; independent review and root full gates passed; clone/publication pending |
| worker_3 | FollowCamera::updatePosition 0x352595/520 | core | ISOLATED EXACT, QUEUED | First candidate normal-linked exact; complete original proof and independent review pending; no active unit or credit in this batch |
| coordinator | Checkpoint::Update 0x31dcad/196 | missions | NONMATCHING, PRESERVED | Five candidates closed; best complete normal candidate has 41 differing bytes; inactive source/flags/provenance integrated, zero credit |

The coordinator owns integration and publication. Each active function has
one owner. No compiler is currently granted; further experiments require a
fresh exclusive grant. Isolated exact results receive credit only after
production verification and complete repository gates.

### Follow-camera reconstruction batch

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Race reset276 and VehicleCamera facing188/input140 | meta/core, 604 bytes | MERGED | PR #49 at bd91ce0535b7048709e678db8fe575efde0e86f9; full retail/clone builds, 359 required tests, exact-head and post-merge CI/full artifact passed; 153 functions / 10,716 bytes |
| coordinator | FollowCamera::updatePosition 0x352595/520 | core | VERIFIED, INTEGRATING | First candidate and root normal links exact; independent full object/ABI/source/owner-byte/bounds review passed; full record/build at 157 functions / 11,800 bytes; clone/publication pending |
| coordinator | FollowCamera::getFacing 0x35279d/188 and updateAngles 0x352859/140 | core | VERIFIED, INTEGRATING | First paired candidate exact at both boundaries; per-function objdiff, ABI/source and root full gates passed; clone/publication pending |
| coordinator | FollowCamera::goBehind(LevelObject*) 0x3528e5/236 | core | VERIFIED, INTEGRATING | First candidate exact; actual 180/450/250 literals, six virtual getters and independent proof passed; root full gates passed; clone/publication pending |
| worker_4 | FollowCamera::update(float) 0x352c79/756 | core | OBJECT EXACT OUTSIDE RELOCATIONS, NORMAL RESEARCH QUEUED | Third object matches all 592 nonrelocation bytes and 41 original roles; Camera physicAttr NOBITS identity needs a separate closed caller/context proof; zero credit |

Each target has one owner. The coordinator issues exclusive compiler grants and owns
integration and publication; workers preserve previous evidence and request
a fresh exclusive gate only after preparing a bounded, evidence-based candidate.

### Camera storage context and initialization follow-up

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | FollowCamera positioning520/facing188/input140/behind236 | core, 1,084 bytes | MERGED | PR #50 at 11ed606b5ae6ba5cca4b5791ffe84177ac30b5ed; full retail/clone builds, 359 required tests, exact-head and post-merge CI/full artifact passed; 157 functions / 11,800 bytes |
| worker_4 | FollowCamera::update 0x352c79/756 | core | NORMAL RESEARCH EXACT, PRODUCTION PROPOSAL | Third source and first normal link reproduce all 756 bytes and full context; independent storage/object/normal/provenance reviews passed after driver fixes; separate closed production mode and gates pending, zero current credit |
| worker_1 | Camera::init 0x350075/96 and FollowCamera::init 0x352f6d/20 | core | RESERVED, MCP RESEARCH | Existing native helper pins and WCH source are leads; fresh complete target/layout/caller context required; driver review takes priority |
| worker_3 | FollowCamera::_init 0x3529d1/680 | core | OBJECT RESEARCH, NONMATCHING | Two objects are 648 and 664 bytes; 33 measured relocation roles include an anonymous six-entry switch table; source/ABI/table diagnosis ongoing, zero credit |

The coordinator owns integration and compiler sequencing. Existing six caller
profiles remain unchanged. The private 756-byte context is unaccepted research
until its original object, ordinary link, full context and production gates pass.


### Production integration and next evidence queue

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | FollowCamera::update 0x352c79/756 | core | PRODUCTION LIVE AND REPLAY EXACT | Reviewed closed mode registered; original object and normal ELF reproduce research hashes; 53 new pure tests pass; full record/build/clone/CI gates running |
| coordinator | FollowCamera::init 0x352f6d/20 | core | ISOLATED EXACT, REGISTERED | Independent original and linked proof passed; calls the retained native 680-byte helper; root full gates pending |
| worker_1 | Camera::init 0x350075/96 | core | OBJECT EXACT, NORMAL RECIPE PREPARATION | Full context and separate caller proof remain research-only; no game credit; no compiler grant |
| coordinator | FollowCamera::_init 0x3529d1/680 | core | NONMATCHING, PRESERVED | Six bounded candidates closed; retained signed-zero-correct source has 74 nonrelocation differences in mode 5; no seventh speculative probe; zero credit |
| worker_3 | FPSCamera::init 0x3533a1/236 | core | RESERVED, MCP RESEARCH | WCH counterpart is a partial layout/algorithm lead; Miami virtual partner/eye-height path requires independent proof; no compiler grant |

The coordinator currently holds the exclusive compiler gate for production
integration and regression checks. Workers prepare and review evidence without
launching GCC, as or ld until a fresh explicit grant is issued.


Coordinator local production gates passed for the update756 and wrapper20:
full record, full retail build, 412 required tests, repository/progress checks
and independent staged review. Totals are 159 functions and 12,576 code bytes;
all existing matches are preserved. Clean-clone and CI publication gates remain.


### Camera initialization production follow-up

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | FollowCamera::update756 and init20 | core | MERGED | PR #51 at 21b91c46e912b3b2e82308be4cfe9c93ab1d7252; 412 required tests, full record/build, clean-clone replay, PR/main CI and uploaded 228-unit/8,045-entry report passed; 159 functions / 12,576 bytes |
| worker_4 | Camera::init 0x350075/96 | core | NORMAL RESEARCH EXACT, PRODUCTION PROPOSAL | First unchanged-original-object normal link matches all 96 bytes; complete context and ten allocated sections independently reviewed; separate closed caller/replay gates remain required; zero current credit |
| coordinator | FPSCamera::init 0x3533a1/236 | core | ISOLATED EXACT, INTEGRATION QUEUED | First candidate exact; fresh root MCP bytes, six helper pins, original call/sole-allocation proof and full normal retail comparison passed; source retained but no active unit or current credit |
| worker_3 | FPSCamera::update 0x3538b9/316 | core | RESERVED, MCP RESEARCH | Pinned WCH counterpart is a source lead; complete Miami caller/layout and ABI context required before a bounded candidate |

The coordinator owns integration. No local compiler gate is currently held.
New isolated research earns no credit until production registration and all
required verification and publication gates pass. Verified obsolete files are
permanently deleted under the repository cleanup rule; useful original evidence
and retained game assembly remain research inputs.


Camera96 and FPSCamera init236 production live-retail and retail-free replay
passed and reproduced independently reviewed original object/normal-image hashes.
Their units are registered. Full 99-unit recording and 459 required tests passed
at 161 game functions / 12,908 code bytes; full retail rebuild is running before
commit. All previous 97 unit records and seven context records are preserved.
FPSCamera update316 has two bounded nonmatching candidates; measured early-return
block placement motivates one uncompiled nested-condition hypothesis. Its
compiler gate remains closed until a fresh explicit grant. Zero credit is added
for that pending function.


Coordinator full local gates passed for Camera96 and FPSCamera init236:
99-unit record/build, 459 required tests, repository/progress and staged review.
Totals are 161 functions and 12,908 code bytes. Clean-clone and CI gates remain;
FPSCamera update316 remains inactive and uncredited.


### FPSCamera update integration

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | Camera::init96 and FPSCamera::init236 | core | MERGED | PR #52 at e6b0ba834e9474c6abbf82b3d0528830c7828bf1; full record/build, 459 required tests, clone, PR/main CI and uploaded full report passed; 161 functions / 12,908 code bytes |
| coordinator | FPSCamera::update 0x3538b9/316 | core | PRODUCTION LIVE AND REPLAY EXACT, REGISTERED | Third evidence-driven candidate matches; original roles/full normal image and source/ABI independently reviewed, root recompile/replay hashes identical; full gates running |
| worker_3 | SceneCamera::Load 0x353ae1/84 | core | RESERVED, MCP RESEARCH | WCH substantive body is a lead; Miami secondary-base44 and input/layout differences require independent proof before ordinary source |

The coordinator holds the exclusive compiler gate for full recording and
regression checks. Other workers perform pure research/review until a fresh
grant. FPSCamera candidates 1 and 2 remain uncredited and immutable.


Coordinator local FPSCamera update gates passed: full 100-unit record/build,
459 required tests, repository/progress checks and staged review. Local totals
are 162 matched functions and 13,224 code bytes. Clean-clone and CI gates remain.


### SceneCamera and CameraManager integration queue

| Worker | Target | Scope | Status | Dependencies / evidence |
| --- | --- | --- | --- | --- |
| coordinator | FPSCamera::update 0x3538b9/316 | core | MERGED | PR #53 at 61eca07851aa23d1bd6d6f00d9f24392f665ebdc; 459 required tests, full record/build, clean clone, PR/main CI and uploaded full inventory report passed; 162 functions / 13,224 code bytes |
| coordinator | SceneCamera::Load 0x353ae1/84 | core | ROOT LIVE AND REPLAY EXACT, QUEUED | First candidate exact; fresh MCP, original roles, full helper pins, MI/ABI/source and complete normal-image reviews passed; root recompile/replay hashes match; no active unit or current credit |
| coordinator | CameraManager::goToSide 0x350829/192 | core | ROOT LIVE AND REPLAY EXACT, QUEUED | Second candidate fixes two independent shared-helper store orderings; source1 retained uncredited; full original/normal proofs and root recompile/replay pass; no active unit or current credit |

No local compiler gate is currently held. Workers select and prepare their next
non-overlapping targets through fresh MCP evidence. Each future experiment needs
a fresh exclusive grant. Existing source, inputs and original outputs remain
required research evidence under the obsolete-file policy.


SceneCamera load84 and CameraManager side192 completed full 102-unit record/build,
459 required tests, clone, CI and report publication in PR #54. That published
baseline contained 164 functions and 13,500 code bytes; later work follows below.


### Current matching queue

| Owner | Target | Scope | Status | Evidence / remaining gates |
| --- | --- | --- | --- | --- |
| coordinator | CarSounds update440 and LevelObject range154 | audio/world | MERGED | PR #56 at dc2af0c441da413e4f61ca61c8f50f219eaca65b; 106 units, 506 tests, clean clone, PR/main CI and uploaded full inventory passed; 168 functions / 14,802 code bytes |
| coordinator | Vehicle::getVelDirec, 0x34d069/204 | vehicles | MERGED PR #57 | Source4688 retains real WCH const EABI multiply calls with Miami operand order; original3df4 and normal5efe exact, raw89.35294/linked100, independent live/replay and MCP annotations confirmed |
| coordinator | Character::turnToward(vector3d<float>,float), 0x313331/256 | characters | MERGED PR #57 | Source10b uses direct actual native clone declaration with ARM16-byte hidden-result ABI; originalae20/normal8a1 exact, raw92.201836/linked100; independent live/replay and MCP annotations confirmed |
| worker_1 | Character::isTargetInRange(float,float), 0x3145c9/336 | characters | BOUNDED FIRST PASS CLOSED | Four source candidates; besta262 normal differs at91bytes, raw76.79433/linked86.2695; first332 rejected wrong helper, third/fourth identical340; inactive near source and zero credit |
| worker_3 | Trail::Update(vector3d<float>&,vector3d<float>&,bool), 0x2e2355/218 | world | BOUNDED FIRST PASS CLOSED | Besteb0a+12flags still66 linked differences; raw74.53608/linked79.07217; no unit or credit; distinct from closed no-argument264 research |
| worker_4 | SoundFade::InitFadeGains, 0x36b359/184 | audio | DEFERRED SCREEN | Complete MCP/retail/2BSS identities/GOT/filename evidence; no source/compiler/credit; separate context support required |
| coordinator | Character::turnTowardTarget(LevelObject*,float), 0x313431/288 | characters | MERGED PR #58 | Verified game/characters; pinned WCH324 lead; source aa2ef295 original041275/normal771ff reproduces all288 bytes; all16 strict roles,224 non-relocation bytes, raw93.58871/linked100; coordinator independent normal and production live/replay pass; all109-unit local and clean-clone gates plus exact-head CI passed; mergedc9e6bb77, mainCI/artifact pending |
| worker_3 | Vehicle::UpdateCarSounds, 0x347205/438 | vehicles | BOUNDED FIRST PASS CLOSED | Pending game/vehicles; pinned WCH364 lead; source c67b6 first object0d4f has442 selected/444 allocated bytes versus438 retail; all9 strict call roles pass; bounded second observed state464..527 view eb0aac65 emits332 bytes through compact region addressing; closed after two object-only sources, bestc67 inactive, no normal/score/credit |

| worker_4 | CameraManager::updateUpVector(float), 0x350bb5/152 | core | PURE RESEARCH | Source6360e5a1 and14inputpins prepared; six proper helpers/six actual WCH refs, manager node0/currentCamera8 and virtualsetter276 verified; coordinator full152 MCP/retail and provenance check pass; independent review passed; first object eba2fa80 has exact152 extent/eight roles/all120 non-relocation bytes; normal proof pending |
| worker_4 | Stream::Write(Stream&,int), 0x36a09d/160 | persistence | DEFERRED SCREEN | Full MCP identifies stackguard/GOT context not implemented by current profiles; no source/compiler/credit |

The published PR #57 baseline contains 108 configured units and 187 database rows. It added
only 460 selected game-code bytes:170 matched functions and15,262 code
bytes, with zero data or complete-unit credit. Previous106 settings/records,
184 database rows and all nine caller contexts must remain unchanged. Full recording passed. All506 required tests passed on an unchanged retry
after one fixture compiler terminal Cygwin vfork failure; the first log remains
preserved. Repository/progress checks pass. The full108-unit retail build passed. Clean-clone replay passed506 tests and all108 units without retail inputs, reproducing both new original/normal hashes. PR #57 merged at ed679d4d4a97a7dd905776f3c019192bf059aa20. Exact-head PR CI47005940919 and main push CI47007541832 passed both jobs; artifact15672212928 contains all228 units and8045 actual function entries. The published baseline is170 matched functions and15262 code bytes. The coordinator assigns the exclusive compiler/binutils gate explicitly for each following probe; no near candidate earns credit.

Vehicle's actual pinned WCH source explicitly imports the real const EABI
multiply entry for X/Y. Ordinary multiplication was canonicalized by GCC and
left four differing bytes; disabling copy propagation reproduced the same
unmatched object. Restoring the real import with measured Miami operand order
matched. There is no synthetic helper body or added dependency credit. Three
source revisions compiled, plus one unsuccessful policy and one dump-only
identical recompile; the initial type draft and typed b2Vec2 proposal were
uncompiled. All original outputs and compiler evidence remain useful.

TurnToward's first constructor assembler label was ignored by GCC4.4, yielding
an absent C1 call and correct verifier rejection. The final direct declaration
uses the actual clone symbol and maps a16-byte value result onto its proven
r0 destination/r1 angle ABI. All four fields are initialized before use, with
no prior-object reads. This is a reconstruction-only machine-ABI interface,
not the original member-reference prototype or a recovered SDK declaration.
Only the selected256 caller bytes count; the engine clone/operator and metadata
receive none. The unchanged strict validator accepts the real six bindings.

Character range keeps field1612 unnamed and distinct from AI target1240.
Its best336 source preserves the native temporary Z assignment, ordered NaN
clamp and callback order. The remaining register/clamp differences are recorded;
more speculative clamp rewrites or flag searches are not justified. Sources,
all four original objects, the best normal/CLI diagnostics and historical ledgers
are retained. Existing required assembly and useful research remain preserved.

Next reserved vehicle screen: worker_3 owns Vehicle::_calculatePercentSkid(float),
Thumb0x345e25/136. The unique pinned WCH148-byte matched implementation is a
source lead. Source6108cec2 prepared after full136 MCP/retail,49 instruction references,
five actual helpers and three WCH source pins. Independent pure review and
coordinator full-byte/provenance checks passed; no compiler grant or credit.

Next reserved pure screen: worker_1 owns Character::startTurn(float),
Thumb0x30c57d/144. The pinned WCH136-byte matched source is a lead; fresh
MCP context and ABI feasibility must precede source reconstruction. No compiler
grant or credit is assigned.

The next integration adds only Character::turnTowardTarget (288 selected bytes).
Expected totals: 109 configured units, 189 database rows, 171 matched functions
and 15,550 code bytes; zero additional data, helper or complete-unit credit.
Its first source and object already reproduce the complete original-address
normal span. Coordinator independent production live and retail-free replay
reproduce both hashes. Full109-unit recording passed at171 functions/15550 code bytes. All506
required tests passed on an unchanged full retry after one terminal Cygwin
vfork failure in an ARM PLT fixture; both logs are preserved. Repository and
progress checks pass. The full109-unit retail build passed, reproducing both complete new hashes
and the full228-unit/8045-entry report. Clean-clone and publication gates remain pending. No
additional source candidate is credited.

PR #58 merged at c9e6bb77f04ef971824e3f1bf1e7e1eebeaa8ed3 after
109-unit retail and clean-clone builds, 506 required tests and exact-head
CI47010335508 passed. Main push CI47011099340 passed both jobs, and uploaded artifact15673882051
contains all228 units and8045 actual function entries with171/15550 progress. Published-source baseline is171 matched functions/15550 code
bytes,189 database rows and109 configured units.

Next first-object queue: worker_3 Vehicle percent skid136 (source6108cec2),
worker_4 CameraManager up vector152 (source6360e5a1), then worker_1 Character
start turn144 (sourcec5952364). All three have fresh complete selected MCP
bytes, proper helper bindings, actual pinned WCH source references and an
independent pure source/ABI review. Probe drivers are being prepared without tools;
compiler access requires a new explicit exclusive grant for each target.
Camera first source6360/objecteba2 emits152 bytes and all120 non-relocation
bytes match. Character first sourcec595/object8117 emits144 bytes and all120
non-relocation bytes match. Skid first source6108/object5476 emits140 bytes and
is correctly rejected for an unbound fcmpge call. A peer-reviewed single ordered
comparison spelling change produces sourcedd25/object239d with136 bytes, all11
original call roles and all92 non-relocation bytes exact. No helper binding was
added. All three original objects pass their unchanged strict bindings; normal
proofs and actual raw/linked comparisons remain pending, with zero new credit.

Coordinator independent production live recompilation and retail-free replay
passed for all three candidates: original objects8117/239d/eba2 and normal
ELFs4b16/8804/6276 reproduce completely. Configuration now registers112 units.
Only the selected432 additional game bytes are eligible: expected174 functions
and15982 code bytes, with no data, helper or complete-unit credit. Shared
full-record/regression/retail/clone/CI publication gates remain pending.

Next pure research reservations: worker_1 Character::OnSpawn(),
Thumb0x31067d/152, requires a newly identified byte-table GOT role before
source eligibility; worker_3 Vehicle::_adjustTraction(b2Body*,float),
Thumb0x345eb1/108, sourced5c3fa3f has full108 MCP/46-instruction evidence,
three proper helpers/four WCH references and independent pure review, with
no compiler grant; worker_4 CameraManager::goBehind(LevelObject*),
Thumb0x3508f5/180, is under fresh MCP/context screening before source.
Full112 recording passed; the root retains the exclusive compiler gate for subsequent validation.

Removed the obsolete ignored first-probe planning list only after checking
Git status, zero repository/worker references, root ownership and preserved
stronger object/normal/production evidence. The deletion audit is retained
with the integration proofs. Original research inputs and evidence remain
available.

Current validation: all112 retail records passed at174 functions/15982 code
bytes. All506 required tests passed on the first run. Repository/progress
checks pass; prior109 records and the full previous inventory are unchanged
except the three new verification spans. The full112-unit retail build passed, reproducing all six new complete hashes
and all228 units/8045 actual report entries. Fifteen scoped source, evidence and documentation
files are staged with exact staged/worktree bytes and source hashes preserved.
Clean-clone and PR/CI publication gates follow the retail build.

OnSpawn's new role is now identified as the mutable256-byte
LevelObject::s_nodePoolID table at6773f8 through GOT6759fc. Setup and Load
writers invalidate any assumption that file initialization describes live
values. Worker_1 will propose a narrow, independently verified caller-profile
design before source reconstruction; no existing profile was widened.

PR #59 merged at7807faf5546ee44fc738080a873eefab3a213f57 after112-unit
retail/clone builds,506 required tests, exact-head CI47015802490,
and main push CI47017197071 passed. Artifact15677636433 was independently
downloaded: all228 units/8045 actual entries,174 functions/15982 code bytes.

The current batch adds CameraManager::goBehind180 and Vehicle::_adjustTraction108
after independent full normal and production live/replay proof (e971/d551 and
cfb1/b10c). It separately reconstructs LevelObject::s_nodePoolID's256-byte FILE
initializer from pinned WCH unsigned-char partial initialization, not runtime
contents or copied context payload. Originalfd1cc and normal9e43 reproduce
through production live/replay. Original data objdiff is100 both sides; the
original-address ELF's CLI bounds error is preserved, and a byte-preserving
data view now also reports100 both sides. No credit comes from the view.

Configuration now has115 units,194 function database rows and one separate
data-object row. Expected progress:176 functions/16270 code bytes/256 stored
data bytes, with no additional helper/metadata credit. The OnSpawn caller
remains unregistered/uncompiled and earns no data/code credit from this unit.
Its closed storage helper and tests are isolated pending central review.
Full115 recording/regression/retail/clone/PR gates follow.

All115 retail records passed at176 functions/16270 code bytes/256 data bytes.
All509 required tests passed on the first run, including the three focused
data-view regressions; all existing code-view tests still pass. Real objdiff
data-view comparison returned100 both sides while all256 bytes and the source
normal ELF remained unchanged. Prior112 records,192 function rows, nine
context files and old inventory remain unchanged except new verification
spans. The root exclusively owns full115 retail build session60276.
Clean-clone/CI publication gates remain pending.

The next OnSpawn source cc98 and original-only probe are independently
reviewed but uncompiled, with production acceptance disabled. Its new closed
storage helper was implemented in a separate staging worktree:20 new pure
tests plus14 existing storage tests and an independent actual-retail smoke
passed. Existing registries were not changed. This capability will be
integrated and tested separately from the current source/data batch.

Full115-unit retail build passed, reproducing all six new complete object/ELF hashes and the entire228-unit/8045-entry report. Code176/16270 and stored data256 are independently verified; clean-clone and publication gates remain pending.

## Current coordination after PR 60

PR 60 merged as `0565bdbb43489c10c1ce4c0e03121bab093940b4` after
independent review, 509 tests, the full 115-unit retail build and clean-clone
replay. Main CI run `47027124012` passed both jobs. Its report artifact
`15681714581` contains all 228 units and 8,045 classified game functions,
with 176 matched functions, 16,270 matched code bytes and 256 matched stored
data bytes. Earlier pending publication statements above describe prior
checkpoints rather than the current gate state.

`Character::OnSpawn()` remains the active caller target, coordinated by the
root in `codex/mv-character-spawn-context`. Worker 1 owns original-object
analysis and the caller validator; worker 4 owns the initialized-mutable
research context and map; worker 3 independently reviews those changes.
The root owns production build integration and serializes native tool runs.
The first original compiler object is measured and independently reviewed:
SHA-256 `2b063edbe5e9d271ec9d5df3d87717d7668b19484abb64e558cd899f2456bbcd`.
Its complete 152-byte template has three original relocation roles and
140 matching nonrelocated bytes. This prerequisite grants no game credit.
The new research inventory and inspector remain separate from production
live/replay acceptance until a complete normal link supplies independently
reviewed allocation, seed, source, map and immutable-input evidence.

Worker 1 next owns pure analysis and source preparation for
`Character::isFacingTarget(LevelObject*) const`, Thumb `0x30d1d9`, 192 bytes.
Fresh MCP and independent full-span decoding identify no GOT dependency;
the existing direct Thumb/ARM-PLT path is the initial verification hypothesis.
The WCH 204-byte non-const implementation is a qualified algorithm lead,
with Miami helper and threshold differences requiring independent proof.
No compiler execution or match credit has been authorized for this candidate
before its source/ABI/input plan receives independent review.

Both selected functions have since passed independent original-object and
complete original-address normal verification. The root's two-unit production
live/replay run reproduced the four original object/ELF hashes exactly with
26 successful commands and no external retry. Configuration has 117 units;
the function database has 196 rows, preserving all earlier 194 rows. Selected
coverage increases by 152 bytes for `OnSpawn` and 192 for `isFacingTarget`,
with no additional storage, helper or metadata credit. Required full retail,
regression, clean-clone and publication gates remain pending at this checkpoint.

Worker 1 completed FacingTarget source/ABI/normal evidence and Ghidra annotation.
Worker 4 completed the closed initialized-mutable caller profile and prepares
the post-proof OnSpawn objdiff diagnostic. Worker 3 independently reviews
both source families and production boundaries. The root owns the complete
117-unit gate run, metadata integration, final review and publication.

The preceding workers finished their tasks and were retired at the user's
request. Their replacements `worker_1_sol`, `worker_3_sol` and `worker_4_sol`
use GPT-6.2 Sol with Medium reasoning. All subsequent workers must use that
model and reasoning level as specified in `AGENTS.md`.

`worker_1_sol` now owns isolated source preparation and first-object planning
for `Character::closeVehicleDoorFromInside(bool)`, Thumb `0x315dbd`, 160 bytes,
in `codex/mv-worker-1-sol`. The pinned 120-byte WCH implementation is a source
lead; Miami's six native calls, two virtual calls, reference ABI and added
reparenting/animation behavior require independent proof. No compiler run or
credit is authorized before source/ABI review and a fresh serialized gate.
This next target is outside the current two-function publication batch.

The current two-function batch passed the complete 117-unit retail record
and rebuild, all 592 required tests, repository checks and progress checks.
The first test run exposed two stale reporting expectations and one terminal
Cygwin fixture failure; corrected expectations and the unchanged fixture
passed targeted rechecks, followed by the successful full 592-test run.
All earlier 115 records, 194 function rows, nine context files and 36 rendered
sources remain unchanged. Only the two selected verification spans are added.
The fresh local report independently passes all 228-unit/8,045-row inventory
checks at 178 functions, 16,614 code bytes and 256 data bytes. OnSpawn's raw
objdiff relocation-25 error is retained without a score; its linked diagnostic
view and FacingTarget's original linked image score 100 percent on both sides.
Clean-clone and CI/publication gates remain pending.

## Door research after PR 61

PR 61 is published at main `e59138b21b94b6de6e87749085fb63a5de4018f3`.
All 592 clean-clone tests and 117-unit retail-free replay passed. Feature CI
`47035305711` and actual main push CI `47036231696` passed both jobs; main
artifact `15686009908` is byte-identical to the audited local and clone report.
Published coverage is 178 functions, 16,614 code bytes and 256 data bytes.

`worker_1_sol` owns `Character::closeVehicleDoorFromInside(bool)`, Thumb
`0x315dbd`, 160 bytes. Its first original compiler object independently
passes all six canonical call roles and all 136 nonrelocated bytes, with no
extra allocation or tail. Original object SHA-256 is
`2b9833ee213b159f9609807aa9d72f9f57c44c304b093d32bc1ccd6d873c4243`.
The normal-link recipe subsequently passed input/output receipt-integrity
checks and independent review; its complete linked body matches retail.

Root owns the readable implementation of `Character::openVehicleDoor(bool)`,
Thumb `0x317645`, 184 bytes. `worker_4_sol` captures its complete live Miami
MCP context and pinned WCH provenance. `worker_3_sol` independently reviews
both targets. No shared header consolidation or source/metadata credit is
presumed. All workers use GPT-6.2 Sol with Medium reasoning.

The isolated WCH MCP launcher was rejected by automatic approval review
before process creation with `blocked by policy`; no alternate launch was
attempted. Miami MCP remains available. WCH comparisons use the pinned source
and ELF without claiming unavailable live WCH analysis.

Both door candidates subsequently passed independent complete normal linking
and coordinator production live-retail/retail-free replay. CloseDoor's
canonical source `3671b310...` reproduces its frozen-source original object
`2b9833ee...` and normal `eb98b211...`. OpenDoor's first 184-byte object differed
at four bytes: two independent setup instructions were reversed. Changing only
the provisional setter declaration from an ignored unsigned return to `void`,
consistent with native setter flow and established matched declarations,
produced the exact instruction order. This supports the compiler result without
uniquely recovering the original unused return declaration. Its second object
`aeb2eb38...` and normal `87f020ab...` reproduce in production live/replay.

The two complete bodies add 160 and 184 game-code bytes, with zero additional
helper/data credit. Configuration now contains 119 units and the function
database 198 rows. All prior 117 settings, 196 rows and ten contexts remain
unchanged. Full 119-unit retail record/rebuild and all 592 required ARM regression
tests pass at 180/8,045 functions, 16,958/918,742 code bytes and 256/67,236
data bytes. Rebuild report SHA-256 is
`38ac29450541b2e02e4aa8c5374e977546c92ae8cb5d729b1dc1159dc4f7de3d`.
The rebuild retained two terminal Cygwin vfork failures, each retried once
with unchanged inputs. Clean-clone and publication gates follow.

`worker_1_sol` next owns `PhysicAttributes::SegmentsIntersect`, Thumb
`0x2a3699`, 408 bytes, for bounded research. Its namespace-normalized WCH counterpart
is an algorithm lead rather than an exact cross-game match. Live Miami MCP
memory covers the complete extent, while the recovered function graph covers
only 142 bytes; that analysis discrepancy remains explicit. This reservation
and source research earn zero credit pending compiler and complete-link proof.

PR 62's door methods are published at main
`736ae3f96745dae358fd929fde4276dfedb93493`, with the same tree as reviewed
feature `772b3e58a03b18ff7194baaac53b2ab7c3597bda`. Clean-clone tests passed
all 592 required cases and the complete 119-unit retail-free replay. Feature
CI `47045273400` and actual main-push CI `47045898517` passed both jobs.
Artifacts `15690760062` and `15690073160` were independently audited and
match the retail and clone report byte-for-byte at SHA-256
`38ac29450541b2e02e4aa8c5374e977546c92ae8cb5d729b1dc1159dc4f7de3d`.
Published coverage remains 180 functions, 16,958 code bytes and 256 data
bytes; all 228 viewer units expose 8,045 actual function entries.

SegmentsIntersect candidate 1 produced 406 selected bytes and two section
padding bytes with a different placement of the fourth endpoint equality.
Candidate 2 changes only the second-segment degeneracy guard to an equivalent
early return. Its original 408-byte GCC object passes all 28 canonical call
roles and all 296 nonrelocated bytes, with no selected tail or other
allocation. The source's ordered comparisons preserve unordered-float
behavior. Independent normal linking and canonical-LF production live-retail
and retail-free replay subsequently passed for all 408 bytes. Both production
paths reproduce original object `27281f64...` and normal ELF `6540d104...`.
Actual raw objdiff is 90.454544% on both sides and complete linked objdiff is
100% on both sides. All 135 original normal-proof observations and 77 production
inputs were independently checked. The new configuration has 120 units and
the database 199 function rows. Full 120-unit retail record/rebuild and all 592
required ARM tests pass at 181/8,045 functions, 17,366/918,742 code bytes
and 256/67,236 data bytes. Repository and generated progress checks pass.
The rebuild reproduces the original object and normal ELF containers and
report SHA-256 `66ddce68f0b4f1f7cae1a66cbb881be79ef648cb49b4c9faf96561f7cf87bb65`.
Two terminal Cygwin vfork failures were each retried once unchanged and
successful; their complete diagnostics remain local. Clean-clone and
publication gates remain pending.

`worker_1_sol` also owns bounded `MeshCollision::checkCollision` research,
Thumb `0x2a27c1`, 506 bytes, using the pinned WCH 536-byte namespace-normalized
algorithm lead. Complete live memory, the retained 216 instruction encodings,
all 37 calls and related triangle/caller storage context are captured. Its
candidate and first-object recipe passed independent review. The first GCC
candidate subsequently produced 512 selected bytes versus retail's 506,
with differing nonrelocated instructions and call offsets. Its original
object and evidence remain retained with zero credit. The existing
Ghidra graph covers only 312 bytes; no flow repair or match credit is claimed.

PR 63 publishes SegmentsIntersect at main
`b8db463af9d51a94e2b7ee77410e5c294e38d852`, tree
`ebff25d705ba66b2346bba4eb0c8c5d80500a3f4`, identical to verified feature
`1209a77fad3039f2398fcbc896c4c23c63903b04`. All 592 clean-clone tests and
the complete 120-unit retail-free replay passed. Feature CI `47049980793`
and actual main-push CI `47051161324` passed both jobs. Audited artifacts
`15692765626` and `15692739012` match the local retail and clone report
byte-for-byte at SHA-256
`66ddce68f0b4f1f7cae1a66cbb881be79ef648cb49b4c9faf96561f7cf87bb65`.
Published coverage is 181/8,045 functions, 17,366/918,742 code bytes and
256/67,236 data bytes, with all 228 viewer units and zero completion credit.

MeshCollision candidate 2 normalized to the identical 512-byte original
compiler object as candidate 1. Candidate 3 uses pinned WCH vector operations
and produces a different 516-byte body; both remain larger than retail's
506 bytes. All original sources and receipts remain retained. This first
pass closed after three grounded probes, with zero match credit. The selected
exact LF candidate-2 source is preserved under `nonmatching/world/`; its
byte-identical original matches candidate 1's best raw objdiff score of
67.875% on both sides. A later pass requires a distinct evidence-supported
hypothesis rather than another normalized branch spelling.

`worker_3_sol` owns `Item::Update(int)`, Thumb `0x3226d1`, 272 bytes.
`worker_4_sol` captured its full Miami MCP context and related field/dispatch
evidence. The first compiler invocation ended in a terminal Cygwin vfork
failure without an object. A separately frozen unchanged-source retry
produced a 272-byte object with valid call identities but different layout.
Candidate 2 corrected the hidden-first comparison identity, while `show()`
still occupies the wrong block. Candidate 3's ordered failure return
normalized to the identical candidate-2 original object. This first pass
closed after three source probes; the selected LF source is preserved under
`nonmatching/meta/`, with actual raw objdiff 90.85345% on both sides and no
complete linked verification. Both new research rows are zero-credit and
append to the unchanged prior 199 rows, for 201 total. All active settings,
evidence and published game progress remain unchanged.

`worker_4_sol` also owns the read-only context handoff for
`Vehicle::getCollisionRect`, Thumb `0x347f25`, 692 bytes. Complete Miami
memory, both scalar literals, all 46 calls, the output/hidden-return ABI,
actual scene-node matrix dispatch and Box2D storage evidence are captured.
Its WCH namespace-normalized 752-byte counterpart is an algorithm lead.
`worker_1_sol` owns the readable reconstruction. Its first 708-byte original
has all 46 canonical call identities and both native literal values, but
differs from retail's 692 bytes. A duplicated cold setup block accounts for
most extra bytes. Candidate 2 removes that block and produces 672 bytes.
Candidate 3's paired two-float values restore the retail 100-byte frame but
produce 676 bytes. Its initial host vfork failure and unchanged-source retry
are preserved separately. All 46 call identities and both scalar values
remain present, while cursor merging, arithmetic scheduling and offsets
still differ. Candidate 4 isolates the documented induction-variable pass
with `-fno-ivopts` and byte-identical candidate-3 source. This experimental
setting does not establish the shipping flags. No match credit is claimed
before complete original and linked proof.
Candidate 5 also disables canonical loop-counter creation and produces
704 bytes with the observed scratch-end comparison. The six-invocation
pass closed without a match. Exact LF source, full flags and all five
measured objects are preserved; selected candidate 4's raw objdiff is
60.550335% on both sides, and candidate 5's is 54.744965%. This third
zero-credit research row adds no active unit or game progress.

`worker_3_sol` owns the next `RenderFX::SetColorTransform` research target,
Thumb `0x3b20f5`, 384 bytes. Its matched WCH 456-byte counterpart is a
symbol-derived algorithm lead. The fresh Miami capture covers all 384 bytes,
157 instruction starts, 29 calls, five supported native/ARM-PLT dependencies
and three scalar literals. Its first GCC original now matches all 268
nonrelocated bytes and all 29 canonical call roles. Independent original,
normal and coordinator production audits passed: original
`5e9644413bdbfbd13d351a5ecbc9402558d82c39b8e7129a78afa643a1237dc5`,
normal `d53899480bc23a931f091f4c39d6bf86932db4e04f7dc5b4af8d35b6d0a091a5`.
Actual raw objdiff is 89.46875% on both sides and full linked objdiff 100%.
The exact LF source reproduces both containers in live-retail and retail-free
production replay. Configuration contains 121 active units and the database
203 rows, including three new zero-credit near-match rows. Full 121-unit
retail record/rebuild passed at 182/8,045 functions, 17,750/918,742 code bytes
and 256/67,236 data bytes. Both containers and report SHA-256
`aff255301390b94a6d8326b4f99948e708b93ac5407dabb1a49a5892bb32a36d`
reproduce exactly. All earlier 120 settings/evidence groups, 199 original
database rows, ten contexts and original assembly remain preserved.
The final 203-row regression passed all 592 required ARM tests. Repository
and generated-progress checks passed. The clean clone passed all 592 required
tests and replayed all 121 units without the retail image. PR #64 merged as
`0d8d390f3790d86e879aff790e56766f5b188851`; feature CI `47064577417`
and merged-main CI `47065977639` passed both jobs. Their report artifacts
reproduce the recorded report byte for byte.

## Follow-up research ownership

`worker_1_sol` owns `RenderFX::Event::GetCharacterPath`, Thumb
`0x35bfc1`, 202 bytes. Its WCH counterpart is a 192-byte source lead.
Fresh Miami MCP context covers the complete body, three native dependencies
and five caller sites. Three independently reviewed source probes compiled
to 218, 216 and 214 bytes. GCC retains a duplicate concatenation call and
a 132-byte frame against retail's 128-byte frame. This source pass closes
without match credit. Actual raw objdiff scores are 45.010204%, 43.214287%
and 44.561226% on both sides. The first source is archived unchanged;
its zero-credit research row takes the database to 206 rows. Further
changes require materially new evidence from the retail and compiler output.

`worker_3_sol` owns `Vehicle::dropSceneNode` screening and reconstruction,
subject to checking the current active-unit and research databases. This
target is reserved separately from the closed collision-rectangle pass.
Its first original contains the exact 334-byte selected extent: all 302
non-relocation bytes, eight canonical direct-call relocations and four
register-call opcodes pass independent audit. The exterior two-byte
alignment NOP is excluded. Original-address linking matches all 334 retail
bytes, with actual raw objdiff 99.74843% and linked objdiff 100% on both
sides. Independent production replay reproduced the original object and
normal ELF in both live-retail and retail-free modes. The frozen 122-unit,
207-row intermediate stage passed full retail recording at 183 functions,
18,084 code bytes and 256 data bytes. Its prior 363 containers and all
121 prior evidence groups reproduce exactly. That stage remains intact
to preserve its production inputs while Billboard is integrated separately.

`worker_4_sol` owns independent review and the preservation handoff for the
closed `RenderFX::SearchIndex::Clear` and `Trail::AddPoint` passes. Their
best measured raw objdiff scores are 71.40351% and 77.47027% on both sides,
respectively. Neither has exact linked evidence or earns game progress.
The coordinator integrated their byte-identical source, provenance and
zero-credit database entries, preserving the prior 203 rows and all existing
verification units. The 205-row regression passed all 592 required ARM tests;
repository and generated-progress checks passed. Independent diff and
provenance review found no issues. Full 121-unit retail rebuilding passed:
all 363 original, linked and reference containers and the report reproduce
the prior published build byte for byte. The retained build receipt records
the actual 205-row stage before the later Event research row was appended.

`worker_1_sol` next owns `CustomBillboardSceneNode::debug` context and source
preparation. Its complete 348-byte body, 23 direct calls and one matrix
dispatch are captured through Miami MCP. Four 348-byte source probes
produced 78, 14, 30 and zero compared non-relocation byte differences.
The fourth reuses the pinned WCH explicit vector copy assignment while
retaining the native per-axis Y, Z, X arithmetic order. This reproduces
the bytes without establishing the unique original SDK declaration.
Independent original and normal-link audits passed. Actual raw objdiff is
92.26667% on both sides; linked objdiff is 100%. Combined production replay
reproduced Vehicle and Billboard originals and normal ELFs in live-retail
and retail-free modes. Full 123-unit retail recording and rebuilding passed
at 184 functions, 18,432 code bytes and 256 data bytes; all 369 containers
reproduce exactly. The 208-row regression passed all 592 required ARM tests,
and repository and generated-progress checks passed. The report SHA-256 is
`a15fee557e8ef97876d83b6689a6441c9cceea16b1326bec992c16773b7de579`.
Clean-clone and publication checks are recorded with the integrating PR. The selected
348 bytes include the four-byte 300.0f literal; separate data, native helpers
and whole viewer units receive no additional credit.

`worker_3_sol` next owns `SceneNodeManager::drop(int, ISceneNode*)`, Thumb
`0x2b3451`, 228 bytes. Its matched WCH lead has a deliberately different
const-qualified Irrlicht parameter. This is a manual source adaptation,
not an exact normalized-symbol or fingerprint match. Full Miami context
and timer/device dispatch evidence are captured. The first 224-byte compiler
object differs in entry and exit layout and remains uncredited.
The second source probe produced an identical original. Actual raw objdiff
is 73.53571% on both sides. This closed pass and its preserved source are archived in this integration.
No active verification unit or progress credit is added.

`worker_1_sol` owns `CustomBillboardSceneNode::onAnimate`, Thumb
`0x2dbcc5`, 614 bytes. The unique matched WCH lead uses `OnAnimate` with
an uppercase initial letter. This is a case-aware source lead, not proof of
an exact namespace-normalized symbol or fingerprint. Fresh complete Miami
memory and retained listings cover all 614 bytes and 272 instructions; the
Ghidra graph retains only 116 bytes and its truncation cause is unestablished.
Four grounded compiler probes produced 590, 640, 612 and 614 bytes. The fourth
uses the observed incoming-object field offsets, a WCH-backed value snapshot
of the camera target and the native camera-position Z clear. It matches all
474 non-relocation bytes and 35 canonical call relocations. Independent
original, normal and coordinator production audits passed. Raw objdiff is
94.70588% and linked objdiff 100% on both sides. Both production modes
reproduce the original and normal containers. The new 124-unit integration
has 211 research rows, including the inactive SceneNodeManager drop archive.
Full 124-unit recording, rebuilding and all 592 regression tests passed,
as did repository and progress checks. The report counts 185 game functions,
19,046 code bytes and 256 data bytes. Independent audits preserved all prior
units and containers. Clean-clone and publication gates remain pending.
Only the selected 614 code bytes earn credit, with zero separate credit for
exterior alignment, data, dependencies or units.

`worker_3_sol` next owns `SceneNodeManager::reclaimGarbage(bool)`, Thumb
`0x2b35bd`, 240 bytes. The matched WCH no-argument variant is a manually
qualified lifecycle lead. The four-probe pass retained the 240-byte extent, all three direct calls,
timer dispatch and scalar literal. The best original has eight remaining
non-relocation byte differences; candidates 2, 3 and 4 are byte-identical.
Separate raw objdiff runs scored candidate 1 at 94.56896% and candidates 2
and 4 at 98.534485% on both sides. The source, findings and inactive database
row are archived in this integration. No active unit or match credit is
added; linked verification remains unattempted.


### Self-recursive caller verification after PR 66

The published baseline is 124 units, 185 matched game functions, 19,046 code
bytes, 256 data bytes and 211 research rows at main `b754afc`.
The coordinator owns an isolated self-call validator change in
`codex/mv-recursive-thumb-calls`. It admits only the exact selected compiler
definition through the default linked-code path and separately proves the
normal linked BL destination. Registered GOT profiles keep their existing
rules. No recursive game function has been added or credited. See
`docs/SELF-RECURSIVE-THUMB-CALLS.md` for the acceptance boundary.

`worker_3_sol` owns RenderFX::CollectCharacters at Thumb `0x3b13a9`, 236 bytes.
Four compiler probes produced 242, 232, 226 and 230 selected bytes. Raw visibility
and WCH-backed logical string length are now represented, but control flow
and register allocation remain different. The defined self-call is a proven
metadata relationship, not an exact match. The pass is closed after four probes. Actual raw scores on both sides are
55.18421%, 59.675438%, 2.745614% and 67.46491%; candidate 4 is archived with
zero credit. All 213 research rows preserve the 211 published entries.

`worker_1_sol` closed the three-probe Vehicle::getNearestDoorDummy pass at
Thumb `0x346d89`, 260 bytes. Actual raw scores are 65.94643%, 78.90179% and
73.00893% on both sides. Candidate 2 is the inactive archive proposal;
candidate 3 separately restores the native frame and improves call-aligned
instruction agreement. All original evidence remains preserved, with zero
match credit. `worker_4_sol` independently reviews both research and the
verification change. Every worker remains GPT-6.2 Sol with Medium reasoning.


`worker_1_sol` next owns Vehicle::debug at Thumb `0x3481d9`, 220 bytes.
Its first original object matches all 184 non-relocation bytes and nine
canonical direct call roles, plus the four virtual opcodes and 50.0f
literal. Independent normal-link and canonical live/replay production verification
passed. The 125th unit is configured; full project recording will establish
the new report. Only the selected 220 code bytes are eligible for credit. The earlier 124-unit verifier
regression record preserved every prior container and report byte. This
fresh integration will run the full record/rebuild after the selected
Vehicle source has passed its individual proof gates.

At this checkpoint the integration contained 214 research rows, including
two new inactive archives. PR 67 subsequently published the verified
Vehicle::debug unit; see the current baseline below.


The full 125-unit record and rebuild are terminal and passing: 186 game
functions, 19,266 code bytes and 256 data bytes. All 600 tests passed in
23.642 seconds, as did repository and generated-progress checks. The
coordinator retains the native gate for clean-clone validation. Source,
settings and all 78 Vehicle production inputs remain frozen. Independent
audits cover the 372 preserved prior containers and three new containers.
Clean-clone and publication are the remaining gates at this checkpoint.
MenuFX::GetStateHandler and SoundManager::_getRadioTrack are separately
owned future research; they add no units or credit to this batch.


### HUD, menu and audio research after PR 67

The integration baseline is published main `953bf29`: 125 units, 186 matched
game functions, 19,266 code bytes, 256 data bytes and 214 research rows.
Four completed passes append inactive rows 215 through 218 without altering
any published row or active unit. MenuFX::GetStateHandler preserves candidate 1
with raw objdiff 49.22449% on both sides after three source probes.
SoundManager::_getRadioTrack preserves candidate 2 with 92.27273% on both
sides after three probes; its remaining shift-loop mismatch earns no credit.

worker_1_sol owns CHudManager::setSteeringMode at Thumb `0x2c20b1`, 248 bytes.
The complete live extent, callee, vtables and four caller windows are pinned.
A supplemental compound capture was rejected by automatic approval review;
direct live constructor GOT readback and full caller bodies remain
unverified. No retry or alternate route is authorized for that rejected
action. Two source candidates compiled to identical original objects. The source
pass is closed at two probes. Both actual raw comparisons returned
90.85965% on each side; six commands and all 139 closing observations
passed independent review. Candidate 1 is preserved as inactive row 217.
No match credit has been added.

worker_3_sol owns MenuFX::Update(int, bool) at Thumb `0x3b4af5`, 432 bytes.
Fresh complete memory, call roles, weak-reference paths and consumed vtables
are pinned. Two readable source candidates compiled to identical original objects.
The source pass is closed at two probes; one actual raw comparison scored
64.061615% on both sides for the identical objects, with the shared result
explicitly qualified. Four commands and all 113 closing observations
passed independent review. Candidate 1 is preserved as inactive row 218.
worker_4_sol independently reviews both raw recipes. All workers remain
GPT-6.2 Sol with Medium reasoning. Compiler use stays serialized.

worker_1_sol next owns CHudManager::setThrottleMode at Thumb `0x2c201d`,
148 bytes. Fresh context proves an auxiliary-word read and conditional
preserved-value write. A local volatile-qualified access models those
observed operations; the original field declaration remains unknown. Its
first compiler probe passed process and metadata checks, preserving the
148-byte extent, literal pool and three virtual-call positions. Thirteen
byte differences remained in the first candidate. The second candidate
uses the related matched HUD units' 64-bit visibility representation and
reproduces all 148 bytes, including the normally linked body. Independent
coordinator live-retail and retail-free replay both pass.

worker_3_sol next owns MenuFX::RegisterState at Thumb `0x3b4fc9`, 128 bytes.
The matched WCH implementation supplies the registration algorithm. Two
Miami candidates produced identical nonmatching objects; the next-batch
closure below records the actual raw comparison.

The four-archive integration preserves all 214 published research rows and
all 125 previous verification units; exact throttle adds unit 126 and row 219. Its initial 216-row checkpoint passed all 600
tests in 23.720 seconds; final gates will rerun after this batch is frozen.
No archive contributes matching credit.

The full 126-unit record passed at 187 game functions, 19,414 code bytes
and 256 data bytes. All 375 earlier containers and 866 successful command
sequences were unchanged; the new unit adds six commands. One terminal
Cygwin fork failure was retried with identical arguments, with all 1,746
streams retained. The sole report function delta is the weak throttle
method in `input/FlyingControlHandler.cpp`; the native source grouping
and gameplay attribution are preserved. Canonical live and retail-free
replay reproduce the exact 148-byte object and linked ELF. The full rebuild reproduced the record report byte-for-byte, with all
872 commands successful and no external retry. All 600 tests passed in 30.463 seconds after an unchanged-suite rerun
following a terminal Cygwin vfork failure in the first final run. Both
logs remain preserved. Clean-clone and publication gates remain pending.

RegisterState is closed at two byte-identical original objects. Its actual
raw score is 98.934425% on both sides. The next-batch inactive archive
remains in the owner worktree and contributes no current unit or credit.
The separate reopened steering width probe remains nonmatching at 248
bytes; its new evidence does not alter this frozen batch.


### SpyGauge and menu research after PR 68

Published main `520c069` contains 126 verification units, 219 research rows,
187 matched game functions, 19,414 code bytes and 256 data bytes. PR 68's
actual main-push CI and report artifact passed independent verification;
its local publication receipt joins all 78 production inputs and 14 gate
and review receipts. The previous integration remains frozen.

worker_1_sol owns CDrivingHud::showSpyGauge(bool), Thumb `0x2b4d79`, 60
bytes. The first original compiler object and normally linked function
match every retail byte, including the in-symbol NOP at +54 and mask at
+56. Actual raw and linked objdiff scores are 100% on both sides.
Independent coordinator live-retail and retail-free replay reproduce the
same pristine object and ELF. Unit 127 and accepted research row 220 are
configured; the selected 60 code bytes are the only proposed increment.
Complete original types and broad runtime behavior remain unestablished.

The reopened steering pass now archives candidate 3, with the 64-bit
visibility representation supported by the exact throttle result. All
four commutative AND instruction differences were resolved; relocation
of a 12-byte block remains. Its actual raw score is 91.03509% on both
sides, with zero credit. Earlier candidates remain pinned and available
in the original owner worktree and published Git history. Only this
existing research row is replaced.

worker_3_sol closed MenuFX::RegisterState after two identical 128-byte
objects and MenuFX::IsStateInStack after 50- and 56-byte objects. Inactive
rows 221 and 222 preserve the respective first candidates. The actual
RegisterState raw score is 98.934425% on both sides; the IsStateInStack
scores are 80.0% and 37.52%. Neither pass establishes a linked match or
adds credit. Full source, compiler and actual comparison histories are
preserved. worker_4_sol independently verified both raw passes.

All workers remain GPT-6.2 Sol with Medium reasoning. Native tool calls
stay serialized by the coordinator. The full 127-unit retail record is
running; rebuild, final regression tests, clean-clone and reviewed CI
publication follow. No earlier source or verification profile is changed.


### Combined HUD and menu verification

A fresh integration preserves the completed 127-unit record and its 78
production input pins. That record passed at 188 functions and 19,474
code bytes, with all 378 previous containers unchanged. The final batch
now contains 129 units: driving and walking showSpyGauge each cover 60
bytes, and MenuFX::GetCurrentState covers 28 bytes. Each original and
normally linked function independently matches retail, with actual raw
and linked objdiff scores of 100% on both sides.

The final coordinator live-retail verification and retail-free replay
reproduce all three original objects and normal ELFs. All 80 frozen
inputs and 14 native command records are independently verified. Each
parent command succeeds on its first attempt; the menu replay compiler
retains 1,815 bytes from internal Cygwin fork recovery. No output is
patched, and there are no imports or separate data in these units.

The database contains 225 research rows. Existing row 217 is the
zero-credit steering candidate-3 replacement with both prior experiments
retained. New rows cover three exact functions and three zero-credit
MenuFX archives: RegisterState, IsStateInStack and GetState. The last
has one original candidate and an actual raw score of 83.63636% on both
sides; its 64 bytes differ from the full 68-byte reference. Its observed
cursor-versus-index difference remains documented and earns no credit.

The full 129-unit record and rebuild pass, as do all 600 regression tests
in 23.809 seconds. Clean-clone reconstruction, a reviewed PR and actual
main-push artifact verification follow. This final build covers every
previous unit, so no redundant 127-unit rebuild is needed.


The full 129-unit record passed: 889 successful commands in 892 attempts,
three unchanged-argument Cygwin fork retries, and all 1,784 streams retained.
Every prior container and evidence unit is preserved. The only report
changes are driving SpyGauge, walking SpyGauge and GetCurrentState, from
0% to 100%. Recorded totals are 190 functions, 19,562 code bytes and 256
data bytes. The full rebuild passes with 889 successful commands in 893 attempts,
four unchanged-argument Cygwin retries and all 1,786 streams preserved.
Its report and evidence are byte-identical to the record. All 600 tests
pass in 23.809 seconds; clean-clone and publication gates remain pending.

## Indexed menu-state loops reopened

Worker 3 owns MenuFX::GetState (Thumb 0x3b0dc1, 68 bytes) and
MenuFX::IsStateInStack (Thumb 0x3b0b6d, 50 bytes). Both pass local production verification
against main 79ce586. A single documented compiler setting, -fno-ivopts,
restores the indexed loops using the unchanged original C1 sources.
Independent original-object and normal-link comparisons, the full retail
record/rebuild, and the focused retail-free replay pass. The pull request records clean-clone and
publication results. Existing unsuccessful experiments
and their source archives remain available as compiler controls.

CHudManager::hide is CLOSED UNMATCHED after two source hypotheses. Its
best raw score is 99.545456% on both sides; neither byte similarity nor the
retained archive earns credit. Worker 1 owns the next MiniMap::update(double)
investigation at Thumb 0x2bbae5, 204 bytes. Full Ghidra memory and separate
layout/dependency evidence support two completed compiler probes. Both emit
206 selected bytes and remain uncredited; a third loop-shape hypothesis is
ready for its separate compiler probe.

Worker 3 owns TouchScreenBase::update(double) at Thumb 0x3677a1, 168 bytes.
Fresh full memory, layout, literal and calling-convention context preceded
its first source adaptation. The original object matches all nonrelocated
bytes and both canonical ARM PLT call sites. Normal-link verification and
objdiff remain pending; this separate research target earns no credit.

## Touchscreen update and rectangle research

The coordinator integrates TouchScreenBase::update(double), Thumb
0x3677a1, 168 bytes, and getDimension(Rct<short>&) const, Thumb 0x3671f5,
70 bytes, against main 544b0be. Both first source candidates reproduce
all normal linked retail bytes with the established eleven flags.
The full 133-unit retail record and rebuild, independent normal/raw
objdiff, and focused replay without loading retail pass. Clean-clone
and publication results are recorded in the pull request. Only the
238 selected bytes receive code credit.

MiniMap::update(double) is CLOSED UNMATCHED after four source probes.
Actual raw scores are 76.95652%, 77.88043%, 85.76087% and 91.95652% on
both sides. Candidate 4 is the retained 206-byte source against the
204-byte retail extent; candidate 3 is the preserved exact-size specimen.
TrailMgr::AllocTrailList(Trail**, int), Thumb 0x2e2b0d, is CLOSED UNMATCHED
after two probes. Its 194- and 198-byte objects score 50.333332% and
74.98148% against all 216 retail bytes. Candidate 2 is retained. Both
archives and all earlier histories earn zero function, code, data,
dependency or complete-unit credit. No concrete Trail caller buffer
capacity has been established; the native write requirements are explicit
preconditions. The two entry comments were synchronized through MCP with
unchanged bytes and metadata. Persistence beyond the running Ghidra
session remains unverified.

TrailMgr::Init(int, int, int, int, float, float), Thumb 0x2e2cd9, is
CLOSED UNMATCHED after five bounded probes. Both actual raw objdiff sides
score 67.36066%, 67.36066%, 79.983604%, 76.85246% and 92.86885%. C5
retains the exact C3 source with one tested -fno-reorder-blocks option.
Its selected 124 bytes still differ in true-return block placement and
the resulting branches and call position. The inactive archive records
the 372-byte inline object model and native Trail::Init ABI. No function,
code, data, dependency or complete-unit credit is assigned.

TrailMgr::AllocTrail(), Thumb 0x2e2ac5, is CLOSED UNMATCHED after four
bounded probes. All originals select 68 bytes against the full 70-byte
retail reference. Raw objdiff scores on both sides are 61.971428%,
54.142857%, 74.0% and 71.542854%. C3 uses the exact C1 source with one
tested -fno-reorder-blocks option. The inactive archive earns zero credit.

StringManager::unloadPackSheet(unsigned, unsigned), Thumb 0x366499, is
COMPLETED through PR #75. All 128 normal linked bytes match the retail image.
The full 134-unit record, rebuild and installed retail-free replay preserve
all 133 prior units and all 613 previous binary artifacts. Raw objdiff is
99.7541% and linked objdiff is 100% on both sides. The exact-commit clean
clone passed 603 tests without skips, both CI runs passed, and the frozen
ByteMatch report and 195 matched source responses were independently
verified. Layout and return-type metadata remain qualified. Only the 128
selected code bytes earn credit.

SceneNodeManager::manage(int, LevelObject*, int), Thumb 0x2b3781, is
CLOSED UNMATCHED after four source probes. C1 scores 87.712326% on both
raw objdiff sides against the full 148-byte reference. The identical
C2/C3/C4 originals score 95.79452% on both sides with 21 nonrelocation
byte differences. C4 is preserved for its qualified cleanup-pointer
type. No function, code, data, dependency or complete-unit credit applies.


### Current matching research

| Owner | Function | Scope | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| touchscreen_review_sol (GPT-6.2 Sol Medium) | GameObjectList::FillList(IterationCondition const&, int, LevelObject**, int&, bool) const, Thumb 0x29d5a1 / 100 bytes | world object iteration | COMPLETED | PR #77 merged as eae8fe5. Full retail record, rebuild, installed retail-free replay and exact-commit clean clone passed; 604 tests, both CI runs and the live 196-function source audit passed |
| worker_1_sol (GPT-6.2 Sol Medium) | SceneNodeManager::manage(int, LevelObject*, int), Thumb 0x2b3781 / 148 bytes | world node management | CLOSED UNMATCHED | Four actual probes; C2/C3/C4 original ELFs identical and score 95.79452% both raw sides. C4 inactive archive; zero credit |
| worker_4_sol (GPT-6.2 Sol Medium) | Independent review of the two targets above | review only | COMPLETED | FillList publication and the zero-credit SceneNodeManager archive independently reviewed; coordinator serialized compiler and comparison commands |
| worker_1_sol (GPT-6.2 Sol Medium) | RadioStationController::selectRandomJingle(int), Thumb 0x36da91 / 126 bytes | radio queue | CLOSED UNMATCHED | Two byte-identical 126-byte original objects; 97.21311% on both raw sides, 15 nonrelocation byte differences. C1 inactive archive; zero credit |


### File-manager prefix research

| Owner | Function | Scope | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| worker_1_sol (GPT-6.2 Sol Medium) | FileManager::_GetNamesFromPrefix(char const*, char (*)[256]), Thumb 0x281afd / 116 bytes | persistence file names | CLOSED UNMATCHED | Three actual probes; C2 96.163635% on both raw sides, seven nonrelocation byte differences. C2 inactive archive; zero credit |



### Menu and message reuse research

| Owner | Function | Scope | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| touchscreen_review_sol (GPT-6.2 Sol Medium) | MenuFX::PopAll(), Thumb 0x3b3769 / 134 bytes | UI state stack | COMPLETED | PR #78 merged as 260321b. Full 136-unit retail record, rebuild, installed retail-free replay, 604 tests, exact-commit clean clone and both CI runs passed. All 135 prior units and 623 binary artifacts preserved |
| worker_1_sol (GPT-6.2 Sol Medium) | Message::setMessage(int, int, MenuManager::eText), Thumb 0x2bb435 / 108 bytes | message state | CLOSED UNMATCHED | Four actual probes; C1/C2 original ELFs are identical and score 35.0% on both raw sides, C3/C4 are identical and score 86.59574%. Five nonrelocation exit bytes remain. Inactive C4 archive; zero credit |
| worker_4_sol (GPT-6.2 Sol Medium) | Independent evidence and source review for the two targets | review only | COMPLETED | PopAll production, exact-commit clone and both CI artifacts reviewed; Message archived with zero credit |

### File-index and audio-state reuse research

| Owner | Function | Scope | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| worker_1_sol (GPT-6.2 Sol Medium) | FileManager::_GetResIdsFromDvdFolder(char const*, int*, int), Thumb 0x281a75 / 136 bytes | persistence resource index | CLOSED UNMATCHED | Four candidates and one host retry retained. C3/C4 original ELFs are identical and score 93.69231% on both raw sides; 18 nonrelocation bytes differ. C4 inactive archive; zero credit |
| touchscreen_review_sol (GPT-6.2 Sol Medium) | SoundManager::getNumberOfPlayingSounds(), Thumb 0x36f3e1 / 100 bytes | audio channel state | COMPLETED | PR #79 merged as 172d9a5. Full 100-byte normal linked match; raw objdiff 99.89796% and linked 100% on both sides. The 137-unit retail record, rebuild, installed retail-free replay and 604 tests passed, preserving all 136 prior units and 628 artifacts. The exact-commit clean clone passed 604 tests and retail-free verification. Both strict CI artifact audits and the full live 198-function source audit passed; main publishes 198 matched functions and 20,380 code bytes |
| worker_4_sol (GPT-6.2 Sol Medium) | Independent review of the two targets and preserved 136-unit baseline | review only | COMPLETED | Production, clone, actual CI step metadata and live source receipts passed; coordinator serialized all native commands |

### Radio-song and buffer-seek reuse research

PR #79 published the 137-unit baseline as 172d9a5. PR #80 published
feature 6ae38bb as b21d5d0 with the same Git tree. The published state has
139 verification units, 244 database rows, and 200 matched functions.
The feature clean clone passed 604 tests with no skips, both strict CI
artifacts matched the exact report, and the live audit verified all 200
source responses, including one known exact-symbol assembly fallback.

| Owner | Function | Scope | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| worker_1_sol (GPT-6.2 Sol Medium) | RadioStationController::selectRandomSong(int), Thumb 0x36db11 / 126 bytes | radio song queue | CLOSED UNMATCHED | Two byte-identical compiler objects; one actual raw objdiff scores 97.21311% on both sides. Fifteen nonrelocation bytes differ. Reviewed C1 inactive archive and database row; zero credit |
| touchscreen_review_sol (GPT-6.2 Sol Medium) | BufferStream::Seek(int, int), Thumb 0x36923d / 120 bytes | buffer stream positioning | COMPLETED | PR #80 merged as b21d5d0. Full normal equality, the 139-unit retail gates, final retail-free replays, clean clone, both CI artifacts and the live source audit passed |
| review_source_sol (GPT-6.2 Sol Medium) | Independent publication review of the radio-song and BufferStream Seek/Open batch | review only | COMPLETED | Private object and link reviews, the zero-credit Song archive, combined production, exact-commit clone, CI and live source reconciliation all passed |

The published Seek/Open batch earns 224 code bytes across the two matched functions. The RadioStationController::selectRandomSong archive remains at zero credit. Live Ghidra readback verified both entry comments against their write receipts. Save and reopen durability remains unverified.

| Owner | Function | Scope | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| touchscreen_review_sol (GPT-6.2 Sol Medium) | BufferStream::Open(int, int, void*), Thumb 0x369325 / 104 bytes | buffer stream initialization | COMPLETED | PR #80 merged as b21d5d0. Full normal equality, the 139-unit retail gates, final retail-free replays, clean clone, both CI artifacts and the live source audit passed |

| review_ui_sol (GPT-6.2 Sol Medium), explicitly transferred by the coordinator | GSCarRepairMenu::draw2d(StateMachine const*), Thumb 0x299421 / 128 bytes | UI repair-menu fade | IN_PROGRESS | The former worker_1_sol was instructed not to act after ownership transferred. The coordinator compiled the one-line const-clip correction; all five canonical call bindings and 108 nonrelocated bytes passed. The private original-address link and linked objdiff are exact. Production replay is pending. Zero credit |

### Expanded parallel research assignments

All owners below use GPT-6.2 Sol with Medium reasoning. These are separate, zero-credit research targets. The coordinator alone changes active sources, shared declarations, configuration, database rows and publication state, and alone runs every local ARM compiler, GNU tool and objdiff command. The published b21d5d0 tree is the integration baseline. Private research already sealed on the identical 6ae38bb tree retains its original commit and receipts.

| Owner | Target | Retail Thumb extent | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| research_persistence_sol (GPT-6.2 Sol Medium) | Persistence::SeekBlock(int) | 0x2ca7a1 / 104 bytes | REVIEW | Owner has binding and verifier prerequisite evidence. Root decides the production verifier scope after review_persistence_sol review. No native plan is queued. Zero credit |
| research_statistics_sol (GPT-6.2 Sol Medium) | Widgets::Statistics constructor pair | 0x360021 and 0x360085 / 100 bytes each | REVIEW | The selector-only second private link passed complete retail GOT/PLT, both bodies, arrays and real vtable checks; linked objdiff is 100% on both sides. The first GOT failure is preserved. Dedicated production registration and replay remain pending. Zero credit |
| research_localization_sol (GPT-6.2 Sol Medium) | Widgets::Objective::UpdateLocalization() | 0x35e865 / 100 bytes | REVIEW | A separately reviewed pure verifier proved the retained native image, including all 303 seed import paths. The subsequent actual linked objdiff is 100% on both sides. Original V2 failure is preserved; production registration and replay remain pending. Zero credit |
| research_buffer_ctor_sol (GPT-6.2 Sol Medium) | BufferStream four-argument constructor pair | 0x369469 and 0x3694d1 / 104 bytes each | REVIEW | The selector-only second private link passed both complete bodies, full GOT/PLT and the 44-byte table with nine actual RELATIVE entries; linked objdiff is 100% on both sides. The first GOT failure is preserved. Dedicated production registration and replay remain pending. Zero credit |
| research_level_object_sol (GPT-6.2 Sol Medium) | LevelObject::dropSceneNode() | 0x2a1df5 / 100 bytes | REVIEW | Private normal link matches the full extent with linked objdiff 100%. Owner submits the production context profile for review_world_sol and coordinator integration review. Zero credit |
| research_menu_manager_sol (GPT-6.2 Sol Medium) | MenuManager constructor pair | 0x355dc5 and 0x355fc1 / 280 bytes each | REVIEW | Private normal link matches both extents with linked objdiff 100%. Owner submits the production context profile for review_ui_sol and coordinator integration review. Zero credit |
| research_mission_sol (GPT-6.2 Sol Medium) | Mission::idle() | 0x2e4ea1 / 100 bytes | CLOSED_UNMATCHED | The reviewed inactive source, research notes and database row are installed. C2 retains four prologue byte differences; both original raw objdiff attempts rejected relocation 25. Zero credit |
| research_scene_ctor_sol (GPT-6.2 Sol Medium) | SceneNodeManager constructor pair | 0x2b335d and 0x2b32e5 / 120 bytes each | LOCAL_PRODUCTION_VERIFIED | Full 140-unit record and rebuild, installed retail-free replay, 604 tests and independent promotion passed. Both full native extents and linked objdiff are exact. Only these two functions earn 240 code bytes. Clone, CI and publication remain release gates |

Independent reviewers review_persistence_sol, review_widgets_sol, review_world_sol, review_ui_sol and review_source_sol also use GPT-6.2 Sol Medium. They may not execute native tools or modify the inputs they independently review. The explicit Repair C2 ownership transfer above is separate from review_ui_sol's MenuManager review assignment.

### Published-139 successor intake

The coordinator created `codex/mv-scene-constructors` at published main
`b21d5d084bbefb4919ddedac0bc5ab84f1653ea1`. The old private executor remains
at `6ae38bba1c0d9b74d6ab664ef5335e161d567408`; its existing seals and failures
are preserved. The new worktree contains the reviewed SceneNodeManager pair
and the inactive Mission::idle archive. The full 140-unit production record,
rebuild, installed retail-free replay and all 604 tests passed. Independent
acceptance promoted the two exact Scene rows at 120 code bytes each, retaining
all 244 predecessor rows and the inactive Mission archive at zero credit.
Both live Ghidra notes passed guarded and independent readback; durable
persistence remains unverified. Exact-commit clone, CI and publication are
the remaining release gates.

| Owner | Target | Retail Thumb extent | Status | Evidence / next gate |
| --- | --- | --- | --- | --- |
| research_mission_sol (GPT-6.2 Sol Medium) | AchievementManager::updateRule(int) | 0x2cd139 / 104 bytes | FIRST_OBJECT_SEALED | Complete primary context, source and 45-pin single-compiler recipe independently reviewed. Coordinator execution is queued. Zero credit |
| research_localization_sol and review_widgets_sol (GPT-6.2 Sol Medium) | Objective retained normal-link successor proof | 0x35e865 / 100 bytes | PRIVATE_LINK_VERIFIED | The coordinator verified the retained native ELF using all 303 seed import paths and ran the genuine linked diagnostic at 100% on both sides. The frozen V2 failure remains unchanged. Dedicated production registration and replay are pending; zero credit |

The first BufferStream and Statistics normal-link experiments stopped at
the unchanged complete GOT gate after five successful native commands each.
Independent BFD models reproduced all seven swapped pairs from eager
linker-script input loading. Separate one-link experiments using deferred
context selectors then reproduced the entire retail GOT without changing
either original compiler object or the complete-byte predicates. Both
actual linked diagnostics scored 100% on both sides. Private proof does
not grant production credit; isolated profile registration and replay remain
pending, with both original failures retained.

Completed workers require `followup_task` to restart. A queued message alone
does not reactivate them. The coordinator reactivated fourteen finished
workers with concrete research, integration and review assignments. Explicit
follow-up tasks subsequently initialized both old pending workers; their
GPT-6.2 Sol Medium heartbeats were verified before fresh assignments. All
local ARM compiler, GNU and objdiff invocations remain serialized through
the coordinator.

| Owner | Reserved successor target | Retail Thumb extent | Current gate |
| --- | --- | --- | --- |
| worker_1_sol (GPT-6.2 Sol Medium) | Menus::OptionGameSettings::GotFocus() | 0x35aa45 / 132 bytes | Primary context, source and private-output V2 single-compiler seal independently reviewed; coordinator execution queued. Zero credit |
| research_menu_manager_sol (GPT-6.2 Sol Medium) | BufferStream::Write(void const*, int) | 0x3692b5 / 112 bytes | Complete primary context, source and 33-pin first compiler seal independently reviewed; coordinator execution queued. Zero credit |
| research_level_object_sol (GPT-6.2 Sol Medium) | Path::Load(Structs::Path const&, glitch::collada::CColladaFactory*) | 0x327455 / 124 bytes | Complete primary context and 48-pin compiler seal independently reviewed, including real conversion/division PLT bindings; coordinator execution queued. Zero credit |
| worker_4_sol (GPT-6.2 Sol Medium) | Independent Scene publication verification | Both constructor extents | Strict CI and live validators prepared; actual final commit, clone, CI and live receipts remain pending |

The current feature contains 140 configured units and 247 database rows,
202 matched game functions, 20,844 matched code bytes (2.27%), 256 matched
data bytes and zero complete units. Both full native phases preserved all
139 predecessor units and 643 predecessor binary artifacts; the new total
is 648 named binaries. The local report has 430 viewer units and 139 source
paths, with all 8,045 identities and 200 prior matched owners intact.
PR #81 merged at `31d2a4353d52bba9b3def8c97fe0b2a5eff320b9` after the
exact-commit clean clone, required fixture, independently reviewed PR CI and
main CI passed. ByteMatch ingested that merge; its live audit preserved all
200 predecessor matched owners and verified both constructor source bodies.
The separate 138-unit record
and Seek replay remain immutable historical evidence; no 138-unit rebuild
is claimed.

### Reviewed context integration after PR #81

The coordinator integrates the five reviewed context packages on
`codex/mv-reviewed-contexts`, based on published main `31d2a435`.
The existing 140 unit definitions and viewer entries are preserved.
MenuManager constructors, LevelObject::dropSceneNode, Statistics
constructors, BufferStream constructors and Objective::UpdateLocalization
passed the full 145-unit retail record, independently checked against all
140 predecessor units and 648 predecessor binary artifacts. The eight new
spans add 1,168 verified code bytes locally: 210 functions and 22,012 code
bytes, with 256 data bytes, 435 viewer units and 144 source paths. All 637
tests passed, including the required ARM fixture. Catalogue, progress and
repository checks passed. Full rebuild, installed retail-free replay,
clean clone, CI, database promotion and publication remain pending.
Repair::draw2d has independently verified
private linked bytes; its separate default-mode import is being reviewed.

BufferStream::Write C2 compiled successfully but produced the entire same
1,196-byte object as C1. It remains unmatched. Achievement::updateRule's
dump-only experiment reproduced the entire original 1,364-byte object;
the actual loop-header copying pass explains the comparison reversal.
Path::Load C2 reaches the complete 124-byte extent and all seven retail
call offsets; twelve nonrelocation bytes still differ through register
allocation and the signed comparison. GotFocus C2 is 134 bytes versus
retail's 132; C3 changes two register-assignment bytes but returns to the
148-byte first layout. Achievement C2 retains the two original differences
and adds three register-allocation differences. These research targets retain zero credit;
further source proposals require bounded, independently reviewed evidence.

### Reviewed contexts local production checkpoint

The earlier pending entries preserve the pre-rebuild checkpoint. Local
production now passes the 145-unit record and rebuild, the installed
retail-free replay, all 637 tests with the required ARM fixture, and the
ten production objdiff calls. All 140 previous units and 648 previous
object and ELF files under the flat base/target directories are
preserved. The replay reproduces 15 containers with 42 native
commands and covers eight complete selected spans. The five raw objdiff
scores are null after the implicit relocation-25 rejection. Every selected
linked score is 100% on both sides.

The locally promoted database preserves 247 rows and adds eight accepted
rows, totaling 255. This grants 1,168 local game-code bytes across the five
units. There is zero additional data, dependency or complete-unit credit.
The retained private failures and the outstanding successor research keep
their previously recorded outcomes. Exact-commit clean clone, CI, and merge
remain pending. See the [local production checkpoint](docs/MATCHES.md#reviewed-contexts-local-production-checkpoint).

## Closing checkpoint and requested pause

All sixteen current workers completed their bounded assignments and are idle.
Do not assign another research probe as part of this checkpoint. The user
requested verification and publication of current changes, followed by a
pause of the active goal.

Repair::draw2d and Path::Load passed installed retail record/rebuild and fresh
retail-free replays, adding 128 and 124 code bytes respectively. The local
cohort is 147 configured units, 212 matched functions, 22,264 code bytes,
256 data bytes and zero complete units. The database has 260 rows and keeps
all 255 predecessor rows unchanged. Exact-commit clone and CI gates remain
publication work for the coordinator at this local checkpoint.

Achievement updateRule C3 fixes all nonrelocated bytes but has no accepted
normal GOT link or Objdiff. GotFocus C4 remains 134 versus 132 bytes. The
BufferStream Write diagnostic captured 55 GCC dumps and identifies the
six-instruction tail duplication, but no parameter variant was prepared.
These three research rows and their preserved nonmatching sources earn zero
credit. Their next hypotheses are deferred until the user resumes the goal.
See [the closing evidence](docs/MATCHES.md#closing-research-checkpoint) and
[the verified ByteMatch source repair](docs/matches/MenuManager-source-view-publication.md).

## Resumed research on 2026-12-11

The user reactivated the goal after the published PR 84 checkpoint. The
earlier pause boundary remains historical. The accepted baseline is main
`f29f0ea72d93b1bde71815fd08ab08b66e5a90eb`: 147 verification units,
212 matched functions, 22,264 code bytes, 256 data bytes and zero complete
units. The following assignments own the resumed work; earlier source,
compiler output and verification packets remain preserved.

| Owner | Selected target | Current boundary |
| --- | --- | --- |
| achievement_resume (GPT-6.2 Sol Medium) | AchievementManager::updateRule(int), Thumb 0x2cd139 / 104 bytes | Revalidate the original C3 object and prepare the normal GNU link and complete GOT-context validator. Fresh MCP refresh and independent review precede execution. |
| buffer_write_resume (GPT-6.2 Sol Medium) | BufferStream::Write(void const*, int), Thumb 0x3692b5 / 112 bytes | Prepare one unchanged-source growth-parameter experiment grounded in the retained block-reordering dumps. Fresh MCP evidence and peer review remain required. |
| gotfocus_resume (GPT-6.2 Sol Medium) | Menus::OptionGameSettings::GotFocus(), Thumb 0x35aa45 / 132 bytes | Preserved objects and source revalidated. One dump-only C4 diagnostic is proposed; no new source variant or native execution. |

`achievement_plan_review` independently reviews the normal-link admission
packet. `compiler_plan_review` reviews the two compiler diagnostic plans.
Both reviewers use GPT-6.2 Sol Medium and perform read-only verification.
The coordinator exclusively serializes native toolchain and Objdiff calls.

At this resume checkpoint, Miami MCP port 8084 has no listener. Automatic
approval review rejected the existing service startup twice with only
"blocked by policy" as the reason. The user received the existing manual
startup command. Saved-artifact verification continues; no fresh Ghidra
findings, new compiler results or additional match credit are claimed.

The service subsequently became available with the pinned image and load
bias. After one process exit and user restart, its analysis completed and
fresh primary captures resumed. The original BufferStream parameter probe
now has a 112-byte Thumb definition and an exact original-address normal
link; Achievement updateRule has an exact 104-byte normal link. Both still
await installed production admission. GotFocus diagnostics reproduced the
complete C4 object byte for byte and are being analyzed without new credit.

Additional reuse assignments are distinct from those three targets:

| Owner | Selected target | Current boundary |
| --- | --- | --- |
| message_ctors_reuse (GPT-6.2 Sol Medium) | Message C1/C2, Thumb 0x2bb779 and 0x2bb805 / 140 bytes each | Fresh primary captures complete; paired first-object proposal requires independent review. |
| spawnpoints_reuse (GPT-6.2 Sol Medium) | GameObjectManager::LoadSpawnPoints, Thumb 0x29f029 / 224 bytes | Full primary target and dependency captures complete; one SSP/PIC object proposal requires review. |
| menufx_ctors_reuse (GPT-6.2 Sol Medium) | MenuFX C1/C2, Thumb 0x3b10e5 and 0x3b114d / 104 bytes each | Fresh constructor, vtable and caller context complete; paired first-object proposal requires review. |
| mission_ctors_reuse (GPT-6.2 Sol Medium) | Mission C1/C2, Thumb 0x2e5849 and 0x2e58c9 / 128 bytes each | Fresh primary context complete; first-object source and plan are being prepared. |

`constructors_plan_review` reviews the Message and MenuFX proposals;
`world_mission_plan_review` reviews LoadSpawnPoints and Mission. Both are
read-only GPT-6.2 Sol Medium reviewers. No compiler output, branch similarity
or planned validation alone grants match credit. Existing accepted units
and all earlier research packets remain preserved.

## Current integration checkpoint after resumed verification

The goal remains active. The integration branch has completed retail
record and rebuild for 149 verification units and 214 matched game
functions, totaling 22,480 code bytes and 256 data bytes. Complete units
remain zero. All 147 predecessor unit specifications and evidence records
are unchanged. This is an integration result, not a claim that every viable
reuse opportunity or the overarching goal has been completed.

| Owner | Completed bounded result | Next boundary |
| --- | --- | --- |
| achievement_resume | Installed updateRule object and ordinary linked ELF equal reviewed C3; all four existing recorder methods retain their accepted bytes | Owner idle; coordinator handles publication gates |
| buffer_write_resume | Installed no-dump growth-cap-5 unit reproduces the reviewed 112-byte object/link proof | Owner idle; coordinator handles publication gates |
| gotfocus_resume | C3/C4 diagnostics and C5 growth-cap-6 probe establish the block-copy cause; C5 remains 136 versus 132 bytes, zero credit | Owner idle; preserve source, defaults and actual dumps |
| message_ctors_reuse | Both 140-byte constructor objects have eleven differing nonrelocation bytes each; source, notes and two zero-credit database entries preserved | Owner idle; no additional source variant authorized |
| menufx_ctors_reuse | Both 104-byte constructor objects have sixty-four differing nonrelocation bytes each; source, notes and two zero-credit database entries preserved | Owner idle; no additional source variant authorized |
| mission_ctors_reuse | Second readable source variant reduces each 128-byte constructor mismatch to four bytes; both variants and two zero-credit database entries preserved | Owner idle; no additional source variant authorized |
| spawnpoints_reuse | Original object and full 224-byte private link independently pass GOT/PLT/loader/SSP checks; actual linked Objdiff scores 100% on both sides, raw relocation-25 score null | Private minimal production overlay under review; no production credit or active new unit yet |

The database now has 266 rows: 257 unchanged predecessors, two production
promotions, one additive GotFocus compiler follow-up and six new inactive
constructor entries. The inactive research entries contribute no code,
data, dependency or complete-unit credit. The duplicate inactive
BufferStream source was removed after checking canonical byte equality,
references and preserved evidence. Required game assembly remains intact.

The full suite passed 642 tests with no skips. A fresh installed record-only
replay verified both new functions and the four recorder methods while
forbidding retail-image access. Every one of the 8,045 report functions has
one owner, and all 212 prior matched source owners are unchanged.
Independent clone and exact-commit CI remain the coordinator's publication
gates. The coordinator continues to serialize all native toolchain and
Objdiff work; completed owners remain idle while those gates run.

## LoadSpawnPoints production integration

PR 85 is merged at `be75c379d18e931c4bc9eeb9731a8aa9103ce867` and both
authenticated PR/main CI artifacts match the independently rebuilt report.
The accepted baseline is 149 verification units, 214 game functions,
22,480 code bytes, 256 data bytes and zero complete units.

`spawnpoints_reuse` remains the sole owner of
`GameObjectManager::LoadSpawnPoints(char const*)`, Thumb `0x29f029` / 224
bytes. Its complete primary captures, original GCC object, ordinary link
and actual Objdiff diagnostics are preserved. The coordinator is staging
the independently reviewed closed SSP/GOT profile against this new
baseline; no additional source variant is authorized and no new credit
is granted before installed verification. `world_mission_plan_review`
reviews rebased inputs and final production evidence. Both workers use
GPT-6.2 Sol with Medium reasoning; only the coordinator runs native tools.

`achievement_resume` may rank the next unmatched Gameloft game-function
reuse leads through read-only ELF/source inspection. Ranking does not
claim or reconstruct those functions; the coordinator records ownership
before any subsequent implementation or compiler work.

### Next bounded reuse assignments

The read-only ranking screened 919 eligible same-symbol WCH leads. It grants
no match credit. The following distinct targets may receive fresh primary
captures, readable private candidates and reviewed first-object plans while
the coordinator completes LoadSpawnPoints production gates. Workers do not
modify tracked files or run native toolchain commands. All use GPT-6.2 Sol
with Medium reasoning; the coordinator retains the native queue.

| Owner | Target | Boundary |
| --- | --- | --- |
| message_ctors_reuse | RenderFX::Controller D1, Thumb `0x3b1dd1` / 58 bytes | Verify game attribution, complete primary context, cleanup fields and all five helper calls; preserve any ABI counterpart facts without claiming unverified variants. Prepare one readable candidate and one first-object plan. |
| buffer_write_resume | Vehicle::postExplosion, Thumb `0x347e99` / 36 bytes | Verify both fields, native helpers and literal/alignment ownership before one WCH-derived candidate and first-object plan. No padding or compiler-output edits. |
| achievement_resume | Item, NPC and Vehicle WarmUp, Thumb `0x3227f5`, `0x326571`, `0x348a09` / 52 bytes each | Treat the three related methods as one bounded family; verify the shared initialized node-pool table and differing category constants. Prepare readable candidates and one first-object proposal before any new production profile. |

`constructors_plan_review` reviews the two ordinary Thumb plans;
`compiler_plan_review` reviews the WarmUp-family plan. The first-object
boundary authorizes no worker compiler invocation, normal link, new default
unit or game/data/dependency credit. Further iterations require actual
compiler evidence and the repository's existing bounded procedure.

### Installed LoadSpawnPoints checkpoint

The coordinator completed the 150-unit retail record and rebuild, then a
retail-free installed replay of the selected 224-byte function. All ten
replay native calls passed. The full suite passed 645 tests without skips.
Independent review confirmed unchanged predecessor specifications,
evidence, source owners and database rows. The accepted local measures
are 215 matched game functions, 22,704 code bytes, 256 data bytes and zero
complete units. Clean-clone and exact-commit CI gates remain pending.

The next targets remain private and contribute zero production credit.
RenderFX Controller D1 has a clean ordinary 58-byte link from its original
compiler object; the separate compiler D2 was discarded. Its diagnostic
comparison requires a separate reviewed proposal. The three WarmUp
methods have a complete original-address shared-link proof for 156 bytes
and actual linked Objdiff scores of 100% on both sides. Raw Objdiff rejects
relocation 25 with a null score. Their production integration requires a
separate reviewed profile after this publication checkpoint.

Vehicle postExplosion remains host-blocked before producing an object.
Both bounded attempts ended with literal Cygwin vfork failures. The second
attempt changed only the empty original stackdump's modification time;
all 55 input byte pins and all original artifact bytes are intact. The
metadata failure and valid process-exit proof remain preserved. No third
compile or source variant is authorized by those attempts.

## WarmUp production integration and next research

PR 86 is merged at `8f4da43399ef35c51eeda11e62fae27e5996c94a`.
Both authenticated CI artifacts reproduce the independently rebuilt
150-unit report. The accepted baseline is 215 matched game functions,
22,704 code bytes, 256 data bytes and zero complete units.

The coordinator is staging the independently reviewed WarmUp family
profile. `achievement_resume` owns the three readable methods and
`compiler_plan_review` reviews their production evidence. The original
source and private normal-link proof are unchanged. The shared source
requires three unique report groups in the methods' existing meta, ai and
vehicles areas; all 8,042 other function owners must remain unchanged.
Production credit requires actual record, rebuild and retail-free replay.

The following distinct leads are assigned for primary research and one
private first-object proposal each. All workers use GPT-6.2 Sol with Medium
reasoning. Workers do not modify tracked files, run native toolchain tools
or mutate Git. Only the coordinator runs native tools, sequentially.

| Owner | Target | Research boundary |
| --- | --- | --- |
| gotfocus_resume | CarSounds::UnregisterCallbacks, Thumb `0x36a3dd` / 44 bytes | Verify callback object lifecycle, field offsets, complete callee context and NOBITS global identity before adapting WCH source. |
| menufx_ctors_reuse | Character::freeBloodObjects, Thumb `0x310055` / 88 bytes | Verify both scene-node paths, initialized and NOBITS storage, and Miami glitch namespace identities before one readable candidate. |
| mission_ctors_reuse | SideMissionManager::setNextMissionTimer, Thumb `0x2e42d9` / 40 bytes | Verify timer field and random/modulus arithmetic, NOBITS context, both ARM PLT imports and loader identities before one candidate. |

The ranking supplies leads, not implementation evidence or match credit.
Fresh MCP captures and the pinned Miami ELF remain authoritative. No new
source variant, normal link, production unit or game/data/dependency credit
is authorized by these first-object proposal assignments.

### Installed four-function checkpoint

WarmUp and RenderFX now pass the full 152-unit retail record and rebuild,
with identical reports at `d933c4fb38961059b7e53acd7194ff8842f58e4fa00ce76105310ffa4c6dbb22`.
The local measures are 219 matched game functions, 22,918 code bytes,
256 data bytes and zero complete units. The four-function retail-free
replay passed thirteen captured calls, and the full suite passed 651 tests
without skips. All 150 predecessor specifications and evidence records,
215 earlier matched owners and 8,045 unique function identities remain
preserved. Clean-clone and exact-commit CI gates remain pending.

CarSounds has an exact 44-byte private normal link and complete callback
NOBITS/GOT/PLT proof; actual Objdiff remains pending. Character cleanup has
an exact 88-byte private normal link. A separate read-only checker corrected
a dotted manifest-key lookup and retained the original stopped receipt;
its complete loader and storage proof passes without relinking. The timer
has an exact original 40-byte compiler body outside four canonical REL
fields; its separately reviewed mixed ARM-PLT/GOT link remains pending.
These three functions remain private and contribute zero production credit.
Their source hypotheses and original compiler objects have not changed.

### Next larger reuse assignments

The next read-only ranking verified WCH matched-source and complete linked
retail provenance for six primary leads. These assignments authorize fresh
MCP research and a readable first-object proposal, with no worker native
tools, tracked writes or Git mutation. All workers use GPT-6.2 Sol with
Medium reasoning; the coordinator retains the serialized native queue.

| Owner | Target | Boundary |
| --- | --- | --- |
| spawnpoints_reuse | GameObjectManager::Load(char*), Thumb `0x29f109` / 324 bytes | Reuse verified ResStream/DataStream context; investigate the 40-byte WCH size difference, all seventeen named calls, stack guard, object-count global and vtable relationships. |
| buffer_write_resume | Stream::Write(Stream&, int), Thumb `0x36a09d` / 160 bytes | Verify both virtual stream operations, stack buffer, guard import, exact vtable slots and the 12-byte WCH size difference before one candidate. |
| achievement_resume | CreateGameObjectFromMetatype, Thumb `0x29edb1` / 160 bytes, and GameObjectList::GetGameObjectByName, Thumb `0x29d6d5` / 140 bytes | Treat the related factory and optional-respawn lookup as one research family; verify all named and virtual call roles, allocation sizes, list fields, strings and target namespaces. Use separate verification units if their compiler settings differ. |

The ranking grants no credit or claim of semantic equivalence. Original
Miami context and bytes must confirm every transfer. Normal links,
additional source variants and production integration remain separate
review boundaries after the first compiler evidence.

### Published checkpoint and next integration

PR #87 merged as `f80d8d69af5277fdf3723ca1cea57c166729a248`.
The independent clone passed 651 tests without skips and rebuilt all
152 units without retail access. PR CI run 48688315454 and main CI run
48689217277 passed both jobs, including the required ARM fixtures. Their
authenticated artifacts passed the original strict metadata and ZIP gate;
both reports equal the retail record, rebuild and independent clone report.
Published totals remain 219 matched functions, 22,918 code bytes and
256 data bytes. Existing assembly remains retained.

The coordinator has authorized gotfocus_resume, menufx_ctors_reuse and
mission_ctors_reuse to implement their reviewed CarSounds, Character and
timer units in the callback-cleanup integration checkout. Each owns only
its source, closed profile, context, focused tests and match note. CarSounds
also owns the shared callback declaration and declaration-only refactor of
the existing assignment source. The coordinator owns shared build hooks,
registry, generated files, all native commands and Git mutations. These
implementation assignments supersede the earlier proposal-only boundary
for these three owners. They grant no match credit before production gates.

### Additional independent reuse research

These distinct targets are reserved for GPT-6.2 Sol workers with Medium
reasoning. Each assignment permits fresh MCP research and one private
first-object proposal only. Workers preserve the pinned retail and WCH
inputs, run no native tools, modify no tracked files and perform no Git
mutations. The coordinator retains the serialized native queue.

| Owner | Target | Boundary |
| --- | --- | --- |
| item_grab_reuse | Item::grabSceneNode, Thumb `0x322965` / 240 bytes | Verify the complete scene-node lifecycle, returned pool pointers, virtual slots and WCH source provenance before proposing one candidate. |
| metatypes_load_reuse | GameObjectManager::LoadMetatypes, Thumb `0x29e3a9` / 316 bytes | Verify the metatypes filename, count/data/size arrays, allocation and stream cleanup; share related manager context without assuming matching layouts. |
| spawn_npc_reuse | GameObjectManager::spawnNPC, Thumb `0x29ef9d` / 140 bytes | Preserve Miami's `glitch::core::vector3d<float>` ABI while comparing WCH's `irr::` symbol; verify argument widths, construction and list insertion. |
| pool_name_reuse | SceneNodeManager::getPoolID(char const*) const, Thumb `0x2b3df5` / 196 bytes | Verify string lifetimes, filesystem virtual calls, CRC and integer-pool lookup, guard import and namespace differences before source transfer. |

These leads remain pending and contribute zero code, data or complete-unit
credit. Verified related routines may be reused as context but are not
implicitly assigned or promoted with these targets.

### Verified local callback and cleanup checkpoint

All three dedicated profiles passed the 155-unit retail record and rebuild,
with report SHA-256 `5eb7f7cd88ff7d23ac0a3dd2311e827d81b9254e89db3738d489d21dcca239df`.
The installed replay forbade retail opens and passed all four selected
routines, including the existing assignment, in 30 captured calls. All new
original objects and normal images retain their private fingerprints; the
existing assignment's complete original object is unchanged.

Local totals are 222 matched functions, 23,090 code bytes, 256 data bytes
and zero complete units. All 152 predecessor specifications/evidence and
219 prior matched owners are preserved. All 8,045 function identities are
unique; only three source owners and three inventory verification spans
change. The full suite passed 671 tests without skips, errors or failures.
Clean-clone and exact-commit CI checks are required before publication.
The metatype factory and Stream copy loop have verified private
normal links and remain outside this cohort. Lookup is held on its extra
loader row and weak-symbol identity; GOM Load retains its 320/324-byte
nonmatch. The four additional candidates passed original-object comparison
for their complete 240-, 316-, 140- and 196-byte spans: all 740 fixed bytes
and 38 canonical relocation roles agree. LoadMetatypes also reproduces its
88-byte compiler string pool. Normal linking and Objdiff remain pending;
these four routines earn zero additional credit in this checkpoint.

### Published callback checkpoint and stream/factory integration

PR #88 merged as `a86ce5f735a07b81cb031994dcff63cc6b1a7dd9`.
The independent clone passed 671 tests without skips and rebuilt all 155
units without retail access. PR CI run 48700255701 and main CI run
48701582815 passed both jobs, including the ARM fixtures. Their authenticated
report artifacts equal the local retail record, rebuild and clone report
`5eb7f7cd88ff7d23ac0a3dd2311e827d81b9254e89db3738d489d21dcca239df`.
Published totals are 222 matched game functions, 23,090 code bytes and
256 data bytes. The restarted Miami MCP service was independently checked
against the pinned retail identity and the complete callback function span.

The coordinator authorizes achievement_resume to implement the isolated
160-byte metatype factory unit and buffer_write_resume to implement the
isolated 160-byte Stream copy unit in the stream-factory integration
checkout. Each owner may change only its source, dedicated verifier,
context, focused tests and match note. Both use GPT-6.2 Sol with Medium
reasoning. The coordinator retains shared build hooks, registries,
generated files, native tool execution and Git operations. Existing private
normal-link and actual Objdiff evidence supports implementation; no new
production credit is granted before the complete verification gates.

The bounded lookup linker fixture is closed with a negative result. Early
and late ordinary weak anchors and an early same-signature COMDAT anchor
all produced byte-identical synthetic ELFs. They removed the extra runtime
relocation but failed to retain the required weak absolute vtable identity
and retained the pure-virtual import. The original compiler object, stopped
normal-link receipt, initial fixture stop and all authentic outputs remain
local research evidence. The lookup normal-link harness stays unresolved;
neither the fixture nor the near match contributes progress.

### Verified local Stream and factory checkpoint

The two dedicated profiles passed the 157-unit retail record and rebuild.
Both reports equal
`d3001983bc10a1855eb114f06c771cc4a0ca248f471e437c802789d566d7457d`.
The complete original objects and normal ELFs remain byte-identical to their
private artifacts. Real installed replay forbade retail-file access and
passed both selected functions in 19 calls, reproducing all four artifacts.
The full suite passed 680 tests with zero skips, errors or failures. The
reporting snapshot now correctly leaves 39 pending world manager functions.

Local totals are 224 matched functions, 23,410 code bytes, 256 data bytes,
157 compiler units, 449 report groups and zero complete units. All 155
predecessor specifications/evidence units, 222 matched owners and 8,045
function identities remain preserved. Only the two selected owners and
inventory verification spans change. The cross-game database retains its
274-row prefix and appends two locally verified rows. Independent-clone and
exact-commit CI remain publication gates.

The four next candidates have exact private normal links covering 240,
316, 140 and 196 code bytes. LoadMetatypes also reproduces its separate
88-byte read-only string pool. Item, LoadMetatypes and positional spawnNPC
have actual linked Objdiff scores of 100% on both sides. Pool's final linked
diagnostic remains pending; its exact retained reference and normal image
are preserved. These candidates remain outside this production cohort and
contribute zero additional credit. Lookup remains parked on its unresolved
normal-link metadata, and GOM Load retains its documented 320/324-byte
nonmatch. Earlier stopped receipts and original evidence remain intact.

### Published Stream/factory checkpoint and next reuse cohort

PR #89 merged as `ceb68f361a20a2b43990f3a3281dde0ffe7859a0` with
tree `cebdfe6f722b2cf2d0bfd33b0a286e0eaead2f14`. Both independent-clone
tests and the local suite passed all 680 tests without skips. The independent
clone rebuilt every configured unit without retail access. PR CI run
48711631474 and main CI run 48712089707 passed both jobs and the required
ARM fixtures. Their authenticated artifacts equal the record, rebuild and
clone report `d3001983bc10a1855eb114f06c771cc4a0ca248f471e437c802789d566d7457d`.
Published totals are 157 compiler units, 224 matched game functions,
23,410 code bytes, 256 data bytes, 449 report groups and zero complete units.
The primary main checkout is updated, with all 102 pre-existing untracked
files preserved byte-for-byte. One obsolete empty local crash report was
removed after checking ownership, Git status, references and quiescence;
the raw diagnostic streams and original probe evidence remain retained.

The coordinator authorizes the following bounded implementations in the
world-reuse integration checkout. Each existing worker uses GPT-6.2 Sol
with Medium reasoning and owns only its listed source family, dedicated
profile/context if needed, focused tests and match note. Item uses the
existing default verifier and needs no new profile. The coordinator owns
shared hooks, registries, generated files, native execution and Git.

| Owner | Target | Complete private code span | Implementation boundary |
| --- | --- | ---: | --- |
| item_grab_reuse | Item::grabSceneNode, Thumb `0x322965` | 240 bytes | `src/game/meta/ItemGrabSceneNode.cpp`; retain measured scene-node ABI and existing mixed Thumb/ARM-PLT verification. |
| metatypes_load_reuse | GameObjectManager::LoadMetatypes, Thumb `0x29e3a9` | 316 bytes | Preserve the compiler's separate 88-byte read-only pool and complete GOT/PLT/loader proof without extra data credit. |
| spawn_npc_reuse | Positional GameObjectManager::spawnNPC, Thumb `0x29ef9d` | 140 bytes | Preserve the by-value Glitch vector, signed-byte type table and qualified virtual slots; bind existing storage without counting it again. |
| pool_name_reuse | SceneNodeManager::getPoolID(const char*) const, Thumb `0x2b3df5` | 196 bytes | Preserve weak string/drop helper bindings, string lifetime, virtual filesystem slot and stack-check imports. |

All four original objects and normal-address spans passed independent
verification. Actual linked Objdiff diagnostics scored 100% on both sides
for every complete span. Item's raw score was 98.16964%, confined to its
eight unresolved calls. The other raw comparisons reported unsupported
relocation 25 with null scores. The complete original ELF and all earlier
stops remain preserved; approved byte-preserving views address the pinned
Objdiff backend's full-image GOT limitation. These private findings grant
zero new production credit until the new cohort passes its own record,
rebuild, preservation, tests, independent-clone and publication gates.

While the coordinator runs these gates, achievement_resume may rank the
next larger WCH-verified game leads, and buffer_write_resume may rank the
Stream/resource/persistence families. Their tasks are read-only evidence
ranking: no new function claims, source reconstruction, native tools or
tracked changes. The coordinator will reserve distinct functions only
after checking the retained WCH match proof and current Miami ownership.

### Next private MCP research assignments

The ranked packets independently verified retained WCH source, flags,
normal links and retail spans. The following distinct targets are now
reserved for fresh Miami MCP context and one readable first-object proposal
per family. All work remains under ignored build directories. These
assignments authorize no tracked edits, native tools, compiler retries or
production credit. Current world-reuse source/profile files remain frozen.
The coordinator reviews each proposed compiler recipe before scheduling
it on the single native queue. Unknown types and layout differences remain
explicit; source presence alone is insufficient evidence of equivalence.

| Owner | Target | Miami Thumb boundary |
| --- | --- | --- |
| achievement_resume | Menus::Services, Infos and Options GotFocus family | `0x35abc1` / 172, `0x35a735` / 188 and `0x35a999` / 172 bytes |
| buffer_write_resume | BufferStream::ReserveBuffer and ReadString | `0x369169` / 120 and `0x369061` / 104 bytes |
| mission_ctors_reuse | FileManager constructor C1/C2(bool) | `0x281cbd` / 328 and `0x281e65` / 328 bytes |
| menufx_ctors_reuse | FileManager destructor D1/D2 | `0x28201d` / 112 and `0x281fad` / 112 bytes |
| gotfocus_resume | CHudManager::blink(int) | `0x2b5c05` / 204 bytes |
| item_grab_reuse | Item::setupSceneNode | `0x32289d` / 152 bytes |
| achievement_plan_review | Widgets::Achievements::UpdateLocalization | `0x36045d` / 540 bytes |
| world_mission_plan_review | FileStream::Load(char const*, int*) | `0x369cd1` / 148 bytes |

GameObjectManager::LoadGameObject remains a lower-confidence lead. Its
756-byte WCH span is genuinely matched, but Miami's 1,360-byte dispatcher
has substantial allocation and constructor differences. It is not promoted
as an exact reuse opportunity. The existing Persistence::SeekBlock claim
remains excluded from these assignments.

### World reuse local record and replay checkpoint

The four selected functions passed the 161-unit retail record and full
rebuild. Both reports are byte-identical with SHA-256
`bec06e5a11eb96ffce02f8f32708fe727bb2fe9a043d6589d9711235a748173c`.
The record preservation receipt is
`62565d215d83c1e7e7b0473bab33a22b5e2e4299cd3e9dffe1a4d40d74c5959a`
and the rebuild preservation receipt is
`7caf5b09d350b86d0e4e91fd981cd7929447bf4b50640c736274275977f6f951`.
The real retail-denied replay passed all four selected functions in 31
native calls, with receipt
`8430fcd0e079ae2004fc76de3a83e3456b2ec4cadd6f7ff0f1d79e837bb86bb3`.
All four complete compiler objects and four normal ELFs reproduce their
private, record, rebuild and replay fingerprints. The separate 88-byte
loader pool remains exact and receives zero extra data credit.

Local measured totals are 228 matched game functions, 24,302 code bytes,
256 data bytes, 161 compiler units, 453 report groups and zero complete
units. All 157 predecessor specifications and evidence entries, 224 prior
matched owners and 8,045 function identities remain preserved. The record
required two unchanged retries after terminal Cygwin vfork failures; the
rebuild required one. The replay required none. Earlier diagnostics remain
retained. The append-only database promotion passed independent review and
retains all 276 predecessor rows while adding four verified records. The
full suite passed all 698 tests with zero skips, errors or failures and
28 successful native calls. Its summary SHA-256 is
`b03b276534f38fb5b02e9dfbdb2819d8c4754467a8d852b8eea986815dac7913`.
Independent-clone validation and exact-commit CI remain publication gates.

The next private packets are complete. They remain uncompiled hypotheses
with zero production credit. Peer approvals cover one first-object GCC
invocation each for the BufferStream pair, MenuFocus family, HUD blink,
FileStream Load and achievement localization. FileManager constructors,
FileManager destructors and Item setup await their separate executable
recipe and independent review. The coordinator retains the single native
queue. Workers may finish their assigned reviews without beginning new
function reconstruction or changing the frozen production sources.

### Published world reuse checkpoint and next compiler cohort

PR #90 merged as `c6474f806afc194589287749b2035e4bcf1a1216`, with tree
`47a4823670649a67a91ccdc9f958e7b3405c9f96`. The local and independent-clone
suites each passed 698 tests with zero skips, errors or failures. The clone
rebuilt every configured unit with retail access forbidden. PR CI run
48719752579 and main CI run 48720735679 passed both jobs and the required ARM
fixtures. Their authenticated artifacts equal all four local reports,
SHA-256 `bec06e5a11eb96ffce02f8f32708fe727bb2fe9a043d6589d9711235a748173c`.
The primary main checkout is updated, with all 102 pre-existing untracked
files preserved. The local publication receipt is
`6c8276d9f5f3f5a030f18154720d0f593400844af8508898fc99c5421e5c4aad`.

This separate reuse-families checkout starts at that merge. Its baseline
contains 161 compiler units, 228 matched game functions, 24,302 code bytes,
256 data bytes, 453 report groups, 280 cross-game records and zero complete
units. All 8,045 game identities and predecessor specifications, evidence,
owners and database rows must remain preserved. The baseline snapshot is
`d10547056abb5a587f7155734e34427286118a22ae3ab658e50f4875e06fe33c`.

Nine first-object GCC invocations investigated the already reserved thirteen
functions, covering 2,680 retail code bytes. The original objects support
the fixed bytes and relocation roles. Alignment padding and actual local
symbol metadata are documented separately from the original strict stops.
No compiler object or linked image was patched. Cygwin diagnostic streams,
Job receipts and stopped validations remain intact. These private objects
receive no production matching credit.

The following production owners may implement their listed files in this
checkout. Their original private research packets stay immutable. The
BufferStream researcher continues only the separate diagnostic work, while
the listed integration owner exclusively edits its new production files.
The coordinator owns shared build hooks, unit and evidence registries,
Objdiff configuration, generated catalogues, progress, the cross-game
database, native execution and Git.

| Integration owner | Function family | Exclusive production files |
| --- | --- | --- |
| metatypes_load_reuse | BufferStream::ReserveBuffer and ReadString | `src/game/persistence/BufferStreamReserveBuffer.cpp`, `BufferStreamReadString.cpp`; `tools/buffer_stream_operations.py`; two dedicated context records; focused tests and two match notes. |
| gotfocus_resume | CHudManager::blink | `src/game/hud/CHudManagerBlink.cpp`; `tools/hud_blink.py`; dedicated context, focused tests and match note. |
| world_mission_plan_review | FileStream::Load | `src/game/persistence/FileStreamLoad.cpp`; `tools/file_stream_load.py`; dedicated context, focused tests and match note. |

The original-address BufferStream, HUD and FileStream private links passed.
The destructor pair also passed a custom diagnostic link; a separate stock
link must establish the canonical existing default-verifier output before
integration. The Achievements retained link requires its corrected manifest
envelope to pass independent replay. FileManager constructors, Item setup
and MenuFocus retain their original-object proofs and separately reviewed
normal-link proposals. Linker, header and map uncertainties remain explicit.

Production code must preserve the exact compiler source, flags, object
roles and complete selected bytes, with ordinary GNU relocation at each
retail address. Closed profiles must account for the complete true loader
context, code and readonly ownership, headers, file-backed LOAD contents
and padding. External storage, dependency bodies, strings, jump tables and
context receive zero additional data or completion credit. Real Objdiff
results and complete coverage remain required; no raw score or full-image
failure may be inferred from an earlier function. Registration and credit
remain pending the coordinator's record, rebuild, preservation, tests,
independent-clone and publication gates.

### Reuse-family integration verification checkpoint

All nine private compiler objects and all thirteen original-address linked
function spans now pass independent verification. The canonical FileManager
destructor output is the stock default-verifier ELF; the earlier custom
link remains separate research evidence. Achievements passed the corrected
strict manifest-envelope replay without any repeated native operation.

The production ownership assignments also include:

| Integration owner | Function family | Exclusive production files |
| --- | --- | --- |
| mission_ctors_reuse | FileManager constructors C1 and C2 | `src/game/persistence/FileManagerConstructors.cpp`; dedicated verifier, context, tests and match note. |
| menufx_ctors_reuse | FileManager destructors D1 and D2 | `src/game/persistence/FileManagerDestructors.cpp`; match note; existing default verifier. |
| item_grab_reuse | Item::setupSceneNode | `src/game/meta/ItemSetupSceneNode.cpp`; dedicated verifier, context, tests and match note. |
| achievement_plan_review | Achievements::UpdateLocalization | `src/game/ui/AchievementsUpdateLocalization.cpp`; dedicated verifier, context, tests and match note. |
| achievement_resume | Services, Infos and Options GotFocus | `src/game/ui/MenuFocusFamily.cpp`; dedicated verifier, context, tests and match note. |

The coordinator registered 170 units and 244 selected verification symbols.
All 161 predecessor specifications, evidence and Objdiff entries remain
unchanged. Forty-three focused tests passed with no skips or failures;
fifty-six malformed specifications were rejected before candidate compiler
execution. Constructor and menu profiles require the complete selected
family and reject partial sets, additional symbols and generic profiles.

The actual HUD and FileStream diagnostics are independently audited. Their
official selected linked views each score 100% on both sides over 204 and
148 bytes respectively. The raw comparisons were refused on ARM implicit
relocations 25 and 26 respectively and have no report or score. Their full
ET_DYN images were not submitted to Objdiff. BufferStream's two earlier
linked diagnostics also passed. The remaining family diagnostics will use
the actual production reference and official comparison view after record.

Production credit, catalogue promotion and publication remain pending the
coordinator's record, rebuild, preservation, retail-denied replay, complete
Objdiff evidence, full tests, independent clone and exact-commit CI gates.
The MCP service is online with the pinned Miami program identity confirmed.

### Completed retail record and diagnostic checkpoint

The nine-unit cohort passed the full retail record and independent preservation
audit. All eighteen whole original/linked artifacts reproduce the approved
private files; all thirteen selected spans match their 2,680 retail bytes.
The report is 94f236341319d643ef40770e9aa040e714f5e6b42dc1dc910de36f2454bd731d.
All thirteen linked Objdiff comparisons passed at 100% on both sides, with
complete instruction and literal coverage. The two destructor raw comparisons
scored 99.5098% on each side; other raw comparisons were refused on observed
relocation 25, except FileStream Load on relocation 26, with no scores.
All five final two-call packets passed independent actual-output audits.
The catalogue and README now reflect 241 matches and 26,982 code bytes
(2.94%); the cross-game database remains at 280 rows pending final promotion.
The full rebuild is running as reuse-families-rebuild-1. The retail-denied
replay, full tests, database promotion, clean clone and CI remain pending.
No new function reconstruction is assigned while this cohort is integrated.

### Local validation completed; publication pending

The full retail rebuild passed with the same 94f23634 report and all eighteen
whole artifacts. Its audit is 5645241bd37e5165ff371a656f54db84bf7e30fa5b712ec69dea2e108ea1026b.
The independent rebuild review is 3901f95dae93599b44c09659c9f1cb792e6cb9066c7a82bb5e0829ba810cdc22.
After bytecode-identical Python LF/EOF normalization, a separate retail-denied
replay passed all nine units and thirteen functions in 68/68 native operations.
All eighteen whole artifacts and twenty uncredited pools reproduced.
The full required-fixture suite passed 741 tests with zero skips, errors or
failures. The reviewed database now has 293 rows, preserving the exact 280-row
predecessor prefix. Current totals remain 241 matched game functions, 26,982
code bytes, 256 data bytes and zero complete units. Repository, progress,
index-byte and whitespace checks passed.

All assigned reconstruction and peer-review tasks have finished. The coordinator
is preparing the verified commit, independent clean clone, CI and merge.
No new function reconstruction is assigned while publication is pending.

### Independent nonmatching checkpoint: FileStream::Open

The WCH checkpoint workflow is now explicit in `docs/WORK-ORDER.md`.
`FileStream::Open` at Thumb `0x369b3d` remains unmatched. Three source/flag
candidates emitted 196, 196 and 200 bytes against retail's 192, each with three
`strstr` call sites against retail's two. The best candidate, exact comparison
metadata and next evidence are published under
`nonmatching/persistence/FileStreamOpen-369b3d/`. Its paired historical `Exist`
body is retained only to reproduce the original compiler object; neither is
registered by this checkpoint. Matching progress and normal unit inputs stay
unchanged. Source experiments are parked; environment repair is tracked
separately. This checkpoint does not claim the still-local 173-unit promotion.

### Completed-worker integration audit

A completed worker run is not a separate branch or an accepted match. The
coordinator audited 43 existing worktrees against main at
`c17b7faee6e1aa9da3eb1b2e632cc836760bfe25`; every audited HEAD was already
an ancestor of or equal to main. The separate checkpoint worktree is excluded
from that count. Local edits were inspected separately from commit ancestry.

| Result | Verified integration state | Next action |
| --- | --- | --- |
| Earlier reviewed cohorts, including PRs 86–91 | Committed work is on main; PR 91 includes 13 stream/interface functions | Preserve published evidence and passing baselines |
| StreamReader strings, HitWarning constructor pair, isolated FileStream Exist | Six functions / 448 bytes have independent private link proofs; source, profiles and tests are applied in local `codex/mv-stream-reader` (173 units / 250 selections), not published | Complete canonical production verification, then publish a separate match-promotion PR |
| FileStream Open at `0x369b3d` | Best unmatched candidate and exact differences are integrated in this checkpoint; zero match credit | Revisit only with a supported new hypothesis |
| Older TouchScreenBase::getID(long) at `0x367849` | One older unpublished candidate remains; retained 64-byte original-object comparison passed, normal linking and caller-contract review are pending | Review it independently; do not report it as a completed match |
| Other older differing C++ source occurrences | Eight correspond to active implementations on main and 34 to retained research/nonmatching variants | Keep their recorded dispositions; do not treat repeated snapshots as new matches |

The desktop completion log contains repeated runs by the same agents, including
reviews and evidence preparation. Its completion counter is not a count of
unmerged source branches. The audit also inventoried 102 pre-existing untracked
assembly paths in the primary checkout; they were preserved and are not missing
C++ integrations. No binaries or game assets were read for that inventory.

## TouchScreenBase getID research checkpoint (2026-12-12)

Owner: coordinator, with the metatypes_load_reuse worker handoff reviewed and
accepted as a nonmatching checkpoint. The older worker-3 candidate is preserved
at `nonmatching/input/TouchScreenGetID-367849/TouchScreenGetID.cpp`, with its
comparison metadata and research note beside it. This closes the unpublished
candidate disposition identified in the completed-worker audit.

`_ZN15TouchScreenBase5getIDEl` at Thumb `0x367849` has a 64-byte extent. The
retained original compiler object reproduces all 64 bytes without relocations;
this checkpoint does not rerun the compiler, ordinary linker or Objdiff. Fresh
Miami Ghidra analysis covered the nine direct callers and related initialization
and cleanup. It did not establish a free slot for every new identifier or
initialized identifier lanes before every read. The candidate's exhausted array
access therefore remains outside defined C++ behavior. Exact object bytes do
not resolve that source contract.

Disposition: parked as nonmatching, unregistered, zero match credit. Original
source and flags are unchanged. Pinned WCH source and retained artifacts supply
reuse provenance; WCH Ghidra was unavailable. Next work requires evidence for
the initialization and capacity preconditions, or a separately validated,
defined readable model of the native behavior. Matching promotion remains
subject to ordinary linking, actual comparisons and all project gates.

### Resumed research after the verified PR 91 publication

The active goal resumed after the requested pause. PR 91 is merged as
`c17b7faee6e1aa9da3eb1b2e632cc836760bfe25`, tree
`86f0848e07abe2da3d78da7c319f929e0169b41c`. PR CI 48743155698 and main
CI 48744413607 passed both jobs and the required ARM fixtures. Their
authenticated report artifacts match all four independent local report
copies, SHA-256 94f236341319d643ef40770e9aa040e714f5e6b42dc1dc910de36f2454bd731d.
Local and clean-clone suites each passed 741 tests without skips. All 102
pre-existing untracked primary files were preserved during the main update.
The worker cohort is finished; the following separate target is newly claimed.

### Resumed research at the V8 record/diagnostic checkpoint (historical)

The table below preserves that checkpoint's states. The later verified record,
rebuild and replay results below supersede its pending gate descriptions.

| Owner | Target | Scope | State |
| --- | --- | --- | --- |
| root | StreamReader readString / writeString / readStringEx, Thumb 0x2817e5 /112, 0x281855 /50, 0x281889 /34 bytes | persistence; one WCH-referenced string helper family | Source and default unit registered. All 196 original-address bytes independently exact; actual raw and linked Objdiff both 100% for all 98 Thumb rows per side. Ghidra comments read back. V8 production record passed and independently preserved all 170 predecessor units. Existing actual raw and linked Objdiff results apply to byte-identical production outputs. Full rebuild, replay, clean clone and CI publication remain pending. |
| world_mission_plan_review | FileStream::Open / Exist, Thumb 0x369b3d /192 and 0x369dc5 /108 bytes | persistence; reuse the verified FileStream Load context | Open closed after three probes (196/196/200 versus 192); exact best source and findings preserved under nonmatching. Isolated Exist independently links all 108 bytes with retained host and synthetic seed enum warnings. The corrected production wrapper, V8 record and actual linked Objdiff passed for isolated Exist; raw Objdiff refuses relocation 26 without a score. Open remains a published zero-credit checkpoint. Publication gates remain pending. |
| gotfocus_resume | HitWarning constructors C1 / C2, Thumb 0x2ba719 /72 and 0x2ba761 /72 bytes | hud; WCH constructor reference | Both distinct 72-byte constructor bodies independently link exactly, including all three vptr stores. Dedicated pair source/profile/context registered. V8 production record and actual linked Objdiff passed for both constructors, 100% on each side across all 144 bytes. Raw Objdiff refuses relocation 25 without scores. Full regression, ARM fixture and publication gates remain pending. |

The coordinator owns the serial native-tool queue and all shared registries.
The first pass permits at most six evidence-driven candidate compilations,
stopping earlier after three distinct sources yield identical unmatched bytes.
The three registered families above form the current production cohort. Separate research is tracked below.

### Initial production integration checkpoint (superseded)

The registered checkout contains 172 compiler units and 249 selections. All
170 predecessor unit specifications and Objdiff routes remain unchanged.
The installed HitWarning and StreamReader integration passed independent
review. The full retail record, catalogue/progress refresh, required ARM
fixtures, regression suite, clean clone and CI publication have not run for
this cohort. Existing published progress remains unchanged.

The isolated Exist object and linked image, like the retail file, advertise
merged AEABI enum-size attribute 2. The synthetic seed objects advertise 1.
The planned fifth compiler probe was canceled after this correction; no
original translation-unit flags or whole-game ABI compatibility are claimed.
Both historical STOPPED receipts, recovered host diagnostics and the exact
two linker warnings remain retained with independently verified byte proofs.

### Verified retail record and diagnostic checkpoint (2026-12-12)

The coordinator accepted the three registered families for the final publication
checks. The checkout has 173 compiler units and 250 selected verification
symbols. All 170 predecessor specifications and evidence entries are preserved.
The canonical retail record adds six code spans totaling 448 bytes. Independent
review verifies all 8,045 game identities, 320 raw inventory groups and 465
source-view groups. Local generated progress is 247 matched game functions,
27,430 matched code bytes (2.99%) and 256 matched data bytes. No helper, synthetic
context, vtable or padding outside the selected extents receives extra credit.

The successful contained record terminal has SHA-256
`5fb6893d4a0e6f6e35b78da74a9524d686dd4514263d1db7faabcc0b8c3d2035`;
the recorded evidence is
`a0d4de9b97a7c06f534b08e2277e23a1bda50741789afe7f4b94a33503beb512`.
The independent preservation audit is
`08abff2639253eae953271843ffc7649fa83d31ec8c297877b77a33f20c919ea`.
Its first ordering comparison was corrected in a separate checker: all fields
of the six rows matched, and the successor rejects duplicate or changed spans.
The earlier failed checker and stopped host runs remain preserved.

Actual linked Objdiff reports score 100% on both sides for both HitWarning
constructors and FileStream Exist. Their raw runs refuse unsupported relocations
25 and 26 respectively and provide no scores. StreamReader's earlier actual raw
and linked comparisons apply to its byte-identical production object and ELF.
The combined independent diagnostic review is
`3db4e67bd5d5be575275ff83bd099ab7b2418733a7b4caf394bfcced95c3c845`.
All native Jobs reached zero active processes. The catalogue and README were
regenerated canonically; exactly six function rows changed from pending to
matched, and symbol/file catalogues remained byte-identical. Full regression
passed all 756 tests with zero skips. The canonical 173-unit retail rebuild
passed, preserving all six compiler objects and ordinary linked images from
the accepted record. Its report is
`464013c2f6d04c00ce982f1454667eecf9b0f47ddc4fec4ff135dd6e08d08e99`;
its independent review is
`3d8e0b660d74571dae4110a124981617fd8d7770f291b772b0cd1b9fddfe3680`.
The installed three-unit replay passed with `retail=None`, reproducing all six
whole compiler objects and ordinary linked images byte-for-byte and checking
the six selected functions across 448 code bytes. Its terminal receipt is
`f739c219ea1cbf5548b16c941d763db88e2d1da4344f1ecbbb765fec31f65ee1` and
its independent review is
`95aee12148b240e40f35a3d4a704c8ecfab6e41fe317dddf4be66b8f8a5c1eab`.
All 19 native requests succeeded without retries and the Job reached zero
active processes. The guard covers Python opens and recognized explicit
native operands, without an operating-system filesystem sandbox claim.
Clean-clone and exact-commit CI gates still precede merge.

The completed worker handoffs for these sources, two verification profiles,
contexts and three match notes are integrated locally. Open and TouchScreen getID
remain the separate zero-credit checkpoints published in PRs 92 and 93. The
source and input hashes survived the documentation-only update to main
`28fadd7d72e6c26d1abdf16caedd397bc7325379`.

Separate owner: gotfocus_resume, with independent world_mission_plan_review
verification. HitWarning D1/D2, D0 and two ARM adjustment thunks account for five
additional research entries and 146 code bytes. One ordinary C++ destructor
compile and a retained two-assembly/one-link experiment reproduce those bytes
and the compiler-owned 124-byte vtable. The independent normal audit is
`524df8b8c460642382e7af5fc91ab999a3dfd6fbf2c829092b1385960fa56e9b`.
A separate pure continuation corrected a zero-length tail read; the original
STOPPED capture receipt remains intact. This family is not registered or
included in the current progress, and it earns zero credit pending separate
Objdiff, production-verifier and publication work. It does not delay this cohort.

### Published six-function cohort and next destructor integration (2026-12-12)

PR 94 published the StreamReader strings, HitWarning constructors and
FileStream Exist cohort. Feature commit `3b63025e4bcea75f37eb46ca1994c755357f8e09`
merged as `902d5b54114daca5be9db9c9f5ef8bbb5bc4034e`, with reviewed tree
`edd132ffbaebdb10173d0c4c730e4302f8958113`. PR CI 48796580362 and main CI
48797370426 passed both jobs and the required ARM fixtures. Both authenticated
report artifacts match the local and independent-clone report
`464013c2f6d04c00ce982f1454667eecf9b0f47ddc4fec4ff135dd6e08d08e99`.
The independent clone verified all 8,781 tracked files before and after its
retail-free build. Local main was fast-forwarded with all 102 unrelated
untracked assembly files preserved. Published progress is 247 functions,
27,430 code bytes, 2.99%, and 256 data bytes; the database has 301 rows.

The coordinator now owns production integration of the five HitWarning
destructor entries on `codex/mv-hit-warning-destructors`. Source research and
the match note came from gotfocus_resume; constructors_plan_review supplied
the closed verifier and tests, with independent compiler_plan_review and
world_mission_plan_review checks. The current unit is registered locally as
`hit-warning-destructors`, mode `miami_hit_warning_dtors_v1`, with five selected
symbols and the eleven verified code-generation flags. All 173 predecessor
unit specifications and Objdiff routes are preserved. There are now 174
configured units and 255 selected symbols, while the existing evidence,
catalogue and published matching credit remain unchanged pending record.

The ordinary compiler invocation, without either diagnostic dump switch,
returned zero and reproduced the entire 3,608-byte object
`3943ce53ab38a2afeb3c84e3378a86c9d00a8e03fb3977e6c7b6b8edeb1a0c22`.
Its strict capture remains STOPPED because stderr contained one recovered
Cygwin heap/fork diagnostic. A separate pure continuation and independent
audit `23c310bf1844cf9389fb94f9e3f62923d26642c5ef83f0ce9036b4ee4b91d14f`
verified the original capture, all 35 relocations, five code bodies totaling
146 bytes, the 124-byte owned vtable and six padding bytes. No compiler reran.
Actual linked Objdiff already measured 100% bilaterally for all five bodies;
raw Objdiff refused relocation 3 and produced no score. The compiler-owned
vtable and padding remain unselected and uncredited.

The reviewed source, portable context, verifier and tests are integrated
locally. All eight focused tests passed against the retained normal image and
diagnostic fixtures with subprocess launches forbidden. Canonical retail
record, generated metadata, full regression and retail rebuild, retail-free
replay, clean clone and reviewed CI publication remain pending. This local
registration grants no new matching credit.

The focused live-retail production gate subsequently passed the canonical
`retail_records`, `prepare_targets` and `verify` operations for just this unit.
Its terminal receipt is
`5d524fcb91f5fb4d353fa6b40fa6d1fc01c9358bec953b288833ce30f10a405a`.
All five selected records and 146 bytes passed; the complete object, normal
ELF, diagnostic target and linked view reproduce the retained actual proof
artifacts. The worker exited zero and its Job reached zero active processes.
All source inputs and retained outputs were independently rehashed before
this worklog update. Full-record and publication gates remain pending, and
the focused run changed no public evidence or matching credit.

Its independent focused audit is
`6a65167010c4cb1b011ac6c6163581a0a5d4800c391237bffb0732888f50abdd`:
557 inputs, 70 outputs and all 14 successful native commands were checked,
with no retries. The actual complete artifacts and their code, table, loader,
mapping and ownership proofs agree with the retained diagnostic pair.

The full 174-unit retail record then passed with accepted terminal
`78c239dfd5c3d83d89f5366d9d781f9e8a3aca482dd2822dcfad14fc47b892d6`.
Independent audit
`00f7f02bdc07c5a065aafc649c83cece95264e3cceada21d3dd6a6f44dbc55f9`
checked all 566 inputs and 4,218 outputs, preserved the 173 prior records and
8,045 game identities, and admitted only five new code spans totaling 146 bytes.
All 1,361 logical native commands succeeded, with six bounded retries and no
remaining Job processes. The actual evidence is
`28d57aeca026792d8c54aded4008fda6859febd5ce9aaf97a28d0563d321893a`;
the report is
`f9879835289037b436c27395a837097ae8e07209a7c1415da1ab36198b6181ff`.
The report contains 252 matched functions and 27,576 code bytes (3.00%), with
256 data bytes and zero completed units unchanged. Function identities,
multiplicity and matched source/group/category ownership were preserved.
The complete object, normal ELF and both diagnostic copies reproduce the
earlier actual comparison inputs. Canonical catalogue/progress regeneration
changed only the five intended function rows and the generated percentages.
Only the reporting test's two affected totals were updated to 252 and 27,576.
At that record checkpoint, full regression, rebuild and publication remained
pending. The regression suite subsequently passed all 764 tests without skips,
errors or failures, followed by a passing full 174-unit retail rebuild.
Regression terminal:
`53118a81628b6d93da1fb9ffde374ae83e6a09d06e3eeee656fa5e0f5f36b1a0`.
Rebuild terminal:
`2760e7d9847ff21789a2fd99bf06f22fadcb4f76de1b37918107b7dade284a1f`.
Independent combined audit
`65bf44089f25730c7d96ec7dd7277a934692c7cfaf3d229081b6e67eb5b87f30`
verified all 563 rebuild and 560 regression inputs and their 4,209 and 224
outputs. Both Jobs reached zero active processes. The rebuild reproduced the
same evidence, report and all four complete diagnostic/provenance artifacts.
The installed retail-free replay subsequently passed with `retail=None`,
terminal `d48025133c1d19c9d48d15e99789ee35e4b0ea32d1c0f2d6d92b1c4d361b50cc`.
Its independent audit
`0ad2c3eec7f16b954e8b112f3ef1c1de37747d68cfb92c366768dc8d5d27c85e`
verified all 562 inputs and 45 outputs, eight successful native commands,
the five selected functions and all three complete replay artifacts. No
retries or active Job processes remained. Public report and evidence stayed
unchanged. The Python-open and recognized-native-operand guard makes no
operating-system filesystem sandbox claim.

The final cross-game database adds five verified rows while preserving all
301 predecessor rows, for 306 total. Independent final review
`821adfc52707e63e85e80cc79fcdfa2adeea24d2b1162a29df2b927004e6f14e`
approved the exact rows and their record, rebuild, regression, replay and
actual Objdiff provenance. Only 146 code bytes are credited; vtable, padding,
data, dependency and complete-unit credits remain unchanged. Exact-commit
clean-clone verification and CI still gate publication.

### HitWarning destructor publication completed

PR 95 merged as `ce10aeef7574f21a6de5b1ca2bd057a5557bf5cb`. Exact-head
PR CI 48816417550 and main CI 48817901689 passed both required jobs. Their
authenticated report artifacts are byte-identical to the accepted local report,
SHA-256 `f9879835289037b436c27395a837097ae8e07209a7c1415da1ab36198b6181ff`.
Independent clone verification rechecked all 8,786 tracked files and reproduced
the complete compiler artifacts. Local main was fast-forwarded after verification;
all 102 pre-existing untracked assembly files retained their paths and hashes.

Published totals are 252 matched game functions, 27,576 code bytes (3.00%),
256 data bytes and zero complete units. The database contains 306 rows.

### Reuse-family handoff before the canonical record

The following findings describe the pre-record handoff. At that checkpoint they
were research or local integration work and added no published match credit.
Each family had one source owner; the coordinator owned native command
sequencing, shared registry changes, review and publication. Later sections
record the canonical verification and database promotion.

| Owner | Selected target | Area | Current disposition | Next action |
| --- | --- | --- | --- | --- |
| gotfocus_resume | HudElement D2 `0x2ba845`/48, D1 thunk `0x2ba874`/20, D1 `0x2ba889`/48, D0 thunk `0x2bab90`/20, D0 `0x2baba5`/18 | hud | Source, verifier, context and registration integrated locally. Eight installed offline tests and the actual fourteen-command focused gate passed; independent review confirmed all four complete artifacts and 154 selected bytes. | Complete canonical record, regression, rebuild, replay, clone and CI. |
| menufx_ctors_reuse | Widgets::Statistics::Disable `0x362ae5`/36, Achievements::Disable `0x362b09`/36, About::Disable `0x362b2d`/36 | ui | First source, ordinary link and actual Objdiff independently verified. Raw scores are 99.375% and linked scores are 100% on both sides. The reviewed default-verifier source and registration are integrated locally. | Include all 108 bytes in canonical verification; retain partial-layout and WCH structural-similarity limits. |
| item_grab_reuse | Weapon::show `0x2c5611`/76 and hide `0x2c565d`/70 | combat | First source and ordinary link independently verified. Raw scores are 99.411766% and 99.354836%; both linked entries score 100% on both sides. The reviewed default-verifier source and registration are integrated locally. | Include all 146 bytes in canonical verification; keep the two-byte alignment tail outside credit. |
| mission_ctors_reuse | MissionConditionBeQuick D1 `0x2e5aad`/56 and D2 `0x2e5ae5`/56 | missions | First source emits two distinct bodies. Ordinary link and actual bilateral 100% linked Objdiff independently verify 112 bytes across 46 rows per side. Raw Objdiff refuses relocation 25 without a report or scores. | Prepare the next additive production proposal; D0, the vtable and padding remain uncredited. |
| spawn_npc_reuse | Character::removeBloodPuddle `0x30c881`/68 and loadBloodObjects `0x310289`/96 | characters | First source, ordinary link and actual bilateral 100% linked Objdiff independently verify 164 bytes across 70 rows per side. Raw Objdiff refuses relocation 25 without a report or scores. | Prepare the next additive production proposal, retaining inferred ABI and context limits. |

Each of the four newly compiled families has consumed one source hypothesis.
Recovered compiler-host diagnostics and subsequent representation checks did not
trigger new source or flag experiments. Original captures remain intact. The
Widgets raw report was audited after correcting only the renderer's two-operand
spelling of a same-register shift; the completed reference stages and raw CLI
were not repeated. Its subsequent linked comparison used the one unspent call.

An additional Character SysV lookup check initially reported a nonselected
bucket discrepancy. An independent raw ELF32 check traced that report to missing
32-bit truncation in the Python hash calculation. Character, its pinned carrier
and retail all place the named CollisionMesh symbol in the correct bucket.
The historical audit remains intact with a separate correction; this lookup
check does not establish complete runtime correctness.

At that checkpoint, HudElement database work was a private pending preview. It
preserved all 306 published rows and distinguished global destructor-variant
ambiguity from the exact named ARM thunk pairs and the differing Thumb semantic
counterparts. No vtable, weak companion, padding, dependency or pending row
earned new credit.

The proposed production cohort contained HudElement, Widgets and Weapon: three
added units with ten functions and 408 potential code bytes. The local registry
had 177 units and 265 selected verification symbols; all 174 published unit
definitions and Objdiff routes were preserved. Public matching evidence,
progress and the 306-row database remained unchanged before the canonical gates
and promotion described below.
The independently audited focused receipt is
`8558b098141cf7e99012a54ffe9135c013f6891cba24c6d1f0e055d2ea309215`.

### Canonical record and generated metadata verified

The full 177-unit retail record passed. Independent actual review
`5b5dd59e559d8ccd44f958109aaab585293cf3520357d6728f071c4bd6496713`
verified 555 immutable inputs, 4,287 retained outputs, 1,389 successful logical
requests and four approved unchanged-input GCC retries. The Job ended with zero
active processes. All 174 predecessor records and all 8,045 game identities
were preserved. Only the ten selected functions gained 408 code bytes; data,
auxiliary storage and complete-unit credit did not increase.

The accepted evidence is SHA-256
`b1db8ed6c310ed53d23aead2918199a05fd0c90632aa7153bd787603eafc9e6d`.
The archived canonical report is SHA-256
`39f9957bfe6359cb5eadc82e405c039f0da6da28d0ed95feb8c3a45aee49e81f`:
262 matched functions, 27,984 code bytes (3.05%), 256 data bytes, 469 report
groups and zero complete units. All ten whole compiler/reference/link/view
artifact roles reproduced the independently audited research inputs exactly.
The prior actual Objdiff results therefore refer to these reproduced bytes;
this record did not invent or rerun diagnostic scores.

After the record audit closed its input epoch, the supported catalogue and
progress commands regenerated the metadata with subprocess creation denied.
Exactly ten function rows changed status and verified source path; all other
fields and rows, files.tsv and symbols.tsv remained unchanged. The README
progress block now reflects the accepted local record. Metadata receipt
`90a5e5c21d120b10e2f53b39e4c23f65575ecaa883aeeb83502fa0dbd1de9c75`
binds the complete before and after bytes. The subsequent regression, rebuild,
retail-free replay and database promotion are recorded below. Exact-commit clone
and CI verification still gate publication.

### Ten-function production cohort verified locally

The full suite passed all 772 discovered tests with zero skips, failures or
errors. Independent review
`d5d35348db42ae8c8be3833c04fbd3db034f80f90a519a1557d0463a2547280b`
checked every test result, 634 immutable inputs and the complete retained output
inventory. The rebuild then reproduced all ten complete artifact roles and all
eleven required fresh outputs while preserving the report, evidence and 174
predecessor records. Its independent review is
`d67a91ffdaf88e2524cb73d3b9a6782fbd1f9d2f0647834fa3fbd42733548f32`.

The installed retail-free replay reproduced seven runtime artifacts and all ten
selected extents, totaling 408 game-code bytes, with no reference targets
regenerated. All fourteen requests passed without retry. Independent review
`d52202f73ea1569f3d6e5ccaa4025bbfdb3613e7cd6c7bef17a4bdc331b607d9`
verified the closed Job, complete artifacts, ten canonical success lines and
retained diagnostic streams. Its first offline checker expected empty stdout;
the corrected checker verified those lines without rerunning native commands.
The access guard covers Python opens and recognized native operands, not an
operating-system sandbox.

Independent database promotion review
`b1c1bec021a030f9964e0bb1e46fd0c117d64b85ea8c255c443be21641697a52`
approved the exact 316-row successor. All 306 predecessor rows remain
byte-preserved. Ten locally verified rows account for 408 code bytes with zero
new data, helper, vtable, padding or complete-unit credit. The public database
now has SHA-256
`a698daff4e84f151bb135777d9ac500090f4ceeeb86c7e6aed66b01625814cac`.

The coordinator owns exact-commit clone verification, source review, CI and
publication for HudElement, Widgets Disable and Weapon show/hide. Their local
production verification is complete. Character blood-puddle helpers (two
functions, 164 bytes), MissionConditionBeQuick D1/D2/D0 (three functions, 130
bytes) and Widgets Enable (three functions, 68 bytes) have reviewed private
production proposals; they are outside this 177-unit cohort and earn no new
production credit here. Their research findings and actual linked diagnostics
remain retained for the next additive cohort.

The next Weapon investigation belongs to buffer_write_resume: isGun, isDouble,
isProjectile and getWeaponType, totaling 82 pending bytes. All four currently
appear only as external dependency pins, not selected matches. Fresh primary
MCP memory reads agree with their retail extents. The reopened saved project
initially had one-byte function labels without recovered instructions or call
graphs, so reconstruction paused for full primary analysis. The coordinator
restarted the attached loopback service with automatic analysis enabled and an
immediate project checkpoint. Analysis completed and was saved. Fresh primary
MCP captures now recover all four complete instruction sequences and their 108
caller sites. MCP reports 26,548 internal functions and 305 external entries;
the backend checkpoint's count of 26,853 includes both. Previous complete
captures and the incomplete reopened graph remain separate evidence. The new
helper family remains outside production matching credit.

### Character, BeQuick and Widgets Enable production integration

The coordinator owns production gates for the three registered units below.
The reviewed private source and diagnostic evidence support these eight game
functions as candidates. Production record, test, rebuild, replay and
publication results are pending for this cohort.

| Unit | Selected scope | Production status |
| --- | --- | --- |
| character-blood-puddle-objects | Character removeBloodPuddle and loadBloodObjects, 2 functions and 164 bytes | Dedicated original-address verifier installed, full gates pending |
| mission-condition-be-quick-destructors | MissionConditionBeQuick D1, D2 and D0, 3 functions and 130 bytes | Dedicated V2 verifier installed, full gates pending |
| widgets-enable-family | Widgets Statistics, Achievements and About Enable, 3 functions and 68 bytes | Existing default verifier, full gates pending |

The overlay adds three units and eight selections to the prior 177 units and
265 selections. The 362 selected code bytes remain pending production credit.
The predecessor evidence, catalogues, progress and database stay in their
published epoch until canonical production gates are reviewed.

### Weapon classification canonical integration

The coordinator integrated the reviewed Weapon classification source and
default object route. Four functions cover 82 candidate code bytes. Both
the compiler object and ordinary original-address link match the retail
extents. The canonical EABI4 reference and actual raw Objdiff comparison
were independently verified: all four reciprocal scores are 100 percent.
The initial private EABI5 reference remains historical evidence.

This fourth unit brings the pending cohort to 181 units and 277 selected
symbols, including twelve candidate functions and 444 code bytes. The 177
published units remain unchanged. Production record, full regression,
rebuild, replay and publication remain pending; no new credit is granted
by this source integration. See docs/matches/Weapon-classification.md.

### Active 16-worker pool, 13 December 2026

The user requested restoration of 16 active subagents. The live inventory had
only three registered workers, all with completed handoffs and no next task.
Historical REVIEW and IN_PROGRESS rows above do not establish live ownership;
several describe work already published. The current assignments below
supersede earlier owners for the same pending targets. All workers use
GPT-6.3 Astra with Medium reasoning. The coordinator retains integration and
the serialized native compiler/comparison queue. New research stays private
until its independent review and appropriate publication gates pass.

| Worker | Current assignment | Status |
| --- | --- | --- |
| canonical_review_63 | Independent current-release metadata, bound gates and actual rebuild review | ACTIVE |
| record_review_63 | Independent 783-test audit and retail-free replay verification | ACTIVE |
| weapon_bridge_63 | Finalize the reviewed 328-row database only after accepted production gates | ACTIVE |
| mcp_service_63 | Restore and verify primary Miami MCP and reference WCH MCP | ACTIVE |
| handoff_audit_63 | Reconcile historical worker handoffs with actual files, evidence and publication | ACTIVE |
| character_next_63 | Character::resetCollisions 0x310ac5 / 92 bytes and removeCollisions 0x310b8d / 72 bytes | ACTIVE |
| vehicle_next_63 | Vehicle::isDoorOpened 0x346359 / 28 bytes and isDoorOpening 0x346375 / 24 bytes | ACTIVE |
| world_next_63 | LevelObject::grabSceneNode 0x2a1ad9 / 120 bytes and Update 0x29f6d9 / 68 bytes | ACTIVE |
| mission_next_63 | MissionConditionProtectCar D1 0x2e6319 / 56, D0 0x2e6351 / 18 and D2 0x2e6365 / 56 bytes | ACTIVE |
| ui_next_63 | Revalidate the pending Widgets::Shop::UpdateLocalization research and its next supported experiment | ACTIVE |
| hud_next_63 | CWalkingHud::showMinisave 0x2b7ea1 / 60, showCash 0x2b7f19 / 32 and showSprint 0x2b7f39 / 60 bytes | ACTIVE |
| audio_next_63 | SoundFade::Clean 0x36b315 / 36, C2 0x36a2a1 / 8 and C1 0x36a2a9 / 8 bytes | ACTIVE |
| input_next_63 | SlideControl::processTouch 0x2be241 / 668 bytes, including prior boundary/context findings | ACTIVE |
| persistence_next_63 | BufferStream::Write(Stream&, int) 0x3691e1 / 92 bytes; the pointer overload is already matched | ACTIVE |
| rendering_next_63 | CustomSkyBoxSceneNode bounding-box 0x2dcf0d / 8, material 0x2dcf15 / 18 and material-count 0x2dcf29 / 4-byte queries | ACTIVE |
| meta_next_63 | AchievementManager::updateStat 0x2cd1a1 / 88 bytes; updateRule is already matched | ACTIVE |

The 181-unit canonical retail record passed and was independently reviewed.
All 177 predecessor records remain intact, with twelve additional exact game
functions covering 444 code bytes. Generated progress is 274 of 8,045 game
functions and 28,428 of 918,742 code bytes (3.09%), with 256 matched data bytes
and zero complete units. Full regression, rebuild, replay, database promotion,
exact-commit clone and CI publication remain pending. None of the new worker
claims above changes that matching credit.

### Cohort 181 local production verification

The Character blood-puddle pair, MissionConditionBeQuick destructor family,
Widgets Enable family and four Weapon classification helpers passed the full
retail record and rebuild. All 177 predecessor units remain intact. Independent
reviews accepted 783 tests with zero skips, failures or errors, followed by
retail-free regeneration of ten complete runtime products for the twelve
additions. The four reference targets were retained fingerprints, not regenerated
from unavailable retail bytes. Recorded warnings and unchanged-input host retries
were audited separately from source hypotheses.

The database now contains 328 rows. Its 316-row predecessor prefix is byte-for-byte
preserved; the twelve additions account for 444 game-code bytes and no extra data,
helper, vtable, padding or complete-unit credit. Four ambiguous cross-game
relationships remain explicitly flagged. Source settings and partial-layout
uncertainties are documented in the individual match notes.

Exact-commit clean-clone verification and hosted CI subsequently passed. PR #98
merged as 86b39ddfe87cc246addf4d4ab783701446489c12. Main CI and the imported
ByteMatch report were independently verified at 274 game functions and 28,428
code bytes, or 3.09%. The separate uncredited first-pass checkpoints were
published through PR #97; they do not change matching progress.

### Cohort 185 local record and validation recovery

| Owner | Unit | Selected functions | Game-code bytes | Current gate |
| --- | --- | ---: | ---: | --- |
| hud_next_63 | walking-hud-visibility | 3 | 152 | COMPLETED: PR #99, main CI and ByteMatch verified |
| vehicle_next_63 | vehicle-door-queries | 2 | 52 | COMPLETED: PR #99, main CI and ByteMatch verified |
| audio_next_63 | soundfade-constructors | 2 | 16 | COMPLETED: PR #99, main CI and ByteMatch verified |
| rendering_next_63 | custom-skybox-accessors | 2 | 12 | COMPLETED: PR #99, main CI and ByteMatch verified |

The nine functions passed fresh GCC compilation, ordinary original-address
linking, and eight actual raw and linked Objdiff comparisons. The full record
produced 185 configured units and 286 selections. All 181 predecessor units and
277 selections remain intact. The local report contains 283 matched game
functions, 28,660 code bytes, 256 data bytes, 477 viewer groups, and zero complete
units. The nine new extents contribute 232 bytes; intervening gaps, helper code,
metadata, the existing skybox getType, and third-party units add no new credit.

The original record controller reached its 40-minute limit during a redundant
post-record validation pass after all 1,458 native requests had completed. Its
stopped receipt and buffered output remain preserved. A first validation-only
controller also stopped because its two-process accounting exceeded the planned
single process; the extra process was not identified. Neither stopped attempt
was relabeled as successful. A separately reviewed validation used a detached
Python process, a hard one-process job limit, and subprocess audit guards. It
exited successfully with one process and no native tool launches. Independent
review checked both stopped lineages, all 1,465 original command attempts, 26
complete artifacts, the exact generated report, all 8,045 function identities,
and the 8,036 unchanged owners. No compilation was repeated for this recovery.

Catalogue and progress metadata were then regenerated. Six supported WCH pairs
cover 88 of the new bytes. The remaining 144 bytes belong to Miami functions
without a direct WCH counterpart and stay outside that pair database. The
328-row database predecessor is byte-for-byte preserved in the independently
reviewed 334-row database. The new rows retain their symbol, exact, or ambiguous
relationship classifications separately from target-byte verification.

All 791 tests passed without skips, errors or failures. The full retail rebuild
passed independent review of 1,458 requests and four guarded unchanged-input
retries. All 27 output stamps were fresh, covering 26 complete artifacts and the
report. Installed retail-free replay then regenerated four objects and four
linked ELFs, reproducing all 232 new bytes. Its nine commands had no wrapper
retries. Reference targets were not regenerated. The retail guard covered Python
opens and explicit native path operands; it did not observe internal native file
opens. No game code was executed.

The accepted report is SHA-256
`a85ab197d70459cc6214586b9f2c90e8a92bcbfb4363e4c26b544f1bc708908c`.
Exact-commit standalone clone verification and hosted CI subsequently passed.
PR #99 merged as `bfa6077f375cab5909676acde86dfe9020ce581e`. Main CI and
ByteMatch independently reproduced this report at 283 matched game functions
and 28,660 of 918,742 code bytes (3.12%).

### Cohort 191 local production validation

The coordinator owns production integration and serialized native execution.
The following original owners submitted source handoffs that passed independent
review. Earlier worker-status tables are historical snapshots, not evidence of
current running processes.

| Source owner | Unit | Selected functions | Locally verified game-code bytes |
| --- | --- | ---: | ---: |
| weapon_bridge_63 | weapon-destructors | 3 | 298 |
| mission_next_63 | mission-condition-protect-car-destructors | 3 | 130 |
| persistence_next_63 | buffer-stream-write-stream | 1 | 92 |
| meta_next_63 | achievement-update-stat | 1 | 88 |
| audio_next_63 | soundfade-clean | 1 | 36 |
| character_next_63 | character-remove-collisions | 1 | 72 |

Local verification is COMPLETE. The accepted local retail record
covers 191 units and 296 selections, preserving all 185 predecessor records.
It records 293 matched game functions and 29,376 of 918,742 code bytes (3.20%),
256 matched data bytes, 483 viewer groups and zero complete units. The preceding
main release contained 283 functions and 28,660 code bytes (3.12%). Regression,
rebuild and retail-free replay passed; exact-commit clone and hosted CI gate
publication.
Fresh focused compilation also reproduced all seven retained products from
the two existing Achievement consumers of the changed partial header.

Fresh focused comparisons cover all 716 new bytes and 152 existing Achievement
bytes with reciprocal function scores of 100%. Raw Objdiff rejects implicit ARM
relocation 25 for five new units and
produces no score there. BufferStream Write has supported raw scores of 99.88095%
on both sides. Character removal's wrapper stopped on an omitted right section
aggregate; its actual function scores and all 33 rows were independently checked.
The stopped receipts remain unchanged, and no missing aggregate is inferred.

The unselected Character reset body remains a 96-byte compiler nonmatch against
92 retail bytes. Its discarded section and residual absolute dynamic symbol earn
zero credit. Helpers, vtables, context data, gaps, diagnostic views and all engine,
runtime and third-party code also earn zero new game credit. Partial layouts,
alias ambiguity and unavailable cross-game fingerprints remain documented.

The integration base includes the separately reviewed GOT normalization change,
source commit `1859fdc96e46580c72f891948e8cf56701d93774`. Its 793-test regression,
full 185-unit retail rebuild and exact-commit standalone clone passed independently.
PR #100 merged as `99a6b814f43262b9753424b3bffcb7c552549aef`; main CI passed with
the unchanged report. ByteMatch independently verified that exact commit and
all measurements at 2026-12-12 17:14:04 UTC.

The full record completed 1,526 logical requests in 1,533 attempts, including
seven guarded unchanged-input host retries. All 56 retained complete products,
296 direct retail extents and 8,045 report identities passed independent review.
Every one of the 185 predecessor unit records is unchanged. The accepted evidence
is SHA-256 `5ca8b0ed0ce0def1460c6d1f2bcf4d5ac10a1de8867fecfac32e1c3df279f332`;
the report is `49dcea966858f3f23130ae4db4183e6108d7ff544f02067a2ae0dfdc0e501bfc`.
Metadata regeneration changed exactly ten function rows and the README progress
block; only two measured reporting assertions changed. Files, symbols and area
rules remain unchanged. All 829 tests passed without skips, errors or failures.
The full rebuild reproduced 56 complete products and the report with 57 fresh
output stamps. Installed retail-free replay reproduced 22 runtime products for
fifteen functions and 868 bytes without regenerating its eight reference targets.
Its 55 requests completed without retries. The guard covered Python opens and
recognized explicit native operands, not internal native file opens.

The independently reviewed 344-row database is installed. Its 334-row predecessor
prefix is preserved byte-for-byte. The ten added pairs cover the same 716 code
bytes already counted by the record and add no separate progress credit. Six
destructor relationships remain ambiguous and four other pairs remain symbol-only.
Four WCH normalized fingerprints are unavailable; upstream build history remains
unproven. Clone and CI publication evidence are separate from local production
acceptance.

### LevelObject Load first-attempt checkpoint

The completed `world_next_63` handoff is retained under
`nonmatching/world/level-object-load-c1/`. The coordinator accepted the exact
source and measured comparison for publication as an uncredited research
checkpoint. The first compiler attempt emitted 620 bytes against the 624-byte
Miami function. Of the 620 overlapping positions, 172 differ: 110 within
relocation fields and 62 outside them. Four retail bytes are missing. All 40
relocation roles were inspected; their correspondence does not establish a
linked match. No normal link or Objdiff comparison was attempted for this
candidate. One of six source attempts has been used.

The next supported experiment changes the five-prefix loop's null-result and
equality-test order while preserving the flags and surrounding source. That
second attempt remains unexecuted. Partial layouts and signatures remain
inferred. The checkpoint preserves the candidate, reproduction command,
provenance, measured differences and next hypothesis without changing the
verification registry, recorded evidence or progress.

Separately, cohort 191 completed its exact-commit standalone clone and hosted
CI gates. PR #101 merged as `c6bb769dbbfe8afc1cf7a1a88b2035c2a106507f`.
Main CI run 49011046864 passed. At 2026-12-12 18:51:30 UTC, the ByteMatch
verification confirmed that exact commit and reproduced the accepted report, including
all function owners and displayed source mappings. Published game progress is
293 matched functions and 29,376 of 918,742 code bytes (3.20%). This nonmatching
checkpoint adds no code, data, function or unit credit.

### RenderFX and Arrows record acceptance

The coordinator integrated the completed `rendering_next_63` and `ui_next_63`
handoffs as a small, separate increment. The installed source is under
`src/game/rendering/RenderFXFrameQueries.cpp` and
`src/game/ui/ArrowsSetPageCount.cpp`. Both workers' exact sources, provenance,
private compiler products and raw/normal diagnostics received independent
review. LF normalization was followed by fresh focused compilation and all
four Objdiff measurements, with 100% on both sides for the three methods.

| Owner | Unit | Selected functions | Code bytes |
| --- | --- | ---: | ---: |
| rendering_next_63 | renderfx-frame-queries | 2 | 120 |
| ui_next_63 | widgets-arrows-set-page-count | 1 | 112 |

The accepted canonical record covers 193 units and 299 selections, preserving
all 191 predecessor records. Its local result is 296 matched game functions
and 29,608 of 918,742 code bytes (3.22%). All 62 retained products and 8,045
game identities passed independent review. Data matching remains 256 bytes;
alignment, callees, helper context and unused interfaces earn no new credit.
The Arrows entry-point header difference is documented in `docs/MATCHES.md`.
Type and layout uncertainty remains explicit in the two method notes.

Official metadata regeneration changed three function rows, the README block
and two existing reporting assertions, with no new tests or altered area rules.
This records local acceptance rather than publication. All 829 regression tests,
the full rebuild and installed replay subsequently passed independent review.
Exact-commit clone, CI and exact ByteMatch verification still gate release.
At record completion, independently verified main was PR #102
commit `92d4634ab5419dcb7ba21ee3824dd386f3ee3910` at 3.20%.

Other workers' completed source and verification handoffs remain separate
research batches. Their private products and near matches receive no credit
from this increment and must pass their own remaining gates before integration.

The full rebuild reproduced 62 products and the report with 63 fresh stamps.
Installed replay reproduced four runtime products and four complete comparison
reports without regenerating its two stock targets. The reviewed 347-row
database adds three symbol-only relationships and preserves all 344 preceding
rows, with zero additional progress credit. Three live Ghidra EOL behavior
notes were independently read back without changing types, signatures or bytes;
the project-save state is not claimed. The final staged repository/progress
checks remain required because the earlier check used the parent index.

## Vehicle production batch 195 — 2026-12-13

The predecessor batch is published through PR #103 at main
`1f94a1cd086723f9fe1c4d6eddbc0dd94b725613`. Its PR and main CI checks passed,
and ByteMatch imported that exact commit at 3.22% (29,608/918,742 code bytes).
The primary checkout retains all 102 unrelated assembly files.

| Owner | Selected function | State |
| --- | --- | --- |
| `vehicle_next_63`, integration by root | `Vehicle::postExplosion`, Thumb `0x347e99`, 36 bytes | Fresh focused compiler, linked-byte and actual Objdiff checks accepted; canonical record and metadata accepted. Remaining release gates apply. |
| `vehicle_next_63`, integration by root | `Vehicle::setAnim`, Thumb `0x347749`, 92 bytes | Same production batch; retain the qualified animator and timeline views and the Miami clip offset `+0x3d0`. |

The earlier host-blocked `postExplosion` entry is historical. Its private C1
evidence was retained, and the current batch freshly rebuilt the committed LF
source. All 193 existing units and 299 predecessor selections are preserved.
The new local record has 195 units, 301 selections and 298 matched game
functions, totaling 29,736/918,742 code bytes. The five dependency bindings earn
no credit. Full layouts, indirect signatures and runtime behavior remain
outside the selected-byte claim. See `docs/MATCHES.md` and the method note.

The focused capture's two earlier auditor failures remain documented. A
separate peer accepted the revised audit only for the exact original terminal,
empty dump and recovered diagnostic streams. No native rerun supplied that
acceptance. The full record's first independent auditor passed with raw output
and an exit receipt. Official metadata independently preserved all 8,043 other
game ownership rows, every area rule and all previous record products.

All 829 regression tests, the full rebuild and installed replay subsequently
passed independent review. Seventy canonical products and the report were
reproduced; replay preserved all 71 canonical hashes and file stamps without
regenerating either stock reference. The reviewed 349-row database preserves
all 347 preceding rows and grants no extra credit. Two live Ghidra entry notes
were independently read back without signature, type or byte changes, with no
project-save claim. Final staged repository checks, independent clean clone,
hosted CI and exact ByteMatch import remain publication gates. The earlier
repository check used the 8,872-file parent index and must be repeated after
staging. Other private proposals still require explicit rebasing and verification.

### Larger reuse investigations

These distinct targets have complete paired context captures and independent
context reviews. They remain pending game functions with no progress credit.

| Owner | Target | Miami Thumb entry | Bytes | Next investigation |
| --- | --- | --- | ---: | --- |
| `input_next_63` | `PhysicAttributes::GetHeight` | `0x2ad8b9` | 4,474 | One private source hypothesis using Miami's packed representation; preserve the incomplete Ghidra recovery and qualified signature. |
| `character_next_63` | `PhysicAttributes::GetNextRandomPos` | `0x2b0ab1` | 1,874 | One private hypothesis with the verified hidden result, vector input and packed neighbors. |
| `hud_next_63` | `MiniMap::_calculateXYOffset` | `0x2bc0ad` | 1,856 | Resolve the local rotation specialization and placement before a bounded compiler experiment. |
| `rendering_next_63` | `RenderFX::UpdateCursor` | `0x3b403d` | 2,392 | Review the per-path state and event matrix before reconstruction. |

WCH supplies readable algorithmic references, not verified Miami structure
layouts. Full symbol bytes, mapping-guided decoding and per-instruction MCP
queries remain distinct from Ghidra's truncated recovered graphs. No flow
repair or structural-equivalence upgrade is claimed.

Each first C++ hypothesis was then compiled once in a separate research
directory. These are raw first-object measurements, with relocations still
present, rather than normalized scores or linked matches:

| Function | C1 bytes | Retail bytes | State |
| --- | ---: | ---: | --- |
| `PhysicAttributes::GetHeight` | 4,398 | 4,474 | Unmatched; audit block order, arithmetic and pools. |
| `PhysicAttributes::GetNextRandomPos` | 1,896 | 1,874 | Unmatched; unsigned extraction is a bounded follow-up hypothesis. |
| `MiniMap::_calculateXYOffset` | 1,852 | 1,856 | Unmatched; the separate 104-byte helper also differs and receives no credit. |
| `RenderFX::UpdateCursor` | 2,388 | 2,392 | Unmatched; audit outlined listener gates, stack frame and pools. |

One of six candidate attempts has been consumed per function. No first-object
result authorizes linking or match credit. Original sources, diagnostics and
independent review results remain separate from this Vehicle release; later
source changes require evidence and a fresh bounded compiler plan.

### GetNextRandomPos nonmatching checkpoint

Root reviewed `character_next_63`'s C2 handoff and
`weapon_bridge_63`'s independent source review against main `576a405c`.
The source, reproduction notes and measured evidence are integrated locally
under `nonmatching/characters/PhysicAttributes-GetNextRandomPos-002b0ab1/`.
Publication checks remain pending. This checkpoint preserves the useful
unsigned extraction change independently of the other larger investigations.

Two of six source attempts are consumed. The selected section remains
1,896 bytes against 1,874 retail bytes, with 1,810 raw differences across
the shared extent, including unresolved relocation sites. Neither candidate
has a linked comparison or an Objdiff score. The game function remains
pending, with zero matching credit and unchanged verification registrations.
The next experiment requires evidence for conversion order and value reuse;
the candidate stays parked until that evidence exists.

### MiniMap checkpoint and next paired investigations

Root integrated `hud_next_63`'s reviewed MiniMap C2 source and current research
note under `nonmatching/hud/MiniMap_calculateXYOffset_0x2bc0ad.*` in an isolated
checkout. Standard publication checks remain pending. C3 produced the same
object as C2; the function is parked after three of six attempts. The selected
section has the retail size of 1,856 bytes but still differs at 1,011 raw byte
offsets and 432 of 1,188 compared bytes outside call fields. Neither the
function nor its separate 104-byte helper has a verified linked match.

The independently reviewed raw Objdiff diagnostic scored 81.02314% on both
function symbols. Its zero-based EABI4 retail reference and EABI5 compiler
object are diagnostic inputs, not a production link. Fresh paired MCP reads
confirmed all ten equality operands and the equivalent reversed radius
comparison. Inverting that source comparison remains a low-confidence
hypothesis, with no fourth attempt authorized. The helper remains unscored.
This checkpoint changes no verification registrations or matching credit.

The next distinct pending game targets are allocated below. Each owner must
capture complete paired Ghidra MCP context and obtain independent review
before reconstructing source. The source leads use WCH commit `69988911` and
do not establish structural or byte equivalence. Initial research is private;
no compiler attempts or match credit are authorized by this table.

| Owner | Target | Miami Thumb entry | Miami / WCH bytes | Initial question |
| --- | --- | --- | ---: | --- |
| `legacy-a` (Claude) | `TargetMarker::draw` const | `0x2bf211` | 848 / 832 | Sprite paths, transforms, virtual calls and verified initializer fields. |
| `legacy-a` (Claude) | `MenuManager::setText`, string overload | `0x354e09` | 1,132 / 1,104 | Slot bounds, switch entries, visibility calls and value lifetimes. |
| `legacy-b` (Claude) | `SideMission::update` | `0x2e3925` | 804 / 636 | Timer state, message IDs, player and vehicle access. |
| `legacy-b` (Claude) | `SaveGame::SampleAndSave` | `0x2cb725` | 1,744 / 1,388 | All block IDs, repeated writes, Miami-only state and stream cleanup. |
| `legacy-c` (Claude) | `Vehicle::CreateBody` | `0x34b55d` | 1,216 / 1,044 | Body and shape constructors, wheel fields, floating-point stores and ownership. |
| `infra-got` (Claude) | `CarSounds::Init` | `0x36b44d` | 1,240 / 1,032 | Settings, channels, destination fields and filter coefficients. |

On 15 December 2026 the Codex worker pool was retired and these targets were
reassigned to Claude workers with the same exclusive-ownership rule. The
historical Codex research directories remain their evidence sources.

## Claude worker pool — 15 December 2026

The coordinator rebuilt the 16-worker pool with Claude Opus 5.5 workers at
medium effort. Each worker owns distinct functions through an exclusive
claim ledger and works in a private worktree detached at main. Workers
verify candidates with the repository's own `verify()` restricted to their
units, so the object check, original-address link and linked-byte check are
the same as in `python -m tools record`. Native tool runs share a
four-slot lock with automatic retry of Cygwin fork failures. The
coordinator reruns each reported unit before integrating it, then runs the full record, catalogue, progress, build and repository
gates.

| Worker | Scope | Status |
| --- | --- | --- |
| `infra-got` | Generic GOT/PC-literal verification; `CarSounds::Init` proving target | IN_PROGRESS |
| `legacy-a` | `TargetMarker::draw`, `MenuManager::setText` string overload | IN_PROGRESS |
| `legacy-b` | `SideMission::update`, `SaveGame::SampleAndSave` | IN_PROGRESS |
| `legacy-c` | `Vehicle::CreateBody`, collision-shape candidate | IN_PROGRESS |
| `ui-1`, `ui-2`, `rendering`, `world`, `audio`, `hud`, `vehicles`, `combat`, `persist-core`, `char-mission`, `misc-1`, `misc-2` | WCH-equivalent pending functions without GOT loads, by area | IN_PROGRESS |

### Cross-game reuse batch 1

Forty functions from `combat`, `hud` and `char-mission` were verified
independently by the coordinator and integrated; see
[the batch note](docs/matches/Claude-reuse-batch1.md). `Transformation`'s
D0 destructor, deleting destructors and `_ZThn` thunks were skipped because
they still require dedicated verification profiles.

### Pool batch 2

[Claude-pool-batch2.md](docs/matches/Claude-pool-batch2.md) integrates 415
units (1,950 game functions, 64,456 code bytes) from the worker pool and
their nonmatching checkpoints. The repository reaches 2,288/8,045 functions
and 95,060/918,742 code bytes. GOT-using units, the generic GOT mode
(`miami_got_generic_v1`) and its evidence follow in a separate change.

### Generic GOT mode (got-tools v3)

[Generic-GOT-v3.md](docs/matches/Generic-GOT-v3.md) adds the reviewed
`miami_got_generic_v1` verification mode and its first 38 units (118 game
functions, 9,470 code bytes) from the infra-got worker, plus the ARM-thunk
assembly-state fix in `tools/build.py`. The repository reaches
2,406/8,045 functions and 104,530/918,742 code bytes. Batch 3 brings the
remaining workers' GOT units under the same mode.

### Pool batch 3

[Claude-pool-batch3.md](docs/matches/Claude-pool-batch3.md) integrates 725
new and 8 updated units from the worker pool, plus their nonmatching
checkpoints. The repository reaches 5,234/8,045 functions and
335,796/918,742 code bytes. It is the last per-function batch: after the
[2026-12-22 audit](docs/AUDIT-2026-12-22.md), new work is organized as one
unit per retail translation unit, and ownership is assigned per translation
unit.

### Vehicle.cpp TU pilot

[tu-vehicle-pilot.md](docs/matches/tu-vehicle-pilot.md) merges the 157
verified Vehicle.cpp functions into one translation-unit source
(`tu-vehicle`) with got-tools v3.7.5. 34 functions of the TU stay open.
Totals are unchanged at 5,234/8,045 functions and 335,796/918,742 code
bytes. Later TU merges follow this recipe, with ownership per translation
unit.

### TU rollout batch 1

[tu-batch-1.md](docs/matches/tu-batch-1.md) merges AnimationManager.cpp
(29 functions) and Boat.cpp (56 functions) into translation-unit units,
absorbing 27 legacy units, and matches 51 more ScriptCommands vtable-closure
slots plus a Boat.cpp thunk. The repository reaches 5,286/8,045 functions and
338,382/918,742 code bytes.

### TU rollout batch 2

[tu-batch-2.md](docs/matches/tu-batch-2.md) merges 166 retail translation
units into one source and one `miami_tu_v1` unit each, retiring 898 legacy
units. The repository reaches 5,771/8,045 functions and 379,170/918,742 code
bytes.

### TU rollout batch 3

[tu-batch-3.md](docs/matches/tu-batch-3.md) merges 12 more retail translation
units, retiring 85 legacy units. The repository reaches 5,796/8,045 functions
and 380,548/918,742 code bytes.

### TU rollout batch 4

[tu-batch-4.md](docs/matches/tu-batch-4.md) merges eight large retail
translation units, retiring 218 legacy units. The repository reaches
5,900/8,045 functions and 395,106/918,742 code bytes.

### TU rollout batch 5

[tu-batch-5.md](docs/matches/tu-batch-5.md) merges ScriptCommands.cpp and
integrates functions matched earlier, retiring 84 legacy units. The repository
reaches 7,095/8,045 functions and 469,634/918,742 code bytes.

### TU rollout batch 6

[tu-batch-6.md](docs/matches/tu-batch-6.md) adds 105 functions and 105 static
initializers to existing translation units. The repository reaches 7,305/8,045
functions and 521,748/918,742 code bytes.

### TU rollout batch 7

[tu-batch-7.md](docs/matches/tu-batch-7.md) adds 53 functions to 24 existing translation units. The repository reaches 7,358/8,045
functions and 558,530/918,742 code bytes.

### TU rollout batch 8

[tu-batch-8.md](docs/matches/tu-batch-8.md) adds 10 functions to 7 existing translation units and verifies 48 static initializers. The repository reaches 7,416/8,045
functions and 568,504/918,742 code bytes.

### TU rollout batch 9

[tu-batch-9.md](docs/matches/tu-batch-9.md) adds 29 functions to 11 existing translation units. The repository reaches 7,445/8,045
functions and 588,854/918,742 code bytes.

### TU rollout batch 10

[tu-batch-10.md](docs/matches/tu-batch-10.md) adds 16 functions to 7 existing translation units and verifies 3 static initializers. The repository reaches 7,464/8,045
functions and 592,808/918,742 code bytes.

### TU rollout batch 11

[tu-batch-11.md](docs/matches/tu-batch-11.md) adds 24 functions to 12 existing translation units and verifies 21 static initializers with tools v3.7.15. The repository reaches 7,509/8,045
functions and 605,144/918,742 code bytes.

### TU rollout batch 12

[tu-batch-12.md](docs/matches/tu-batch-12.md) adds 10 functions to 5 existing translation units and verifies 13 static initializers. The repository reaches 7,532/8,045
functions and 611,156/918,742 code bytes.

### TU rollout batch 13

[tu-batch-13.md](docs/matches/tu-batch-13.md) adds 17 functions to 9 existing translation units. The repository reaches 7,549/8,045
functions and 615,012/918,742 code bytes.

### TU rollout batch 14

[tu-batch-14.md](docs/matches/tu-batch-14.md) adds 13 functions to 5 existing translation units and keeps two exact engine functions out, and uses tools v3.7.16. The repository reaches 7,562/8,045
functions and 615,716/918,742 code bytes.

### TU rollout batch 15

[tu-batch-15.md](docs/matches/tu-batch-15.md) adds 52 functions and 7 static initializers to 24 existing translation units, relabels 29 functions as engine or third-party code, and uses tools v3.7.17. The repository reaches 7,598/8,016
functions and 629,346/915,850 code bytes.

### TU rollout batch 16

[tu-batch-16.md](docs/matches/tu-batch-16.md) adds the thunk of `Player::Update` and `SoundManager::endCutscene`
to existing translation units. The repository reaches 7,600/8,016 functions and 629,670/915,850 code bytes.

### TU rollout batch 17

[tu-batch-17.md](docs/matches/tu-batch-17.md) adds 23 functions (5,430 bytes) to 15 existing translation units.
The repository reaches 7,623/8,016 functions and 635,100/915,850 code bytes.

### TU rollout batch 18

[tu-batch-18.md](docs/matches/tu-batch-18.md) adds 22 functions (5,056 bytes) to 13 existing translation units.
The repository reaches 7,645/8,016 functions and 640,156/915,850 code bytes.

### TU rollout batch 19

[tu-batch-19.md](docs/matches/tu-batch-19.md) adds 55 functions (21,100 bytes) to 32 existing translation units.
The repository reaches 7,700/8,016 functions and 661,256/915,850 code bytes.

### TU rollout batch 20

[tu-batch-20.md](docs/matches/tu-batch-20.md) adds 24 functions (9,604 bytes) to 17 existing translation units.
The repository reaches 7,724/8,016 functions and 670,860/915,850 code bytes.

### TU rollout batch 21

[tu-batch-21.md](docs/matches/tu-batch-21.md) adds 7 functions (3,572 bytes) to 5 existing translation units.
The repository reaches 7,731/8,016 functions and 674,432/915,850 code bytes.

### TU rollout batch 22

[tu-batch-22.md](docs/matches/tu-batch-22.md) adds 12 functions (4,272 bytes) to 9 existing translation units.
The repository reaches 7,743/8,016 functions and 678,704/915,850 code bytes.

### TU rollout batch 23

[tu-batch-23.md](docs/matches/tu-batch-23.md) adds 2 functions (3,456 bytes) and
`got-tools-v3.7.18`.
The repository reaches 7,745/8,016 functions and 682,160/915,850 code bytes.

### TU rollout batch 24

[tu-batch-24.md](docs/matches/tu-batch-24.md) adds 2 functions (278 bytes)
from a recheck of saved near misses.
The repository reaches 7,747/8,016 functions and 682,438/915,850 code bytes.

### TU rollout batch 25

[tu-batch-25.md](docs/matches/tu-batch-25.md) adds 3 functions (1,776 bytes)
after a diagnosis of four near misses.
The repository reaches 7,750/8,016 functions and 684,214/915,850 code bytes.

### TU rollout batch 26

[tu-batch-26.md](docs/matches/tu-batch-26.md) adds 100 functions (47,152 bytes)
from the return visit to the parked near misses.
The repository reaches 7,850/8,016 functions and 731,366/915,850 code bytes.

### TU rollout batch 27

[tu-batch-27.md](docs/matches/tu-batch-27.md) adds 20 functions (8,760 bytes)
from the return visit to the parked near misses.
The repository reaches 7,870/8,016 functions and 740,126/915,850 code bytes.

### TU rollout batch 28

[tu-batch-28.md](docs/matches/tu-batch-28.md) adds 39 functions (28,002 bytes)
from the second return visit to the parked near misses.
The repository reaches 7,909/8,016 functions and 768,128/915,850 code bytes.

### TU rollout batch 29

[tu-batch-29.md](docs/matches/tu-batch-29.md) adds 26 functions (18,918 bytes)
from the third return visit to the parked near misses.
The repository reaches 7,935/8,016 functions and 787,046/915,850 code bytes.

### TU rollout batch 30

[tu-batch-30.md](docs/matches/tu-batch-30.md) adds 15 functions (25,332 bytes)
from the fourth return visit to the parked near misses.
The repository reaches 7,950/8,016 functions and 812,378/915,850 code bytes.

### TU rollout batch 31

[tu-batch-31.md](docs/matches/tu-batch-31.md) adds 9 functions (8,994 bytes)
from the fifth return visit to the parked near misses.
The repository reaches 7,959/8,016 functions and 821,372/915,850 code bytes.

### TU rollout batch 32

[tu-batch-32.md](docs/matches/tu-batch-32.md) adds 14 functions (12,080 bytes)
from the sixth return visit to the parked near misses.
The repository reaches 7,973/8,016 functions and 833,452/915,850 code bytes.

### TU rollout batch 33

[tu-batch-33.md](docs/matches/tu-batch-33.md) adds 4 functions (12,990 bytes)
from the seventh return visit to the parked near misses.
The repository reaches 7,977/8,016 functions and 846,442/915,850 code bytes.

### TU rollout batch 34

[tu-batch-34.md](docs/matches/tu-batch-34.md) adds 10 functions (10,460 bytes)
from the eighth return visit to the parked near misses.
The repository reaches 7,987/8,016 functions and 856,902/915,850 code bytes.

### TU rollout batch 35

[tu-batch-35.md](docs/matches/tu-batch-35.md) adds 10 functions (8,290 bytes)
from the ninth return visit to the parked near misses.
The repository reaches 7,997/8,016 functions and 865,192/915,850 code bytes.

### TU rollout batch 36

[tu-batch-36.md](docs/matches/tu-batch-36.md) adds 6 functions (23,326 bytes)
from the tenth return visit to the parked near misses.
The repository reaches 8,003/8,016 functions and 888,518/915,850 code bytes.

### TU rollout batch 37

[tu-batch-37.md](docs/matches/tu-batch-37.md) adds 4 functions (2,144 bytes)
from the eleventh return visit to the parked near misses.
The repository reaches 8,007/8,016 functions and 890,662/915,850 code bytes.

### TU rollout batch 38

[tu-batch-38.md](docs/matches/tu-batch-38.md) adds 2 functions (3,864 bytes)
from the twelfth return visit to the parked near misses.
The repository reaches 8,009/8,016 functions and 894,526/915,850 code bytes.

### TU rollout batch 39

[tu-batch-39.md](docs/matches/tu-batch-39.md) adds 1 functions (2,788 bytes)
from the thirteenth return visit to the parked near misses.
The repository reaches 8,010/8,016 functions and 897,314/915,850 code bytes.

### TU rollout batch 40

[tu-batch-40.md](docs/matches/tu-batch-40.md) adds 2 functions (1,020 bytes)
from the fourteenth return visit to the parked near misses.
The repository reaches 8,012/8,016 functions and 898,334/915,850 code bytes.

### TU rollout batch 41

[tu-batch-41.md](docs/matches/tu-batch-41.md) adds 1 functions (2,884 bytes)
from the fifteenth return visit to the parked near misses.
The repository reaches 8,013/8,016 functions and 901,218/915,850 code bytes.

### TU rollout batch 42

[tu-batch-42.md](docs/matches/tu-batch-42.md) adds 1 functions (1,884 bytes)
from the sixteenth return visit to the parked near misses.
The repository reaches 8,014/8,016 functions and 903,102/915,850 code bytes.

### TU rollout batch 43

[tu-batch-43.md](docs/matches/tu-batch-43.md) adds 1 functions (7,908 bytes)
from the seventeenth return visit to the parked near misses.
The repository reaches 8,015/8,016 functions and 911,010/915,850 code bytes.

### TU rollout batch 44

[tu-batch-44.md](docs/matches/tu-batch-44.md) adds the last open function (4,840 bytes)
from the eighteenth return visit to the parked near misses.
The repository reaches 8,016/8,016 functions and 915,850/915,850 code bytes.

### Data catalogue and linked reporting

[data-link-catalogue.md](docs/matches/data-link-catalogue.md) adds `config/data.tsv`, a
verified match and link status for every data object. 102,164 of 142,180 stored game
data bytes match and 101,908 are linked. Open rows are listed there by source file.

### All game data matched and linked

[data-linking.md](docs/matches/data-linking.md) defines the remaining game data. All
141,252 stored game data bytes match and are linked, all 297 report units are fully
linked, and every retail source file has one unit.
