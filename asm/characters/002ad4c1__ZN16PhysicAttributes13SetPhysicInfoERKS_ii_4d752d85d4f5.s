/* _ZN16PhysicAttributes13SetPhysicInfoERKS_ii
 * PhysicAttributes::SetPhysicInfo(PhysicAttributes const&, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71922
 * Address: 0x002ad4c1  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71922
 * Status: analysis listing
 */

002ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>:
  2ad4c0:	b570      	push	{r4, r5, r6, lr}
  2ad4c2:	1c0d      	adds	r5, r1, #0
  2ad4c4:	21d0      	movs	r1, #208
  2ad4c6:	1c04      	adds	r4, r0, #0
  2ad4c8:	434a      	muls	r2, r1
  2ad4ca:	6b28      	ldr	r0, [r5, #48]
  2ad4cc:	4359      	muls	r1, r3
  2ad4ce:	1882      	adds	r2, r0, r2
  2ad4d0:	6b20      	ldr	r0, [r4, #48]
  2ad4d2:	6856      	ldr	r6, [r2, #4]
  2ad4d4:	1840      	adds	r0, r0, r1
  2ad4d6:	6046      	str	r6, [r0, #4]
  2ad4d8:	6896      	ldr	r6, [r2, #8]
  2ad4da:	6086      	str	r6, [r0, #8]
  2ad4dc:	68d6      	ldr	r6, [r2, #12]
  2ad4de:	60c6      	str	r6, [r0, #12]
  2ad4e0:	6b20      	ldr	r0, [r4, #48]
  2ad4e2:	6916      	ldr	r6, [r2, #16]
  2ad4e4:	1840      	adds	r0, r0, r1
  2ad4e6:	6106      	str	r6, [r0, #16]
  2ad4e8:	6956      	ldr	r6, [r2, #20]
  2ad4ea:	6146      	str	r6, [r0, #20]
  2ad4ec:	6996      	ldr	r6, [r2, #24]
  2ad4ee:	6186      	str	r6, [r0, #24]
  2ad4f0:	6b20      	ldr	r0, [r4, #48]
  2ad4f2:	69d6      	ldr	r6, [r2, #28]
  2ad4f4:	1840      	adds	r0, r0, r1
  2ad4f6:	61c6      	str	r6, [r0, #28]
  2ad4f8:	6a16      	ldr	r6, [r2, #32]
  2ad4fa:	6206      	str	r6, [r0, #32]
  2ad4fc:	6a56      	ldr	r6, [r2, #36]
  2ad4fe:	6246      	str	r6, [r0, #36]
  2ad500:	6b20      	ldr	r0, [r4, #48]
  2ad502:	8816      	ldrh	r6, [r2, #0]
  2ad504:	5246      	strh	r6, [r0, r1]
  2ad506:	6b20      	ldr	r0, [r4, #48]
  2ad508:	8856      	ldrh	r6, [r2, #2]
  2ad50a:	1840      	adds	r0, r0, r1
  2ad50c:	8046      	strh	r6, [r0, #2]
  2ad50e:	6b20      	ldr	r0, [r4, #48]
  2ad510:	6a96      	ldr	r6, [r2, #40]
  2ad512:	1840      	adds	r0, r0, r1
  2ad514:	6286      	str	r6, [r0, #40]
  2ad516:	6ad6      	ldr	r6, [r2, #44]
  2ad518:	62c6      	str	r6, [r0, #44]
  2ad51a:	6b16      	ldr	r6, [r2, #48]
  2ad51c:	6306      	str	r6, [r0, #48]
  2ad51e:	6b20      	ldr	r0, [r4, #48]
  2ad520:	2601      	movs	r6, #1
  2ad522:	1840      	adds	r0, r0, r1
  2ad524:	3034      	adds	r0, #52
  2ad526:	7006      	strb	r6, [r0, #0]
  2ad528:	6b20      	ldr	r0, [r4, #48]
  2ad52a:	6b96      	ldr	r6, [r2, #56]
  2ad52c:	1840      	adds	r0, r0, r1
  2ad52e:	6386      	str	r6, [r0, #56]
  2ad530:	6bd6      	ldr	r6, [r2, #60]
  2ad532:	63c6      	str	r6, [r0, #60]
  2ad534:	6c16      	ldr	r6, [r2, #64]
  2ad536:	6406      	str	r6, [r0, #64]
  2ad538:	6b20      	ldr	r0, [r4, #48]
  2ad53a:	2690      	movs	r6, #144
  2ad53c:	5996      	ldr	r6, [r2, r6]
  2ad53e:	1840      	adds	r0, r0, r1
  2ad540:	3090      	adds	r0, #144
  2ad542:	6006      	str	r6, [r0, #0]
  2ad544:	6b20      	ldr	r0, [r4, #48]
  2ad546:	2694      	movs	r6, #148
  2ad548:	5996      	ldr	r6, [r2, r6]
  2ad54a:	1840      	adds	r0, r0, r1
  2ad54c:	3094      	adds	r0, #148
  2ad54e:	6006      	str	r6, [r0, #0]
  2ad550:	6b20      	ldr	r0, [r4, #48]
  2ad552:	1841      	adds	r1, r0, r1
  2ad554:	2098      	movs	r0, #152
  2ad556:	5816      	ldr	r6, [r2, r0]
  2ad558:	500e      	str	r6, [r1, r0]
  2ad55a:	209c      	movs	r0, #156
  2ad55c:	5816      	ldr	r6, [r2, r0]
  2ad55e:	500e      	str	r6, [r1, r0]
  2ad560:	20a0      	movs	r0, #160
  2ad562:	5812      	ldr	r2, [r2, r0]
  2ad564:	500a      	str	r2, [r1, r0]
  2ad566:	1c19      	adds	r1, r3, #0
  2ad568:	1c20      	adds	r0, r4, #0
  2ad56a:	f7ff fe6b 	bl	2ad244 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi>
  2ad56e:	68eb      	ldr	r3, [r5, #12]
  2ad570:	60e3      	str	r3, [r4, #12]
  2ad572:	692b      	ldr	r3, [r5, #16]
  2ad574:	6123      	str	r3, [r4, #16]
  2ad576:	696b      	ldr	r3, [r5, #20]
  2ad578:	6163      	str	r3, [r4, #20]
  2ad57a:	69ab      	ldr	r3, [r5, #24]
  2ad57c:	61a3      	str	r3, [r4, #24]
  2ad57e:	69eb      	ldr	r3, [r5, #28]
  2ad580:	61e3      	str	r3, [r4, #28]
  2ad582:	bd70      	pop	{r4, r5, r6, pc}
