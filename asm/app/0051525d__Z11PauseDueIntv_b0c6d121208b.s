/* _Z11PauseDueIntv
 * PauseDueInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66299
 * Address: 0x0051525d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:PauseDueInt
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66299
 * Status: analysis listing
 */

0051525c <_Z11PauseDueIntv>:
  51525c:	b570      	push	{r4, r5, r6, lr}
  51525e:	4c0a      	ldr	r4, [pc, #40]	(515288 <_Z11PauseDueIntv+0x2c>)
  515260:	4d0a      	ldr	r5, [pc, #40]	(51528c <_Z11PauseDueIntv+0x30>)
  515262:	490b      	ldr	r1, [pc, #44]	(515290 <_Z11PauseDueIntv+0x34>)
  515264:	447c      	add	r4, pc
  515266:	1965      	adds	r5, r4, r5
  515268:	1861      	adds	r1, r4, r1
  51526a:	1c28      	adds	r0, r5, #0
  51526c:	f65e fad8 	bl	373820 <appDebugLog>
  515270:	4b08      	ldr	r3, [pc, #32]	(515294 <_Z11PauseDueIntv+0x38>)
  515272:	58e3      	ldr	r3, [r4, r3]
  515274:	6818      	ldr	r0, [r3, #0]
  515276:	6803      	ldr	r3, [r0, #0]
  515278:	6adb      	ldr	r3, [r3, #44]
  51527a:	4798      	blx	r3
  51527c:	4906      	ldr	r1, [pc, #24]	(515298 <_Z11PauseDueIntv+0x3c>)
  51527e:	1c28      	adds	r0, r5, #0
  515280:	1861      	adds	r1, r4, r1
  515282:	f65e facd 	bl	373820 <appDebugLog>
  515286:	bd70      	pop	{r4, r5, r6, pc}
  515288:	0015e920 	.word	0x0015e920
  51528c:	fff43a64 	.word	0xfff43a64
  515290:	fff6d2a8 	.word	0xfff6d2a8
  515294:	000009d0 	.word	0x000009d0
  515298:	fff6d2e0 	.word	0xfff6d2e0
