/* _ZN9Character11meleeKickedEv
 * Character::meleeKicked()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52488
 * Address: 0x0030e181  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52488
 * Status: analysis listing
 */

0030e180 <_ZN9Character11meleeKickedEv>:
  30e180:	b570      	push	{r4, r5, r6, lr}
  30e182:	1c06      	adds	r6, r0, #0
  30e184:	b084      	sub	sp, #16
  30e186:	1c35      	adds	r5, r6, #0
  30e188:	f791 f860 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e18c:	352c      	adds	r5, #44
  30e18e:	234a      	movs	r3, #74
  30e190:	4c11      	ldr	r4, [pc, #68]	(30e1d8 <_ZN9Character11meleeKickedEv+0x58>)
  30e192:	1c29      	adds	r1, r5, #0
  30e194:	2267      	movs	r2, #103
  30e196:	9300      	str	r3, [sp, #0]
  30e198:	1c2b      	adds	r3, r5, #0
  30e19a:	f021 fe4d 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30e19e:	f791 f855 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e1a2:	1c29      	adds	r1, r5, #0
  30e1a4:	2267      	movs	r2, #103
  30e1a6:	447c      	add	r4, pc
  30e1a8:	f021 fe2a 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30e1ac:	2800      	cmp	r0, #0
  30e1ae:	dd10      	ble.n	30e1d2 <_ZN9Character11meleeKickedEv+0x52>
  30e1b0:	2101      	movs	r1, #1
  30e1b2:	9100      	str	r1, [sp, #0]
  30e1b4:	217d      	movs	r1, #125
  30e1b6:	9101      	str	r1, [sp, #4]
  30e1b8:	4908      	ldr	r1, [pc, #32]	(30e1dc <_ZN9Character11meleeKickedEv+0x5c>)
  30e1ba:	6832      	ldr	r2, [r6, #0]
  30e1bc:	23c4      	movs	r3, #196
  30e1be:	5861      	ldr	r1, [r4, r1]
  30e1c0:	005b      	lsls	r3, r3, #1
  30e1c2:	1c30      	adds	r0, r6, #0
  30e1c4:	9102      	str	r1, [sp, #8]
  30e1c6:	58d4      	ldr	r4, [r2, r3]
  30e1c8:	22fe      	movs	r2, #254
  30e1ca:	2167      	movs	r1, #103
  30e1cc:	0592      	lsls	r2, r2, #22
  30e1ce:	2300      	movs	r3, #0
  30e1d0:	47a0      	blx	r4
  30e1d2:	b004      	add	sp, #16
  30e1d4:	bd70      	pop	{r4, r5, r6, pc}
  30e1d6:	46c0      	nop			(mov r8, r8)
  30e1d8:	003659de 	.word	0x003659de
  30e1dc:	0000327c 	.word	0x0000327c
