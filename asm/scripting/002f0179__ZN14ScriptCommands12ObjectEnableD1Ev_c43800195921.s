/* _ZN14ScriptCommands12ObjectEnableD1Ev
 * ScriptCommands::ObjectEnable::~ObjectEnable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69253
 * Address: 0x002f0179  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69253
 * Status: analysis listing
 */

002f0178 <_ZN14ScriptCommands12ObjectEnableD1Ev>:
  2f0178:	b510      	push	{r4, lr}
  2f017a:	4b07      	ldr	r3, [pc, #28]	(2f0198 <_ZN14ScriptCommands12ObjectEnableD1Ev+0x20>)
  2f017c:	4a07      	ldr	r2, [pc, #28]	(2f019c <_ZN14ScriptCommands12ObjectEnableD1Ev+0x24>)
  2f017e:	1c04      	adds	r4, r0, #0
  2f0180:	447b      	add	r3, pc
  2f0182:	589a      	ldr	r2, [r3, r2]
  2f0184:	1c13      	adds	r3, r2, #0
  2f0186:	3308      	adds	r3, #8
  2f0188:	323c      	adds	r2, #60
  2f018a:	6003      	str	r3, [r0, #0]
  2f018c:	6082      	str	r2, [r0, #8]
  2f018e:	3008      	adds	r0, #8
  2f0190:	f7ff ffd0 	bl	2f0134 <_ZN4Data12ObjectEnableD2Ev>
  2f0194:	1c20      	adds	r0, r4, #0
  2f0196:	bd10      	pop	{r4, pc}
  2f0198:	00383a04 	.word	0x00383a04
  2f019c:	000022f0 	.word	0x000022f0
