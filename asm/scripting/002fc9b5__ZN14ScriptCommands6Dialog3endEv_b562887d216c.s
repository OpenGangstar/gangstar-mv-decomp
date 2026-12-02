/* _ZN14ScriptCommands6Dialog3endEv
 * ScriptCommands::Dialog::end()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58292
 * Address: 0x002fc9b5  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58292
 * Status: analysis listing
 */

002fc9b4 <_ZN14ScriptCommands6Dialog3endEv>:
  2fc9b4:	b570      	push	{r4, r5, r6, lr}
  2fc9b6:	2344      	movs	r3, #68
  2fc9b8:	5cc3      	ldrb	r3, [r0, r3]
  2fc9ba:	1c05      	adds	r5, r0, #0
  2fc9bc:	2b00      	cmp	r3, #0
  2fc9be:	d111      	bne.n	2fc9e4 <_ZN14ScriptCommands6Dialog3endEv+0x30>
  2fc9c0:	6b03      	ldr	r3, [r0, #48]
  2fc9c2:	2b00      	cmp	r3, #0
  2fc9c4:	db0e      	blt.n	2fc9e4 <_ZN14ScriptCommands6Dialog3endEv+0x30>
  2fc9c6:	f788 fae9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc9ca:	6b29      	ldr	r1, [r5, #48]
  2fc9cc:	6bea      	ldr	r2, [r5, #60]
  2fc9ce:	f072 fa57 	bl	36ee80 <_ZN12SoundManager14isSoundPlayingEii>
  2fc9d2:	2800      	cmp	r0, #0
  2fc9d4:	d006      	beq.n	2fc9e4 <_ZN14ScriptCommands6Dialog3endEv+0x30>
  2fc9d6:	f788 fae1 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc9da:	6b29      	ldr	r1, [r5, #48]
  2fc9dc:	6bea      	ldr	r2, [r5, #60]
  2fc9de:	2300      	movs	r3, #0
  2fc9e0:	f072 fe36 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2fc9e4:	2401      	movs	r4, #1
  2fc9e6:	4264      	negs	r4, r4
  2fc9e8:	2201      	movs	r2, #1
  2fc9ea:	2344      	movs	r3, #68
  2fc9ec:	54ea      	strb	r2, [r5, r3]
  2fc9ee:	636c      	str	r4, [r5, #52]
  2fc9f0:	642c      	str	r4, [r5, #64]
  2fc9f2:	63ac      	str	r4, [r5, #56]
  2fc9f4:	63ec      	str	r4, [r5, #60]
  2fc9f6:	632c      	str	r4, [r5, #48]
  2fc9f8:	f059 fa70 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fc9fc:	1c22      	adds	r2, r4, #0
  2fc9fe:	2114      	movs	r1, #20
  2fca00:	2300      	movs	r3, #0
  2fca02:	f058 fc37 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fca06:	f059 fa69 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fca0a:	2115      	movs	r1, #21
  2fca0c:	1c22      	adds	r2, r4, #0
  2fca0e:	2300      	movs	r3, #0
  2fca10:	f058 fc30 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fca14:	bd70      	pop	{r4, r5, r6, pc}
