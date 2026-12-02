/* _ZN12EventManager6detachEiP14IEventReceiver
 * EventManager::detach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67408
 * Address: 0x00370949  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67408
 * Status: analysis listing
 */

00370948 <_ZN12EventManager6detachEiP14IEventReceiver>:
  370948:	b570      	push	{r4, r5, r6, lr}
  37094a:	1c04      	adds	r4, r0, #0
  37094c:	2014      	movs	r0, #20
  37094e:	1c16      	adds	r6, r2, #0
  370950:	1c0d      	adds	r5, r1, #0
  370952:	f710 fea9 	bl	2816a8 <_Z11CustomAllocj>
  370956:	2300      	movs	r3, #0
  370958:	60c6      	str	r6, [r0, #12]
  37095a:	6085      	str	r5, [r0, #8]
  37095c:	7403      	strb	r3, [r0, #16]
  37095e:	6aa3      	ldr	r3, [r4, #40]
  370960:	1c22      	adds	r2, r4, #0
  370962:	3224      	adds	r2, #36
  370964:	6002      	str	r2, [r0, #0]
  370966:	6043      	str	r3, [r0, #4]
  370968:	6018      	str	r0, [r3, #0]
  37096a:	62a0      	str	r0, [r4, #40]
  37096c:	2001      	movs	r0, #1
  37096e:	bd70      	pop	{r4, r5, r6, pc}
