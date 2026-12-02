/* _ZN14ScriptCommands17SystemSpawnEnable5setupEv
 * ScriptCommands::SystemSpawnEnable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70011
 * Address: 0x002f2169  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70011
 * Status: analysis listing
 */

002f2168 <_ZN14ScriptCommands17SystemSpawnEnable5setupEv>:
  2f2168:	b510      	push	{r4, lr}
  2f216a:	7c00      	ldrb	r0, [r0, #16]
  2f216c:	f039 ff86 	bl	32c07c <_ZN9SpawnZone12EnableSpawnsEb>
  2f2170:	bd10      	pop	{r4, pc}
