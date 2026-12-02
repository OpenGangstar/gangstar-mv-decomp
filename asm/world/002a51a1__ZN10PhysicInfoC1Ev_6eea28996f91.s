/* _ZN10PhysicInfoC1Ev
 * PhysicInfo::PhysicInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63313
 * Address: 0x002a51a1  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63313
 * Status: analysis listing
 */

002a51a0 <_ZN10PhysicInfoC1Ev>:
  2a51a0:	b510      	push	{r4, lr}
  2a51a2:	2300      	movs	r3, #0
  2a51a4:	2298      	movs	r2, #152
  2a51a6:	5083      	str	r3, [r0, r2]
  2a51a8:	229c      	movs	r2, #156
  2a51aa:	5083      	str	r3, [r0, r2]
  2a51ac:	22a0      	movs	r2, #160
  2a51ae:	5083      	str	r3, [r0, r2]
  2a51b0:	22a4      	movs	r2, #164
  2a51b2:	5083      	str	r3, [r0, r2]
  2a51b4:	22a8      	movs	r2, #168
  2a51b6:	5083      	str	r3, [r0, r2]
  2a51b8:	22ac      	movs	r2, #172
  2a51ba:	5083      	str	r3, [r0, r2]
  2a51bc:	22b0      	movs	r2, #176
  2a51be:	5083      	str	r3, [r0, r2]
  2a51c0:	22b4      	movs	r2, #180
  2a51c2:	5083      	str	r3, [r0, r2]
  2a51c4:	22b8      	movs	r2, #184
  2a51c6:	5083      	str	r3, [r0, r2]
  2a51c8:	22bc      	movs	r2, #188
  2a51ca:	5083      	str	r3, [r0, r2]
  2a51cc:	22c0      	movs	r2, #192
  2a51ce:	5083      	str	r3, [r0, r2]
  2a51d0:	22c4      	movs	r2, #196
  2a51d2:	5083      	str	r3, [r0, r2]
  2a51d4:	4a11      	ldr	r2, [pc, #68]	(2a521c <_ZN10PhysicInfoC1Ev+0x7c>)
  2a51d6:	6043      	str	r3, [r0, #4]
  2a51d8:	6083      	str	r3, [r0, #8]
  2a51da:	60c3      	str	r3, [r0, #12]
  2a51dc:	6103      	str	r3, [r0, #16]
  2a51de:	6143      	str	r3, [r0, #20]
  2a51e0:	6183      	str	r3, [r0, #24]
  2a51e2:	61c3      	str	r3, [r0, #28]
  2a51e4:	6203      	str	r3, [r0, #32]
  2a51e6:	6243      	str	r3, [r0, #36]
  2a51e8:	6283      	str	r3, [r0, #40]
  2a51ea:	62c3      	str	r3, [r0, #44]
  2a51ec:	6303      	str	r3, [r0, #48]
  2a51ee:	6383      	str	r3, [r0, #56]
  2a51f0:	63c3      	str	r3, [r0, #60]
  2a51f2:	6443      	str	r3, [r0, #68]
  2a51f4:	6483      	str	r3, [r0, #72]
  2a51f6:	64c3      	str	r3, [r0, #76]
  2a51f8:	23cc      	movs	r3, #204
  2a51fa:	50c2      	str	r2, [r0, r3]
  2a51fc:	4b08      	ldr	r3, [pc, #32]	(2a5220 <_ZN10PhysicInfoC1Ev+0x80>)
  2a51fe:	1c04      	adds	r4, r0, #0
  2a5200:	2100      	movs	r1, #0
  2a5202:	6403      	str	r3, [r0, #64]
  2a5204:	2300      	movs	r3, #0
  2a5206:	18e2      	adds	r2, r4, r3
  2a5208:	3304      	adds	r3, #4
  2a520a:	65d1      	str	r1, [r2, #92]
  2a520c:	2b30      	cmp	r3, #48
  2a520e:	d1fa      	bne.n	2a5206 <_ZN10PhysicInfoC1Ev+0x66>
  2a5210:	1c20      	adds	r0, r4, #0
  2a5212:	2100      	movs	r1, #0
  2a5214:	f7ff ff58 	bl	2a50c8 <_ZN10PhysicInfo5ResetEP7b2World>
  2a5218:	1c20      	adds	r0, r4, #0
  2a521a:	bd10      	pop	{r4, pc}
  2a521c:	c97423f0 	.word	0xc97423f0
  2a5220:	497423f0 	.word	0x497423f0
