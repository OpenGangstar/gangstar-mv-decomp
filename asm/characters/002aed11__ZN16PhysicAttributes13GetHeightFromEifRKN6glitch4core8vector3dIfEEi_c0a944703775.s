/* _ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi
 * PhysicAttributes::GetHeightFrom(int, float, glitch::core::vector3d<float> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60211
 * Address: 0x002aed11  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60211
 * Status: analysis listing
 */

002aed10 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>:
  2aed10:	b5f0      	push	{r4, r5, r6, r7, lr}
  2aed12:	4657      	mov	r7, sl
  2aed14:	464e      	mov	r6, r9
  2aed16:	4645      	mov	r5, r8
  2aed18:	b4e0      	push	{r5, r6, r7}
  2aed1a:	25d0      	movs	r5, #208
  2aed1c:	6b06      	ldr	r6, [r0, #48]
  2aed1e:	4369      	muls	r1, r5
  2aed20:	b082      	sub	sp, #8
  2aed22:	4699      	mov	r9, r3
  2aed24:	9b0a      	ldr	r3, [sp, #40]
  2aed26:	1877      	adds	r7, r6, r1
  2aed28:	887c      	ldrh	r4, [r7, #2]
  2aed2a:	469a      	mov	sl, r3
  2aed2c:	4b4c      	ldr	r3, [pc, #304]	(2aee60 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi+0x150>)
  2aed2e:	46a0      	mov	r8, r4
  2aed30:	4598      	cmp	r8, r3
  2aed32:	d100      	bne.n	2aed36 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi+0x26>
  2aed34:	e087      	b.n	2aee46 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi+0x136>
  2aed36:	1c2c      	adds	r4, r5, #0
  2aed38:	4655      	mov	r5, sl
  2aed3a:	4365      	muls	r5, r4
  2aed3c:	883f      	ldrh	r7, [r7, #0]
  2aed3e:	5377      	strh	r7, [r6, r5]
  2aed40:	6b06      	ldr	r6, [r0, #48]
  2aed42:	1877      	adds	r7, r6, r1
  2aed44:	887f      	ldrh	r7, [r7, #2]
  2aed46:	1976      	adds	r6, r6, r5
  2aed48:	8077      	strh	r7, [r6, #2]
  2aed4a:	6b07      	ldr	r7, [r0, #48]
  2aed4c:	197e      	adds	r6, r7, r5
  2aed4e:	187f      	adds	r7, r7, r1
  2aed50:	687b      	ldr	r3, [r7, #4]
  2aed52:	68bc      	ldr	r4, [r7, #8]
  2aed54:	68ff      	ldr	r7, [r7, #12]
  2aed56:	6073      	str	r3, [r6, #4]
  2aed58:	60b4      	str	r4, [r6, #8]
  2aed5a:	60f7      	str	r7, [r6, #12]
  2aed5c:	6b07      	ldr	r7, [r0, #48]
  2aed5e:	197e      	adds	r6, r7, r5
  2aed60:	187f      	adds	r7, r7, r1
  2aed62:	693b      	ldr	r3, [r7, #16]
  2aed64:	697c      	ldr	r4, [r7, #20]
  2aed66:	69bf      	ldr	r7, [r7, #24]
  2aed68:	6133      	str	r3, [r6, #16]
  2aed6a:	6174      	str	r4, [r6, #20]
  2aed6c:	61b7      	str	r7, [r6, #24]
  2aed6e:	6b07      	ldr	r7, [r0, #48]
  2aed70:	197e      	adds	r6, r7, r5
  2aed72:	187f      	adds	r7, r7, r1
  2aed74:	69fb      	ldr	r3, [r7, #28]
  2aed76:	6a3c      	ldr	r4, [r7, #32]
  2aed78:	6a7f      	ldr	r7, [r7, #36]
  2aed7a:	61f3      	str	r3, [r6, #28]
  2aed7c:	6234      	str	r4, [r6, #32]
  2aed7e:	6277      	str	r7, [r6, #36]
  2aed80:	6b06      	ldr	r6, [r0, #48]
  2aed82:	1877      	adds	r7, r6, r1
  2aed84:	3750      	adds	r7, #80
  2aed86:	883f      	ldrh	r7, [r7, #0]
  2aed88:	1976      	adds	r6, r6, r5
  2aed8a:	3650      	adds	r6, #80
  2aed8c:	8037      	strh	r7, [r6, #0]
  2aed8e:	6b06      	ldr	r6, [r0, #48]
  2aed90:	1877      	adds	r7, r6, r1
  2aed92:	3752      	adds	r7, #82
  2aed94:	883f      	ldrh	r7, [r7, #0]
  2aed96:	1976      	adds	r6, r6, r5
  2aed98:	3652      	adds	r6, #82
  2aed9a:	8037      	strh	r7, [r6, #0]
  2aed9c:	6b06      	ldr	r6, [r0, #48]
  2aed9e:	1877      	adds	r7, r6, r1
  2aeda0:	3754      	adds	r7, #84
  2aeda2:	883f      	ldrh	r7, [r7, #0]
  2aeda4:	1976      	adds	r6, r6, r5
  2aeda6:	3654      	adds	r6, #84
  2aeda8:	8037      	strh	r7, [r6, #0]
  2aedaa:	6b07      	ldr	r7, [r0, #48]
  2aedac:	197e      	adds	r6, r7, r5
  2aedae:	187f      	adds	r7, r7, r1
  2aedb0:	6bbb      	ldr	r3, [r7, #56]
  2aedb2:	6bfc      	ldr	r4, [r7, #60]
  2aedb4:	6c3f      	ldr	r7, [r7, #64]
  2aedb6:	63b3      	str	r3, [r6, #56]
  2aedb8:	63f4      	str	r4, [r6, #60]
  2aedba:	6437      	str	r7, [r6, #64]
  2aedbc:	6b06      	ldr	r6, [r0, #48]
  2aedbe:	23a4      	movs	r3, #164
  2aedc0:	1977      	adds	r7, r6, r5
  2aedc2:	1876      	adds	r6, r6, r1
  2aedc4:	3690      	adds	r6, #144
  2aedc6:	6836      	ldr	r6, [r6, #0]
  2aedc8:	3790      	adds	r7, #144
  2aedca:	603e      	str	r6, [r7, #0]
  2aedcc:	6b06      	ldr	r6, [r0, #48]
  2aedce:	1977      	adds	r7, r6, r5
  2aedd0:	1876      	adds	r6, r6, r1
  2aedd2:	3694      	adds	r6, #148
  2aedd4:	6836      	ldr	r6, [r6, #0]
  2aedd6:	3794      	adds	r7, #148
  2aedd8:	603e      	str	r6, [r7, #0]
  2aedda:	6b07      	ldr	r7, [r0, #48]
  2aeddc:	197e      	adds	r6, r7, r5
  2aedde:	187f      	adds	r7, r7, r1
  2aede0:	58fc      	ldr	r4, [r7, r3]
  2aede2:	50f4      	str	r4, [r6, r3]
  2aede4:	23a8      	movs	r3, #168
  2aede6:	58fc      	ldr	r4, [r7, r3]
  2aede8:	50f4      	str	r4, [r6, r3]
  2aedea:	23ac      	movs	r3, #172
  2aedec:	58ff      	ldr	r7, [r7, r3]
  2aedee:	24b0      	movs	r4, #176
  2aedf0:	50f7      	str	r7, [r6, r3]
  2aedf2:	6b07      	ldr	r7, [r0, #48]
  2aedf4:	197e      	adds	r6, r7, r5
  2aedf6:	187f      	adds	r7, r7, r1
  2aedf8:	593b      	ldr	r3, [r7, r4]
  2aedfa:	5133      	str	r3, [r6, r4]
  2aedfc:	24b4      	movs	r4, #180
  2aedfe:	593b      	ldr	r3, [r7, r4]
  2aee00:	5133      	str	r3, [r6, r4]
  2aee02:	24b8      	movs	r4, #184
  2aee04:	593f      	ldr	r7, [r7, r4]
  2aee06:	23bc      	movs	r3, #188
  2aee08:	5137      	str	r7, [r6, r4]
  2aee0a:	6b07      	ldr	r7, [r0, #48]
  2aee0c:	197e      	adds	r6, r7, r5
  2aee0e:	187f      	adds	r7, r7, r1
  2aee10:	58fc      	ldr	r4, [r7, r3]
  2aee12:	50f4      	str	r4, [r6, r3]
  2aee14:	23c0      	movs	r3, #192
  2aee16:	58fc      	ldr	r4, [r7, r3]
  2aee18:	50f4      	str	r4, [r6, r3]
  2aee1a:	23c4      	movs	r3, #196
  2aee1c:	58ff      	ldr	r7, [r7, r3]
  2aee1e:	50f7      	str	r7, [r6, r3]
  2aee20:	6b06      	ldr	r6, [r0, #48]
  2aee22:	1877      	adds	r7, r6, r1
  2aee24:	37c8      	adds	r7, #200
  2aee26:	783f      	ldrb	r7, [r7, #0]
  2aee28:	1976      	adds	r6, r6, r5
  2aee2a:	36c8      	adds	r6, #200
  2aee2c:	7037      	strb	r7, [r6, #0]
  2aee2e:	6b06      	ldr	r6, [r0, #48]
  2aee30:	1975      	adds	r5, r6, r5
  2aee32:	1871      	adds	r1, r6, r1
  2aee34:	2698      	movs	r6, #152
  2aee36:	598f      	ldr	r7, [r1, r6]
  2aee38:	51af      	str	r7, [r5, r6]
  2aee3a:	269c      	movs	r6, #156
  2aee3c:	598f      	ldr	r7, [r1, r6]
  2aee3e:	51af      	str	r7, [r5, r6]
  2aee40:	26a0      	movs	r6, #160
  2aee42:	5989      	ldr	r1, [r1, r6]
  2aee44:	51a9      	str	r1, [r5, r6]
  2aee46:	2101      	movs	r1, #1
  2aee48:	9100      	str	r1, [sp, #0]
  2aee4a:	4653      	mov	r3, sl
  2aee4c:	4649      	mov	r1, r9
  2aee4e:	f7ff fdf1 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  2aee52:	b002      	add	sp, #8
  2aee54:	bc1c      	pop	{r2, r3, r4}
  2aee56:	4690      	mov	r8, r2
  2aee58:	4699      	mov	r9, r3
  2aee5a:	46a2      	mov	sl, r4
  2aee5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2aee5e:	46c0      	nop			(mov r8, r8)
  2aee60:	00005ffd 	.word	0x00005ffd
