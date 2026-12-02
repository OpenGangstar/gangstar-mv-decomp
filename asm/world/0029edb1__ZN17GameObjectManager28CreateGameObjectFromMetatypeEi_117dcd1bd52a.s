/* _ZN17GameObjectManager28CreateGameObjectFromMetatypeEi
 * GameObjectManager::CreateGameObjectFromMetatype(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70259
 * Address: 0x0029edb1  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70259
 * Status: analysis listing
 */

0029edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>:
  29edb0:	b5f0      	push	{r4, r5, r6, r7, lr}
  29edb2:	4657      	mov	r7, sl
  29edb4:	4646      	mov	r6, r8
  29edb6:	b4c0      	push	{r6, r7}
  29edb8:	4c1e      	ldr	r4, [pc, #120]	(29ee34 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x84>)
  29edba:	4b1f      	ldr	r3, [pc, #124]	(29ee38 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x88>)
  29edbc:	4a1f      	ldr	r2, [pc, #124]	(29ee3c <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x8c>)
  29edbe:	44a5      	add	sp, r4
  29edc0:	4c1f      	ldr	r4, [pc, #124]	(29ee40 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x90>)
  29edc2:	446a      	add	r2, sp
  29edc4:	468a      	mov	sl, r1
  29edc6:	447c      	add	r4, pc
  29edc8:	58e5      	ldr	r5, [r4, r3]
  29edca:	0089      	lsls	r1, r1, #2
  29edcc:	ae01      	add	r6, sp, #4
  29edce:	682b      	ldr	r3, [r5, #0]
  29edd0:	1c07      	adds	r7, r0, #0
  29edd2:	6013      	str	r3, [r2, #0]
  29edd4:	ab05      	add	r3, sp, #20
  29edd6:	4698      	mov	r8, r3
  29edd8:	2382      	movs	r3, #130
  29edda:	00db      	lsls	r3, r3, #3
  29eddc:	58c3      	ldr	r3, [r0, r3]
  29edde:	585a      	ldr	r2, [r3, r1]
  29ede0:	4b18      	ldr	r3, [pc, #96]	(29ee44 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x94>)
  29ede2:	58c3      	ldr	r3, [r0, r3]
  29ede4:	4640      	mov	r0, r8
  29ede6:	585b      	ldr	r3, [r3, r1]
  29ede8:	2101      	movs	r1, #1
  29edea:	f0ca fae5 	bl	3693b8 <_ZN12BufferStreamC1EiiPv>
  29edee:	2200      	movs	r2, #0
  29edf0:	1c30      	adds	r0, r6, #0
  29edf2:	4641      	mov	r1, r8
  29edf4:	f0ca fdaa 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  29edf8:	1c31      	adds	r1, r6, #0
  29edfa:	1c38      	adds	r0, r7, #0
  29edfc:	f7ff fd30 	bl	29e860 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>
  29ee00:	4652      	mov	r2, sl
  29ee02:	2324      	movs	r3, #36
  29ee04:	54c2      	strb	r2, [r0, r3]
  29ee06:	4b10      	ldr	r3, [pc, #64]	(29ee48 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x98>)
  29ee08:	1c06      	adds	r6, r0, #0
  29ee0a:	4640      	mov	r0, r8
  29ee0c:	58e3      	ldr	r3, [r4, r3]
  29ee0e:	3308      	adds	r3, #8
  29ee10:	9301      	str	r3, [sp, #4]
  29ee12:	f0ca f97d 	bl	369110 <_ZN12BufferStreamD1Ev>
  29ee16:	4b09      	ldr	r3, [pc, #36]	(29ee3c <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x8c>)
  29ee18:	1c30      	adds	r0, r6, #0
  29ee1a:	446b      	add	r3, sp
  29ee1c:	681a      	ldr	r2, [r3, #0]
  29ee1e:	682b      	ldr	r3, [r5, #0]
  29ee20:	429a      	cmp	r2, r3
  29ee22:	d105      	bne.n	29ee30 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x80>
  29ee24:	4b09      	ldr	r3, [pc, #36]	(29ee4c <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0x9c>)
  29ee26:	449d      	add	sp, r3
  29ee28:	bc0c      	pop	{r2, r3}
  29ee2a:	4690      	mov	r8, r2
  29ee2c:	469a      	mov	sl, r3
  29ee2e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29ee30:	f7df ed0e 	blx	27e850 <_stack+0x1fe850>
  29ee34:	fffffbc4 	.word	0xfffffbc4
  29ee38:	00002ec8 	.word	0x00002ec8
  29ee3c:	00000434 	.word	0x00000434
  29ee40:	003d4dbe 	.word	0x003d4dbe
  29ee44:	0000040c 	.word	0x0000040c
  29ee48:	00002348 	.word	0x00002348
  29ee4c:	0000043c 	.word	0x0000043c
