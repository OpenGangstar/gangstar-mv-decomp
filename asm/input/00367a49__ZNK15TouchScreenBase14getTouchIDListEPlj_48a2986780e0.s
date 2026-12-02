/* _ZNK15TouchScreenBase14getTouchIDListEPlj
 * TouchScreenBase::getTouchIDList(long*, unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64915
 * Address: 0x00367a49  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64915
 * Status: analysis listing
 */

00367a48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>:
  367a48:	b570      	push	{r4, r5, r6, lr}
  367a4a:	1c0b      	adds	r3, r1, #0
  367a4c:	3034      	adds	r0, #52
  367a4e:	2100      	movs	r1, #0
  367a50:	2400      	movs	r4, #0
  367a52:	7805      	ldrb	r5, [r0, #0]
  367a54:	2d00      	cmp	r5, #0
  367a56:	d004      	beq.n	367a62 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x1a>
  367a58:	42a2      	cmp	r2, r4
  367a5a:	d902      	bls.n	367a62 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x1a>
  367a5c:	00a5      	lsls	r5, r4, #2
  367a5e:	50e9      	str	r1, [r5, r3]
  367a60:	3401      	adds	r4, #1
  367a62:	3101      	adds	r1, #1
  367a64:	3038      	adds	r0, #56
  367a66:	2908      	cmp	r1, #8
  367a68:	d1f3      	bne.n	367a52 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0xa>
  367a6a:	00a1      	lsls	r1, r4, #2
  367a6c:	1c18      	adds	r0, r3, #0
  367a6e:	1859      	adds	r1, r3, r1
  367a70:	f74e fa08 	bl	2b5e84 <_ZSt4sortIPlEvT_S1_>
  367a74:	1c20      	adds	r0, r4, #0
  367a76:	bd70      	pop	{r4, r5, r6, pc}
