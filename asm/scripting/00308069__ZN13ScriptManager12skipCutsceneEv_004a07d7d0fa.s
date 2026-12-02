/* _ZN13ScriptManager12skipCutsceneEv
 * ScriptManager::skipCutscene()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57221
 * Address: 0x00308069  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57221
 * Status: analysis listing
 */

00308068 <_ZN13ScriptManager12skipCutsceneEv>:
  308068:	b570      	push	{r4, r5, r6, lr}
  30806a:	2531      	movs	r5, #49
  30806c:	5d46      	ldrb	r6, [r0, r5]
  30806e:	b082      	sub	sp, #8
  308070:	1c04      	adds	r4, r0, #0
  308072:	2e00      	cmp	r6, #0
  308074:	d102      	bne.n	30807c <_ZN13ScriptManager12skipCutsceneEv+0x14>
  308076:	68c3      	ldr	r3, [r0, #12]
  308078:	2b02      	cmp	r3, #2
  30807a:	d001      	beq.n	308080 <_ZN13ScriptManager12skipCutsceneEv+0x18>
  30807c:	b002      	add	sp, #8
  30807e:	bd70      	pop	{r4, r5, r6, pc}
  308080:	f77c ff8c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  308084:	2200      	movs	r2, #0
  308086:	2160      	movs	r1, #96
  308088:	2300      	movs	r3, #0
  30808a:	9600      	str	r6, [sp, #0]
  30808c:	f066 fc4e 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  308090:	1c20      	adds	r0, r4, #0
  308092:	f7ff fa3f 	bl	307514 <_ZN13ScriptManager14hideSkipButtonEv>
  308096:	1c20      	adds	r0, r4, #0
  308098:	f7ff fb7a 	bl	307790 <_ZN13ScriptManager17rewindToCineStartEv>
  30809c:	1c20      	adds	r0, r4, #0
  30809e:	f7fe fe51 	bl	306d44 <_ZN13ScriptManager20skipBlockingCommandsEv>
  3080a2:	2301      	movs	r3, #1
  3080a4:	5563      	strb	r3, [r4, r5]
  3080a6:	f7c5 fe57 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  3080aa:	2100      	movs	r1, #0
  3080ac:	6840      	ldr	r0, [r0, #4]
  3080ae:	f7dc ff53 	bl	2e4f58 <_ZN7Mission6updateEi>
  3080b2:	f786 fe03 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  3080b6:	e7e1      	b.n	30807c <_ZN13ScriptManager12skipCutsceneEv+0x14>
