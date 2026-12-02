/* _ZN18GSInterruptLoading4drawEPK12StateMachine
 * GSInterruptLoading::draw(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48251
 * Address: 0x0029aa21  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48251
 * Status: analysis listing
 */

0029aa20 <_ZN18GSInterruptLoading4drawEPK12StateMachine>:
  29aa20:	b530      	push	{r4, r5, lr}
  29aa22:	b085      	sub	sp, #20
  29aa24:	1c05      	adds	r5, r0, #0
  29aa26:	f7e7 fcef 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aa2a:	4b4c      	ldr	r3, [pc, #304]	(29ab5c <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x13c>)
  29aa2c:	4c4c      	ldr	r4, [pc, #304]	(29ab60 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x140>)
  29aa2e:	58c3      	ldr	r3, [r0, r3]
  29aa30:	447c      	add	r4, pc
  29aa32:	6918      	ldr	r0, [r3, #16]
  29aa34:	6803      	ldr	r3, [r0, #0]
  29aa36:	695b      	ldr	r3, [r3, #20]
  29aa38:	4798      	blx	r3
  29aa3a:	4b4a      	ldr	r3, [pc, #296]	(29ab64 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x144>)
  29aa3c:	2100      	movs	r1, #0
  29aa3e:	2200      	movs	r2, #0
  29aa40:	58e3      	ldr	r3, [r4, r3]
  29aa42:	6818      	ldr	r0, [r3, #0]
  29aa44:	2300      	movs	r3, #0
  29aa46:	9300      	str	r3, [sp, #0]
  29aa48:	f0c9 febc 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29aa4c:	f7e7 fcdc 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aa50:	4b45      	ldr	r3, [pc, #276]	(29ab68 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x148>)
  29aa52:	58c3      	ldr	r3, [r0, r3]
  29aa54:	685b      	ldr	r3, [r3, #4]
  29aa56:	2b07      	cmp	r3, #7
  29aa58:	d80f      	bhi.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29aa5a:	4a44      	ldr	r2, [pc, #272]	(29ab6c <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x14c>)
  29aa5c:	009b      	lsls	r3, r3, #2
  29aa5e:	18a2      	adds	r2, r4, r2
  29aa60:	58d3      	ldr	r3, [r2, r3]
  29aa62:	189a      	adds	r2, r3, r2
  29aa64:	4697      	mov	pc, r2
  29aa66:	4b42      	ldr	r3, [pc, #264]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29aa68:	210e      	movs	r1, #14
  29aa6a:	220a      	movs	r2, #10
  29aa6c:	58e3      	ldr	r3, [r4, r3]
  29aa6e:	6818      	ldr	r0, [r3, #0]
  29aa70:	2300      	movs	r3, #0
  29aa72:	9300      	str	r3, [sp, #0]
  29aa74:	230a      	movs	r3, #10
  29aa76:	f0c9 fea5 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29aa7a:	f7e7 fcc5 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aa7e:	4b37      	ldr	r3, [pc, #220]	(29ab5c <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x13c>)
  29aa80:	58c3      	ldr	r3, [r0, r3]
  29aa82:	6918      	ldr	r0, [r3, #16]
  29aa84:	6803      	ldr	r3, [r0, #0]
  29aa86:	699b      	ldr	r3, [r3, #24]
  29aa88:	4798      	blx	r3
  29aa8a:	68eb      	ldr	r3, [r5, #12]
  29aa8c:	2b05      	cmp	r3, #5
  29aa8e:	dc21      	bgt.n	29aad4 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0xb4>
  29aa90:	68a8      	ldr	r0, [r5, #8]
  29aa92:	6803      	ldr	r3, [r0, #0]
  29aa94:	68db      	ldr	r3, [r3, #12]
  29aa96:	4798      	blx	r3
  29aa98:	68a8      	ldr	r0, [r5, #8]
  29aa9a:	2388      	movs	r3, #136
  29aa9c:	2103      	movs	r1, #3
  29aa9e:	6802      	ldr	r2, [r0, #0]
  29aaa0:	58d3      	ldr	r3, [r2, r3]
  29aaa2:	4798      	blx	r3
  29aaa4:	68a8      	ldr	r0, [r5, #8]
  29aaa6:	6803      	ldr	r3, [r0, #0]
  29aaa8:	691b      	ldr	r3, [r3, #16]
  29aaaa:	4798      	blx	r3
  29aaac:	68a8      	ldr	r0, [r5, #8]
  29aaae:	2384      	movs	r3, #132
  29aab0:	2100      	movs	r1, #0
  29aab2:	6802      	ldr	r2, [r0, #0]
  29aab4:	58d3      	ldr	r3, [r2, r3]
  29aab6:	4798      	blx	r3
  29aab8:	68a8      	ldr	r0, [r5, #8]
  29aaba:	23bc      	movs	r3, #188
  29aabc:	2100      	movs	r1, #0
  29aabe:	6802      	ldr	r2, [r0, #0]
  29aac0:	58d3      	ldr	r3, [r2, r3]
  29aac2:	aa03      	add	r2, sp, #12
  29aac4:	7011      	strb	r1, [r2, #0]
  29aac6:	7051      	strb	r1, [r2, #1]
  29aac8:	7091      	strb	r1, [r2, #2]
  29aaca:	2101      	movs	r1, #1
  29aacc:	4249      	negs	r1, r1
  29aace:	70d1      	strb	r1, [r2, #3]
  29aad0:	9903      	ldr	r1, [sp, #12]
  29aad2:	4798      	blx	r3
  29aad4:	b005      	add	sp, #20
  29aad6:	bd30      	pop	{r4, r5, pc}
  29aad8:	4b25      	ldr	r3, [pc, #148]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29aada:	2108      	movs	r1, #8
  29aadc:	220a      	movs	r2, #10
  29aade:	58e3      	ldr	r3, [r4, r3]
  29aae0:	6818      	ldr	r0, [r3, #0]
  29aae2:	2300      	movs	r3, #0
  29aae4:	9300      	str	r3, [sp, #0]
  29aae6:	230a      	movs	r3, #10
  29aae8:	f0c9 fe6c 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29aaec:	e7c5      	b.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29aaee:	4b20      	ldr	r3, [pc, #128]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29aaf0:	210c      	movs	r1, #12
  29aaf2:	220a      	movs	r2, #10
  29aaf4:	58e3      	ldr	r3, [r4, r3]
  29aaf6:	6818      	ldr	r0, [r3, #0]
  29aaf8:	2300      	movs	r3, #0
  29aafa:	9300      	str	r3, [sp, #0]
  29aafc:	230a      	movs	r3, #10
  29aafe:	f0c9 fe61 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29ab02:	e7ba      	b.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29ab04:	4b1a      	ldr	r3, [pc, #104]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29ab06:	210d      	movs	r1, #13
  29ab08:	220a      	movs	r2, #10
  29ab0a:	58e3      	ldr	r3, [r4, r3]
  29ab0c:	6818      	ldr	r0, [r3, #0]
  29ab0e:	2300      	movs	r3, #0
  29ab10:	9300      	str	r3, [sp, #0]
  29ab12:	230a      	movs	r3, #10
  29ab14:	f0c9 fe56 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29ab18:	e7af      	b.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29ab1a:	4b15      	ldr	r3, [pc, #84]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29ab1c:	2109      	movs	r1, #9
  29ab1e:	220a      	movs	r2, #10
  29ab20:	58e3      	ldr	r3, [r4, r3]
  29ab22:	6818      	ldr	r0, [r3, #0]
  29ab24:	2300      	movs	r3, #0
  29ab26:	9300      	str	r3, [sp, #0]
  29ab28:	230a      	movs	r3, #10
  29ab2a:	f0c9 fe4b 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29ab2e:	e7a4      	b.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29ab30:	4b0f      	ldr	r3, [pc, #60]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29ab32:	210a      	movs	r1, #10
  29ab34:	220a      	movs	r2, #10
  29ab36:	58e3      	ldr	r3, [r4, r3]
  29ab38:	6818      	ldr	r0, [r3, #0]
  29ab3a:	2300      	movs	r3, #0
  29ab3c:	9300      	str	r3, [sp, #0]
  29ab3e:	230a      	movs	r3, #10
  29ab40:	f0c9 fe40 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29ab44:	e799      	b.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29ab46:	4b0a      	ldr	r3, [pc, #40]	(29ab70 <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x150>)
  29ab48:	210b      	movs	r1, #11
  29ab4a:	220a      	movs	r2, #10
  29ab4c:	58e3      	ldr	r3, [r4, r3]
  29ab4e:	6818      	ldr	r0, [r3, #0]
  29ab50:	2300      	movs	r3, #0
  29ab52:	9300      	str	r3, [sp, #0]
  29ab54:	230a      	movs	r3, #10
  29ab56:	f0c9 fe35 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29ab5a:	e78e      	b.n	29aa7a <_ZN18GSInterruptLoading4drawEPK12StateMachine+0x5a>
  29ab5c:	000179bc 	.word	0x000179bc
  29ab60:	003d9154 	.word	0x003d9154
  29ab64:	000019ac 	.word	0x000019ac
  29ab68:	000179e0 	.word	0x000179e0
  29ab6c:	fff45098 	.word	0xfff45098
  29ab70:	00000f60 	.word	0x00000f60
