/* _ZN9MenuState4HideEv
 * MenuState::Hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71078
 * Address: 0x0035b129  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71078
 * Status: analysis listing
 */

0035b128 <_ZN9MenuState4HideEv>:
  35b128:	b5f0      	push	{r4, r5, r6, r7, lr}
  35b12a:	4657      	mov	r7, sl
  35b12c:	464e      	mov	r6, r9
  35b12e:	4645      	mov	r5, r8
  35b130:	b4e0      	push	{r5, r6, r7}
  35b132:	4682      	mov	sl, r0
  35b134:	f7fa fed2 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b138:	1c06      	adds	r6, r0, #0
  35b13a:	f7f9 fc57 	bl	3549ec <_ZNK11MenuManager15areAnimsEnabledEv>
  35b13e:	4c1d      	ldr	r4, [pc, #116]	(35b1b4 <_ZN9MenuState4HideEv+0x8c>)
  35b140:	2200      	movs	r2, #0
  35b142:	4691      	mov	r9, r2
  35b144:	447c      	add	r4, pc
  35b146:	2800      	cmp	r0, #0
  35b148:	d003      	beq.n	35b152 <_ZN9MenuState4HideEv+0x2a>
  35b14a:	4b1b      	ldr	r3, [pc, #108]	(35b1b8 <_ZN9MenuState4HideEv+0x90>)
  35b14c:	58e3      	ldr	r3, [r4, r3]
  35b14e:	781b      	ldrb	r3, [r3, #0]
  35b150:	4699      	mov	r9, r3
  35b152:	4652      	mov	r2, sl
  35b154:	6ed3      	ldr	r3, [r2, #108]
  35b156:	2b01      	cmp	r3, #1
  35b158:	d007      	beq.n	35b16a <_ZN9MenuState4HideEv+0x42>
  35b15a:	4652      	mov	r2, sl
  35b15c:	2300      	movs	r3, #0
  35b15e:	66d3      	str	r3, [r2, #108]
  35b160:	bc1c      	pop	{r2, r3, r4}
  35b162:	4690      	mov	r8, r2
  35b164:	4699      	mov	r9, r3
  35b166:	46a2      	mov	sl, r4
  35b168:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b16a:	23f4      	movs	r3, #244
  35b16c:	27f6      	movs	r7, #246
  35b16e:	005a      	lsls	r2, r3, #1
  35b170:	2400      	movs	r4, #0
  35b172:	007f      	lsls	r7, r7, #1
  35b174:	4690      	mov	r8, r2
  35b176:	e002      	b.n	35b17e <_ZN9MenuState4HideEv+0x56>
  35b178:	3401      	adds	r4, #1
  35b17a:	2c23      	cmp	r4, #35
  35b17c:	d0ed      	beq.n	35b15a <_ZN9MenuState4HideEv+0x32>
  35b17e:	59f3      	ldr	r3, [r6, r7]
  35b180:	42a3      	cmp	r3, r4
  35b182:	ddf9      	ble.n	35b178 <_ZN9MenuState4HideEv+0x50>
  35b184:	4642      	mov	r2, r8
  35b186:	58b3      	ldr	r3, [r6, r2]
  35b188:	00a2      	lsls	r2, r4, #2
  35b18a:	58d5      	ldr	r5, [r2, r3]
  35b18c:	2d00      	cmp	r5, #0
  35b18e:	d0f3      	beq.n	35b178 <_ZN9MenuState4HideEv+0x50>
  35b190:	1c28      	adds	r0, r5, #0
  35b192:	f002 ff43 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  35b196:	2800      	cmp	r0, #0
  35b198:	d0ee      	beq.n	35b178 <_ZN9MenuState4HideEv+0x50>
  35b19a:	682b      	ldr	r3, [r5, #0]
  35b19c:	1c28      	adds	r0, r5, #0
  35b19e:	681b      	ldr	r3, [r3, #0]
  35b1a0:	4798      	blx	r3
  35b1a2:	2800      	cmp	r0, #0
  35b1a4:	d0e8      	beq.n	35b178 <_ZN9MenuState4HideEv+0x50>
  35b1a6:	682b      	ldr	r3, [r5, #0]
  35b1a8:	1c28      	adds	r0, r5, #0
  35b1aa:	4649      	mov	r1, r9
  35b1ac:	689b      	ldr	r3, [r3, #8]
  35b1ae:	4798      	blx	r3
  35b1b0:	e7e2      	b.n	35b178 <_ZN9MenuState4HideEv+0x50>
  35b1b2:	46c0      	nop			(mov r8, r8)
  35b1b4:	00318a40 	.word	0x00318a40
  35b1b8:	00001338 	.word	0x00001338
