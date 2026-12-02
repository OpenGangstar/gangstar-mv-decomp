/* _ZN15TouchScreenBase12ConvertCoordER7Point2DIsE
 * TouchScreenBase::ConvertCoord(Point2D<short>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66038
 * Address: 0x00367a79  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66038
 * Status: analysis listing
 */

00367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>:
  367a78:	b570      	push	{r4, r5, r6, lr}
  367a7a:	1c04      	adds	r4, r0, #0
  367a7c:	f71a fcce 	bl	28241c <_Z14GetVideoDriverv>
  367a80:	25cc      	movs	r5, #204
  367a82:	23c8      	movs	r3, #200
  367a84:	5942      	ldr	r2, [r0, r5]
  367a86:	58c3      	ldr	r3, [r0, r3]
  367a88:	1ad3      	subs	r3, r2, r3
  367a8a:	109b      	asrs	r3, r3, #2
  367a8c:	2b01      	cmp	r3, #1
  367a8e:	d900      	bls.n	367a92 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x1a>
  367a90:	bd70      	pop	{r4, r5, r6, pc}
  367a92:	239a      	movs	r3, #154
  367a94:	005b      	lsls	r3, r3, #1
  367a96:	58c3      	ldr	r3, [r0, r3]
  367a98:	2b02      	cmp	r3, #2
  367a9a:	d014      	beq.n	367ac6 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x4e>
  367a9c:	2b03      	cmp	r3, #3
  367a9e:	d02e      	beq.n	367afe <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x86>
  367aa0:	2b01      	cmp	r3, #1
  367aa2:	d1f5      	bne.n	367a90 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x18>
  367aa4:	88a6      	ldrh	r6, [r4, #4]
  367aa6:	f71a fcaf 	bl	282408 <_ZN11Application11GetInstanceEv>
  367aaa:	4b1d      	ldr	r3, [pc, #116]	(367b20 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0xa8>)
  367aac:	58c3      	ldr	r3, [r0, r3]
  367aae:	691b      	ldr	r3, [r3, #16]
  367ab0:	595b      	ldr	r3, [r3, r5]
  367ab2:	3b04      	subs	r3, #4
  367ab4:	681b      	ldr	r3, [r3, #0]
  367ab6:	69da      	ldr	r2, [r3, #28]
  367ab8:	695b      	ldr	r3, [r3, #20]
  367aba:	1ad3      	subs	r3, r2, r3
  367abc:	88e2      	ldrh	r2, [r4, #6]
  367abe:	80e6      	strh	r6, [r4, #6]
  367ac0:	1a9b      	subs	r3, r3, r2
  367ac2:	80a3      	strh	r3, [r4, #4]
  367ac4:	e7e4      	b.n	367a90 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x18>
  367ac6:	f71a fc9f 	bl	282408 <_ZN11Application11GetInstanceEv>
  367aca:	4e15      	ldr	r6, [pc, #84]	(367b20 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0xa8>)
  367acc:	5983      	ldr	r3, [r0, r6]
  367ace:	691b      	ldr	r3, [r3, #16]
  367ad0:	595b      	ldr	r3, [r3, r5]
  367ad2:	3b04      	subs	r3, #4
  367ad4:	681b      	ldr	r3, [r3, #0]
  367ad6:	69da      	ldr	r2, [r3, #28]
  367ad8:	695b      	ldr	r3, [r3, #20]
  367ada:	1ad3      	subs	r3, r2, r3
  367adc:	88a2      	ldrh	r2, [r4, #4]
  367ade:	1a9b      	subs	r3, r3, r2
  367ae0:	80a3      	strh	r3, [r4, #4]
  367ae2:	f71a fc91 	bl	282408 <_ZN11Application11GetInstanceEv>
  367ae6:	5983      	ldr	r3, [r0, r6]
  367ae8:	691b      	ldr	r3, [r3, #16]
  367aea:	595b      	ldr	r3, [r3, r5]
  367aec:	3b04      	subs	r3, #4
  367aee:	681b      	ldr	r3, [r3, #0]
  367af0:	6a1a      	ldr	r2, [r3, #32]
  367af2:	699b      	ldr	r3, [r3, #24]
  367af4:	1ad3      	subs	r3, r2, r3
  367af6:	88e2      	ldrh	r2, [r4, #6]
  367af8:	1a9b      	subs	r3, r3, r2
  367afa:	80e3      	strh	r3, [r4, #6]
  367afc:	e7c8      	b.n	367a90 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x18>
  367afe:	88e3      	ldrh	r3, [r4, #6]
  367b00:	88a6      	ldrh	r6, [r4, #4]
  367b02:	80a3      	strh	r3, [r4, #4]
  367b04:	f71a fc80 	bl	282408 <_ZN11Application11GetInstanceEv>
  367b08:	4b05      	ldr	r3, [pc, #20]	(367b20 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0xa8>)
  367b0a:	58c3      	ldr	r3, [r0, r3]
  367b0c:	691b      	ldr	r3, [r3, #16]
  367b0e:	595b      	ldr	r3, [r3, r5]
  367b10:	3b04      	subs	r3, #4
  367b12:	681b      	ldr	r3, [r3, #0]
  367b14:	6a1a      	ldr	r2, [r3, #32]
  367b16:	699b      	ldr	r3, [r3, #24]
  367b18:	1ad3      	subs	r3, r2, r3
  367b1a:	1b9e      	subs	r6, r3, r6
  367b1c:	80e6      	strh	r6, [r4, #6]
  367b1e:	e7b7      	b.n	367a90 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE+0x18>
  367b20:	000179bc 	.word	0x000179bc
