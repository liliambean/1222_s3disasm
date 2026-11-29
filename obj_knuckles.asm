FixKnux = 1

Obj_Knuckles:
                lea     ($FFF760).w,a4
                lea     ($FFEE2C).w,a5
                lea     ($FFCC54).w,a6
                tst.w   ($FFFE08).w
                beq.s   Knuckles_Normal
                cmpi.b  #1,($FFFE09).w
                beq.s   _loc_16C7A
                btst    #4,($FFF605).w
                beq.s   _loc_16C5E
                move.w  #0,($FFFE08).w

_loc_16C5E:                              ; CODE XREF: ROM:00016C56↑j
                addq.b  #1,$22(a0)
                cmpi.b  #$FA,$22(a0)
                bcs.s   _loc_16C70
                move.b  #0,$22(a0)

_loc_16C70:                              ; CODE XREF: ROM:00016C68↑j
                bsr.w   Knuckles_Load_PLC
                jmp     Draw_Sprite
; ---------------------------------------------------------------------------

_loc_16C7A:                              ; CODE XREF: ROM:00016C4E↑j
                jmp     DebugMode
; ---------------------------------------------------------------------------

Knuckles_Normal:                        ; CODE XREF: ROM:00016C46↑j
                moveq   #0,d0
                move.b  5(a0),d0
                move.w  Knuckles_Index(pc,d0.w),d1
                jmp     Knuckles_Index(pc,d1.w)
; ---------------------------------------------------------------------------
Knuckles_Index: dc.w Knuckles_Init-*    ; DATA XREF: ROM:00016C86↑r
                dc.w Knuckles_Control-Knuckles_Index
                dc.w _loc_17CC4-Knuckles_Index
                dc.w _loc_17D80-Knuckles_Index
                dc.w _loc_17DB2-Knuckles_Index
                dc.w _loc_17DC6-Knuckles_Index
                dc.w _loc_17DE2-Knuckles_Index
; ---------------------------------------------------------------------------

Knuckles_Init:                          ; DATA XREF: ROM:Knuckles_Index↑o
                addq.b  #2,5(a0)
                move.b  #$13,$1E(a0)
                move.b  #9,$1F(a0)
                move.b  #$13,$44(a0)
                move.b  #9,$45(a0)
                move.l  #Map_Knuckles,$C(a0)
                move.w  #$100,8(a0)
                move.b  #$18,7(a0)
                move.b  #$18,6(a0)
                move.b  #4,4(a0)
                move.b  #2,$38(a0)
                move.w  #$600,(a4)
                move.w  #$C,2(a4)
                move.w  #$80,4(a4)
                tst.b   ($FFFE2A).w
                bne.s   Knuckles_Init_Continued
                move.w  #$680,$A(a0)
                move.b  #$C,$46(a0)
                move.b  #$D,$47(a0)
                cmpi.b  #2,($FFFE48).w
                beq.s   Knuckles_Init_Continued
                move.w  $10(a0),($FFFE2E).w
                move.w  $14(a0),($FFFE30).w
                move.w  $A(a0),($FFFE38).w
                move.w  $46(a0),($FFFE3A).w

Knuckles_Init_Continued:                ; CODE XREF: ROM:00016CF2↑j
                                        ; ROM:00016D0C↑j
                move.b  #0,$30(a0)
                move.b  #4,$31(a0)
                move.b  #0,($FFFE19).w
                move.b  #$1E,$2C(a0)
                subi.w  #$20,$10(a0) ; ' '
                addi.w  #4,$14(a0)
                jsr     Reset_Player_Position_Array
                addi.w  #$20,$10(a0) ; ' '
                subi.w  #4,$14(a0)
                rts
; ---------------------------------------------------------------------------

Knuckles_Control:                       ; DATA XREF: ROM:Knuckles_Index↑o
                tst.w   ($FFFFFA).w
                beq.s   _loc_16D86
                btst    #4,($FFF605).w
                beq.s   _loc_16D86
                move.w  #1,($FFFE08).w
                clr.b   ($FFF7CA).w
                btst    #5,($FFF604).w
                beq.s   _locret_16D84
                move.w  #2,($FFFE08).w

_locret_16D84:                           ; CODE XREF: ROM:00016D7C↑j
                rts
; ---------------------------------------------------------------------------

_loc_16D86:                              ; CODE XREF: ROM:00016D62↑j
                                        ; ROM:00016D6A↑j
                tst.b   ($FFF7CA).w
                bne.s   _loc_16D92
                move.w  ($FFF604).w,($FFF602).w

_loc_16D92:                              ; CODE XREF: ROM:00016D8A↑j
                btst    #0,$2E(a0)
                beq.s   _loc_16DA2
                move.b  #0,$2F(a0)
                bra.s   _loc_16DBC
; ---------------------------------------------------------------------------

_loc_16DA2:                              ; CODE XREF: ROM:00016D98↑j
                movem.l a4-a6,-(sp)
                moveq   #0,d0
                move.b  $2A(a0),d0
                andi.w  #6,d0
                move.w  Knux_Modes(pc,d0.w),d1
                jsr     Knux_Modes(pc,d1.w)
                movem.l (sp)+,a4-a6

_loc_16DBC:                              ; CODE XREF: ROM:00016DA0↑j
                cmpi.w  #$FF00,($FFEE18).w
                bne.s   _loc_16DCC
                move.w  ($FFEEAA).w,d0
                and.w   d0,$14(a0)

_loc_16DCC:                              ; CODE XREF: ROM:00016DC2↑j
                bsr.s   Knuckles_Display
                jsr     (Sonic_RecordPos).l
                bsr.w   Knuckles_Water
                move.b  ($FFF768).w,$3A(a0)
                move.b  ($FFF76A).w,$3B(a0)
                tst.b   ($FFF7C8).w
                beq.s   _loc_16DF4
                tst.b   $20(a0)
                bne.s   _loc_16DF4
                move.b  $21(a0),$20(a0)

_loc_16DF4:                              ; CODE XREF: ROM:00016DE6↑j
                                        ; ROM:00016DEC↑j
                btst    #1,$2E(a0)
                bne.s   _loc_16E04
                bsr.w   Animate_Knuckles
                bsr.w   Knuckles_Load_PLC

_loc_16E04:                              ; CODE XREF: ROM:00016DFA↑j
                move.b  $2E(a0),d0
                andi.b  #$A0,d0
                bne.s   _locret_16E14
                jsr     TouchResponse

_locret_16E14:                           ; CODE XREF: ROM:00016E0C↑j
                rts
; ---------------------------------------------------------------------------
Knux_Modes:     dc.w Knux_Stand_Path-*  ; DATA XREF: ROM:00016DB0↑r
                dc.w Knux_Stand_Freespace-Knux_Modes
                dc.w Knux_Spin_Path-Knux_Modes
                dc.w Knux_Spin_Freespace-Knux_Modes

; =============== S U B R O U T I N E =======================================


Knuckles_Display:                       ; CODE XREF: ROM:_loc_16DCC↑p

; FUNCTION CHUNK AT ROM:0000164C SIZE 000000C2 BYTES

                move.b  $34(a0),d0
                beq.s   _loc_16E2C
                subq.b  #1,$34(a0)
                lsr.b   #3,d0
                bcc.s   _loc_16E32

_loc_16E2C:                              ; CODE XREF: Knuckles_Display+4↑j
                jsr     Draw_Sprite

_loc_16E32:                              ; CODE XREF: Knuckles_Display+C↑j
                btst    #1,$2B(a0)
                beq.s   _loc_16E6E
                tst.b   $35(a0)
                beq.s   _loc_16E6E
                move.b  ($FFFE05).w,d0
                andi.b  #7,d0
                bne.s   _loc_16E6E
                subq.b  #1,$35(a0)
                bne.s   _loc_16E6E
                tst.b   ($FFF7AA).w
                bne.s   _loc_16E68
                cmpi.b  #$C,$2C(a0)
                bcs.s   _loc_16E68
                move.w  ($FFFF90).w,d0
                jsr     (Play_Music).l

_loc_16E68:                              ; CODE XREF: Knuckles_Display+36↑j
                                        ; Knuckles_Display+3E↑j
                bclr    #1,$2B(a0)

_loc_16E6E:                              ; CODE XREF: Knuckles_Display+1A↑j
                                        ; Knuckles_Display+20↑j ...
                btst    #2,$2B(a0)
                beq.s   _locret_16EC0
                tst.b   $36(a0)
                beq.s   _locret_16EC0
                move.b  ($FFFE05).w,d0
                andi.b  #7,d0
                bne.s   _locret_16EC0
                subq.b  #1,$36(a0)
                bne.s   _locret_16EC0
                move.w  #$600,(a4)
                move.w  #$C,2(a4)
                move.w  #$80,4(a4)
                tst.b   ($FFFE19).w
                beq.s   _loc_16EB2
                move.w  #$A00,(a4)
                move.w  #$30,2(a4) ; '0'
                move.w  #$100,4(a4)

_loc_16EB2:                              ; CODE XREF: Knuckles_Display+82↑j
                bclr    #2,$2B(a0)
                moveq   #0,d0
                jmp     (Change_Music_Tempo).l
; ---------------------------------------------------------------------------

_locret_16EC0:                           ; CODE XREF: Knuckles_Display+56↑j
                                        ; Knuckles_Display+5C↑j ...
                rts
; End of function Knuckles_Display


; =============== S U B R O U T I N E =======================================


Knuckles_Water:                         ; CODE XREF: ROM:00016DD2↑p
                tst.b   ($FFF730).w
                bne.s   _loc_16ECA

_locret_16EC8:                           ; CODE XREF: Knuckles_Water+18↓j
                                        ; Knuckles_Water+60↓j ...
                rts
; ---------------------------------------------------------------------------

_loc_16ECA:                              ; CODE XREF: Knuckles_Water+4↑j
                move.w  ($FFF646).w,d0
                cmp.w   $14(a0),d0
                bge.s   _loc_16F42
                bset    #6,$2A(a0)
                bne.s   _locret_16EC8
                addq.b  #1,($FFF64D).w
                movea.l a0,a1
                jsr     (Player_ResetAirTimer).l
                move.l  #Obj_AirCountdown,($FFCB2C).w
                move.b  #$81,($FFCB58).w
                move.l  a0,($FFCB6C).w
                move.w  #$300,(a4)
                move.w  #6,2(a4)
                move.w  #$40,4(a4) ; '@'
                tst.b   ($FFFE19).w
                beq.s   _loc_16F1E
                move.w  #$500,(a4)
                move.w  #$18,2(a4)
                move.w  #$80,4(a4)

_loc_16F1E:                              ; CODE XREF: Knuckles_Water+4A↑j
                tst.b   $2E(a0)
                bne.s   _locret_16EC8
                asr     $18(a0)
                asr     $1A(a0)
                asr     $1A(a0)
                beq.s   _locret_16EC8
                move.w  #$100,$20(a6)
                move.w  #$39,d0 ; '9'
                jmp     (Play_SFX).l
; ---------------------------------------------------------------------------

_loc_16F42:                              ; CODE XREF: Knuckles_Water+10↑j
                bclr    #6,$2A(a0)
                beq.w   _locret_16EC8
                addq.b  #1,($FFF64D).w
                movea.l a0,a1
                jsr     (Player_ResetAirTimer).l
                move.w  #$600,(a4)
                move.w  #$C,2(a4)
                move.w  #$80,4(a4)
                tst.b   ($FFFE19).w
                beq.s   _loc_16F7C
                move.w  #$A00,(a4)
                move.w  #$30,2(a4) ; '0'
                move.w  #$100,4(a4)

_loc_16F7C:                              ; CODE XREF: Knuckles_Water+A8↑j
                cmpi.b  #4,5(a0)
                beq.s   _loc_16F98
                tst.b   $2E(a0)
                bne.s   _loc_16F98
                move.w  $1A(a0),d0
                cmpi.w  #$FC00,d0
                blt.s   _loc_16F98
                asl     $1A(a0)

_loc_16F98:                              ; CODE XREF: Knuckles_Water+C0↑j
                                        ; Knuckles_Water+C6↑j ...
                cmpi.b  #$1C,$20(a0)
                beq.w   _locret_16EC8
                tst.w   $1A(a0)
                beq.w   _locret_16EC8
                move.w  #$100,$20(a6)
                cmpi.w  #$F000,$1A(a0)
                bgt.s   _loc_16FBE
                move.w  #$F000,$1A(a0)

_loc_16FBE:                              ; CODE XREF: Knuckles_Water+F4↑j
                move.w  #$39,d0 ; '9'
                jmp     (Play_SFX).l
; End of function Knuckles_Water

; ---------------------------------------------------------------------------

Knux_Stand_Path:                        ; DATA XREF: ROM:Knux_Modes↑o
                bsr.w   Knux_Spindash
                bsr.w   Knux_Jump
                bsr.w   Knux_SlopeResist
                bsr.w   Knux_InputAcceleration_Path
                bsr.w   Knux_Roll
                jsr     (Player_LevelBound).l
                jsr     MoveSprite2
                jsr     (Player_AnglePos).l
                bsr.w   Knux_SlopeRepel
                tst.b   ($FFF664).w
                beq.s   _locret_17012
                jsr     (sub_10BA2).l
                tst.w   d1
                bmi.w   JmpTo_Kill_Character
                movem.l a4-a6,-(sp)
                jsr     (CheckLeftWallDist).l
                movem.l (sp)+,a4-a6
                tst.w   d1
                bpl.s   _locret_17012
                sub.w   d1,$10(a0)

_locret_17012:                           ; CODE XREF: ROM:00016FF2↑j
                                        ; ROM:0001700C↑j
                rts
; ---------------------------------------------------------------------------

Knux_Stand_Freespace:                   ; DATA XREF: ROM:Knux_Modes↑o
                tst.b   $2F(a0)
                bne.s   Knux_Glide_Freespace
                bsr.w   Knux_JumpHeight
                bsr.w   Knux_ChgJumpDir
                jsr     (Player_LevelBound).l
                jsr     MoveSprite
                btst    #6,$2A(a0)
                beq.s   _loc_1703A
                subi.w  #$28,$1A(a0) ; '('

_loc_1703A:                              ; CODE XREF: ROM:00017032↑j
                bsr.w   Knux_JumpAngle
                jsr     (Sonic_DoLevelCollision).l
                rts
; ---------------------------------------------------------------------------

Knux_Glide_Freespace:                   ; CODE XREF: ROM:00017018↑j
                bsr.w   Knuckles_Move_FlySwim
                bsr.w   Knuckles_InputAcceleration_Freespace
                jsr     (Player_LevelBound).l
                jsr     MoveSprite2
                bsr.w   Knux_JumpAngle
                jsr     (Sonic_DoLevelCollision).l
                rts

; =============== S U B R O U T I N E =======================================


Knuckles_Move_FlySwim:                  ; CODE XREF: ROM:Knux_Glide_Freespace↑p
                cmpi.b  #1,$2F(a0)
                beq.s   _loc_1708A
                cmpi.w  #$FF00,$1A(a0)
                blt.s   _loc_17082
                subi.w  #$20,$1A(a0) ; ' '
                addq.b  #1,$2F(a0)
                cmpi.b  #$20,$2F(a0) ; ' '
                bne.s   _loc_17088

_loc_17082:                              ; CODE XREF: Knuckles_Move_FlySwim+E↑j
                move.b  #1,$2F(a0)

_loc_17088:                              ; CODE XREF: Knuckles_Move_FlySwim+20↑j
                bra.s   _loc_170B6
; ---------------------------------------------------------------------------

_loc_1708A:                              ; CODE XREF: Knuckles_Move_FlySwim+6↑j
                move.b  ($FFF603).w,d0
                andi.b  #$70,d0 ; 'p'
                beq.s   _loc_170B0
                cmpi.w  #$FF00,$1A(a0)
                blt.s   _loc_170B0
                btst    #6,$2A(a0)
                beq.s   _loc_170AA
                tst.b   ($FFF73E).w
                bne.s   _loc_170B0

_loc_170AA:                              ; CODE XREF: Knuckles_Move_FlySwim+42↑j
                move.b  #2,$2F(a0)

_loc_170B0:                              ; CODE XREF: Knuckles_Move_FlySwim+32↑j
                                        ; Knuckles_Move_FlySwim+3A↑j ...
                addi.w  #8,$1A(a0)

_loc_170B6:                              ; CODE XREF: Knuckles_Move_FlySwim:_loc_17088↑j
                move.w  ($FFEE18).w,d0
                addi.w  #$10,d0
                cmp.w   $14(a0),d0
                blt.s   Knux_Set_Flying_Animation
                tst.w   $1A(a0)
                bpl.s   Knux_Set_Flying_Animation
                move.w  #0,$1A(a0)
; End of function Knuckles_Move_FlySwim


; =============== S U B R O U T I N E =======================================


Knux_Set_Flying_Animation:              ; CODE XREF: Knuckles_Move_FlySwim+62↑j
                                        ; Knuckles_Move_FlySwim+68↑j ...
                move.b  #$20,$20(a0) ; ' '
                rts
; End of function Knux_Set_Flying_Animation


; =============== S U B R O U T I N E =======================================


Knuckles_InputAcceleration_Freespace:   ; CODE XREF: ROM:00017048↑p
                move.w  (a4),d6
                move.w  2(a4),d5
                asl.w   #1,d5
        if FixKnux
                move.w  $18(a0),d0
        else
                move.w  $1C(a0),d0
        endif
                btst    #2,($FFF602).w
                beq.s   _loc_17104
                bset    #0,$2A(a0)
                sub.w   d5,d0
                move.w  d6,d1
                neg.w   d1
                cmp.w   d1,d0
                bgt.s   _loc_17104
                add.w   d5,d0
                cmp.w   d1,d0
                ble.s   _loc_17104
                move.w  d1,d0

_loc_17104:                              ; CODE XREF: Knuckles_InputAcceleration_Freespace+12↑j
                                        ; Knuckles_InputAcceleration_Freespace+22↑j ...
                btst    #3,($FFF602).w
                beq.s   _loc_17120
                bclr    #0,$2A(a0)
                add.w   d5,d0
                cmp.w   d6,d0
                blt.s   _loc_17120
                sub.w   d5,d0
                cmp.w   d6,d0
                bge.s   _loc_17120
                move.w  d6,d0

_loc_17120:                              ; CODE XREF: Knuckles_InputAcceleration_Freespace+32↑j
                                        ; Knuckles_InputAcceleration_Freespace+3E↑j ...
        if FixKnux
                move.w  d0,$18(a0)
        else
                move.w  d0,$1C(a0)
        endif
                cmpi.w  #$60,(a5) ; '`'
                beq.s   _locret_17130
                bcc.s   _loc_1712E
                addq.w  #4,(a5)

_loc_1712E:                              ; CODE XREF: Knuckles_InputAcceleration_Freespace+52↑j
                subq.w  #2,(a5)

_locret_17130:                           ; CODE XREF: Knuckles_InputAcceleration_Freespace+50↑j
                rts
; End of function Knuckles_InputAcceleration_Freespace

; ---------------------------------------------------------------------------

Knux_Spin_Path:                         ; DATA XREF: ROM:Knux_Modes↑o
                tst.b   $3D(a0)
                bne.s   _loc_1713C
                bsr.w   Knux_Jump

_loc_1713C:                              ; CODE XREF: ROM:00017136↑j
                bsr.w   Knux_RollRepel
                bsr.w   Knux_RollSpeed
                jsr     (Player_LevelBound).l
                jsr     MoveSprite2
                jsr     (Player_AnglePos).l
                bsr.w   Knux_SlopeRepel
                tst.b   ($FFF664).w
                beq.s   _locret_1717A
                jsr     (sub_10BA2).l
                tst.w   d1
                bmi.w   JmpTo_Kill_Character
                movem.l a4-a6,-(sp)
                jsr     (CheckLeftWallDist).l
                movem.l (sp)+,a4-a6
                tst.w   d1
                bpl.s   _locret_1717A
                sub.w   d1,$10(a0)

_locret_1717A:                           ; CODE XREF: ROM:0001715A↑j
                                        ; ROM:00017174↑j
                rts
; ---------------------------------------------------------------------------

Knux_Spin_Freespace:                    ; DATA XREF: ROM:Knux_Modes↑o
                bsr.w   Knux_JumpHeight
                bsr.w   Knux_ChgJumpDir
                jsr     (Player_LevelBound).l
                jsr     MoveSprite
                btst    #6,$2A(a0)
                beq.s   _loc_1719C
                subi.w  #$28,$1A(a0) ; '('

_loc_1719C:                              ; CODE XREF: ROM:00017194↑j
                bsr.w   Knux_JumpAngle
                jsr     (Sonic_DoLevelCollision).l
                rts

; =============== S U B R O U T I N E =======================================


Knux_InputAcceleration_Path:            ; CODE XREF: ROM:00016FD4↑p
                move.w  (a4),d6
                move.w  2(a4),d5
                move.w  4(a4),d4
                tst.b   $2B(a0)
                bmi.w   _loc_17460
                tst.w   $32(a0)
                bne.w   _loc_17416
                btst    #2,($FFF602).w
                beq.s   _loc_171CC
                bsr.w   sub_1750A

_loc_171CC:                              ; CODE XREF: Knux_InputAcceleration_Path+20↑j
                btst    #3,($FFF602).w
                beq.s   _loc_171D8
                bsr.w   sub_17596

_loc_171D8:                              ; CODE XREF: Knux_InputAcceleration_Path+2C↑j
                move.b  $26(a0),d0
                addi.b  #$20,d0 ; ' '
                andi.b  #$C0,d0
                bne.w   _loc_17416
                tst.w   $1C(a0)
                bne.w   _loc_17416
                bclr    #5,$2A(a0)
                move.b  #5,$20(a0)
                btst    #3,$2A(a0)
                beq.w   _loc_172CA
                movea.w $42(a0),a1
                tst.b   $2A(a1)
                bmi.w   _loc_173C2
                moveq   #0,d1
                move.b  7(a1),d1
                move.w  d1,d2
                add.w   d2,d2
                subq.w  #2,d2
                add.w   $10(a0),d1
                sub.w   $10(a1),d1
                tst.b   ($FFFE19).w
                bne.w   _loc_1723C
                cmpi.w  #2,d1
                blt.s   _loc_1728C
                cmp.w   d2,d1
                bge.s   _loc_1724E
                bra.w   _loc_173C2
; ---------------------------------------------------------------------------

_loc_1723C:                              ; CODE XREF: Knux_InputAcceleration_Path+84↑j
                cmpi.w  #2,d1
                blt.w   _loc_173B4
                cmp.w   d2,d1
                bge.w   _loc_173A4
                bra.w   _loc_173C2
; ---------------------------------------------------------------------------

_loc_1724E:                              ; CODE XREF: Knux_InputAcceleration_Path+90↑j
                btst    #0,$2A(a0)
                bne.s   _loc_1726E
                move.b  #6,$20(a0)
                addq.w  #6,d2
                cmp.w   d2,d1
                blt.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_1726E:                              ; CODE XREF: Knux_InputAcceleration_Path+AE↑j
                bclr    #0,$2A(a0)
                move.b  #6,$20(a0)
                addq.w  #6,d2
                cmp.w   d2,d1
                blt.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_1728C:                              ; CODE XREF: Knux_InputAcceleration_Path+8C↑j
                btst    #0,$2A(a0)
                beq.s   _loc_172AC
                move.b  #6,$20(a0)
                cmpi.w  #$FFFC,d1
                bge.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_172AC:                              ; CODE XREF: Knux_InputAcceleration_Path+EC↑j
                bset    #0,$2A(a0)
                move.b  #6,$20(a0)
                cmpi.w  #$FFFC,d1
                bge.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_172CA:                              ; CODE XREF: Knux_InputAcceleration_Path+5C↑j
                jsr     ChkFloorEdge
                cmpi.w  #$C,d1
                blt.w   _loc_173C2
                tst.b   ($FFFE19).w
                bne.w   _loc_1739C
                cmpi.b  #3,$3A(a0)
                bne.s   _loc_1733E
                btst    #0,$2A(a0)
                bne.s   _loc_17314
                move.b  #6,$20(a0)
                move.w  $10(a0),d3
                subq.w  #6,d3
                jsr     ChkFloorEdge_Part2
                cmpi.w  #$C,d1
                blt.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_17314:                              ; CODE XREF: Knux_InputAcceleration_Path+148↑j
                bclr    #0,$2A(a0)
                move.b  #6,$20(a0)
                move.w  $10(a0),d3
                subq.w  #6,d3
                jsr     ChkFloorEdge_Part2
                cmpi.w  #$C,d1
                blt.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_1733E:                              ; CODE XREF: Knux_InputAcceleration_Path+140↑j
                cmpi.b  #3,$3B(a0)
                bne.s   _loc_173C2
                btst    #0,$2A(a0)
                beq.s   _loc_17372
                move.b  #6,$20(a0)
                move.w  $10(a0),d3
                addq.w  #6,d3
                jsr     ChkFloorEdge_Part2
                cmpi.w  #$C,d1
                blt.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_17372:                              ; CODE XREF: Knux_InputAcceleration_Path+1A6↑j
                bset    #0,$2A(a0)
                move.b  #6,$20(a0)
                move.w  $10(a0),d3
                addq.w  #6,d3
                jsr     ChkFloorEdge_Part2
                cmpi.w  #$C,d1
                blt.w   _loc_17416
                move.b  #$C,$20(a0)
                bra.w   _loc_17416
; ---------------------------------------------------------------------------

_loc_1739C:                              ; CODE XREF: Knux_InputAcceleration_Path+136↑j
                cmpi.b  #3,$3A(a0)
                bne.s   _loc_173AC

_loc_173A4:                              ; CODE XREF: Knux_InputAcceleration_Path+A0↑j
                bclr    #0,$2A(a0)
                bra.s   _loc_173BA
; ---------------------------------------------------------------------------

_loc_173AC:                              ; CODE XREF: Knux_InputAcceleration_Path+1FC↑j
                cmpi.b  #3,$3B(a0)
                bne.s   _loc_173C2

_loc_173B4:                              ; CODE XREF: Knux_InputAcceleration_Path+9A↑j
                bset    #0,$2A(a0)

_loc_173BA:                              ; CODE XREF: Knux_InputAcceleration_Path+204↑j
                move.b  #6,$20(a0)
                bra.s   _loc_17416
; ---------------------------------------------------------------------------

_loc_173C2:                              ; CODE XREF: Knux_InputAcceleration_Path+68↑j
                                        ; Knux_InputAcceleration_Path+92↑j ...
                btst    #0,($FFF602).w
                beq.s   _loc_173EC
                move.b  #7,$20(a0)
                addq.b  #1,$39(a0)
                cmpi.b  #$78,$39(a0) ; 'x'
                bcs.s   _loc_1741C
                move.b  #$78,$39(a0) ; 'x'
                cmpi.w  #$C8,(a5)
                beq.s   _loc_17428
                addq.w  #2,(a5)
                bra.s   _loc_17428
; ---------------------------------------------------------------------------

_loc_173EC:                              ; CODE XREF: Knux_InputAcceleration_Path+222↑j
                btst    #1,($FFF602).w
                beq.s   _loc_17416
                move.b  #8,$20(a0)
                addq.b  #1,$39(a0)
                cmpi.b  #$78,$39(a0) ; 'x'
                bcs.s   _loc_1741C
                move.b  #$78,$39(a0) ; 'x'
                cmpi.w  #8,(a5)
                beq.s   _loc_17428
                subq.w  #2,(a5)
                bra.s   _loc_17428
; ---------------------------------------------------------------------------

_loc_17416:                              ; CODE XREF: Knux_InputAcceleration_Path+16↑j
                                        ; Knux_InputAcceleration_Path+3E↑j ...
                move.b  #0,$39(a0)

_loc_1741C:                              ; CODE XREF: Knux_InputAcceleration_Path+234↑j
                                        ; Knux_InputAcceleration_Path+25E↑j
                cmpi.w  #$60,(a5) ; '`'
                beq.s   _loc_17428
                bcc.s   _loc_17426
                addq.w  #4,(a5)

_loc_17426:                              ; CODE XREF: Knux_InputAcceleration_Path+27C↑j
                subq.w  #2,(a5)

_loc_17428:                              ; CODE XREF: Knux_InputAcceleration_Path+240↑j
                                        ; Knux_InputAcceleration_Path+244↑j ...
                tst.b   ($FFFE19).w
                beq.w   _loc_17434
                move.w  #$C,d5

_loc_17434:                              ; CODE XREF: Knux_InputAcceleration_Path+286↑j
                move.b  ($FFF602).w,d0
                andi.b  #$C,d0
                bne.s   _loc_17460
                move.w  $1C(a0),d0
                beq.s   _loc_17460
                bmi.s   _loc_17454
                sub.w   d5,d0
                bcc.s   _loc_1744E
                move.w  #0,d0

_loc_1744E:                              ; CODE XREF: Knux_InputAcceleration_Path+2A2↑j
                move.w  d0,$1C(a0)
                bra.s   _loc_17460
; ---------------------------------------------------------------------------

_loc_17454:                              ; CODE XREF: Knux_InputAcceleration_Path+29E↑j
                add.w   d5,d0
                bcc.s   _loc_1745C
                move.w  #0,d0

_loc_1745C:                              ; CODE XREF: Knux_InputAcceleration_Path+2B0↑j
                move.w  d0,$1C(a0)

_loc_17460:                              ; CODE XREF: Knux_InputAcceleration_Path+E↑j
                                        ; Knux_InputAcceleration_Path+296↑j ...
                move.b  $26(a0),d0
                jsr     (GetSineCosine).l
                muls.w  $1C(a0),d1
                asr.l   #8,d1
                move.w  d1,$18(a0)
                muls.w  $1C(a0),d0
                asr.l   #8,d0
                move.w  d0,$1A(a0)

_loc_1747E:                              ; CODE XREF: Knux_RollSpeed+E2↓j
                btst    #6,$2E(a0)
                bne.w   _locret_17508
                move.b  $26(a0),d0
                addi.b  #$40,d0 ; '@'
                bmi.s   _locret_17508
                move.b  #$40,d1 ; '@'
                tst.w   $1C(a0)
                beq.s   _locret_17508
                bmi.s   _loc_174A0
                neg.w   d1

_loc_174A0:                              ; CODE XREF: Knux_InputAcceleration_Path+2F6↑j
                move.b  $26(a0),d0
                add.b   d1,d0
                move.w  d0,-(sp)
                jsr     (sub_10980).l
                move.w  (sp)+,d0
                tst.w   d1
                bpl.s   _locret_17508
                asl.w   #8,d1
                addi.b  #$20,d0 ; ' '
                andi.b  #$C0,d0
                beq.s   _loc_17504
                cmpi.b  #$40,d0 ; '@'
                beq.s   _loc_174EA
                cmpi.b  #$80,d0
                beq.s   _loc_174E4
                add.w   d1,$18(a0)
                move.w  #0,$1C(a0)
                btst    #0,$2A(a0)
                bne.s   _locret_174E2
                bset    #5,$2A(a0)

_locret_174E2:                           ; CODE XREF: Knux_InputAcceleration_Path+334↑j
                                        ; Knux_InputAcceleration_Path+354↓j
                rts
; ---------------------------------------------------------------------------

_loc_174E4:                              ; CODE XREF: Knux_InputAcceleration_Path+322↑j
                sub.w   d1,$1A(a0)
                rts
; ---------------------------------------------------------------------------

_loc_174EA:                              ; CODE XREF: Knux_InputAcceleration_Path+31C↑j
                sub.w   d1,$18(a0)
                move.w  #0,$1C(a0)
                btst    #0,$2A(a0)
                beq.s   _locret_174E2
                bset    #5,$2A(a0)
                rts
; ---------------------------------------------------------------------------

_loc_17504:                              ; CODE XREF: Knux_InputAcceleration_Path+316↑j
                add.w   d1,$1A(a0)

_locret_17508:                           ; CODE XREF: Knux_InputAcceleration_Path+2DE↑j
                                        ; Knux_InputAcceleration_Path+2EA↑j ...
                rts
; End of function Knux_InputAcceleration_Path


; =============== S U B R O U T I N E =======================================


sub_1750A:                              ; CODE XREF: Knux_InputAcceleration_Path+22↑p
                move.w  $1C(a0),d0
                beq.s   _loc_17512
                bpl.s   _loc_17544

_loc_17512:                              ; CODE XREF: sub_1750A+4↑j
                bset    #0,$2A(a0)
                bne.s   _loc_17526
                bclr    #5,$2A(a0)
                move.b  #1,$21(a0)

_loc_17526:                              ; CODE XREF: sub_1750A+E↑j
                sub.w   d5,d0
                move.w  d6,d1
                neg.w   d1
                cmp.w   d1,d0
                bgt.s   _loc_17538
                add.w   d5,d0
                cmp.w   d1,d0
                ble.s   _loc_17538
                move.w  d1,d0

_loc_17538:                              ; CODE XREF: sub_1750A+24↑j
                                        ; sub_1750A+2A↑j
                move.w  d0,$1C(a0)
                move.b  #0,$20(a0)
                rts
; ---------------------------------------------------------------------------

_loc_17544:                              ; CODE XREF: sub_1750A+6↑j
                sub.w   d4,d0
                bcc.s   _loc_1754C
                move.w  #$FF80,d0

_loc_1754C:                              ; CODE XREF: sub_1750A+3C↑j
                move.w  d0,$1C(a0)
                move.b  $26(a0),d0
                addi.b  #$20,d0 ; ' '
                andi.b  #$C0,d0
                bne.s   _locret_17594
                cmpi.w  #$400,d0
                blt.s   _locret_17594
                tst.b   $2D(a0)
                bmi.s   _locret_17594
                move.w  #$36,d0 ; '6'
                jsr     (Play_SFX).l
                move.b  #$D,$20(a0)
                bclr    #0,$2A(a0)
                cmpi.b  #$C,$2C(a0)
                bcs.s   _locret_17594
                move.b  #6,5(a6)
                move.b  #$15,$22(a6)

_locret_17594:                           ; CODE XREF: sub_1750A+52↑j
                                        ; sub_1750A+58↑j ...
                rts
; End of function sub_1750A


; =============== S U B R O U T I N E =======================================


sub_17596:                              ; CODE XREF: Knux_InputAcceleration_Path+2E↑p
                move.w  $1C(a0),d0
                bmi.s   _loc_175CA
                bclr    #0,$2A(a0)
                beq.s   _loc_175B0
                bclr    #5,$2A(a0)
                move.b  #1,$21(a0)

_loc_175B0:                              ; CODE XREF: sub_17596+C↑j
                add.w   d5,d0
                cmp.w   d6,d0
                blt.s   _loc_175BE
                sub.w   d5,d0
                cmp.w   d6,d0
                bge.s   _loc_175BE
                move.w  d6,d0

_loc_175BE:                              ; CODE XREF: sub_17596+1E↑j
                                        ; sub_17596+24↑j
                move.w  d0,$1C(a0)
                move.b  #0,$20(a0)
                rts
; ---------------------------------------------------------------------------

_loc_175CA:                              ; CODE XREF: sub_17596+4↑j
                add.w   d4,d0
                bcc.s   _loc_175D2
                move.w  #$80,d0

_loc_175D2:                              ; CODE XREF: sub_17596+36↑j
                move.w  d0,$1C(a0)
                move.b  $26(a0),d0
                addi.b  #$20,d0 ; ' '
                andi.b  #$C0,d0
                bne.s   _locret_1761A
                cmpi.w  #$FC00,d0
                bgt.s   _locret_1761A
                tst.b   $2D(a0)
                bmi.s   _locret_1761A
                move.w  #$36,d0 ; '6'
                jsr     (Play_SFX).l
                move.b  #$D,$20(a0)
                bset    #0,$2A(a0)
                cmpi.b  #$C,$2C(a0)
                bcs.s   _locret_1761A
                move.b  #6,5(a6)
                move.b  #$15,$22(a6)

_locret_1761A:                           ; CODE XREF: sub_17596+4C↑j
                                        ; sub_17596+52↑j ...
                rts
; End of function sub_17596


; =============== S U B R O U T I N E =======================================


Knux_RollSpeed:                         ; CODE XREF: ROM:00017140↑p
                move.w  (a4),d6
                asl.w   #1,d6
                move.w  2(a4),d5
                asr.w   #1,d5
                move.w  #$20,d4 ; ' '
                tst.b   $3D(a0)
                bmi.w   _loc_176C0
                tst.b   $2B(a0)
                bmi.w   _loc_176C0
                tst.w   $32(a0)
                bne.s   _loc_17658
                btst    #2,($FFF602).w
                beq.s   _loc_1764C
                bsr.w   sub_17702

_loc_1764C:                              ; CODE XREF: Knux_RollSpeed+2A↑j
                btst    #3,($FFF602).w
                beq.s   _loc_17658
                bsr.w   sub_17726

_loc_17658:                              ; CODE XREF: Knux_RollSpeed+22↑j
                                        ; Knux_RollSpeed+36↑j
                move.w  $1C(a0),d0
                beq.s   _loc_1767A
                bmi.s   _loc_1766E
                sub.w   d5,d0
                bcc.s   _loc_17668
                move.w  #0,d0

_loc_17668:                              ; CODE XREF: Knux_RollSpeed+46↑j
                move.w  d0,$1C(a0)
                bra.s   _loc_1767A
; ---------------------------------------------------------------------------

_loc_1766E:                              ; CODE XREF: Knux_RollSpeed+42↑j
                add.w   d5,d0
                bcc.s   _loc_17676
                move.w  #0,d0

_loc_17676:                              ; CODE XREF: Knux_RollSpeed+54↑j
                move.w  d0,$1C(a0)

_loc_1767A:                              ; CODE XREF: Knux_RollSpeed+40↑j
                                        ; Knux_RollSpeed+50↑j
                tst.w   $1C(a0)
                bne.s   _loc_176C0
                tst.b   $3D(a0)
                bne.s   _loc_176AE
                bclr    #2,$2A(a0)
                move.b  $1E(a0),d0
                move.b  $44(a0),$1E(a0)
                move.b  $45(a0),$1F(a0)
                move.b  #5,$20(a0)
                sub.b   $44(a0),d0
                ext.w   d0
                add.w   d0,$14(a0)
                bra.s   _loc_176C0
; ---------------------------------------------------------------------------

_loc_176AE:                              ; CODE XREF: Knux_RollSpeed+68↑j
                move.w  #$400,$1C(a0)
                btst    #0,$2A(a0)
                beq.s   _loc_176C0
                neg.w   $1C(a0)

_loc_176C0:                              ; CODE XREF: Knux_RollSpeed+12↑j
                                        ; Knux_RollSpeed+1A↑j ...
                cmpi.w  #$60,(a5) ; '`'
                beq.s   _loc_176CC
                bcc.s   _loc_176CA
                addq.w  #4,(a5)

_loc_176CA:                              ; CODE XREF: Knux_RollSpeed+AA↑j
                subq.w  #2,(a5)

_loc_176CC:                              ; CODE XREF: Knux_RollSpeed+A8↑j
                move.b  $26(a0),d0
                jsr     (GetSineCosine).l
                muls.w  $1C(a0),d0
                asr.l   #8,d0
                move.w  d0,$1A(a0)
                muls.w  $1C(a0),d1
                asr.l   #8,d1
                cmpi.w  #$1000,d1
                ble.s   _loc_176F0
                move.w  #$1000,d1

_loc_176F0:                              ; CODE XREF: Knux_RollSpeed+CE↑j
                cmpi.w  #$F000,d1
                bge.s   _loc_176FA
                move.w  #$F000,d1

_loc_176FA:                              ; CODE XREF: Knux_RollSpeed+D8↑j
                move.w  d1,$18(a0)
                bra.w   _loc_1747E
; End of function Knux_RollSpeed


; =============== S U B R O U T I N E =======================================


sub_17702:                              ; CODE XREF: Knux_RollSpeed+2C↑p
                move.w  $1C(a0),d0
                beq.s   _loc_1770A
                bpl.s   _loc_17718

_loc_1770A:                              ; CODE XREF: sub_17702+4↑j
                bset    #0,$2A(a0)
                move.b  #2,$20(a0)
                rts
; ---------------------------------------------------------------------------

_loc_17718:                              ; CODE XREF: sub_17702+6↑j
                sub.w   d4,d0
                bcc.s   _loc_17720
                move.w  #$FF80,d0

_loc_17720:                              ; CODE XREF: sub_17702+18↑j
                move.w  d0,$1C(a0)
                rts
; End of function sub_17702


; =============== S U B R O U T I N E =======================================


sub_17726:                              ; CODE XREF: Knux_RollSpeed+38↑p
                move.w  $1C(a0),d0
                bmi.s   _loc_1773A
                bclr    #0,$2A(a0)
                move.b  #2,$20(a0)
                rts
; ---------------------------------------------------------------------------

_loc_1773A:                              ; CODE XREF: sub_17726+4↑j
                add.w   d4,d0
                bcc.s   _loc_17742
                move.w  #$80,d0

_loc_17742:                              ; CODE XREF: sub_17726+16↑j
                move.w  d0,$1C(a0)
                rts
; End of function sub_17726


; =============== S U B R O U T I N E =======================================


Knux_ChgJumpDir:                        ; CODE XREF: ROM:0001701E↑p
                                        ; ROM:00017180↑p
                move.w  (a4),d6
                move.w  2(a4),d5
                asl.w   #1,d5
                btst    #4,$2A(a0)
                bne.s   _loc_1779C
                move.w  $18(a0),d0
                btst    #2,($FFF602).w
                beq.s   _loc_1777C
                bset    #0,$2A(a0)
                sub.w   d5,d0
                move.w  d6,d1
                neg.w   d1
                cmp.w   d1,d0
                bgt.s   _loc_1777C
                add.w   d5,d0
                cmp.w   d1,d0
                ble.s   _loc_1777C
                move.w  d1,d0

_loc_1777C:                              ; CODE XREF: Knux_ChgJumpDir+1A↑j
                                        ; Knux_ChgJumpDir+2A↑j ...
                btst    #3,($FFF602).w
                beq.s   _loc_17798
                bclr    #0,$2A(a0)
                add.w   d5,d0
                cmp.w   d6,d0
                blt.s   _loc_17798
                sub.w   d5,d0
                cmp.w   d6,d0
                bge.s   _loc_17798
                move.w  d6,d0

_loc_17798:                              ; CODE XREF: Knux_ChgJumpDir+3A↑j
                                        ; Knux_ChgJumpDir+46↑j ...
                move.w  d0,$18(a0)

_loc_1779C:                              ; CODE XREF: Knux_ChgJumpDir+E↑j
                cmpi.w  #$60,(a5) ; '`'
                beq.s   _loc_177A8
                bcc.s   _loc_177A6
                addq.w  #4,(a5)

_loc_177A6:                              ; CODE XREF: Knux_ChgJumpDir+5A↑j
                subq.w  #2,(a5)

_loc_177A8:                              ; CODE XREF: Knux_ChgJumpDir+58↑j
                cmpi.w  #$FC00,$1A(a0)
                bcs.s   _locret_177D6
                move.w  $18(a0),d0
                move.w  d0,d1
                asr.w   #5,d1
                beq.s   _locret_177D6
                bmi.s   _loc_177CA
                sub.w   d1,d0
                bcc.s   _loc_177C4
                move.w  #0,d0

_loc_177C4:                              ; CODE XREF: Knux_ChgJumpDir+76↑j
                move.w  d0,$18(a0)
                rts
; ---------------------------------------------------------------------------

_loc_177CA:                              ; CODE XREF: Knux_ChgJumpDir+72↑j
                sub.w   d1,d0
                bcs.s   _loc_177D2
                move.w  #0,d0

_loc_177D2:                              ; CODE XREF: Knux_ChgJumpDir+84↑j
                move.w  d0,$18(a0)

_locret_177D6:                           ; CODE XREF: Knux_ChgJumpDir+66↑j
                                        ; Knux_ChgJumpDir+70↑j
                rts
; End of function Knux_ChgJumpDir


; =============== S U B R O U T I N E =======================================


Knux_Roll:                              ; CODE XREF: ROM:00016FD8↑p
                tst.b   $2B(a0)
                bmi.s   _locret_177FE
                move.w  $1C(a0),d0
                bpl.s   _loc_177E6
                neg.w   d0

_loc_177E6:                              ; CODE XREF: Knux_Roll+A↑j
                cmpi.w  #$80,d0
                bcs.s   _locret_177FE
                move.b  ($FFF602).w,d0
                andi.b  #$C,d0
                bne.s   _locret_177FE
                btst    #1,($FFF602).w
                bne.s   _loc_17800

_locret_177FE:                           ; CODE XREF: Knux_Roll+4↑j
                                        ; Knux_Roll+12↑j ...
                rts
; ---------------------------------------------------------------------------

_loc_17800:                              ; CODE XREF: Knux_Roll+24↑j
                btst    #2,$2A(a0)
                beq.s   _loc_1780A
                rts
; ---------------------------------------------------------------------------

_loc_1780A:                              ; CODE XREF: Knux_Roll+2E↑j
                bset    #2,$2A(a0)
                move.b  #$E,$1E(a0)
                move.b  #7,$1F(a0)
                move.b  #2,$20(a0)
                addq.w  #5,$14(a0)
                move.w  #$3C,d0 ; '<'
                jsr     (Play_SFX).l
                tst.w   $1C(a0)
                bne.s   _locret_1783C
                move.w  #$200,$1C(a0)

_locret_1783C:                           ; CODE XREF: Knux_Roll+5C↑j
                rts
; End of function Knux_Roll


; =============== S U B R O U T I N E =======================================


Knux_Jump:                              ; CODE XREF: ROM:00016FCC↑p
                                        ; ROM:00017138↑p
                move.b  ($FFF603).w,d0
                andi.b  #$70,d0 ; 'p'
                beq.w   _locret_178FE
                moveq   #0,d0
                move.b  $26(a0),d0
                addi.b  #-$80,d0
                movem.l a4-a6,-(sp)
                jsr     (CalcRoomOverHead).l
                movem.l (sp)+,a4-a6
                cmpi.w  #6,d1
                blt.w   _locret_178FE
                move.w  #$600,d2
                tst.b   ($FFFE19).w
                beq.s   _loc_17876
                move.w  #$700,d2

_loc_17876:                              ; CODE XREF: Knux_Jump+32↑j
                btst    #6,$2A(a0)
                beq.s   _loc_17882
                move.w  #$300,d2

_loc_17882:                              ; CODE XREF: Knux_Jump+3E↑j
                moveq   #0,d0
                move.b  $26(a0),d0
                subi.b  #$40,d0 ; '@'
                jsr     (GetSineCosine).l
                muls.w  d2,d1
                asr.l   #8,d1
                add.w   d1,$18(a0)
                muls.w  d2,d0
                asr.l   #8,d0
                add.w   d0,$1A(a0)
                bset    #1,$2A(a0)
                bclr    #5,$2A(a0)
                addq.l  #4,sp
                move.b  #1,$40(a0)
                clr.b   $3C(a0)
                move.w  #$62,d0 ; 'b'
                jsr     (Play_SFX).l
                move.b  $44(a0),$1E(a0)
                move.b  $45(a0),$1F(a0)
                btst    #2,$2A(a0)
                bne.s   _loc_17900
                move.b  #$E,$1E(a0)
                move.b  #7,$1F(a0)
                move.b  #2,$20(a0)
                bset    #2,$2A(a0)
                move.b  $1E(a0),d0
                sub.b   $44(a0),d0
                ext.w   d0
                sub.w   d0,$14(a0)

_locret_178FE:                           ; CODE XREF: Knux_Jump+8↑j
                                        ; Knux_Jump+26↑j
                rts
; ---------------------------------------------------------------------------

_loc_17900:                              ; CODE XREF: Knux_Jump+98↑j
                bset    #4,$2A(a0)
                rts
; End of function Knux_Jump


; =============== S U B R O U T I N E =======================================


Knux_JumpHeight:                        ; CODE XREF: ROM:0001701A↑p
                                        ; ROM:Knux_Spin_Freespace↑p
                tst.b   $40(a0)
                beq.s   _loc_17936
                move.w  #$FC00,d1
                btst    #6,$2A(a0)
                beq.s   _loc_1791E
                move.w  #$FE00,d1

_loc_1791E:                              ; CODE XREF: Knux_JumpHeight+10↑j
                cmp.w   $1A(a0),d1
                ble.w   Knux_Test_For_Flight
                move.b  ($FFF602).w,d0
                andi.b  #$70,d0 ; 'p'
                bne.s   _locret_17934
                move.w  d1,$1A(a0)

_locret_17934:                           ; CODE XREF: Knux_JumpHeight+26↑j
                rts
; ---------------------------------------------------------------------------

_loc_17936:                              ; CODE XREF: Knux_JumpHeight+4↑j
                tst.b   $3D(a0)
                bne.s   _locret_1794A
                cmpi.w  #$F040,$1A(a0)
                bge.s   _locret_1794A
                move.w  #$F040,$1A(a0)

_locret_1794A:                           ; CODE XREF: Knux_JumpHeight+32↑j
                                        ; Knux_JumpHeight+3A↑j
                rts
; ---------------------------------------------------------------------------

Knux_Test_For_Flight:                   ; CODE XREF: Knux_JumpHeight+1A↑j
                tst.b   $2F(a0)
                bne.w   _locret_179D8
                move.b  ($FFF603).w,d0
                andi.b  #$70,d0 ; 'p'
                beq.w   _locret_179D8
                btst    #2,$2A(a0)
                beq.s   _loc_17988
                bclr    #2,$2A(a0)
                move.b  $1E(a0),d1
                move.b  $44(a0),$1E(a0)
                move.b  $45(a0),$1F(a0)
                sub.b   $44(a0),d1
                ext.w   d1
                add.w   d1,$14(a0)

_loc_17988:                              ; CODE XREF: Knux_JumpHeight+5E↑j
                bclr    #4,$2A(a0)
                move.b  #1,$2F(a0)
                move.w  $1C(a0),d0
                beq.s   _loc_179BE
                bpl.s   _loc_1799E
                neg.w   d0

_loc_1799E:                              ; CODE XREF: Knux_JumpHeight+92↑j
                cmpi.w  #$400,d0
                bcc.s   _loc_179A8
                move.w  #$400,d0

_loc_179A8:                              ; CODE XREF: Knux_JumpHeight+9A↑j
                bclr    #0,$2A(a0)
                tst.w   $1C(a0)
                bpl.s   _loc_179BC
                bset    #0,$2A(a0)
                neg.w   d0

_loc_179BC:                              ; CODE XREF: Knux_JumpHeight+AA↑j
                bra.s   _loc_179CC
; ---------------------------------------------------------------------------

_loc_179BE:                              ; CODE XREF: Knux_JumpHeight+90↑j
                move.w  #$400,d0
                btst    #0,$2A(a0)
                beq.s   _loc_179CC
                neg.w   d0

_loc_179CC:                              ; CODE XREF: Knux_JumpHeight:_loc_179BC↑j
                                        ; Knux_JumpHeight+C0↑j
                move.w  d0,$1C(a0)
                move.w  d0,$18(a0)
                bsr.w   Knux_Set_Flying_Animation

_locret_179D8:                           ; CODE XREF: Knux_JumpHeight+48↑j
                                        ; Knux_JumpHeight+54↑j
                rts
; End of function Knux_JumpHeight


; =============== S U B R O U T I N E =======================================


Knux_Spindash:                          ; CODE XREF: ROM:Knux_Stand_Path↑p

; FUNCTION CHUNK AT ROM:00011290 SIZE 0000004A BYTES

                tst.b   $3D(a0)
                bne.s   _loc_17A4E
                cmpi.b  #8,$20(a0)
                bne.s   _locret_17A4C
                move.b  ($FFF603).w,d0
                andi.b  #$70,d0 ; 'p'
                beq.w   _locret_17A4C
                move.b  #9,$20(a0)
                move.w  #$FFAB,d0
                jsr     (Play_SFX).l
                addq.l  #4,sp
                move.b  #1,$3D(a0)
                move.w  #0,$3E(a0)
                cmpi.b  #$C,$2C(a0)
                bcs.s   _loc_17A20
                move.b  #2,$20(a6)

_loc_17A20:                              ; CODE XREF: Knux_Spindash+3E↑j
                jsr     (Player_LevelBound).l
                jsr     (Player_AnglePos).l
                tst.b   ($FFF664).w
                beq.s   _locret_17A4C
                jsr     (sub_10BA2).l
                tst.w   d1
                bmi.w   JmpTo_Kill_Character
                movem.l a4-a6,-(sp)
                jsr     (CheckLeftWallDist).l
                movem.l (sp)+,a4-a6
                tst.w   d1
                bpl.s   _locret_17A4C
                sub.w   d1,$10(a0)

_locret_17A4C:                           ; CODE XREF: Knux_Spindash+C↑j
                                        ; Knux_Spindash+16↑j ...
                rts
; ---------------------------------------------------------------------------

_loc_17A4E:                              ; CODE XREF: Knux_Spindash+4↑j
                move.b  ($FFF602).w,d0
                btst    #1,d0
                bne.w   _loc_17AFA
                move.b  #$E,$1E(a0)
                move.b  #7,$1F(a0)
                move.b  #2,$20(a0)
                addq.w  #5,$14(a0)
                move.b  #0,$3D(a0)
                moveq   #0,d0
                move.b  $3E(a0),d0
                add.w   d0,d0
                move.w  word_17AD6(pc,d0.w),$1C(a0)
                tst.b   ($FFFE19).w
                beq.s   _loc_17A90
                move.w  word_17AE8(pc,d0.w),$1C(a0)

_loc_17A90:                              ; CODE XREF: Knux_Spindash+AE↑j
                move.w  $1C(a0),d0
                subi.w  #$800,d0
                add.w   d0,d0
                andi.w  #$1F00,d0
                neg.w   d0
                addi.w  #$2000,d0
                lea     ($FFEE24).w,a1
                cmpa.w  #$B000,a0
                beq.s   _loc_17AB2
                lea     ($FFEE28).w,a1

_loc_17AB2:                              ; CODE XREF: Knux_Spindash+D2↑j
                move.w  d0,(a1)
                btst    #0,$2A(a0)
                beq.s   _loc_17AC0
                neg.w   $1C(a0)

_loc_17AC0:                              ; CODE XREF: Knux_Spindash+E0↑j
                bset    #2,$2A(a0)
                move.b  #0,$20(a6)
                moveq   #$FFFFFFB6,d0
                jsr     (Play_SFX).l
                bra.s   _loc_17B42
; ---------------------------------------------------------------------------
word_17AD6:     dc.w   $800             ; DATA XREF: Knux_Spindash+A4↑r
                dc.w   $880
                dc.w   $900
                dc.w   $980
                dc.w   $A00
                dc.w   $A80
                dc.w   $B00
                dc.w   $B80
                dc.w   $C00
word_17AE8:     dc.w   $B00             ; DATA XREF: Knux_Spindash+B0↑r
                dc.w   $B80
                dc.w   $C00
                dc.w   $C80
                dc.w   $D00
                dc.w   $D80
                dc.w   $E00
                dc.w   $E80
                dc.w   $F00
; ---------------------------------------------------------------------------

_loc_17AFA:                              ; CODE XREF: Knux_Spindash+7C↑j
                tst.w   $3E(a0)
                beq.s   _loc_17B12
                move.w  $3E(a0),d0
                lsr.w   #5,d0
                sub.w   d0,$3E(a0)
                bcc.s   _loc_17B12
                move.w  #0,$3E(a0)

_loc_17B12:                              ; CODE XREF: Knux_Spindash+124↑j
                                        ; Knux_Spindash+130↑j
                move.b  ($FFF603).w,d0
                andi.b  #$70,d0 ; 'p'
                beq.w   _loc_17B42
                move.w  #$900,$20(a0)
                move.w  #$FFAB,d0
                jsr     (Play_SFX).l
                addi.w  #$200,$3E(a0)
                cmpi.w  #$800,$3E(a0)
                bcs.s   _loc_17B42
                move.w  #$800,$3E(a0)

_loc_17B42:                              ; CODE XREF: Knux_Spindash+FA↑j
                                        ; Knux_Spindash+140↑j ...
                addq.l  #4,sp
                cmpi.w  #$60,(a5) ; '`'
                beq.s   _loc_17B50
                bcc.s   _loc_17B4E
                addq.w  #4,(a5)

_loc_17B4E:                              ; CODE XREF: Knux_Spindash+170↑j
                subq.w  #2,(a5)

_loc_17B50:                              ; CODE XREF: Knux_Spindash+16E↑j
                jsr     (Player_LevelBound).l
                jsr     (Player_AnglePos).l
                tst.b   ($FFF664).w
                beq.s   _locret_17B7C
                jsr     (sub_10BA2).l
                tst.w   d1
                bmi.w   JmpTo_Kill_Character
                movem.l a4-a6,-(sp)
                jsr     (CheckLeftWallDist).l
                movem.l (sp)+,a4-a6
                tst.w   d1
                bpl.s   _locret_17B7C
                sub.w   d1,$10(a0)

_locret_17B7C:                           ; CODE XREF: Knux_Spindash+182↑j
                                        ; Knux_Spindash+19C↑j
                rts
; End of function Knux_Spindash


; =============== S U B R O U T I N E =======================================


Knux_SlopeResist:                       ; CODE XREF: ROM:00016FD0↑p
                move.b  $26(a0),d0
                addi.b  #$60,d0 ; '`'
                cmpi.b  #$C0,d0
                bcc.s   _locret_17BB2
                move.b  $26(a0),d0
                jsr     (GetSineCosine).l
                muls.w  #$20,d0 ; ' '
                asr.l   #8,d0
                tst.w   $1C(a0)
                beq.s   _loc_17BB4
                bmi.s   _loc_17BAE
                tst.w   d0
                beq.s   _locret_17BAC
                add.w   d0,$1C(a0)

_locret_17BAC:                           ; CODE XREF: Knux_SlopeResist+28↑j
                rts
; ---------------------------------------------------------------------------

_loc_17BAE:                              ; CODE XREF: Knux_SlopeResist+24↑j
                add.w   d0,$1C(a0)

_locret_17BB2:                           ; CODE XREF: Knux_SlopeResist+C↑j
                                        ; Knux_SlopeResist+40↓j
                rts
; ---------------------------------------------------------------------------

_loc_17BB4:                              ; CODE XREF: Knux_SlopeResist+22↑j
                move.w  d0,d1
                bpl.s   _loc_17BBA
                neg.w   d1

_loc_17BBA:                              ; CODE XREF: Knux_SlopeResist+38↑j
                cmpi.w  #$D,d1
                bcs.s   _locret_17BB2
                add.w   d0,$1C(a0)
                rts
; End of function Knux_SlopeResist


; =============== S U B R O U T I N E =======================================


Knux_RollRepel:                         ; CODE XREF: ROM:_loc_1713C↑p
                move.b  $26(a0),d0
                addi.b  #$60,d0 ; '`'
                cmpi.b  #$C0,d0
                bcc.s   _locret_17C00
                move.b  $26(a0),d0
                jsr     (GetSineCosine).l
                muls.w  #$50,d0 ; 'P'
                asr.l   #8,d0
                tst.w   $1C(a0)
                bmi.s   _loc_17BF6
                tst.w   d0
                bpl.s   _loc_17BF0
                asr.l   #2,d0

_loc_17BF0:                              ; CODE XREF: Knux_RollRepel+26↑j
                add.w   d0,$1C(a0)
                rts
; ---------------------------------------------------------------------------

_loc_17BF6:                              ; CODE XREF: Knux_RollRepel+22↑j
                tst.w   d0
                bmi.s   _loc_17BFC
                asr.l   #2,d0

_loc_17BFC:                              ; CODE XREF: Knux_RollRepel+32↑j
                add.w   d0,$1C(a0)

_locret_17C00:                           ; CODE XREF: Knux_RollRepel+C↑j
                rts
; End of function Knux_RollRepel


; =============== S U B R O U T I N E =======================================


Knux_SlopeRepel:                        ; CODE XREF: ROM:00016FEA↑p
                                        ; ROM:00017152↑p
                nop
                tst.b   $3C(a0)
                bne.s   _locret_17C46
                tst.w   $32(a0)
                bne.s   _loc_17C5E
                move.b  $26(a0),d0
                addi.b  #$18,d0
                cmpi.b  #$30,d0 ; '0'
                bcs.s   _locret_17C46
                move.w  $1C(a0),d0
                bpl.s   _loc_17C26
                neg.w   d0

_loc_17C26:                              ; CODE XREF: Knux_SlopeRepel+20↑j
                cmpi.w  #$280,d0
                bcc.s   _locret_17C46
                move.w  #$1E,$32(a0)
                move.b  $26(a0),d0
                addi.b  #$30,d0 ; '0'
                cmpi.b  #$60,d0 ; '`'
                bcs.s   _loc_17C48
                bset    #1,$2A(a0)

_locret_17C46:                           ; CODE XREF: Knux_SlopeRepel+6↑j
                                        ; Knux_SlopeRepel+1A↑j ...
                rts
; ---------------------------------------------------------------------------

_loc_17C48:                              ; CODE XREF: Knux_SlopeRepel+3C↑j
                cmpi.b  #$30,d0 ; '0'
                bcs.s   _loc_17C56
                addi.w  #$80,$1C(a0)
                rts
; ---------------------------------------------------------------------------

_loc_17C56:                              ; CODE XREF: Knux_SlopeRepel+4A↑j
                subi.w  #$80,$1C(a0)
                rts
; ---------------------------------------------------------------------------

_loc_17C5E:                              ; CODE XREF: Knux_SlopeRepel+C↑j
                subq.w  #1,$32(a0)
                rts
; End of function Knux_SlopeRepel


; =============== S U B R O U T I N E =======================================


Knux_JumpAngle:                         ; CODE XREF: ROM:_loc_1703A↑p
                                        ; ROM:00017056↑p ...
                move.b  $26(a0),d0
                beq.s   _loc_17C7E
                bpl.s   _loc_17C74
                addq.b  #2,d0
                bcc.s   _loc_17C72
                moveq   #0,d0

_loc_17C72:                              ; CODE XREF: Knux_JumpAngle+A↑j
                bra.s   _loc_17C7A
; ---------------------------------------------------------------------------

_loc_17C74:                              ; CODE XREF: Knux_JumpAngle+6↑j
                subq.b  #2,d0
                bcc.s   _loc_17C7A
                moveq   #0,d0

_loc_17C7A:                              ; CODE XREF: Knux_JumpAngle:_loc_17C72↑j
                                        ; Knux_JumpAngle+12↑j
                move.b  d0,$26(a0)

_loc_17C7E:                              ; CODE XREF: Knux_JumpAngle+4↑j
                move.b  $27(a0),d0
                beq.s   _locret_17CC2
                tst.w   $1C(a0)
                bmi.s   _loc_17CA2

_loc_17C8A:                              ; CODE XREF: Knux_JumpAngle+42↓j
                move.b  $31(a0),d1
                add.b   d1,d0
                bcc.s   _loc_17CA0
                subq.b  #1,$30(a0)
                bcc.s   _loc_17CA0
                move.b  #0,$30(a0)
                moveq   #0,d0

_loc_17CA0:                              ; CODE XREF: Knux_JumpAngle+2C↑j
                                        ; Knux_JumpAngle+32↑j
                bra.s   _loc_17CBE
; ---------------------------------------------------------------------------

_loc_17CA2:                              ; CODE XREF: Knux_JumpAngle+24↑j
                tst.b   $2D(a0)
                bmi.s   _loc_17C8A
                move.b  $31(a0),d1
                sub.b   d1,d0
                bcc.s   _loc_17CBE
                subq.b  #1,$30(a0)
                bcc.s   _loc_17CBE
                move.b  #0,$30(a0)
                moveq   #0,d0

_loc_17CBE:                              ; CODE XREF: Knux_JumpAngle:_loc_17CA0↑j
                                        ; Knux_JumpAngle+4A↑j ...
                move.b  d0,$27(a0)

_locret_17CC2:                           ; CODE XREF: Knux_JumpAngle+1E↑j
                rts
; End of function Knux_JumpAngle

; ---------------------------------------------------------------------------

_loc_17CC4:                              ; DATA XREF: ROM:Knuckles_Index↑o
                tst.w   ($FFFFFA).w
                beq.s   _loc_17CDE
                btst    #4,($FFF605).w
                beq.s   _loc_17CDE
                move.w  #1,($FFFE08).w
                clr.b   ($FFF7CA).w
                rts
; ---------------------------------------------------------------------------

_loc_17CDE:                              ; CODE XREF: ROM:00017CC8↑j
                                        ; ROM:00017CD0↑j
                jsr     MoveSprite2
                addi.w  #$30,$1A(a0) ; '0'
                btst    #6,$2A(a0)
                beq.s   _loc_17CF8
                subi.w  #$20,$1A(a0) ; ' '

_loc_17CF8:                              ; CODE XREF: ROM:00017CF0↑j
                cmpi.w  #$FF00,($FFEE18).w
                bne.s   _loc_17D08
                move.w  ($FFEEAA).w,d0
                and.w   d0,$14(a0)

_loc_17D08:                              ; CODE XREF: ROM:00017CFE↑j
                bsr.w   sub_17D1E
                jsr     (Player_LevelBound).l
                jsr     (Sonic_RecordPos).l
                bsr.w   sub_17E16
                jmp     Draw_Sprite

; =============== S U B R O U T I N E =======================================


sub_17D1E:                              ; CODE XREF: ROM:_loc_17D08↑p

; FUNCTION CHUNK AT ROM:00011290 SIZE 0000004A BYTES

                tst.b   ($FFF665).w
                bne.s   _loc_17D34
                move.w  ($FFEE1A).w,d0
                addi.w  #$E0,d0
                cmp.w   $14(a0),d0
                blt.w   _loc_17D7A

_loc_17D34:                              ; CODE XREF: sub_17D1E+4↑j
                movem.l a4-a6,-(sp)
                jsr     (Sonic_DoLevelCollision).l
                movem.l (sp)+,a4-a6
                btst    #1,$2A(a0)
                bne.s   _locret_17D78
                moveq   #0,d0
                move.w  d0,$1A(a0)
                move.w  d0,$18(a0)
                move.w  d0,$1C(a0)
                move.b  d0,$2E(a0)
                move.b  #0,$20(a0)
                move.w  #$100,8(a0)
                move.b  #2,5(a0)
                move.b  #$78,$34(a0) ; 'x'
                move.b  #0,$3D(a0)

_locret_17D78:                           ; CODE XREF: sub_17D1E+28↑j
                rts
; ---------------------------------------------------------------------------

_loc_17D7A:                              ; CODE XREF: sub_17D1E+12↑j
                jmp     Kill_Character
; End of function sub_17D1E

; ---------------------------------------------------------------------------

_loc_17D80:                              ; DATA XREF: ROM:Knuckles_Index↑o
                tst.w   ($FFFFFA).w
                beq.s   _loc_17D9A
                btst    #4,($FFF605).w
                beq.s   _loc_17D9A
                move.w  #1,($FFFE08).w
                clr.b   ($FFF7CA).w
                rts
; ---------------------------------------------------------------------------

_loc_17D9A:                              ; CODE XREF: ROM:00017D84↑j
                                        ; ROM:00017D8C↑j
                jsr     (sub_13230).l
                jsr     MoveSprite
                jsr     (Sonic_RecordPos).l
                bsr.w   sub_17E16
                jmp     Draw_Sprite
; ---------------------------------------------------------------------------

_loc_17DB2:                              ; DATA XREF: ROM:Knuckles_Index↑o
                tst.w   $3E(a0)
                beq.s   _locret_17DC4
                subq.w  #1,$3E(a0)
                bne.s   _locret_17DC4
                move.w  #1,($FFFE02).w

_locret_17DC4:                           ; CODE XREF: ROM:00017DB6↑j
                                        ; ROM:00017DBC↑j
                rts
; ---------------------------------------------------------------------------

_loc_17DC6:                              ; DATA XREF: ROM:Knuckles_Index↑o
                tst.w   ($FFEE00).w
                bne.s   _loc_17DD8
                tst.w   ($FFEE02).w
                bne.s   _loc_17DD8
                move.b  #2,5(a0)

_loc_17DD8:                              ; CODE XREF: ROM:00017DCA↑j
                                        ; ROM:00017DD0↑j
                bsr.w   sub_17E16
                jmp     Draw_Sprite
; ---------------------------------------------------------------------------

_loc_17DE2:                              ; DATA XREF: ROM:Knuckles_Index↑o
                tst.w   ($FFFFFA).w
                beq.s   _loc_17DFC
                btst    #4,($FFF605).w
                beq.s   _loc_17DFC
                move.w  #1,($FFFE08).w
                clr.b   ($FFF7CA).w
                rts
; ---------------------------------------------------------------------------

_loc_17DFC:                              ; CODE XREF: ROM:00017DE6↑j
                                        ; ROM:00017DEE↑j
                jsr     MoveSprite2
                addi.w  #$10,$1A(a0)
                jsr     (Sonic_RecordPos).l
                bsr.w   sub_17E16
                jmp     Draw_Sprite

; =============== S U B R O U T I N E =======================================


sub_17E16:                              ; CODE XREF: ROM:00017D14↑p
                                        ; ROM:00017DA8↑p ...
                bsr.s   Animate_Knuckles
                bra.w   Knuckles_Load_PLC
; End of function sub_17E16


; =============== S U B R O U T I N E =======================================


Animate_Knuckles:                       ; CODE XREF: ROM:00016DFC↑p
                                        ; sub_17E16↑p
                lea     (AniKnuckles).l,a1
                tst.b   ($FFFE19).w
                beq.s   _loc_17E2E
                lea     (AniSuperKnuckles).l,a1

_loc_17E2E:                              ; CODE XREF: Animate_Knuckles+A↑j
                moveq   #0,d0
                move.b  $20(a0),d0
                cmp.b   $21(a0),d0
                beq.s   _loc_17E50
                move.b  d0,$21(a0)
                move.b  #0,$23(a0)
                move.b  #0,$24(a0)
                bclr    #5,$2A(a0)

_loc_17E50:                              ; CODE XREF: Animate_Knuckles+1C↑j
                add.w   d0,d0
                adda.w  (a1,d0.w),a1
                move.b  (a1),d0
                bmi.s   _loc_17EC0
                move.b  $2A(a0),d1
                andi.b  #1,d1
                andi.b  #$FC,4(a0)
                or.b    d1,4(a0)
                subq.b  #1,$24(a0)
                bpl.s   _locret_17E8E
                move.b  d0,$24(a0)

_loc_17E76:                              ; CODE XREF: Animate_Knuckles+204↓j
                                        ; Animate_Knuckles+24A↓j
                moveq   #0,d1
                move.b  $23(a0),d1
                move.b  1(a1,d1.w),d0
                cmpi.b  #$FC,d0
                bcc.s   _loc_17E90

_loc_17E86:                              ; CODE XREF: Animate_Knuckles+82↓j
                                        ; Animate_Knuckles+96↓j
                move.b  d0,$22(a0)
                addq.b  #1,$23(a0)

_locret_17E8E:                           ; CODE XREF: Animate_Knuckles+54↑j
                                        ; Animate_Knuckles+1C4↓j ...
                rts
; ---------------------------------------------------------------------------

_loc_17E90:                              ; CODE XREF: Animate_Knuckles+68↑j
                addq.b  #1,d0
                bne.s   _loc_17EA0
                move.b  #0,$23(a0)
                move.b  1(a1),d0
                bra.s   _loc_17E86
; ---------------------------------------------------------------------------

_loc_17EA0:                              ; CODE XREF: Animate_Knuckles+76↑j
                addq.b  #1,d0
                bne.s   _loc_17EB4
                move.b  2(a1,d1.w),d0
                sub.b   d0,$23(a0)
                sub.b   d0,d1
                move.b  1(a1,d1.w),d0
                bra.s   _loc_17E86
; ---------------------------------------------------------------------------

_loc_17EB4:                              ; CODE XREF: Animate_Knuckles+86↑j
                addq.b  #1,d0
                bne.s   _locret_17EBE
                move.b  2(a1,d1.w),$20(a0)

_locret_17EBE:                           ; CODE XREF: Animate_Knuckles+9A↑j
                rts
; ---------------------------------------------------------------------------
AniSuperKnuckles00 = AniKnuckles00
AniSuperKnuckles01 = AniKnuckles01
AniSuperKnuckles04 = AniKnuckles04

_loc_17EC0:                              ; CODE XREF: Animate_Knuckles+3C↑j
                addq.b  #1,d0
                bne.w   _loc_17FDC
                moveq   #0,d0
                tst.b   $2D(a0)
                bmi.w   JmpTo_Anim_Tumble
                move.b  $27(a0),d0
                bne.w   JmpTo_Anim_Tumble
                moveq   #0,d1
                move.b  $26(a0),d0
                bmi.s   _loc_17EE4
                beq.s   _loc_17EE4
                subq.b  #1,d0

_loc_17EE4:                              ; CODE XREF: Animate_Knuckles+C2↑j
                                        ; Animate_Knuckles+C4↑j
                move.b  $2A(a0),d2
                andi.b  #1,d2
                bne.s   _loc_17EF0
                not.b   d0

_loc_17EF0:                              ; CODE XREF: Animate_Knuckles+D0↑j
                addi.b  #$10,d0
                bpl.s   _loc_17EF8
                moveq   #3,d1

_loc_17EF8:                              ; CODE XREF: Animate_Knuckles+D8↑j
                andi.b  #$FC,4(a0)
                eor.b   d1,d2
                or.b    d2,4(a0)
                btst    #5,$2A(a0)
                bne.w   _loc_18024
                lsr.b   #4,d0
                andi.b  #6,d0
                move.w  $1C(a0),d2
                bpl.s   _loc_17F1C
                neg.w   d2

_loc_17F1C:                              ; CODE XREF: Animate_Knuckles+FC↑j
                tst.b   $2B(a0)
                bpl.w   _loc_17F26
                add.w   d2,d2

_loc_17F26:                              ; CODE XREF: Animate_Knuckles+104↑j
                tst.b   ($FFFE19).w
                bne.s   _loc_17F82
                lea     (AniKnuckles01).l,a1
                cmpi.w  #$600,d2
                bcc.s   _loc_17F40
                lea     (AniKnuckles00).l,a1
                add.b   d0,d0

_loc_17F40:                              ; CODE XREF: Animate_Knuckles+11A↑j
                add.b   d0,d0
                move.b  d0,d3
                moveq   #0,d1
                move.b  $23(a0),d1
                move.b  1(a1,d1.w),d0
                cmpi.b  #$FF,d0
                bne.s   _loc_17F5E
                move.b  #0,$23(a0)
                move.b  1(a1),d0

_loc_17F5E:                              ; CODE XREF: Animate_Knuckles+136↑j
                move.b  d0,$22(a0)
                add.b   d3,$22(a0)
                subq.b  #1,$24(a0)
                bpl.s   _locret_17F80
                neg.w   d2
                addi.w  #$800,d2
                bpl.s   _loc_17F76
                moveq   #0,d2

_loc_17F76:                              ; CODE XREF: Animate_Knuckles+156↑j
                lsr.w   #8,d2
                move.b  d2,$24(a0)
                addq.b  #1,$23(a0)

_locret_17F80:                           ; CODE XREF: Animate_Knuckles+14E↑j
                rts
; ---------------------------------------------------------------------------

_loc_17F82:                              ; CODE XREF: Animate_Knuckles+10E↑j
                lea     (AniSuperKnuckles01).l,a1
                cmpi.w  #$800,d2
                bcc.s   _loc_17F9A
                lea     (AniSuperKnuckles00).l,a1
                add.b   d0,d0
                add.b   d0,d0
                bra.s   _loc_17F9C
; ---------------------------------------------------------------------------

_loc_17F9A:                              ; CODE XREF: Animate_Knuckles+170↑j
                add.b   d0,d0

_loc_17F9C:                              ; CODE XREF: Animate_Knuckles+17C↑j
                move.b  d0,d3
                moveq   #0,d1
                move.b  $23(a0),d1
                move.b  1(a1,d1.w),d0
                cmpi.b  #$FF,d0
                bne.s   _loc_17FB8
                move.b  #0,$23(a0)
                move.b  1(a1),d0

_loc_17FB8:                              ; CODE XREF: Animate_Knuckles+190↑j
                move.b  d0,$22(a0)
                add.b   d3,$22(a0)
                subq.b  #1,$24(a0)
                bpl.s   _locret_17FDA
                neg.w   d2
                addi.w  #$800,d2
                bpl.s   _loc_17FD0
                moveq   #0,d2

_loc_17FD0:                              ; CODE XREF: Animate_Knuckles+1B0↑j
                lsr.w   #8,d2
                move.b  d2,$24(a0)
                addq.b  #1,$23(a0)

_locret_17FDA:                           ; CODE XREF: Animate_Knuckles+1A8↑j
                rts
; ---------------------------------------------------------------------------

_loc_17FDC:                              ; CODE XREF: Animate_Knuckles+A6↑j
                subq.b  #1,$24(a0)
                bpl.w   _locret_17E8E
                move.w  $1C(a0),d2
                bpl.s   _loc_17FEC
                neg.w   d2

_loc_17FEC:                              ; CODE XREF: Animate_Knuckles+1CC↑j
                lea     (AniKnuckles03).l,a1
                cmpi.w  #$600,d2
                bcc.s   _loc_17FFE
                lea     (AniKnuckles02).l,a1

_loc_17FFE:                              ; CODE XREF: Animate_Knuckles+1DA↑j
                neg.w   d2
                addi.w  #$400,d2
                bpl.s   _loc_18008
                moveq   #0,d2

_loc_18008:                              ; CODE XREF: Animate_Knuckles+1E8↑j
                lsr.w   #8,d2
                move.b  d2,$24(a0)
                move.b  $2A(a0),d1
                andi.b  #1,d1
                andi.b  #$FC,4(a0)
                or.b    d1,4(a0)
                bra.w   _loc_17E76
; ---------------------------------------------------------------------------

_loc_18024:                              ; CODE XREF: Animate_Knuckles+EE↑j
                subq.b  #1,$24(a0)
                bpl.w   _locret_17E8E
                move.w  $1C(a0),d2
                bmi.s   _loc_18034
                neg.w   d2

_loc_18034:                              ; CODE XREF: Animate_Knuckles+214↑j
                addi.w  #$800,d2
                bpl.s   _loc_1803C
                moveq   #0,d2

_loc_1803C:                              ; CODE XREF: Animate_Knuckles+21C↑j
                lsr.w   #6,d2
                move.b  d2,$24(a0)
                lea     (AniKnuckles04).l,a1
                tst.b   ($FFFE19).w
                beq.s   _loc_18054
                lea     (AniSuperKnuckles04).l,a1

_loc_18054:                              ; CODE XREF: Animate_Knuckles+230↑j
                move.b  $2A(a0),d1
                andi.b  #1,d1
                andi.b  #$FC,4(a0)
                or.b    d1,4(a0)
                bra.w   _loc_17E76
; End of function Animate_Knuckles

; ---------------------------------------------------------------------------
AniSuperKnuckles:
AniKnuckles:
		include "General/Sprites/Knuckles/Anim - Knuckles.asm"

; =============== S U B R O U T I N E =======================================


Knuckles_Load_PLC:                      ; CODE XREF: ROM:_loc_16C70↑p
                                        ; ROM:00016E00↑p ...
                moveq   #0,d0
                move.b  $22(a0),d0
; End of function Knuckles_Load_PLC

; START OF FUNCTION CHUNK FOR Perform_Player_DPLC

Knuckles_Load_PLC2:                     ; CODE XREF: Perform_Player_DPLC+10↑j
                cmp.b   ($FFF766).w,d0
                beq.s   _locret_18284
                move.b  d0,($FFF766).w
                lea     (PLC_Knuckles).l,a2
                tst.b   ($FFFE19).w
                beq.s   _loc_18246
                lea     (PLC_SuperSonic).l,a2

_loc_18246:                              ; CODE XREF: Perform_Player_DPLC+4A8C↑j
                add.w   d0,d0
                adda.w  (a2,d0.w),a2
                move.w  (a2)+,d5
                subq.w  #1,d5
                bmi.s   _locret_18284
                move.w  #$D000,d4
                move.l  #ArtUnc_Knux,d6

_loc_1825C:                              ; CODE XREF: Perform_Player_DPLC+4ACE↓j
                moveq   #0,d1
                move.w  (a2)+,d1
                move.w  d1,d3
                lsr.w   #8,d3
                andi.w  #$F0,d3
                addi.w  #$10,d3
                andi.w  #$FFF,d1
                lsl.l   #5,d1
                add.l   d6,d1
                move.w  d4,d2
                add.w   d3,d4
                add.w   d3,d4
                jsr     (Add_To_DMA_Queue).l
                dbf     d5,_loc_1825C

_locret_18284:                           ; CODE XREF: Perform_Player_DPLC+4A7C↑j
                                        ; Perform_Player_DPLC+4A9E↑j
                rts
; END OF FUNCTION CHUNK FOR Perform_Player_DPLC

; ---------------------------------------------------------------------------

JmpTo_Anim_Tumble:
		jmp     (Anim_Tumble).l
; ---------------------------------------------------------------------------

JmpTo_Kill_Character:
		jmp     (Kill_Character).l
; ---------------------------------------------------------------------------
Map_Knuckles:
		include "General/Sprites/Knuckles/Map - Knuckles.asm"
PLC_Knuckles:
		include "General/Sprites/Knuckles/DPLC - Knuckles.asm"
		align $8000
ArtUnc_Knux:
		binclude "General/Sprites/Knuckles/Art/Knuckles.unc"
		even
ArtUnc_AniLRZ__BG:
		binclude "Levels/LRZ/Animated Tiles/BG 1.unc"
		even
ArtUnc_AniLRZ__BG2:
		binclude "Levels/LRZ/Animated Tiles/BG 2.unc"
		even
LRZ_16x16_Primary_Kos:
		binclude "Levels/LRZ/Blocks/Primary.kos"
		even
ArtKosM_LRZ_Primary:
		binclude "Levels/LRZ/Tiles/Primary.kosm"
		even
LRZ_128x128_Primary_Kos:
		binclude "Levels/LRZ/Chunks/Primary.kos"
		even
LRZ1_16x16_Secondary_Kos:
		binclude "Levels/LRZ/Blocks/Act 1 Secondary.kos"
		even
ArtKosM_LRZ1_Secondary:
		binclude "Levels/LRZ/Tiles/Act 1 Secondary.kosm"
		even
LRZ1_128x128_Secondary_Kos:
		binclude "Levels/LRZ/Chunks/Act 1 Secondary.kos"
		even
LRZ2_16x16_Secondary_Kos:
		binclude "Levels/LRZ/Blocks/Act 2 Secondary.kos"
		even
ArtKosM_LRZ2_Secondary:
		binclude "Levels/LRZ/Tiles/Act 2 Secondary.kosm"
		even
LRZ2_128x128_Secondary_Kos:
		binclude "Levels/LRZ/Chunks/Act 2 Secondary.kos"
		even
Solid_LRZ1:
		binclude "Levels/LRZ/Collision/1-S3.bin"
		even
Solid_LRZ2:
		binclude "Levels/LRZ/Collision/2-S3.bin"
		even
Pal_LRZ1:
		binclude "Levels/LRZ/Palettes/1.bin"
		even
Pal_LRZ2:
		binclude "Levels/LRZ/Palettes/2.bin"
		even
Layout_LRZ1:
		binclude "Levels/LRZ/Layout/1.bin"
		even
Layout_LRZ2:
		binclude "Levels/LRZ/Layout/2.bin"
		even
ArtKosM_LRZTitleCard:
		binclude "Levels/LRZ/KosinskiM Art/Title Card.kosm"
		even
; ---------------------------------------------------------------------------

LRZ1_ScreenInit:
		jsr	(Reset_TileOffsetPositionActual).l
		jmp	(Refresh_PlaneFull).l
; ---------------------------------------------------------------------------

LRZ1_ScreenEvent:
		move.w	(Screen_shake_offset).w,d0
		add.w	d0,(Camera_Y_pos_copy).w
		move.w	(Events_bg+$0C).w,d0
		beq.s	_loc_56B5E
		bmi.s	_loc_56B2C
		movea.w	$40(a3),a1
		move.b	#$9C,$A(a1)
		bra.s	_loc_56B54
; ---------------------------------------------------------------------------

_loc_56B2C:
		movea.w	$38(a3),a1
		lea	$1D(a1),a1
		move.b	#$44,(a1)+
		move.b	#0,(a1)+
		move.b	#$4A,(a1)
		movea.w	$3C(a3),a1
		lea	$1D(a1),a1
		move.b	#$3E,(a1)+
		move.b	#0,(a1)+
		move.b	#$4B,(a1)

_loc_56B54:
		clr.w	(Events_bg+$0C).w
		jmp	(Refresh_PlaneScreenDirect).l
; ---------------------------------------------------------------------------

_loc_56B5E:
		jmp	(DrawTilesAsYouMove).l
; ---------------------------------------------------------------------------

LRZ1_BackgroundInit:
		move.w	(a3),d0
		move.w	#$1C,d1
		moveq	#$19-1,d2

_loc_56B6C:
		move.w	d0,(a3,d1.w)
		addq.w	#4,d1
		dbf	d2,_loc_56B6C
		cmpi.w	#3,(Player_mode).w
		bne.s	_loc_56B88
		movea.w	4(a3),a1
		move.b	#-$A,4(a1)

_loc_56B88:
		jsr	LRZ1_Deform(pc)
		jsr	(Reset_TileOffsetPositionEff).l
		clr.l	(HScroll_table).w
		move.w	d2,(HScroll_table+$006).w
		clr.l	(HScroll_table+$008).w
		lea	LRZ1_BGDrawArray(pc),a4
		lea	(HScroll_table).w,a5
		jsr	(Refresh_PlaneTileDeform).l
		lea	LRZ1_BGDeformArray(pc),a4
		lea	(HScroll_table+$00C).w,a5
		jmp	(ApplyDeformation).l
; ---------------------------------------------------------------------------

LRZ1_BackgroundEvent:
		move.w	(Events_routine_bg).w,d0
		jmp	LRZ1_BackgroundEvent_Index(pc,d0.w)
; ---------------------------------------------------------------------------

LRZ1_BackgroundEvent_Index:
		bra.w	_loc_56BD2
; ---------------------------------------------------------------------------
		bra.w	_loc_56C6E
; ---------------------------------------------------------------------------
		bra.w	_loc_56C88
; ---------------------------------------------------------------------------
		bra.w	_loc_56CAA
; ---------------------------------------------------------------------------

_loc_56BD2:
		tst.w	(Events_fg_5).w
		beq.s	_loc_56C28
		clr.w	(Events_fg_5).w
		movem.l	d7-a0/a2-a3,-(sp)
		lea	(LRZ2_128x128_Secondary_Kos).l,a1
		lea	(Chunk_table+$180).l,a2
		jsr	(Queue_Kos).l
		lea	(LRZ2_16x16_Secondary_Kos).l,a1
		lea	(Block_table+$128).w,a2
		jsr	(Queue_Kos).l
		lea	(ArtKosM_LRZ2_Secondary).l,a1
		move.w	#tiles_to_bytes($090),d2
		jsr	(Queue_Kos_Module).l
		moveq	#PLCID_30,d0
		jsr	(Load_PLC).l
		movem.l	(sp)+,d7-a0/a2-a3
		move.w	#$C,(Events_routine_bg).w
		bra.w	_loc_56D16
; ---------------------------------------------------------------------------

_loc_56C28:
		jsr	_sub_56DCA(pc)
		jsr	LRZ1_Deform(pc)

_loc_56C30:
		lea	LRZ1_BGDrawArray(pc),a4
		lea	(HScroll_table).w,a5
		moveq	#$20,d6
		moveq	#3,d5
		jsr	(Draw_BG).l
		move.l	(Events_bg+$02).w,d0
		beq.s	_loc_56C5A
		move.w	d0,(Camera_Y_pos_BG_copy).w
		swap	d0
		move.w	d0,(Camera_X_pos_BG_copy).w
		jsr	(PlainDeformation).l
		bra.s	_loc_56C68
; ---------------------------------------------------------------------------

_loc_56C5A:
		lea	LRZ1_BGDeformArray(pc),a4
		lea	(HScroll_table+$00C).w,a5
		jsr	(ApplyDeformation).l

_loc_56C68:
		jmp	(ShakeScreen_Setup).l
; ---------------------------------------------------------------------------

_loc_56C6E:
		jsr	_sub_56DCA(pc)
		jsr	_sub_56DAC(pc)

_loc_56C76:
		jsr	(DrawBGAsYouMove).l
		jsr	(PlainDeformation).l
		jmp	(ShakeScreen_Setup).l
; ---------------------------------------------------------------------------

_loc_56C88:
		jsr	LRZ1_Deform(pc)

_loc_56C8C:
		lea	LRZ1_BGDrawArray(pc),a4
		lea	(HScroll_table-$04).w,a5
		move.w	(Camera_Y_pos_BG_copy).w,d1
		jsr	(Draw_PlaneVertBottomUpComplex).l
		bpl.s	_loc_56C30
		clr.l	(Events_bg+$02).w
		clr.w	(Events_routine_bg).w
		bra.s	_loc_56C30
; ---------------------------------------------------------------------------

_loc_56CAA:
		tst.b	(Kos_modules_left).w
		bne.s	_loc_56D16
		move.w	#$901,(Current_zone_and_act).w
		clr.b	(Dynamic_resize_routine).w
		clr.b	(Object_load_routine).w
		clr.b	(Rings_manager_routine).w
		clr.b	(Boss_flag).w
		clr.b	(Respawn_table_keep).w
		jsr	(Clear_Switches).l
		clr.b	(LRZ_rocks_routine).w
		movem.l	d7-a0/a2-a3,-(sp)
		jsr	(Load_Level).l
		jsr	(LoadSolids).l
		movem.l	(sp)+,d7-a0/a2-a3
		move.w	#$2C00,d0
		moveq	#0,d1
		sub.w	d0,(Player_1+x_pos).w
		sub.w	d0,(Player_2+x_pos).w
		jsr	(Offset_ObjectsDuringTransition).l
		sub.w	d0,(Camera_X_pos).w
		sub.w	d0,(Camera_X_pos_copy).w
		sub.w	d0,(Camera_min_X_pos).w
		sub.w	d0,(Camera_max_X_pos).w
		jsr	(Reset_TileOffsetPositionActual).l
		clr.w	(Events_routine_bg).w

_loc_56D16:
		jsr	LRZ1_Deform(pc)
		lea	LRZ1_BGDrawArray(pc),a4
		lea	(HScroll_table).w,a5
		moveq	#$20,d6
		moveq	#3,d5
		jsr	(Draw_BG).l
		lea	LRZ1_BGDeformArray(pc),a4
		lea	(HScroll_table+$00C).w,a5
		jsr	(ApplyDeformation).l
		jmp	(ShakeScreen_Setup).l

; =============== S U B R O U T I N E =======================================


LRZ1_Deform:
		move.w	(Camera_Y_pos_copy).w,d0
		move.w	(Screen_shake_offset).w,d1
		sub.w	d1,d0
		asr.w	#3,d0
		add.w	d1,d0
		move.w	d0,(Camera_Y_pos_BG_copy).w
		move.w	(Camera_X_pos_copy).w,d0
		swap	d0
		clr.w	d0
		asr.l	#3,d0
		move.l	d0,d1
		move.l	d0,d2
		asr.l	#2,d0
		swap	d1
		move.w	d1,(Camera_X_pos_BG_copy).w
		move.w	d1,(HScroll_table+$004).w
		swap	d1
		sub.l	d0,d1
		swap	d1
		move.w	d1,(Events_bg+$10).w
		swap	d1
		sub.l	d0,d1
		swap	d1
		move.w	d1,(Events_bg+$12).w
		lea	(HScroll_table+$01C).w,a1
		move.l	d2,d1
		moveq	#8-1,d3

_loc_56D88:
		swap	d1
		move.w	d1,-(a1)
		swap	d1
		add.l	d0,d1
		dbf	d3,_loc_56D88
		lea	(HScroll_table+$01C).w,a1
		add.l	d0,d2
		add.l	d0,d0
		moveq	#5-1,d3

_loc_56D9E:
		swap	d2
		move.w	d2,(a1)+
		swap	d2
		add.l	d0,d2
		dbf	d3,_loc_56D9E
		rts
; End of function LRZ1_Deform


; =============== S U B R O U T I N E =======================================


_sub_56DAC:
		move.w	(Camera_Y_pos_copy).w,d0
		subi.w	#$788,d0
		add.w	(_unkEE9C).w,d0
		move.w	d0,(Camera_Y_pos_BG_copy).w
		move.w	(Camera_X_pos_copy).w,d0
		subi.w	#$1500,d0
		move.w	d0,(Camera_X_pos_BG_copy).w
		rts
; End of function _sub_56DAC


; =============== S U B R O U T I N E =======================================


_sub_56DCA:
		lea	word_56F88(pc),a1
		move.w	(Player_1+x_pos).w,d0
		move.w	(Player_1+y_pos).w,d1
		moveq	#0,d2
		move.w	#3-1,d3

_loc_56DDC:
		lea	(a1),a5
		cmp.w	(a5)+,d0
		blo.s	_loc_56DEE
		cmp.w	(a5)+,d0
		bhi.s	_loc_56DEE
		cmp.w	(a5)+,d1
		blo.s	_loc_56DEE
		cmp.w	(a5)+,d1
		blo.s	_loc_56DFA

_loc_56DEE:
		adda.w	#$A,a1
		addq.w	#4,d2
		dbf	d3,_loc_56DDC
		rts
; ---------------------------------------------------------------------------

_loc_56DFA:
		jmp	_loc_56DFE(pc,d2.w)
; End of function _sub_56DCA

; ---------------------------------------------------------------------------

_loc_56DFE:
		bra.w	_loc_56E0A
; ---------------------------------------------------------------------------
		bra.w	_loc_56E1C
; ---------------------------------------------------------------------------
		bra.w	_loc_56E2E
; ---------------------------------------------------------------------------

_loc_56E0A:
		tst.w	(Events_bg+$00).w
		bne.s	_loc_56E16
		cmp.w	(a5),d0
		bhs.s	_loc_56E40
		rts
; ---------------------------------------------------------------------------

_loc_56E16:
		cmp.w	(a5),d0
		blo.s	_loc_56E66
		rts
; ---------------------------------------------------------------------------

_loc_56E1C:
		tst.w	(Events_bg+$00).w
		bne.s	_loc_56E28
		cmp.w	(a5),d0
		blo.s	_loc_56E40
		rts
; ---------------------------------------------------------------------------

_loc_56E28:
		cmp.w	(a5),d0
		bhs.s	_loc_56E66
		rts
; ---------------------------------------------------------------------------

_loc_56E2E:
		tst.w	(Events_bg+$00).w
		bne.s	_loc_56E3A
		cmp.w	(a5),d1
		bhs.s	_loc_56E40
		rts
; ---------------------------------------------------------------------------

_loc_56E3A:
		cmp.w	(a5),d1
		blo.s	_loc_56E66
		rts
; ---------------------------------------------------------------------------

_loc_56E40:
		st	(Events_bg+$00).w
		jsr	(AllocateObject).l
		bne.s	_loc_56E52
		move.l	#Obj_56EA0,(a1)

_loc_56E52:
		jsr	_sub_56DAC(pc)
		jsr	(Reset_TileOffsetPositionEff).l
		addq.w	#4,(Events_routine_bg).w
		addq.w	#4,sp
		jmp	_loc_56C76(pc)
; ---------------------------------------------------------------------------

_loc_56E66:
		clr.w	(Events_bg+$00).w
		move.w	(Camera_X_pos_BG_copy).w,(Events_bg+$02).w
		move.w	(Camera_Y_pos_BG_copy).w,(Events_bg+$04).w
		jsr	LRZ1_Deform(pc)
		jsr	(Reset_TileOffsetPositionEff).l
		move.w	d2,(HScroll_table+$006).w
		addi.w	#$E0,d0
		and.w	(Camera_Y_pos_mask).w,d0
		move.w	d0,(Draw_delayed_position).w
		move.w	#$F,(Draw_delayed_rowcount).w
		addq.w	#4,(Events_routine_bg).w
		addq.w	#4,sp
		jmp	_loc_56C8C(pc)
; ---------------------------------------------------------------------------

Obj_56EA0:
		move.l	#_loc_56EC2,(a0)
		move.b	#$80,height_pixels(a0)
		move.w	#$1E80,x_pos(a0)
		bset	#7,status(a0)
		move.w	#-$4000,$34(a0)
		clr.w	(_unkEE9C).w

_loc_56EC2:
		tst.w	(Events_bg+$00).w
		bne.s	_loc_56ECE
		jmp	(Delete_Current_Sprite).l
; ---------------------------------------------------------------------------

_loc_56ECE:
		move.l	$2E(a0),d0
		move.l	$32(a0),d1
		move.l	#-$100,d2
		tst.b	$36(a0)
		beq.s	_loc_56EF6
		neg.l	d2
		add.l	d1,d0
		bmi.s	_loc_56F0A
		moveq	#0,d0
		move.l	#$C000,d1
		clr.b	$36(a0)
		bra.s	_loc_56F0C
; ---------------------------------------------------------------------------

_loc_56EF6:
		add.l	d1,d0
		beq.s	_loc_56EFC
		bpl.s	_loc_56F0A

_loc_56EFC:
		moveq	#0,d0
		move.l	#-$C000,d1
		st	$36(a0)
		bra.s	_loc_56F0C
; ---------------------------------------------------------------------------

_loc_56F0A:
		add.l	d2,d1

_loc_56F0C:
		move.l	d1,$32(a0)
		move.l	d0,$2E(a0)
		swap	d0
		move.w	d0,(_unkEE9C).w
		neg.w	d0
		addi.w	#$988,d0
		move.w	d0,y_pos(a0)
		move.w	#$280,d1
		move.w	#$80,d2
		move.w	#$6C,d3
		move.w	x_pos(a0),d4
		jsr	(SolidObjectTop).l
		btst	#p1_standing_bit,status(a0)
		beq.s	_loc_56F54
		lea	(Player_1).w,a1
		btst	#Status_FireShield,status_secondary(a1)
		bne.s	_loc_56F54
		jsr	(sub_228EC).l

_loc_56F54:
		btst	#p2_standing_bit,status(a0)
		beq.s	locret_56F66
		lea	(Player_2).w,a1
		jsr	(sub_228EC).l

locret_56F66:
		rts
; ---------------------------------------------------------------------------
LRZ1_BGDrawArray:
		dc.w    $B0,  $100, $7FFF
LRZ1_BGDeformArray:
		dc.w    $40,   $20,   $10,   $10,   $10,   $10,   $10,  $100,   $10,   $10,   $10,   $20, $7FFF
word_56F88:
		dc.w  $1AC0, $1B40,  $840,  $8C0
		dc.w  $1B00, $2240, $2340,  $840
		dc.w   $880, $22C0, $20C0, $2180
		dc.w   $740,  $800,  $7A0
; ---------------------------------------------------------------------------

LRZ2_ScreenInit:
		jsr	(Reset_TileOffsetPositionActual).l
		jmp	(Refresh_PlaneFull).l
; ---------------------------------------------------------------------------

LRZ2_ScreenEvent:
		move.w	(Screen_shake_offset).w,d0
		add.w	d0,(Camera_Y_pos_copy).w
		jmp	(DrawTilesAsYouMove).l
; ---------------------------------------------------------------------------

LRZ2_BackgroundInit:
		jsr	(AllocateObject).l
		bne.s	_loc_56FD2
		move.l	#_loc_5711E,(a1)
		move.w	a1,(Events_bg+$06).w

_loc_56FD2:
		move.w	#8,(Events_routine_bg).w
		jsr	_sub_57082(pc)
		jsr	(Reset_TileOffsetPositionEff).l
		moveq	#0,d1
		jsr	(Refresh_PlaneFull).l
		lea	LRZ2_BGDeformArray(pc),a4
		lea	(HScroll_table).w,a5
		jmp	(ApplyDeformation).l
; ---------------------------------------------------------------------------

LRZ2_BackgroundEvent:
		move.w	(Events_routine_bg).w,d0
		jmp	LRZ2_BackgroundEvent_Index(pc,d0.w)
; ---------------------------------------------------------------------------

LRZ2_BackgroundEvent_Index:
		bra.w	_loc_5700C
; ---------------------------------------------------------------------------
		bra.w	_loc_57040
; ---------------------------------------------------------------------------
		bra.w	_loc_57058
; ---------------------------------------------------------------------------

_loc_5700C:
		jsr	(AllocateObject).l
		bne.s	_loc_5701E
		move.l	#_loc_5711E,(a1)
		move.w	a1,(Events_bg+$06).w

_loc_5701E:
		jsr	_sub_57082(pc)
		jsr	(Reset_TileOffsetPositionEff).l
		addi.w	#$E0,d0
		and.w	(Camera_Y_pos_mask).w,d0
		move.w	d0,(Draw_delayed_position).w
		move.w	#$F,(Draw_delayed_rowcount).w
		addq.w	#4,(Events_routine_bg).w
		bra.s	_loc_57044
; ---------------------------------------------------------------------------

_loc_57040:
		jsr	_sub_57082(pc)

_loc_57044:
		moveq	#0,d1
		move.w	(Camera_Y_pos_BG_copy).w,d2
		jsr	(Draw_PlaneVertBottomUp).l
		bpl.s	_loc_5705C
		addq.w	#4,(Events_routine_bg).w
		bra.s	_loc_5705C
; ---------------------------------------------------------------------------

_loc_57058:
		jsr	_sub_57082(pc)

_loc_5705C:
		lea	(Camera_Y_pos_BG_copy).w,a6
		lea	(Camera_Y_pos_BG_rounded).w,a5
		moveq	#0,d1
		moveq	#$20,d6
		jsr	(Draw_TileRow).l
		lea	LRZ2_BGDeformArray(pc),a4
		lea	(HScroll_table).w,a5
		jsr	(ApplyDeformation).l
		jmp	(ShakeScreen_Setup).l

; =============== S U B R O U T I N E =======================================


_sub_57082:
		move.w	(Camera_Y_pos_copy).w,d0
		move.w	(Screen_shake_offset).w,d1
		sub.w	d1,d0
		swap	d0
		clr.w	d0
		asr.l	#3,d0
		move.l	d0,d2
		asr.l	#2,d2
		sub.l	d2,d0
		swap	d0
		add.w	d1,d0
		move.w	d0,(Camera_Y_pos_BG_copy).w
		move.w	(Camera_X_pos_copy).w,d0
		swap	d0
		clr.w	d0
		asr.l	#3,d0
		move.l	d0,d1
		move.l	d0,d2
		asr.l	#2,d0
		swap	d1
		move.w	d1,(Camera_X_pos_BG_copy).w
		swap	d1
		sub.l	d0,d1
		swap	d1
		move.w	d1,(Events_bg+$10).w
		swap	d1
		sub.l	d0,d1
		swap	d1
		move.w	d1,(Events_bg+$12).w
		lea	(HScroll_table+$010).w,a1
		move.l	d2,d1
		moveq	#8-1,d3

_loc_570D2:
		swap	d1
		move.w	d1,-(a1)
		swap	d1
		add.l	d0,d1
		dbf	d3,_loc_570D2
		lea	(HScroll_table+$010).w,a1
		add.l	d0,d2
		add.l	d0,d0
		moveq	#5-1,d3

_loc_570E8:
		swap	d2
		move.w	d2,(a1)+
		swap	d2
		add.l	d0,d2
		dbf	d3,_loc_570E8
		move.w	(Events_bg+$06).w,d0
		beq.s	locret_5711C
		movea.w	d0,a1
		move.w	#$678,d0
		sub.w	(HScroll_table+$004).w,d0
		cmpi.w	#-$7E0,d0
		ble.s	_loc_5710C
		moveq	#0,d0

_loc_5710C:
		move.w	d0,$10(a1)
		move.w	#$C0,d0
		sub.w	(Camera_Y_pos_BG_copy).w,d0
		move.w	d0,$14(a1)

locret_5711C:
		rts
; End of function _sub_57082

; ---------------------------------------------------------------------------

_loc_5711E:
		clr.w	(Events_bg+$06).w
		jmp	(Delete_Current_Sprite).l
; ---------------------------------------------------------------------------
LRZ2_BGDeformArray:
		dc.w   $20,   $20,   $20,   $10,   $10,   $10,   $10,   $F0,   $10,   $10,   $10,   $20, $7FFF
