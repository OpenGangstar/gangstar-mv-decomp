/* _ZN11MenuManager11getInstanceEv
 * MenuManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49666
 * Address: 0x00355edd  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49666
 * Status: analysis listing
 */

00355edc <_ZN11MenuManager11getInstanceEv>:
  355edc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  355ede:	4c10      	ldr	r4, [pc, #64]	(355f20 <_ZN11MenuManager11getInstanceEv+0x44>)
  355ee0:	4d10      	ldr	r5, [pc, #64]	(355f24 <_ZN11MenuManager11getInstanceEv+0x48>)
  355ee2:	447c      	add	r4, pc
  355ee4:	1966      	adds	r6, r4, r5
  355ee6:	6ab3      	ldr	r3, [r6, #40]
  355ee8:	07da      	lsls	r2, r3, #31
  355eea:	d503      	bpl.n	355ef4 <_ZN11MenuManager11getInstanceEv+0x18>
  355eec:	1964      	adds	r4, r4, r5
  355eee:	1c20      	adds	r0, r4, #0
  355ef0:	302c      	adds	r0, #44
  355ef2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  355ef4:	1c37      	adds	r7, r6, #0
  355ef6:	3728      	adds	r7, #40
  355ef8:	1c38      	adds	r0, r7, #0
  355efa:	f728 ee8a 	blx	27ec10 <_stack+0x1fec10>
  355efe:	2800      	cmp	r0, #0
  355f00:	d0f4      	beq.n	355eec <_ZN11MenuManager11getInstanceEv+0x10>
  355f02:	362c      	adds	r6, #44
  355f04:	1c30      	adds	r0, r6, #0
  355f06:	f7ff ff5d 	bl	355dc4 <_ZN11MenuManagerC1Ev>
  355f0a:	1c38      	adds	r0, r7, #0
  355f0c:	f728 efa0 	blx	27ee50 <_stack+0x1fee50>
  355f10:	4b05      	ldr	r3, [pc, #20]	(355f28 <_ZN11MenuManager11getInstanceEv+0x4c>)
  355f12:	1c30      	adds	r0, r6, #0
  355f14:	58e1      	ldr	r1, [r4, r3]
  355f16:	4b05      	ldr	r3, [pc, #20]	(355f2c <_ZN11MenuManager11getInstanceEv+0x50>)
  355f18:	58e2      	ldr	r2, [r4, r3]
  355f1a:	f728 ec94 	blx	27e844 <_stack+0x1fe844>
  355f1e:	e7e5      	b.n	355eec <_ZN11MenuManager11getInstanceEv+0x10>
  355f20:	0031dca2 	.word	0x0031dca2
  355f24:	00434bb4 	.word	0x00434bb4
  355f28:	00000928 	.word	0x00000928
  355f2c:	00001220 	.word	0x00001220
