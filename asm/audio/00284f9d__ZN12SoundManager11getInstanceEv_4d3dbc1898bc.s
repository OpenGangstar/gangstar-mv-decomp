/* _ZN12SoundManager11getInstanceEv
 * SoundManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53309
 * Address: 0x00284f9d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53309
 * Status: analysis listing
 */

00284f9c <_ZN12SoundManager11getInstanceEv>:
  284f9c:	b570      	push	{r4, r5, r6, lr}
  284f9e:	4b0b      	ldr	r3, [pc, #44]	(284fcc <_ZN12SoundManager11getInstanceEv+0x30>)
  284fa0:	4a0b      	ldr	r2, [pc, #44]	(284fd0 <_ZN12SoundManager11getInstanceEv+0x34>)
  284fa2:	447b      	add	r3, pc
  284fa4:	589d      	ldr	r5, [r3, r2]
  284fa6:	682c      	ldr	r4, [r5, #0]
  284fa8:	2c00      	cmp	r4, #0
  284faa:	d001      	beq.n	284fb0 <_ZN12SoundManager11getInstanceEv+0x14>
  284fac:	1c20      	adds	r0, r4, #0
  284fae:	bd70      	pop	{r4, r5, r6, pc}
  284fb0:	4908      	ldr	r1, [pc, #32]	(284fd4 <_ZN12SoundManager11getInstanceEv+0x38>)
  284fb2:	20b9      	movs	r0, #185
  284fb4:	22c6      	movs	r2, #198
  284fb6:	1859      	adds	r1, r3, r1
  284fb8:	0052      	lsls	r2, r2, #1
  284fba:	2301      	movs	r3, #1
  284fbc:	0080      	lsls	r0, r0, #2
  284fbe:	f7fc faaf 	bl	281520 <_Z11CustomAllocjPKcii>
  284fc2:	1c04      	adds	r4, r0, #0
  284fc4:	f0ea feb0 	bl	36fd28 <_ZN12SoundManagerC1Ev>
  284fc8:	602c      	str	r4, [r5, #0]
  284fca:	e7ef      	b.n	284fac <_ZN12SoundManager11getInstanceEv+0x10>
  284fcc:	003eebe2 	.word	0x003eebe2
  284fd0:	000013fc 	.word	0x000013fc
  284fd4:	fff43a70 	.word	0xfff43a70
