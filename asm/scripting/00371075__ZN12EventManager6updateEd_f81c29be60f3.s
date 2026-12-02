/* _ZN12EventManager6updateEd
 * EventManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49092
 * Address: 0x00371075  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49092
 * Status: analysis listing
 */

00371074 <_ZN12EventManager6updateEd>:
  371074:	b570      	push	{r4, r5, r6, lr}
  371076:	1c06      	adds	r6, r0, #0
  371078:	69f2      	ldr	r2, [r6, #28]
  37107a:	1c04      	adds	r4, r0, #0
  37107c:	341c      	adds	r4, #28
  37107e:	42a2      	cmp	r2, r4
  371080:	d019      	beq.n	3710b6 <_ZN12EventManager6updateEd+0x42>
  371082:	1c13      	adds	r3, r2, #0
  371084:	681b      	ldr	r3, [r3, #0]
  371086:	429c      	cmp	r4, r3
  371088:	d1fc      	bne.n	371084 <_ZN12EventManager6updateEd+0x10>
  37108a:	6895      	ldr	r5, [r2, #8]
  37108c:	1c30      	adds	r0, r6, #0
  37108e:	1c29      	adds	r1, r5, #0
  371090:	f7ff ffec 	bl	37106c <_ZN12EventManager5raiseEPK6IEvent>
  371094:	2d00      	cmp	r5, #0
  371096:	d003      	beq.n	3710a0 <_ZN12EventManager6updateEd+0x2c>
  371098:	682b      	ldr	r3, [r5, #0]
  37109a:	1c28      	adds	r0, r5, #0
  37109c:	685b      	ldr	r3, [r3, #4]
  37109e:	4798      	blx	r3
  3710a0:	69f0      	ldr	r0, [r6, #28]
  3710a2:	2100      	movs	r1, #0
  3710a4:	6842      	ldr	r2, [r0, #4]
  3710a6:	6803      	ldr	r3, [r0, #0]
  3710a8:	6013      	str	r3, [r2, #0]
  3710aa:	605a      	str	r2, [r3, #4]
  3710ac:	f710 f984 	bl	2813b8 <_Z10CustomFreePvi>
  3710b0:	69f2      	ldr	r2, [r6, #28]
  3710b2:	42a2      	cmp	r2, r4
  3710b4:	d1e5      	bne.n	371082 <_ZN12EventManager6updateEd+0xe>
  3710b6:	bd70      	pop	{r4, r5, r6, pc}
