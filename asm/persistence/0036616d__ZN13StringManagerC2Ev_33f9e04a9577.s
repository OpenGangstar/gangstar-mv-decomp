/* _ZN13StringManagerC2Ev
 * StringManager::StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54813
 * Address: 0x0036616d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54813
 * Status: analysis listing
 */

0036616c <_ZN13StringManagerC2Ev>:
  36616c:	b510      	push	{r4, lr}
  36616e:	4b09      	ldr	r3, [pc, #36]	(366194 <_ZN13StringManagerC2Ev+0x28>)
  366170:	4a09      	ldr	r2, [pc, #36]	(366198 <_ZN13StringManagerC2Ev+0x2c>)
  366172:	1c04      	adds	r4, r0, #0
  366174:	447b      	add	r3, pc
  366176:	589a      	ldr	r2, [r3, r2]
  366178:	2301      	movs	r3, #1
  36617a:	425b      	negs	r3, r3
  36617c:	3208      	adds	r2, #8
  36617e:	6002      	str	r2, [r0, #0]
  366180:	22d0      	movs	r2, #208
  366182:	6043      	str	r3, [r0, #4]
  366184:	0052      	lsls	r2, r2, #1
  366186:	2100      	movs	r1, #0
  366188:	3008      	adds	r0, #8
  36618a:	f718 ebe6 	blx	27e958 <_stack+0x1fe958>
  36618e:	1c20      	adds	r0, r4, #0
  366190:	bd10      	pop	{r4, pc}
  366192:	46c0      	nop			(mov r8, r8)
  366194:	0030da10 	.word	0x0030da10
  366198:	00000864 	.word	0x00000864
