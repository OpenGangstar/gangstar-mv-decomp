/* _ZN9MenuState7OnEventERN8RenderFX5EventE
 * MenuState::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48035
 * Address: 0x0035c08d  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48035
 * Status: analysis listing
 */

0035c08c <_ZN9MenuState7OnEventERN8RenderFX5EventE>:
  35c08c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35c08e:	465f      	mov	r7, fp
  35c090:	4656      	mov	r6, sl
  35c092:	464d      	mov	r5, r9
  35c094:	4644      	mov	r4, r8
  35c096:	b4f0      	push	{r4, r5, r6, r7}
  35c098:	1c0f      	adds	r7, r1, #0
  35c09a:	6e01      	ldr	r1, [r0, #96]
  35c09c:	b083      	sub	sp, #12
  35c09e:	4682      	mov	sl, r0
  35c0a0:	4689      	mov	r9, r1
  35c0a2:	f7f9 ff1b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35c0a6:	4c32      	ldr	r4, [pc, #200]	(35c170 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0xe4>)
  35c0a8:	68bb      	ldr	r3, [r7, #8]
  35c0aa:	1c06      	adds	r6, r0, #0
  35c0ac:	447c      	add	r4, pc
  35c0ae:	2b08      	cmp	r3, #8
  35c0b0:	d049      	beq.n	35c146 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0xba>
  35c0b2:	2100      	movs	r1, #0
  35c0b4:	9101      	str	r1, [sp, #4]
  35c0b6:	464a      	mov	r2, r9
  35c0b8:	2a00      	cmp	r2, #0
  35c0ba:	dd25      	ble.n	35c108 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x7c>
  35c0bc:	2324      	movs	r3, #36
  35c0be:	5cfb      	ldrb	r3, [r7, r3]
  35c0c0:	2b00      	cmp	r3, #0
  35c0c2:	d12a      	bne.n	35c11a <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x8e>
  35c0c4:	23f6      	movs	r3, #246
  35c0c6:	22f4      	movs	r2, #244
  35c0c8:	0059      	lsls	r1, r3, #1
  35c0ca:	0053      	lsls	r3, r2, #1
  35c0cc:	2400      	movs	r4, #0
  35c0ce:	4688      	mov	r8, r1
  35c0d0:	469b      	mov	fp, r3
  35c0d2:	e003      	b.n	35c0dc <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x50>
  35c0d4:	2224      	movs	r2, #36
  35c0d6:	5cbb      	ldrb	r3, [r7, r2]
  35c0d8:	2b00      	cmp	r3, #0
  35c0da:	d11e      	bne.n	35c11a <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x8e>
  35c0dc:	4651      	mov	r1, sl
  35c0de:	6dcb      	ldr	r3, [r1, #92]
  35c0e0:	00a2      	lsls	r2, r4, #2
  35c0e2:	58d3      	ldr	r3, [r2, r3]
  35c0e4:	2b00      	cmp	r3, #0
  35c0e6:	db22      	blt.n	35c12e <_ZN9MenuState7OnEventERN8RenderFX5EventE+0xa2>
  35c0e8:	4641      	mov	r1, r8
  35c0ea:	5872      	ldr	r2, [r6, r1]
  35c0ec:	4293      	cmp	r3, r2
  35c0ee:	da1e      	bge.n	35c12e <_ZN9MenuState7OnEventERN8RenderFX5EventE+0xa2>
  35c0f0:	4659      	mov	r1, fp
  35c0f2:	5872      	ldr	r2, [r6, r1]
  35c0f4:	009b      	lsls	r3, r3, #2
  35c0f6:	589d      	ldr	r5, [r3, r2]
  35c0f8:	1c28      	adds	r0, r5, #0
  35c0fa:	f001 ff8f 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  35c0fe:	2800      	cmp	r0, #0
  35c100:	d11b      	bne.n	35c13a <_ZN9MenuState7OnEventERN8RenderFX5EventE+0xae>
  35c102:	3401      	adds	r4, #1
  35c104:	454c      	cmp	r4, r9
  35c106:	dbe5      	blt.n	35c0d4 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x48>
  35c108:	2324      	movs	r3, #36
  35c10a:	5cfa      	ldrb	r2, [r7, r3]
  35c10c:	2a00      	cmp	r2, #0
  35c10e:	d104      	bne.n	35c11a <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x8e>
  35c110:	9a01      	ldr	r2, [sp, #4]
  35c112:	2a00      	cmp	r2, #0
  35c114:	d004      	beq.n	35c120 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x94>
  35c116:	2201      	movs	r2, #1
  35c118:	54fa      	strb	r2, [r7, r3]
  35c11a:	1c30      	adds	r0, r6, #0
  35c11c:	f7f8 fc38 	bl	354990 <_ZN11MenuManager13consumeCursorEv>
  35c120:	b003      	add	sp, #12
  35c122:	bc3c      	pop	{r2, r3, r4, r5}
  35c124:	4690      	mov	r8, r2
  35c126:	4699      	mov	r9, r3
  35c128:	46a2      	mov	sl, r4
  35c12a:	46ab      	mov	fp, r5
  35c12c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35c12e:	2500      	movs	r5, #0
  35c130:	1c28      	adds	r0, r5, #0
  35c132:	f001 ff73 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  35c136:	2800      	cmp	r0, #0
  35c138:	d0e3      	beq.n	35c102 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x76>
  35c13a:	682b      	ldr	r3, [r5, #0]
  35c13c:	1c28      	adds	r0, r5, #0
  35c13e:	1c39      	adds	r1, r7, #0
  35c140:	695b      	ldr	r3, [r3, #20]
  35c142:	4798      	blx	r3
  35c144:	e7dd      	b.n	35c102 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x76>
  35c146:	687d      	ldr	r5, [r7, #4]
  35c148:	490a      	ldr	r1, [pc, #40]	(35c174 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0xe8>)
  35c14a:	1c28      	adds	r0, r5, #0
  35c14c:	1861      	adds	r1, r4, r1
  35c14e:	f722 ef5e 	blx	27f00c <_stack+0x1ff00c>
  35c152:	4285      	cmp	r5, r0
  35c154:	d1ad      	bne.n	35c0b2 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x26>
  35c156:	4652      	mov	r2, sl
  35c158:	1c38      	adds	r0, r7, #0
  35c15a:	6854      	ldr	r4, [r2, #4]
  35c15c:	f7ff ff30 	bl	35bfc0 <_ZN8RenderFX5Event16GetCharacterPathEv>
  35c160:	2200      	movs	r2, #0
  35c162:	1c01      	adds	r1, r0, #0
  35c164:	1c20      	adds	r0, r4, #0
  35c166:	f057 fdb9 	bl	3b3cdc <_ZN8RenderFX8SetFocusEPKci>
  35c16a:	2301      	movs	r3, #1
  35c16c:	9301      	str	r3, [sp, #4]
  35c16e:	e7a2      	b.n	35c0b6 <_ZN9MenuState7OnEventERN8RenderFX5EventE+0x2a>
  35c170:	00317ad8 	.word	0x00317ad8
  35c174:	fff4feec 	.word	0xfff4feec
