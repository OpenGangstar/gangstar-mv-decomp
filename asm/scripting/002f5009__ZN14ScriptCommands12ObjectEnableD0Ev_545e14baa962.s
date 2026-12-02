/* _ZN14ScriptCommands12ObjectEnableD0Ev
 * ScriptCommands::ObjectEnable::~ObjectEnable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49268
 * Address: 0x002f5009  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49268
 * Status: analysis listing
 */

002f5008 <_ZN14ScriptCommands12ObjectEnableD0Ev>:
  2f5008:	b510      	push	{r4, lr}
  2f500a:	4b09      	ldr	r3, [pc, #36]	(2f5030 <_ZN14ScriptCommands12ObjectEnableD0Ev+0x28>)
  2f500c:	4a09      	ldr	r2, [pc, #36]	(2f5034 <_ZN14ScriptCommands12ObjectEnableD0Ev+0x2c>)
  2f500e:	1c04      	adds	r4, r0, #0
  2f5010:	447b      	add	r3, pc
  2f5012:	589a      	ldr	r2, [r3, r2]
  2f5014:	1c13      	adds	r3, r2, #0
  2f5016:	3308      	adds	r3, #8
  2f5018:	323c      	adds	r2, #60
  2f501a:	6003      	str	r3, [r0, #0]
  2f501c:	6082      	str	r2, [r0, #8]
  2f501e:	3008      	adds	r0, #8
  2f5020:	f7fb f888 	bl	2f0134 <_ZN4Data12ObjectEnableD2Ev>
  2f5024:	1c20      	adds	r0, r4, #0
  2f5026:	f78c f9fd 	bl	281424 <_ZdlPv>
  2f502a:	1c20      	adds	r0, r4, #0
  2f502c:	bd10      	pop	{r4, pc}
  2f502e:	46c0      	nop			(mov r8, r8)
  2f5030:	0037eb74 	.word	0x0037eb74
  2f5034:	000022f0 	.word	0x000022f0
