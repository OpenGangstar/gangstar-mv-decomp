/* _ZN9Character12startDrivingEv
 * Character::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47594
 * Address: 0x00315905  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47594
 * Status: analysis listing
 */

00315904 <_ZN9Character12startDrivingEv>:
  315904:	b570      	push	{r4, r5, r6, lr}
  315906:	23ab      	movs	r3, #171
  315908:	00db      	lsls	r3, r3, #3
  31590a:	58c2      	ldr	r2, [r0, r3]
  31590c:	23ac      	movs	r3, #172
  31590e:	005b      	lsls	r3, r3, #1
  315910:	58d1      	ldr	r1, [r2, r3]
  315912:	b084      	sub	sp, #16
  315914:	1c04      	adds	r4, r0, #0
  315916:	2900      	cmp	r1, #0
  315918:	d002      	beq.n	315920 <_ZN9Character12startDrivingEv+0x1c>
  31591a:	6902      	ldr	r2, [r0, #16]
  31591c:	f7ff ffc8 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  315920:	4b31      	ldr	r3, [pc, #196]	(3159e8 <_ZN9Character12startDrivingEv+0xe4>)
  315922:	58e3      	ldr	r3, [r4, r3]
  315924:	075a      	lsls	r2, r3, #29
  315926:	d437      	bmi.n	315998 <_ZN9Character12startDrivingEv+0x94>
  315928:	1c20      	adds	r0, r4, #0
  31592a:	f7f6 fda1 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31592e:	2800      	cmp	r0, #0
  315930:	d132      	bne.n	315998 <_ZN9Character12startDrivingEv+0x94>
  315932:	23ab      	movs	r3, #171
  315934:	00db      	lsls	r3, r3, #3
  315936:	58e0      	ldr	r0, [r4, r3]
  315938:	f7f9 fff4 	bl	30f924 <_ZN7Vehicle10clearChaseEv>
  31593c:	25ab      	movs	r5, #171
  31593e:	00ed      	lsls	r5, r5, #3
  315940:	f789 fc84 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315944:	5962      	ldr	r2, [r4, r5]
  315946:	1c21      	adds	r1, r4, #0
  315948:	f01a fb1a 	bl	32ff80 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  31594c:	6821      	ldr	r1, [r4, #0]
  31594e:	2200      	movs	r2, #0
  315950:	23c4      	movs	r3, #196
  315952:	9200      	str	r2, [sp, #0]
  315954:	9201      	str	r2, [sp, #4]
  315956:	9202      	str	r2, [sp, #8]
  315958:	005b      	lsls	r3, r3, #1
  31595a:	22fe      	movs	r2, #254
  31595c:	58ce      	ldr	r6, [r1, r3]
  31595e:	0592      	lsls	r2, r2, #22
  315960:	219f      	movs	r1, #159
  315962:	2300      	movs	r3, #0
  315964:	1c20      	adds	r0, r4, #0
  315966:	47b0      	blx	r6
  315968:	4a1f      	ldr	r2, [pc, #124]	(3159e8 <_ZN9Character12startDrivingEv+0xe4>)
  31596a:	2380      	movs	r3, #128
  31596c:	00db      	lsls	r3, r3, #3
  31596e:	58a1      	ldr	r1, [r4, r2]
  315970:	5960      	ldr	r0, [r4, r5]
  315972:	430b      	orrs	r3, r1
  315974:	50a3      	str	r3, [r4, r2]
  315976:	6802      	ldr	r2, [r0, #0]
  315978:	239a      	movs	r3, #154
  31597a:	005b      	lsls	r3, r3, #1
  31597c:	58d3      	ldr	r3, [r2, r3]
  31597e:	4798      	blx	r3
  315980:	2800      	cmp	r0, #0
  315982:	d11e      	bne.n	3159c2 <_ZN9Character12startDrivingEv+0xbe>
  315984:	4b19      	ldr	r3, [pc, #100]	(3159ec <_ZN9Character12startDrivingEv+0xe8>)
  315986:	58e2      	ldr	r2, [r4, r3]
  315988:	2a00      	cmp	r2, #0
  31598a:	d003      	beq.n	315994 <_ZN9Character12startDrivingEv+0x90>
  31598c:	238a      	movs	r3, #138
  31598e:	005b      	lsls	r3, r3, #1
  315990:	2100      	movs	r1, #0
  315992:	50d1      	str	r1, [r2, r3]
  315994:	b004      	add	sp, #16
  315996:	bd70      	pop	{r4, r5, r6, pc}
  315998:	23ab      	movs	r3, #171
  31599a:	00db      	lsls	r3, r3, #3
  31599c:	58e1      	ldr	r1, [r4, r3]
  31599e:	23a8      	movs	r3, #168
  3159a0:	009b      	lsls	r3, r3, #2
  3159a2:	58ca      	ldr	r2, [r1, r3]
  3159a4:	23c0      	movs	r3, #192
  3159a6:	005b      	lsls	r3, r3, #1
  3159a8:	58c8      	ldr	r0, [r1, r3]
  3159aa:	0083      	lsls	r3, r0, #2
  3159ac:	d402      	bmi.n	3159b4 <_ZN9Character12startDrivingEv+0xb0>
  3159ae:	23a7      	movs	r3, #167
  3159b0:	009b      	lsls	r3, r3, #2
  3159b2:	50ca      	str	r2, [r1, r3]
  3159b4:	2280      	movs	r2, #128
  3159b6:	23c0      	movs	r3, #192
  3159b8:	0152      	lsls	r2, r2, #5
  3159ba:	005b      	lsls	r3, r3, #1
  3159bc:	4302      	orrs	r2, r0
  3159be:	50ca      	str	r2, [r1, r3]
  3159c0:	e7bc      	b.n	31593c <_ZN9Character12startDrivingEv+0x38>
  3159c2:	6920      	ldr	r0, [r4, #16]
  3159c4:	2100      	movs	r1, #0
  3159c6:	6803      	ldr	r3, [r0, #0]
  3159c8:	6c9b      	ldr	r3, [r3, #72]
  3159ca:	4798      	blx	r3
  3159cc:	6962      	ldr	r2, [r4, #20]
  3159ce:	2a00      	cmp	r2, #0
  3159d0:	d0d8      	beq.n	315984 <_ZN9Character12startDrivingEv+0x80>
  3159d2:	238e      	movs	r3, #142
  3159d4:	005b      	lsls	r3, r3, #1
  3159d6:	58d3      	ldr	r3, [r2, r3]
  3159d8:	07da      	lsls	r2, r3, #31
  3159da:	d5d3      	bpl.n	315984 <_ZN9Character12startDrivingEv+0x80>
  3159dc:	2326      	movs	r3, #38
  3159de:	5960      	ldr	r0, [r4, r5]
  3159e0:	5ce1      	ldrb	r1, [r4, r3]
  3159e2:	f78c f975 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  3159e6:	e7cd      	b.n	315984 <_ZN9Character12startDrivingEv+0x80>
  3159e8:	00000584 	.word	0x00000584
  3159ec:	000004e4 	.word	0x000004e4
