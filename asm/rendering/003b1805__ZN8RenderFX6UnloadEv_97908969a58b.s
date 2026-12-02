/* _ZN8RenderFX6UnloadEv
 * RenderFX::Unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65871
 * Address: 0x003b1805  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65871
 * Status: analysis listing
 */

003b1804 <_ZN8RenderFX6UnloadEv>:
  3b1804:	b570      	push	{r4, r5, r6, lr}
  3b1806:	4b17      	ldr	r3, [pc, #92]	(3b1864 <_ZN8RenderFX6UnloadEv+0x60>)
  3b1808:	4a17      	ldr	r2, [pc, #92]	(3b1868 <_ZN8RenderFX6UnloadEv+0x64>)
  3b180a:	1c05      	adds	r5, r0, #0
  3b180c:	447b      	add	r3, pc
  3b180e:	589b      	ldr	r3, [r3, r2]
  3b1810:	6818      	ldr	r0, [r3, #0]
  3b1812:	2800      	cmp	r0, #0
  3b1814:	d003      	beq.n	3b181e <_ZN8RenderFX6UnloadEv+0x1a>
  3b1816:	6802      	ldr	r2, [r0, #0]
  3b1818:	23a4      	movs	r3, #164
  3b181a:	58d3      	ldr	r3, [r2, r3]
  3b181c:	4798      	blx	r3
  3b181e:	2400      	movs	r4, #0
  3b1820:	00a0      	lsls	r0, r4, #2
  3b1822:	1900      	adds	r0, r0, r4
  3b1824:	00c0      	lsls	r0, r0, #3
  3b1826:	3058      	adds	r0, #88
  3b1828:	1828      	adds	r0, r5, r0
  3b182a:	3401      	adds	r4, #1
  3b182c:	f7ff fb8e 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b1830:	2c04      	cmp	r4, #4
  3b1832:	d1f5      	bne.n	3b1820 <_ZN8RenderFX6UnloadEv+0x1c>
  3b1834:	1c28      	adds	r0, r5, #0
  3b1836:	303c      	adds	r0, #60
  3b1838:	2100      	movs	r1, #0
  3b183a:	f7c9 feeb 	bl	37b614 <_ZN7gameswf9smart_ptrINS_4rootEE7set_refEPS1_>
  3b183e:	1c28      	adds	r0, r5, #0
  3b1840:	3038      	adds	r0, #56
  3b1842:	2100      	movs	r1, #0
  3b1844:	f7ff fcb6 	bl	3b11b4 <_ZN7gameswf9smart_ptrINS_6playerEE7set_refEPS1_>
  3b1848:	1c28      	adds	r0, r5, #0
  3b184a:	3044      	adds	r0, #68
  3b184c:	2100      	movs	r1, #0
  3b184e:	f7c5 fb49 	bl	376ee4 <_ZN7gameswf9tu_string6resizeEi>
  3b1852:	6d6a      	ldr	r2, [r5, #84]
  3b1854:	4b05      	ldr	r3, [pc, #20]	(3b186c <_ZN8RenderFX6UnloadEv+0x68>)
  3b1856:	1c28      	adds	r0, r5, #0
  3b1858:	2100      	movs	r1, #0
  3b185a:	4313      	orrs	r3, r2
  3b185c:	656b      	str	r3, [r5, #84]
  3b185e:	f7ff f959 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b1862:	bd70      	pop	{r4, r5, r6, pc}
  3b1864:	002c2378 	.word	0x002c2378
  3b1868:	000029f0 	.word	0x000029f0
  3b186c:	00ffffff 	.word	0x00ffffff
