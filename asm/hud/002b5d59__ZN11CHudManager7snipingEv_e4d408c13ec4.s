/* _ZN11CHudManager7snipingEv
 * CHudManager::sniping()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51517
 * Address: 0x002b5d59  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51517
 * Status: analysis listing
 */

002b5d58 <_ZN11CHudManager7snipingEv>:
  2b5d58:	b570      	push	{r4, r5, r6, lr}
  2b5d5a:	1c04      	adds	r4, r0, #0
  2b5d5c:	6840      	ldr	r0, [r0, #4]
  2b5d5e:	4d10      	ldr	r5, [pc, #64]	(2b5da0 <_ZN11CHudManager7snipingEv+0x48>)
  2b5d60:	6803      	ldr	r3, [r0, #0]
  2b5d62:	447d      	add	r5, pc
  2b5d64:	689b      	ldr	r3, [r3, #8]
  2b5d66:	4798      	blx	r3
  2b5d68:	1c06      	adds	r6, r0, #0
  2b5d6a:	6860      	ldr	r0, [r4, #4]
  2b5d6c:	6803      	ldr	r3, [r0, #0]
  2b5d6e:	685b      	ldr	r3, [r3, #4]
  2b5d70:	4798      	blx	r3
  2b5d72:	4b0c      	ldr	r3, [pc, #48]	(2b5da4 <_ZN11CHudManager7snipingEv+0x4c>)
  2b5d74:	58eb      	ldr	r3, [r5, r3]
  2b5d76:	6818      	ldr	r0, [r3, #0]
  2b5d78:	6803      	ldr	r3, [r0, #0]
  2b5d7a:	6c9b      	ldr	r3, [r3, #72]
  2b5d7c:	4798      	blx	r3
  2b5d7e:	f00f fbd1 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2b5d82:	280f      	cmp	r0, #15
  2b5d84:	d008      	beq.n	2b5d98 <_ZN11CHudManager7snipingEv+0x40>
  2b5d86:	6963      	ldr	r3, [r4, #20]
  2b5d88:	6063      	str	r3, [r4, #4]
  2b5d8a:	2e00      	cmp	r6, #0
  2b5d8c:	d003      	beq.n	2b5d96 <_ZN11CHudManager7snipingEv+0x3e>
  2b5d8e:	6860      	ldr	r0, [r4, #4]
  2b5d90:	6803      	ldr	r3, [r0, #0]
  2b5d92:	681b      	ldr	r3, [r3, #0]
  2b5d94:	4798      	blx	r3
  2b5d96:	bd70      	pop	{r4, r5, r6, pc}
  2b5d98:	69a3      	ldr	r3, [r4, #24]
  2b5d9a:	6063      	str	r3, [r4, #4]
  2b5d9c:	e7f5      	b.n	2b5d8a <_ZN11CHudManager7snipingEv+0x32>
  2b5d9e:	46c0      	nop			(mov r8, r8)
  2b5da0:	003bde22 	.word	0x003bde22
  2b5da4:	00002844 	.word	0x00002844
