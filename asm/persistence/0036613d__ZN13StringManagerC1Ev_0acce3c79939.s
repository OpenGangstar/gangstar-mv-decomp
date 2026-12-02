/* _ZN13StringManagerC1Ev
 * StringManager::StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59621
 * Address: 0x0036613d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59621
 * Status: analysis listing
 */

0036613c <_ZN13StringManagerC1Ev>:
  36613c:	b510      	push	{r4, lr}
  36613e:	4b09      	ldr	r3, [pc, #36]	(366164 <_ZN13StringManagerC1Ev+0x28>)
  366140:	4a09      	ldr	r2, [pc, #36]	(366168 <_ZN13StringManagerC1Ev+0x2c>)
  366142:	1c04      	adds	r4, r0, #0
  366144:	447b      	add	r3, pc
  366146:	589a      	ldr	r2, [r3, r2]
  366148:	2301      	movs	r3, #1
  36614a:	425b      	negs	r3, r3
  36614c:	3208      	adds	r2, #8
  36614e:	6002      	str	r2, [r0, #0]
  366150:	22d0      	movs	r2, #208
  366152:	6043      	str	r3, [r0, #4]
  366154:	0052      	lsls	r2, r2, #1
  366156:	2100      	movs	r1, #0
  366158:	3008      	adds	r0, #8
  36615a:	f718 ebfe 	blx	27e958 <_stack+0x1fe958>
  36615e:	1c20      	adds	r0, r4, #0
  366160:	bd10      	pop	{r4, pc}
  366162:	46c0      	nop			(mov r8, r8)
  366164:	0030da40 	.word	0x0030da40
  366168:	00000864 	.word	0x00000864
