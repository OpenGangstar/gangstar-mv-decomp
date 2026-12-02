/* _ZN14ScriptCommands6CamSetD0Ev
 * ScriptCommands::CamSet::~CamSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71283
 * Address: 0x002f504d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71283
 * Status: analysis listing
 */

002f504c <_ZN14ScriptCommands6CamSetD0Ev>:
  2f504c:	b510      	push	{r4, lr}
  2f504e:	4b09      	ldr	r3, [pc, #36]	(2f5074 <_ZN14ScriptCommands6CamSetD0Ev+0x28>)
  2f5050:	4a09      	ldr	r2, [pc, #36]	(2f5078 <_ZN14ScriptCommands6CamSetD0Ev+0x2c>)
  2f5052:	1c04      	adds	r4, r0, #0
  2f5054:	447b      	add	r3, pc
  2f5056:	589a      	ldr	r2, [r3, r2]
  2f5058:	1c13      	adds	r3, r2, #0
  2f505a:	3308      	adds	r3, #8
  2f505c:	323c      	adds	r2, #60
  2f505e:	6003      	str	r3, [r0, #0]
  2f5060:	6082      	str	r2, [r0, #8]
  2f5062:	3008      	adds	r0, #8
  2f5064:	f7fa fe8a 	bl	2efd7c <_ZN4Data6CamSetD2Ev>
  2f5068:	1c20      	adds	r0, r4, #0
  2f506a:	f78c f9db 	bl	281424 <_ZdlPv>
  2f506e:	1c20      	adds	r0, r4, #0
  2f5070:	bd10      	pop	{r4, pc}
  2f5072:	46c0      	nop			(mov r8, r8)
  2f5074:	0037eb30 	.word	0x0037eb30
  2f5078:	00002118 	.word	0x00002118
