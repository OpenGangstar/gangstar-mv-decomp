/* _Z15GetRendererNamev
 * GetRendererName()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69639
 * Address: 0x00283c29  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetRendererName; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69639
 * Status: analysis listing
 */

00283c28 <_Z15GetRendererNamev>:
  283c28:	b570      	push	{r4, r5, r6, lr}
  283c2a:	4809      	ldr	r0, [pc, #36]	(283c50 <_Z15GetRendererNamev+0x28>)
  283c2c:	f7fa edce 	blx	27e7cc <_stack+0x1fe7cc>
  283c30:	4c08      	ldr	r4, [pc, #32]	(283c54 <_Z15GetRendererNamev+0x2c>)
  283c32:	4d09      	ldr	r5, [pc, #36]	(283c58 <_Z15GetRendererNamev+0x30>)
  283c34:	1c01      	adds	r1, r0, #0
  283c36:	447c      	add	r4, pc
  283c38:	1965      	adds	r5, r4, r5
  283c3a:	1c28      	adds	r0, r5, #0
  283c3c:	220b      	movs	r2, #11
  283c3e:	f7fb ea2e 	blx	27f09c <_stack+0x1ff09c>
  283c42:	2800      	cmp	r0, #0
  283c44:	d001      	beq.n	283c4a <_Z15GetRendererNamev+0x22>
  283c46:	4d05      	ldr	r5, [pc, #20]	(283c5c <_Z15GetRendererNamev+0x34>)
  283c48:	1965      	adds	r5, r4, r5
  283c4a:	1c28      	adds	r0, r5, #0
  283c4c:	bd70      	pop	{r4, r5, r6, pc}
  283c4e:	46c0      	nop			(mov r8, r8)
  283c50:	00001f01 	.word	0x00001f01
  283c54:	003eff4e 	.word	0x003eff4e
  283c58:	fff439ec 	.word	0xfff439ec
  283c5c:	fff439f8 	.word	0xfff439f8
