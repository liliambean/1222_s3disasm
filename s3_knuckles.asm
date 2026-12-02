Obj_Knuckles:
		lea	(Max_speed).w,a4
		lea	(Distance_from_top).w,a5
		lea	(Dust).w,a6
		tst.w	(Debug_placement_mode).w
		beq.s	Knuckles_Normal
		cmpi.b	#1,(Debug_placement_type).w
		beq.s	_loc_16C7A
		btst	#button_B,(Ctrl_1_pressed).w
		beq.s	_loc_16C5E
		move.w	#0,(Debug_placement_mode).w

_loc_16C5E:
		addq.b	#1,mapping_frame(a0)
		cmpi.b	#$FA,mapping_frame(a0)
		blo.s	_loc_16C70
		move.b	#0,mapping_frame(a0)

_loc_16C70:
		bsr.w	Knuckles_Load_PLC
		jmp	(Draw_Sprite).l
; ---------------------------------------------------------------------------

_loc_16C7A:
		jmp	(DebugMode).l
; ---------------------------------------------------------------------------

Knuckles_Normal:
		moveq	#0,d0
		move.b	routine(a0),d0
		move.w	Knuckles_Index(pc,d0.w),d1
		jmp	Knuckles_Index(pc,d1.w)
; ---------------------------------------------------------------------------
Knuckles_Index:
		dc.w Knuckles_Init-Knuckles_Index
		dc.w Knuckles_Control-Knuckles_Index
		dc.w _loc_17CC4-Knuckles_Index
		dc.w _loc_17D80-Knuckles_Index
		dc.w _loc_17DB2-Knuckles_Index
		dc.w _loc_17DC6-Knuckles_Index
		dc.w _loc_17DE2-Knuckles_Index
; ---------------------------------------------------------------------------

Knuckles_Init:
		addq.b	#2,routine(a0)
		move.b	#$13,y_radius(a0)
		move.b	#9,x_radius(a0)
		move.b	#$13,default_y_radius(a0)
		move.b	#9,default_x_radius(a0)
		move.l	#Map_Knuckles,mappings(a0)
		move.w	#$100,priority(a0)
		move.b	#$18,width_pixels(a0)
		move.b	#$18,height_pixels(a0)
		move.b	#4,render_flags(a0)
		move.b	#2,character_id(a0)
		move.w	#$600,Max_speed-Max_speed(a4)
		move.w	#$C,Acceleration-Max_speed(a4)
		move.w	#$80,Deceleration-Max_speed(a4)
		tst.b	(Last_star_post_hit).w
		bne.s	Knuckles_Init_Continued
		move.w	#$680,art_tile(a0)
		move.b	#$C,top_solid_bit(a0)
		move.b	#$D,lrb_solid_bit(a0)
		cmpi.b	#2,(Special_bonus_entry_flag).w
		beq.s	Knuckles_Init_Continued
		move.w	x_pos(a0),(Saved_X_pos).w
		move.w	y_pos(a0),(Saved_Y_pos).w
		move.w	art_tile(a0),(Saved_art_tile).w
		move.w	top_solid_bit(a0),(Saved_solid_bits).w

Knuckles_Init_Continued:
		move.b	#0,flips_remaining(a0)
		move.b	#4,flip_speed(a0)
		move.b	#0,(Super_Sonic_Knux_flag).w
		move.b	#$1E,air_left(a0)
		subi.w	#$20,x_pos(a0)
		addi.w	#4,y_pos(a0)
		jsr	(Reset_Player_Position_Array).l
		addi.w	#$20,x_pos(a0)
		subi.w	#4,y_pos(a0)
		rts
; ---------------------------------------------------------------------------

Knuckles_Control:
		tst.w	(Debug_mode_flag).w
		beq.s	_loc_16D86
		btst	#button_B,(Ctrl_1_pressed).w
		beq.s	_loc_16D86
		move.w	#1,(Debug_placement_mode).w
		clr.b	(Ctrl_1_locked).w
		btst	#button_C,(Ctrl_1_held).w
		beq.s	_locret_16D84
		move.w	#2,(Debug_placement_mode).w

_locret_16D84:
		rts
; ---------------------------------------------------------------------------

_loc_16D86:
		tst.b	(Ctrl_1_locked).w
		bne.s	_loc_16D92
		move.w	(Ctrl_1).w,(Ctrl_1_logical).w

_loc_16D92:
		btst	#0,object_control(a0)
		beq.s	_loc_16DA2
		move.b	#0,double_jump_flag(a0)
		bra.s	_loc_16DBC
; ---------------------------------------------------------------------------

_loc_16DA2:
		movem.l a4-a6,-(sp)
		moveq	#0,d0
		move.b	status(a0),d0
		andi.w	#6,d0
		move.w	Knux_Modes(pc,d0.w),d1
		jsr	Knux_Modes(pc,d1.w)
		movem.l (sp)+,a4-a6

_loc_16DBC:
		cmpi.w	#-$100,(Camera_min_Y_pos).w
		bne.s	_loc_16DCC
		move.w	(Screen_Y_wrap_value).w,d0
		and.w	d0,y_pos(a0)

_loc_16DCC:
		bsr.s	Knuckles_Display
		bsr.w	Sonic_RecordPos
		bsr.w	Knuckles_Water
		move.b	(Primary_Angle).w,next_tilt(a0)
		move.b	(Secondary_Angle).w,tilt(a0)
		tst.b	(WindTunnel_flag).w
		beq.s	_loc_16DF4
		tst.b	anim(a0)
		bne.s	_loc_16DF4
		move.b	prev_anim(a0),anim(a0)

_loc_16DF4:
		btst	#1,object_control(a0)
		bne.s	_loc_16E04
		bsr.w	Animate_Knuckles
		bsr.w	Knuckles_Load_PLC

_loc_16E04:
		move.b	object_control(a0),d0
		andi.b	#$A0,d0
		bne.s	_locret_16E14
		jsr	(TouchResponse).l

_locret_16E14:
		rts
; ---------------------------------------------------------------------------
Knux_Modes:
		dc.w Knux_Stand_Path-Knux_Modes
		dc.w Knux_Stand_Freespace-Knux_Modes
		dc.w Knux_Spin_Path-Knux_Modes
		dc.w Knux_Spin_Freespace-Knux_Modes
; ---------------------------------------------------------------------------

Knuckles_Display:
		move.b	invulnerability_timer(a0),d0
		beq.s	_loc_16E2C
		subq.b	#1,invulnerability_timer(a0)
		lsr.b	#3,d0
		bhs.s	_loc_16E32

_loc_16E2C:
		jsr	(Draw_Sprite).l

_loc_16E32:
		btst	#Status_Invincible,status_secondary(a0)
		beq.s	_loc_16E6E
		tst.b	invincibility_timer(a0)
		beq.s	_loc_16E6E
		move.b	(Level_frame_counter+1).w,d0
		andi.b	#7,d0
		bne.s	_loc_16E6E
		subq.b	#1,invincibility_timer(a0)
		bne.s	_loc_16E6E
		tst.b	(Boss_flag).w
		bne.s	_loc_16E68
		cmpi.b	#12,air_left(a0)
		blo.s	_loc_16E68
		move.w	(Current_music).w,d0
		jsr	(Play_Music).l

_loc_16E68:
		bclr	#Status_Invincible,status_secondary(a0)

_loc_16E6E:
		btst	#Status_SpeedShoes,status_secondary(a0)
		beq.s	_locret_16EC0
		tst.b	speed_shoes_timer(a0)
		beq.s	_locret_16EC0
		move.b	(Level_frame_counter+1).w,d0
		andi.b	#7,d0
		bne.s	_locret_16EC0
		subq.b	#1,speed_shoes_timer(a0)
		bne.s	_locret_16EC0
		move.w	#$600,Max_speed-Max_speed(a4)
		move.w	#$C,Acceleration-Max_speed(a4)
		move.w	#$80,Deceleration-Max_speed(a4)
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_16EB2
		move.w	#$A00,Max_speed-Max_speed(a4)
		move.w	#$30,Acceleration-Max_speed(a4)
		move.w	#$100,Deceleration-Max_speed(a4)

_loc_16EB2:
		bclr	#Status_SpeedShoes,status_secondary(a0)
		moveq	#0,d0
		jmp	(Change_Music_Tempo).l
; ---------------------------------------------------------------------------

_locret_16EC0:
		rts

; =============== S U B R O U T I N E =======================================


Knuckles_Water:
		tst.b	(Water_flag).w
		bne.s	_loc_16ECA

_locret_16EC8:
		rts
; ---------------------------------------------------------------------------

_loc_16ECA:
		move.w	(Water_level).w,d0
		cmp.w	y_pos(a0),d0
		bge.s	_loc_16F42
		bset	#Status_Underwater,status(a0)
		bne.s	_locret_16EC8
		addq.b	#1,(Water_entered_counter).w
		movea.l a0,a1
		bsr.w	Player_ResetAirTimer
		move.l	#Obj_AirCountdown,(Breathing_bubbles).w
		move.b	#$81,(Breathing_bubbles+subtype).w
		move.l	a0,(Breathing_bubbles+objoff_40).w
		move.w	#$300,Max_speed-Max_speed(a4)
		move.w	#6,Acceleration-Max_speed(a4)
		move.w	#$40,Deceleration-Max_speed(a4)
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_16F1E
		move.w	#$500,Max_speed-Max_speed(a4)
		move.w	#$18,Acceleration-Max_speed(a4)
		move.w	#$80,Deceleration-Max_speed(a4)

_loc_16F1E:
		tst.b	object_control(a0)
		bne.s	_locret_16EC8
		asr	x_vel(a0)
		asr	y_vel(a0)
		asr	y_vel(a0)
		beq.s	_locret_16EC8
		move.w	#$100,$20(a6)
		move.w	#sfx_Splash,d0
		jmp	(Play_SFX).l
; ---------------------------------------------------------------------------

_loc_16F42:
		bclr	#Status_Underwater,status(a0)
		beq.w	_locret_16EC8
		addq.b	#1,(Water_entered_counter).w
		movea.l a0,a1
		bsr.w	Player_ResetAirTimer
		move.w	#$600,Max_speed-Max_speed(a4)
		move.w	#$C,Acceleration-Max_speed(a4)
		move.w	#$80,Deceleration-Max_speed(a4)
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_16F7C
		move.w	#$A00,Max_speed-Max_speed(a4)
		move.w	#$30,Acceleration-Max_speed(a4)
		move.w	#$100,Deceleration-Max_speed(a4)

_loc_16F7C:
		cmpi.b	#4,routine(a0)
		beq.s	_loc_16F98
		tst.b	object_control(a0)
		bne.s	_loc_16F98
		move.w	y_vel(a0),d0
		cmpi.w	#-$400,d0
		blt.s	_loc_16F98
		asl	y_vel(a0)

_loc_16F98:
		cmpi.b	#$1C,anim(a0)
		beq.w	_locret_16EC8
		tst.w	y_vel(a0)
		beq.w	_locret_16EC8
		move.w	#$100,$20(a6)
		cmpi.w	#-$1000,y_vel(a0)
		bgt.s	_loc_16FBE
		move.w	#-$1000,y_vel(a0)

_loc_16FBE:
		move.w	#sfx_Splash,d0
		jmp	(Play_SFX).l
; End of function Knuckles_Water

; ---------------------------------------------------------------------------

Knux_Stand_Path:
		bsr.w	Knux_Spindash
		bsr.w	Knux_Jump
		bsr.w	Knux_SlopeResist
		bsr.w	Knux_InputAcceleration_Path
		bsr.w	Knux_Roll
		bsr.w	Player_LevelBound
		jsr	(MoveSprite2).l
		bsr.w	Player_AnglePos
		bsr.w	Knux_SlopeRepel
		tst.b	(Background_collision_flag).w
		beq.s	_locret_17012
		bsr.w	sub_10BA2
		tst.w	d1
		bmi.w	Kill_Character
		movem.l a4-a6,-(sp)
		bsr.w	CheckLeftWallDist
		movem.l (sp)+,a4-a6
		tst.w	d1
		bpl.s	_locret_17012
		sub.w	d1,x_pos(a0)

_locret_17012:
		rts
; ---------------------------------------------------------------------------

Knux_Stand_Freespace:
		tst.b	double_jump_flag(a0)
		bne.s	Knux_Glide_Freespace
		bsr.w	Knux_JumpHeight
		bsr.w	Knux_ChgJumpDir
		bsr.w	Player_LevelBound
		jsr	(MoveSprite).l
		btst	#Status_Underwater,status(a0)
		beq.s	_loc_1703A
		subi.w	#$28,y_vel(a0)

_loc_1703A:
		bsr.w	Knux_JumpAngle
		bsr.w	Sonic_DoLevelCollision
		rts
; ---------------------------------------------------------------------------

Knux_Glide_Freespace:
		bsr.w	Knuckles_Move_FlySwim
		bsr.w	Knuckles_InputAcceleration_Freespace
		bsr.w	Player_LevelBound
		jsr	(MoveSprite2).l
		bsr.w	Knux_JumpAngle
		bsr.w	Sonic_DoLevelCollision
		rts

; =============== S U B R O U T I N E =======================================


Knuckles_Move_FlySwim:
		cmpi.b	#1,double_jump_flag(a0)
		beq.s	_loc_1708A
		cmpi.w	#-$100,y_vel(a0)
		blt.s	_loc_17082
		subi.w	#$20,y_vel(a0)
		addq.b	#1,double_jump_flag(a0)
		cmpi.b	#$20,double_jump_flag(a0)
		bne.s	_loc_17088

_loc_17082:
		move.b	#1,double_jump_flag(a0)

_loc_17088:
		bra.s	_loc_170B6
; ---------------------------------------------------------------------------

_loc_1708A:
		move.b	(Ctrl_1_pressed_logical).w,d0
		andi.b	#button_A_mask|button_B_mask|button_C_mask,d0
		beq.s	_loc_170B0
		cmpi.w	#-$100,y_vel(a0)
		blt.s	_loc_170B0
		btst	#Status_Underwater,status(a0)
		beq.s	_loc_170AA
		tst.b	(Flying_carrying_Sonic_flag).w
		bne.s	_loc_170B0

_loc_170AA:
		move.b	#2,double_jump_flag(a0)

_loc_170B0:
		addi.w	#8,y_vel(a0)

_loc_170B6:
		move.w	(Camera_min_Y_pos).w,d0
		addi.w	#$10,d0
		cmp.w	y_pos(a0),d0
		blt.s	Knux_Set_Flying_Animation
		tst.w	y_vel(a0)
		bpl.s	Knux_Set_Flying_Animation
		move.w	#0,y_vel(a0)
; End of function Knuckles_Move_FlySwim


; =============== S U B R O U T I N E =======================================


Knux_Set_Flying_Animation:
		move.b	#$20,anim(a0)
		rts
; End of function Knux_Set_Flying_Animation


; =============== S U B R O U T I N E =======================================


Knuckles_InputAcceleration_Freespace:
		move.w	(a4),d6
		move.w	Acceleration-Max_speed(a4),d5
		asl.w	#1,d5
	if FixBugs
		move.w	x_vel(a0),d0
	else
		move.w	ground_vel(a0),d0
	endif
		btst	#button_left,(Ctrl_1_held_logical).w
		beq.s	_loc_17104
		bset	#Status_Facing,status(a0)
		sub.w	d5,d0
		move.w	d6,d1
		neg.w	d1
		cmp.w	d1,d0
		bgt.s	_loc_17104
		add.w	d5,d0
		cmp.w	d1,d0
		ble.s	_loc_17104
		move.w	d1,d0

_loc_17104:
		btst	#button_right,(Ctrl_1_held_logical).w
		beq.s	_loc_17120
		bclr	#Status_Facing,status(a0)
		add.w	d5,d0
		cmp.w	d6,d0
		blt.s	_loc_17120
		sub.w	d5,d0
		cmp.w	d6,d0
		bge.s	_loc_17120
		move.w	d6,d0

_loc_17120:
	if FixBugs
		move.w	d0,x_vel(a0)
	else
		move.w	d0,ground_vel(a0)
	endif
		cmpi.w	#$60,(a5)
		beq.s	_locret_17130
		bhs.s	_loc_1712E
		addq.w	#4,(a5)

_loc_1712E:
		subq.w	#2,(a5)

_locret_17130:
		rts
; End of function Knuckles_InputAcceleration_Freespace

; ---------------------------------------------------------------------------

Knux_Spin_Path:
		tst.b	spin_dash_flag(a0)
		bne.s	_loc_1713C
		bsr.w	Knux_Jump

_loc_1713C:
		bsr.w	Knux_RollRepel
		bsr.w	Knux_RollSpeed
		bsr.w	Player_LevelBound
		jsr	(MoveSprite2).l
		bsr.w	Player_AnglePos
		bsr.w	Knux_SlopeRepel
		tst.b	(Background_collision_flag).w
		beq.s	_locret_1717A
		bsr.w	sub_10BA2
		tst.w	d1
		bmi.w	Kill_Character
		movem.l a4-a6,-(sp)
		bsr.w	CheckLeftWallDist
		movem.l (sp)+,a4-a6
		tst.w	d1
		bpl.s	_locret_1717A
		sub.w	d1,x_pos(a0)

_locret_1717A:
		rts
; ---------------------------------------------------------------------------

Knux_Spin_Freespace:
		bsr.w	Knux_JumpHeight
		bsr.w	Knux_ChgJumpDir
		bsr.w	Player_LevelBound
		jsr	(MoveSprite).l
		btst	#Status_Underwater,status(a0)
		beq.s	_loc_1719C
		subi.w	#$28,y_vel(a0)

_loc_1719C:
		bsr.w	Knux_JumpAngle
		bsr.w	Sonic_DoLevelCollision
		rts

; =============== S U B R O U T I N E =======================================


Knux_InputAcceleration_Path:
		move.w	(a4),d6
		move.w	Acceleration-Max_speed(a4),d5
		move.w	Deceleration-Max_speed(a4),d4
		tst.b	status_secondary(a0)
		bmi.w	_loc_17460
		tst.w	move_lock(a0)
		bne.w	_loc_17416
		btst	#button_left,(Ctrl_1_held_logical).w
		beq.s	_loc_171CC
		bsr.w	_sub_1750A

_loc_171CC:
		btst	#button_right,(Ctrl_1_held_logical).w
		beq.s	_loc_171D8
		bsr.w	_sub_17596

_loc_171D8:
		move.b	angle(a0),d0
		addi.b	#$20,d0
		andi.b	#$C0,d0
		bne.w	_loc_17416
		tst.w	ground_vel(a0)
		bne.w	_loc_17416
		bclr	#Status_Push,status(a0)
		move.b	#5,anim(a0)
		btst	#Status_OnObj,status(a0)
		beq.w	_loc_172CA
		movea.w interact(a0),a1
		tst.b	$2A(a1)
		bmi.w	_loc_173C2
		moveq	#0,d1
		move.b	7(a1),d1
		move.w	d1,d2
		add.w	d2,d2
		subq.w	#2,d2
		add.w	x_pos(a0),d1
		sub.w	$10(a1),d1
		tst.b	(Super_Sonic_Knux_flag).w
		bne.w	_loc_1723C
		cmpi.w	#2,d1
		blt.s	_loc_1728C
		cmp.w	d2,d1
		bge.s	_loc_1724E
		bra.w	_loc_173C2
; ---------------------------------------------------------------------------

_loc_1723C:
		cmpi.w	#2,d1
		blt.w	_loc_173B4
		cmp.w	d2,d1
		bge.w	_loc_173A4
		bra.w	_loc_173C2
; ---------------------------------------------------------------------------

_loc_1724E:
		btst	#Status_Facing,status(a0)
		bne.s	_loc_1726E
		move.b	#6,anim(a0)
		addq.w	#6,d2
		cmp.w	d2,d1
		blt.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_1726E:
		bclr	#Status_Facing,status(a0)
		move.b	#6,anim(a0)
		addq.w	#6,d2
		cmp.w	d2,d1
		blt.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_1728C:
		btst	#Status_Facing,status(a0)
		beq.s	_loc_172AC
		move.b	#6,anim(a0)
		cmpi.w	#-4,d1
		bge.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_172AC:
		bset	#Status_Facing,status(a0)
		move.b	#6,anim(a0)
		cmpi.w	#-4,d1
		bge.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_172CA:
		jsr	(ChkFloorEdge).l
		cmpi.w	#$C,d1
		blt.w	_loc_173C2
		tst.b	(Super_Sonic_Knux_flag).w
		bne.w	_loc_1739C
		cmpi.b	#3,next_tilt(a0)
		bne.s	_loc_1733E
		btst	#Status_Facing,status(a0)
		bne.s	_loc_17314
		move.b	#6,anim(a0)
		move.w	x_pos(a0),d3
		subq.w	#6,d3
		jsr	(ChkFloorEdge_Part2).l
		cmpi.w	#$C,d1
		blt.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_17314:
		bclr	#Status_Facing,status(a0)
		move.b	#6,anim(a0)
		move.w	x_pos(a0),d3
		subq.w	#6,d3
		jsr	(ChkFloorEdge_Part2).l
		cmpi.w	#$C,d1
		blt.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_1733E:
		cmpi.b	#3,tilt(a0)
		bne.s	_loc_173C2
		btst	#Status_Facing,status(a0)
		beq.s	_loc_17372
		move.b	#6,anim(a0)
		move.w	x_pos(a0),d3
		addq.w	#6,d3
		jsr	(ChkFloorEdge_Part2).l
		cmpi.w	#$C,d1
		blt.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_17372:
		bset	#Status_Facing,status(a0)
		move.b	#6,anim(a0)
		move.w	x_pos(a0),d3
		addq.w	#6,d3
		jsr	(ChkFloorEdge_Part2).l
		cmpi.w	#$C,d1
		blt.w	_loc_17416
		move.b	#$C,anim(a0)
		bra.w	_loc_17416
; ---------------------------------------------------------------------------

_loc_1739C:
		cmpi.b	#3,next_tilt(a0)
		bne.s	_loc_173AC

_loc_173A4:
		bclr	#Status_Facing,status(a0)
		bra.s	_loc_173BA
; ---------------------------------------------------------------------------

_loc_173AC:
		cmpi.b	#3,tilt(a0)
		bne.s	_loc_173C2

_loc_173B4:
		bset	#Status_Facing,status(a0)

_loc_173BA:
		move.b	#6,anim(a0)
		bra.s	_loc_17416
; ---------------------------------------------------------------------------

_loc_173C2:
		btst	#button_up,(Ctrl_1_held_logical).w
		beq.s	_loc_173EC
		move.b	#7,anim(a0)
		addq.b	#1,scroll_delay_counter(a0)
		cmpi.b	#$78,scroll_delay_counter(a0)
		blo.s	_loc_1741C
		move.b	#$78,scroll_delay_counter(a0)
		cmpi.w	#$C8,(a5)
		beq.s	_loc_17428
		addq.w	#2,(a5)
		bra.s	_loc_17428
; ---------------------------------------------------------------------------

_loc_173EC:
		btst	#button_down,(Ctrl_1_held_logical).w
		beq.s	_loc_17416
		move.b	#8,anim(a0)
		addq.b	#1,scroll_delay_counter(a0)
		cmpi.b	#$78,scroll_delay_counter(a0)
		blo.s	_loc_1741C
		move.b	#$78,scroll_delay_counter(a0)
		cmpi.w	#8,(a5)
		beq.s	_loc_17428
		subq.w	#2,(a5)
		bra.s	_loc_17428
; ---------------------------------------------------------------------------

_loc_17416:
		move.b	#0,scroll_delay_counter(a0)

_loc_1741C:
		cmpi.w	#$60,(a5)
		beq.s	_loc_17428
		bhs.s	_loc_17426
		addq.w	#4,(a5)

_loc_17426:
		subq.w	#2,(a5)

_loc_17428:
		tst.b	(Super_Sonic_Knux_flag).w
		beq.w	_loc_17434
		move.w	#$C,d5

_loc_17434:
		move.b	(Ctrl_1_held_logical).w,d0
		andi.b	#button_left_mask|button_right_mask,d0
		bne.s	_loc_17460
		move.w	ground_vel(a0),d0
		beq.s	_loc_17460
		bmi.s	_loc_17454
		sub.w	d5,d0
		bhs.s	_loc_1744E
		move.w	#0,d0

_loc_1744E:
		move.w	d0,ground_vel(a0)
		bra.s	_loc_17460
; ---------------------------------------------------------------------------

_loc_17454:
		add.w	d5,d0
		bhs.s	_loc_1745C
		move.w	#0,d0

_loc_1745C:
		move.w	d0,ground_vel(a0)

_loc_17460:
		move.b	angle(a0),d0
		jsr	(GetSineCosine).l
		muls.w	ground_vel(a0),d1
		asr.l	#8,d1
		move.w	d1,x_vel(a0)
		muls.w	ground_vel(a0),d0
		asr.l	#8,d0
		move.w	d0,y_vel(a0)

_loc_1747E:
		btst	#6,object_control(a0)
		bne.w	_locret_17508
		move.b	angle(a0),d0
		addi.b	#$40,d0
		bmi.s	_locret_17508
		move.b	#$40,d1
		tst.w	ground_vel(a0)
		beq.s	_locret_17508
		bmi.s	_loc_174A0
		neg.w	d1

_loc_174A0:
		move.b	angle(a0),d0
		add.b	d1,d0
		move.w	d0,-(sp)
		bsr.w	sub_10980
		move.w	(sp)+,d0
		tst.w	d1
		bpl.s	_locret_17508
		asl.w	#8,d1
		addi.b	#$20,d0
		andi.b	#$C0,d0
		beq.s	_loc_17504
		cmpi.b	#$40,d0
		beq.s	_loc_174EA
		cmpi.b	#$80,d0
		beq.s	_loc_174E4
		add.w	d1,x_vel(a0)
		move.w	#0,ground_vel(a0)
		btst	#Status_Facing,status(a0)
		bne.s	_locret_174E2
		bset	#Status_Push,status(a0)

_locret_174E2:
		rts
; ---------------------------------------------------------------------------

_loc_174E4:
		sub.w	d1,y_vel(a0)
		rts
; ---------------------------------------------------------------------------

_loc_174EA:
		sub.w	d1,x_vel(a0)
		move.w	#0,ground_vel(a0)
		btst	#Status_Facing,status(a0)
		beq.s	_locret_174E2
		bset	#Status_Push,status(a0)
		rts
; ---------------------------------------------------------------------------

_loc_17504:
		add.w	d1,y_vel(a0)

_locret_17508:
		rts
; End of function Knux_InputAcceleration_Path


; =============== S U B R O U T I N E =======================================


_sub_1750A:
		move.w	ground_vel(a0),d0
		beq.s	_loc_17512
		bpl.s	_loc_17544

_loc_17512:
		bset	#Status_Facing,status(a0)
		bne.s	_loc_17526
		bclr	#Status_Push,status(a0)
		move.b	#1,prev_anim(a0)

_loc_17526:
		sub.w	d5,d0
		move.w	d6,d1
		neg.w	d1
		cmp.w	d1,d0
		bgt.s	_loc_17538
		add.w	d5,d0
		cmp.w	d1,d0
		ble.s	_loc_17538
		move.w	d1,d0

_loc_17538:
		move.w	d0,ground_vel(a0)
		move.b	#0,anim(a0)
		rts
; ---------------------------------------------------------------------------

_loc_17544:
		sub.w	d4,d0
		bhs.s	_loc_1754C
		move.w	#-$80,d0

_loc_1754C:
		move.w	d0,ground_vel(a0)
		move.b	angle(a0),d0
		addi.b	#$20,d0
		andi.b	#$C0,d0
		bne.s	_locret_17594
		cmpi.w	#$400,d0
		blt.s	_locret_17594
		tst.b	flip_type(a0)
		bmi.s	_locret_17594
		move.w	#sfx_Skid,d0
		jsr	(Play_SFX).l
		move.b	#$D,anim(a0)
		bclr	#Status_Facing,status(a0)
		cmpi.b	#12,air_left(a0)
		blo.s	_locret_17594
		move.b	#6,5(a6)
		move.b	#$15,$22(a6)

_locret_17594:
		rts
; End of function _sub_1750A


; =============== S U B R O U T I N E =======================================


_sub_17596:
		move.w	ground_vel(a0),d0
		bmi.s	_loc_175CA
		bclr	#Status_Facing,status(a0)
		beq.s	_loc_175B0
		bclr	#Status_Push,status(a0)
		move.b	#1,prev_anim(a0)

_loc_175B0:
		add.w	d5,d0
		cmp.w	d6,d0
		blt.s	_loc_175BE
		sub.w	d5,d0
		cmp.w	d6,d0
		bge.s	_loc_175BE
		move.w	d6,d0

_loc_175BE:
		move.w	d0,ground_vel(a0)
		move.b	#0,anim(a0)
		rts
; ---------------------------------------------------------------------------

_loc_175CA:
		add.w	d4,d0
		bhs.s	_loc_175D2
		move.w	#$80,d0

_loc_175D2:
		move.w	d0,ground_vel(a0)
		move.b	angle(a0),d0
		addi.b	#$20,d0
		andi.b	#$C0,d0
		bne.s	_locret_1761A
		cmpi.w	#-$400,d0
		bgt.s	_locret_1761A
		tst.b	flip_type(a0)
		bmi.s	_locret_1761A
		move.w	#sfx_Skid,d0
		jsr	(Play_SFX).l
		move.b	#$D,anim(a0)
		bset	#Status_Facing,status(a0)
		cmpi.b	#12,air_left(a0)
		blo.s	_locret_1761A
		move.b	#6,5(a6)
		move.b	#$15,$22(a6)

_locret_1761A:
		rts
; End of function _sub_17596


; =============== S U B R O U T I N E =======================================


Knux_RollSpeed:
		move.w	(a4),d6
		asl.w	#1,d6
		move.w	Acceleration-Max_speed(a4),d5
		asr.w	#1,d5
		move.w	#$20,d4
		tst.b	spin_dash_flag(a0)
		bmi.w	_loc_176C0
		tst.b	status_secondary(a0)
		bmi.w	_loc_176C0
		tst.w	move_lock(a0)
		bne.s	_loc_17658
		btst	#button_left,(Ctrl_1_held_logical).w
		beq.s	_loc_1764C
		bsr.w	_sub_17702

_loc_1764C:
		btst	#button_right,(Ctrl_1_held_logical).w
		beq.s	_loc_17658
		bsr.w	_sub_17726

_loc_17658:
		move.w	ground_vel(a0),d0
		beq.s	_loc_1767A
		bmi.s	_loc_1766E
		sub.w	d5,d0
		bhs.s	_loc_17668
		move.w	#0,d0

_loc_17668:
		move.w	d0,ground_vel(a0)
		bra.s	_loc_1767A
; ---------------------------------------------------------------------------

_loc_1766E:
		add.w	d5,d0
		bhs.s	_loc_17676
		move.w	#0,d0

_loc_17676:
		move.w	d0,ground_vel(a0)

_loc_1767A:
		tst.w	ground_vel(a0)
		bne.s	_loc_176C0
		tst.b	spin_dash_flag(a0)
		bne.s	_loc_176AE
		bclr	#Status_Roll,status(a0)
		move.b	y_radius(a0),d0
		move.b	default_y_radius(a0),y_radius(a0)
		move.b	default_x_radius(a0),x_radius(a0)
		move.b	#5,anim(a0)
		sub.b	default_y_radius(a0),d0
		ext.w	d0
		add.w	d0,y_pos(a0)
		bra.s	_loc_176C0
; ---------------------------------------------------------------------------

_loc_176AE:
		move.w	#$400,ground_vel(a0)
		btst	#Status_Facing,status(a0)
		beq.s	_loc_176C0
		neg.w	ground_vel(a0)

_loc_176C0:
		cmpi.w	#$60,(a5)
		beq.s	_loc_176CC
		bhs.s	_loc_176CA
		addq.w	#4,(a5)

_loc_176CA:
		subq.w	#2,(a5)

_loc_176CC:
		move.b	angle(a0),d0
		jsr	(GetSineCosine).l
		muls.w	ground_vel(a0),d0
		asr.l	#8,d0
		move.w	d0,y_vel(a0)
		muls.w	ground_vel(a0),d1
		asr.l	#8,d1
		cmpi.w	#$1000,d1
		ble.s	_loc_176F0
		move.w	#$1000,d1

_loc_176F0:
		cmpi.w	#-$1000,d1
		bge.s	_loc_176FA
		move.w	#-$1000,d1

_loc_176FA:
		move.w	d1,x_vel(a0)
		bra.w	_loc_1747E
; End of function Knux_RollSpeed


; =============== S U B R O U T I N E =======================================


_sub_17702:
		move.w	ground_vel(a0),d0
		beq.s	_loc_1770A
		bpl.s	_loc_17718

_loc_1770A:
		bset	#Status_Facing,status(a0)
		move.b	#2,anim(a0)
		rts
; ---------------------------------------------------------------------------

_loc_17718:
		sub.w	d4,d0
		bhs.s	_loc_17720
		move.w	#-$80,d0

_loc_17720:
		move.w	d0,ground_vel(a0)
		rts
; End of function _sub_17702


; =============== S U B R O U T I N E =======================================


_sub_17726:
		move.w	ground_vel(a0),d0
		bmi.s	_loc_1773A
		bclr	#Status_Facing,status(a0)
		move.b	#2,anim(a0)
		rts
; ---------------------------------------------------------------------------

_loc_1773A:
		add.w	d4,d0
		bhs.s	_loc_17742
		move.w	#$80,d0

_loc_17742:
		move.w	d0,ground_vel(a0)
		rts
; End of function _sub_17726


; =============== S U B R O U T I N E =======================================


Knux_ChgJumpDir:
		move.w	(a4),d6
		move.w	Acceleration-Max_speed(a4),d5
		asl.w	#1,d5
		btst	#Status_RollJump,status(a0)
		bne.s	_loc_1779C
		move.w	x_vel(a0),d0
		btst	#button_left,(Ctrl_1_held_logical).w
		beq.s	_loc_1777C
		bset	#Status_Facing,status(a0)
		sub.w	d5,d0
		move.w	d6,d1
		neg.w	d1
		cmp.w	d1,d0
		bgt.s	_loc_1777C
		add.w	d5,d0
		cmp.w	d1,d0
		ble.s	_loc_1777C
		move.w	d1,d0

_loc_1777C:
		btst	#button_right,(Ctrl_1_held_logical).w
		beq.s	_loc_17798
		bclr	#Status_Facing,status(a0)
		add.w	d5,d0
		cmp.w	d6,d0
		blt.s	_loc_17798
		sub.w	d5,d0
		cmp.w	d6,d0
		bge.s	_loc_17798
		move.w	d6,d0

_loc_17798:
		move.w	d0,x_vel(a0)

_loc_1779C:
		cmpi.w	#$60,(a5)
		beq.s	_loc_177A8
		bhs.s	_loc_177A6
		addq.w	#4,(a5)

_loc_177A6:
		subq.w	#2,(a5)

_loc_177A8:
		cmpi.w	#-$400,y_vel(a0)
		blo.s	_locret_177D6
		move.w	x_vel(a0),d0
		move.w	d0,d1
		asr.w	#5,d1
		beq.s	_locret_177D6
		bmi.s	_loc_177CA
		sub.w	d1,d0
		bhs.s	_loc_177C4
		move.w	#0,d0

_loc_177C4:
		move.w	d0,x_vel(a0)
		rts
; ---------------------------------------------------------------------------

_loc_177CA:
		sub.w	d1,d0
		blo.s	_loc_177D2
		move.w	#0,d0

_loc_177D2:
		move.w	d0,x_vel(a0)

_locret_177D6:
		rts
; End of function Knux_ChgJumpDir


; =============== S U B R O U T I N E =======================================


Knux_Roll:
		tst.b	status_secondary(a0)
		bmi.s	_locret_177FE
		move.w	ground_vel(a0),d0
		bpl.s	_loc_177E6
		neg.w	d0

_loc_177E6:
		cmpi.w	#$80,d0
		blo.s	_locret_177FE
		move.b	(Ctrl_1_held_logical).w,d0
		andi.b	#button_left_mask|button_right_mask,d0
		bne.s	_locret_177FE
		btst	#button_down,(Ctrl_1_held_logical).w
		bne.s	_loc_17800

_locret_177FE:
		rts
; ---------------------------------------------------------------------------

_loc_17800:
		btst	#Status_Roll,status(a0)
		beq.s	_loc_1780A
		rts
; ---------------------------------------------------------------------------

_loc_1780A:
		bset	#Status_Roll,status(a0)
		move.b	#$E,y_radius(a0)
		move.b	#7,x_radius(a0)
		move.b	#2,anim(a0)
		addq.w	#5,y_pos(a0)
		move.w	#sfx_Roll,d0
		jsr	(Play_SFX).l
		tst.w	ground_vel(a0)
		bne.s	_locret_1783C
		move.w	#$200,ground_vel(a0)

_locret_1783C:
		rts
; End of function Knux_Roll


; =============== S U B R O U T I N E =======================================


Knux_Jump:
		move.b	(Ctrl_1_pressed_logical).w,d0
		andi.b	#button_A_mask|button_B_mask|button_C_mask,d0
		beq.w	_locret_178FE
		moveq	#0,d0
		move.b	angle(a0),d0
		addi.b	#-$80,d0
		movem.l a4-a6,-(sp)
		bsr.w	CalcRoomOverHead
		movem.l (sp)+,a4-a6
		cmpi.w	#6,d1
		blt.w	_locret_178FE
		move.w	#$600,d2
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_17876
		move.w	#$700,d2

_loc_17876:
		btst	#Status_Underwater,status(a0)
		beq.s	_loc_17882
		move.w	#$300,d2

_loc_17882:
		moveq	#0,d0
		move.b	angle(a0),d0
		subi.b	#$40,d0
		jsr	(GetSineCosine).l
		muls.w	d2,d1
		asr.l	#8,d1
		add.w	d1,x_vel(a0)
		muls.w	d2,d0
		asr.l	#8,d0
		add.w	d0,y_vel(a0)
		bset	#Status_InAir,status(a0)
		bclr	#Status_Push,status(a0)
		addq.l	#4,sp
		move.b	#1,jumping(a0)
		clr.b	stick_to_convex(a0)
		move.w	#sfx_Jump,d0
		jsr	(Play_SFX).l
		move.b	default_y_radius(a0),y_radius(a0)
		move.b	default_x_radius(a0),x_radius(a0)
		btst	#Status_Roll,status(a0)
		bne.s	_loc_17900
		move.b	#$E,y_radius(a0)
		move.b	#7,x_radius(a0)
		move.b	#2,anim(a0)
		bset	#Status_Roll,status(a0)
		move.b	y_radius(a0),d0
		sub.b	default_y_radius(a0),d0
		ext.w	d0
		sub.w	d0,y_pos(a0)

_locret_178FE:
		rts
; ---------------------------------------------------------------------------

_loc_17900:
		bset	#Status_RollJump,status(a0)
		rts
; End of function Knux_Jump


; =============== S U B R O U T I N E =======================================


Knux_JumpHeight:
		tst.b	jumping(a0)
		beq.s	_loc_17936
		move.w	#-$400,d1
		btst	#Status_Underwater,status(a0)
		beq.s	_loc_1791E
		move.w	#-$200,d1

_loc_1791E:
		cmp.w	y_vel(a0),d1
		ble.w	Knux_Test_For_Flight
		move.b	(Ctrl_1_held_logical).w,d0
		andi.b	#button_A_mask|button_B_mask|button_C_mask,d0
		bne.s	_locret_17934
		move.w	d1,y_vel(a0)

_locret_17934:
		rts
; ---------------------------------------------------------------------------

_loc_17936:
		tst.b	spin_dash_flag(a0)
		bne.s	_locret_1794A
		cmpi.w	#-$FC0,y_vel(a0)
		bge.s	_locret_1794A
		move.w	#-$FC0,y_vel(a0)

_locret_1794A:
		rts
; ---------------------------------------------------------------------------

Knux_Test_For_Flight:
		tst.b	double_jump_flag(a0)
		bne.w	_locret_179D8
		move.b	(Ctrl_1_pressed_logical).w,d0
		andi.b	#button_A_mask|button_B_mask|button_C_mask,d0
		beq.w	_locret_179D8
		btst	#Status_Roll,status(a0)
		beq.s	_loc_17988
		bclr	#Status_Roll,status(a0)
		move.b	y_radius(a0),d1
		move.b	default_y_radius(a0),y_radius(a0)
		move.b	default_x_radius(a0),x_radius(a0)
		sub.b	default_y_radius(a0),d1
		ext.w	d1
		add.w	d1,y_pos(a0)

_loc_17988:
		bclr	#Status_RollJump,status(a0)
		move.b	#1,double_jump_flag(a0)
		move.w	ground_vel(a0),d0
		beq.s	_loc_179BE
		bpl.s	_loc_1799E
		neg.w	d0

_loc_1799E:
		cmpi.w	#$400,d0
		bhs.s	_loc_179A8
		move.w	#$400,d0

_loc_179A8:
		bclr	#Status_Facing,status(a0)
		tst.w	ground_vel(a0)
		bpl.s	_loc_179BC
		bset	#Status_Facing,status(a0)
		neg.w	d0

_loc_179BC:
		bra.s	_loc_179CC
; ---------------------------------------------------------------------------

_loc_179BE:
		move.w	#$400,d0
		btst	#Status_Facing,status(a0)
		beq.s	_loc_179CC
		neg.w	d0

_loc_179CC:
		move.w	d0,ground_vel(a0)
		move.w	d0,x_vel(a0)
		bsr.w	Knux_Set_Flying_Animation

_locret_179D8:
		rts
; End of function Knux_JumpHeight


; =============== S U B R O U T I N E =======================================


Knux_Spindash:
		tst.b	spin_dash_flag(a0)
		bne.s	_loc_17A4E
		cmpi.b	#8,anim(a0)
		bne.s	_locret_17A4C
		move.b	(Ctrl_1_pressed_logical).w,d0
		andi.b	#button_A_mask|button_B_mask|button_C_mask,d0
		beq.w	_locret_17A4C
		move.b	#9,anim(a0)
		move.w	#signextendB(sfx_Spindash),d0
		jsr	(Play_SFX).l
		addq.l	#4,sp
		move.b	#1,spin_dash_flag(a0)
		move.w	#0,spin_dash_counter(a0)
		cmpi.b	#12,air_left(a0)
		blo.s	_loc_17A20
		move.b	#2,$20(a6)

_loc_17A20:
		bsr.w	Player_LevelBound
		bsr.w	Player_AnglePos
		tst.b	(Background_collision_flag).w
		beq.s	_locret_17A4C
		bsr.w	sub_10BA2
		tst.w	d1
		bmi.w	Kill_Character
		movem.l a4-a6,-(sp)
		bsr.w	CheckLeftWallDist
		movem.l (sp)+,a4-a6
		tst.w	d1
		bpl.s	_locret_17A4C
		sub.w	d1,x_pos(a0)

_locret_17A4C:
		rts
; ---------------------------------------------------------------------------

_loc_17A4E:
		move.b	(Ctrl_1_held_logical).w,d0
		btst	#button_down,d0
		bne.w	_loc_17AFA
		move.b	#$E,y_radius(a0)
		move.b	#7,x_radius(a0)
		move.b	#2,anim(a0)
		addq.w	#5,y_pos(a0)
		move.b	#0,spin_dash_flag(a0)
		moveq	#0,d0
		move.b	spin_dash_counter(a0),d0
		add.w	d0,d0
		move.w	_word_17AD6(pc,d0.w),ground_vel(a0)
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_17A90
		move.w	_word_17AE8(pc,d0.w),ground_vel(a0)

_loc_17A90:
		move.w	ground_vel(a0),d0
		subi.w	#$800,d0
		add.w	d0,d0
		andi.w	#$1F00,d0
		neg.w	d0
		addi.w	#$2000,d0
		lea	(H_scroll_frame_offset).w,a1
		cmpa.w	#Player_1,a0
		beq.s	_loc_17AB2
		lea	(H_scroll_frame_offset_P2).w,a1

_loc_17AB2:
		move.w	d0,(a1)
		btst	#Status_Facing,status(a0)
		beq.s	_loc_17AC0
		neg.w	ground_vel(a0)

_loc_17AC0:
		bset	#Status_Roll,status(a0)
		move.b	#0,$20(a6)
		moveq	#signextendB(sfx_Dash),d0
		jsr	(Play_SFX).l
		bra.s	_loc_17B42
; ---------------------------------------------------------------------------
_word_17AD6:
		dc.w   $800
		dc.w   $880
		dc.w   $900
		dc.w   $980
		dc.w   $A00
		dc.w   $A80
		dc.w   $B00
		dc.w   $B80
		dc.w   $C00
_word_17AE8:
		dc.w   $B00
		dc.w   $B80
		dc.w   $C00
		dc.w   $C80
		dc.w   $D00
		dc.w   $D80
		dc.w   $E00
		dc.w   $E80
		dc.w   $F00
; ---------------------------------------------------------------------------

_loc_17AFA:
		tst.w	spin_dash_counter(a0)
		beq.s	_loc_17B12
		move.w	spin_dash_counter(a0),d0
		lsr.w	#5,d0
		sub.w	d0,spin_dash_counter(a0)
		bhs.s	_loc_17B12
		move.w	#0,spin_dash_counter(a0)

_loc_17B12:
		move.b	(Ctrl_1_pressed_logical).w,d0
		andi.b	#button_A_mask|button_B_mask|button_C_mask,d0
		beq.w	_loc_17B42
		move.w	#9<<8,anim(a0)
		move.w	#signextendB(sfx_Spindash),d0
		jsr	(Play_SFX).l
		addi.w	#$200,spin_dash_counter(a0)
		cmpi.w	#$800,spin_dash_counter(a0)
		blo.s	_loc_17B42
		move.w	#$800,spin_dash_counter(a0)

_loc_17B42:
		addq.l	#4,sp
		cmpi.w	#$60,(a5)
		beq.s	_loc_17B50
		bhs.s	_loc_17B4E
		addq.w	#4,(a5)

_loc_17B4E:
		subq.w	#2,(a5)

_loc_17B50:
		bsr.w	Player_LevelBound
		bsr.w	Player_AnglePos
		tst.b	(Background_collision_flag).w
		beq.s	_locret_17B7C
		bsr.w	sub_10BA2
		tst.w	d1
		bmi.w	Kill_Character
		movem.l a4-a6,-(sp)
		bsr.w	CheckLeftWallDist
		movem.l (sp)+,a4-a6
		tst.w	d1
		bpl.s	_locret_17B7C
		sub.w	d1,x_pos(a0)

_locret_17B7C:
		rts
; End of function Knux_Spindash


; =============== S U B R O U T I N E =======================================


Knux_SlopeResist:
		move.b	angle(a0),d0
		addi.b	#$60,d0
		cmpi.b	#$C0,d0
		bhs.s	_locret_17BB2
		move.b	angle(a0),d0
		jsr	(GetSineCosine).l
		muls.w	#$20,d0
		asr.l	#8,d0
		tst.w	ground_vel(a0)
		beq.s	_loc_17BB4
		bmi.s	_loc_17BAE
		tst.w	d0
		beq.s	_locret_17BAC
		add.w	d0,ground_vel(a0)

_locret_17BAC:
		rts
; ---------------------------------------------------------------------------

_loc_17BAE:
		add.w	d0,ground_vel(a0)

_locret_17BB2:
		rts
; ---------------------------------------------------------------------------

_loc_17BB4:
		move.w	d0,d1
		bpl.s	_loc_17BBA
		neg.w	d1

_loc_17BBA:
		cmpi.w	#$D,d1
		blo.s	_locret_17BB2
		add.w	d0,ground_vel(a0)
		rts
; End of function Knux_SlopeResist


; =============== S U B R O U T I N E =======================================


Knux_RollRepel:
		move.b	angle(a0),d0
		addi.b	#$60,d0
		cmpi.b	#$C0,d0
		bhs.s	_locret_17C00
		move.b	angle(a0),d0
		jsr	(GetSineCosine).l
		muls.w	#$50,d0
		asr.l	#8,d0
		tst.w	ground_vel(a0)
		bmi.s	_loc_17BF6
		tst.w	d0
		bpl.s	_loc_17BF0
		asr.l	#2,d0

_loc_17BF0:
		add.w	d0,ground_vel(a0)
		rts
; ---------------------------------------------------------------------------

_loc_17BF6:
		tst.w	d0
		bmi.s	_loc_17BFC
		asr.l	#2,d0

_loc_17BFC:
		add.w	d0,ground_vel(a0)

_locret_17C00:
		rts
; End of function Knux_RollRepel


; =============== S U B R O U T I N E =======================================


Knux_SlopeRepel:
		nop
		tst.b	stick_to_convex(a0)
		bne.s	_locret_17C46
		tst.w	move_lock(a0)
		bne.s	_loc_17C5E
		move.b	angle(a0),d0
		addi.b	#$18,d0
		cmpi.b	#$30,d0
		blo.s	_locret_17C46
		move.w	ground_vel(a0),d0
		bpl.s	_loc_17C26
		neg.w	d0

_loc_17C26:
		cmpi.w	#$280,d0
		bhs.s	_locret_17C46
		move.w	#$1E,move_lock(a0)
		move.b	angle(a0),d0
		addi.b	#$30,d0
		cmpi.b	#$60,d0
		blo.s	_loc_17C48
		bset	#Status_InAir,status(a0)

_locret_17C46:
		rts
; ---------------------------------------------------------------------------

_loc_17C48:
		cmpi.b	#$30,d0
		blo.s	_loc_17C56
		addi.w	#$80,ground_vel(a0)
		rts
; ---------------------------------------------------------------------------

_loc_17C56:
		subi.w	#$80,ground_vel(a0)
		rts
; ---------------------------------------------------------------------------

_loc_17C5E:
		subq.w	#1,move_lock(a0)
		rts
; End of function Knux_SlopeRepel


; =============== S U B R O U T I N E =======================================


Knux_JumpAngle:
		move.b	angle(a0),d0
		beq.s	_loc_17C7E
		bpl.s	_loc_17C74
		addq.b	#2,d0
		bhs.s	_loc_17C72
		moveq	#0,d0

_loc_17C72:
		bra.s	_loc_17C7A
; ---------------------------------------------------------------------------

_loc_17C74:
		subq.b	#2,d0
		bhs.s	_loc_17C7A
		moveq	#0,d0

_loc_17C7A:
		move.b	d0,angle(a0)

_loc_17C7E:
		move.b	flip_angle(a0),d0
		beq.s	_locret_17CC2
		tst.w	ground_vel(a0)
		bmi.s	_loc_17CA2

_loc_17C8A:
		move.b	flip_speed(a0),d1
		add.b	d1,d0
		bhs.s	_loc_17CA0
		subq.b	#1,flips_remaining(a0)
		bhs.s	_loc_17CA0
		move.b	#0,flips_remaining(a0)
		moveq	#0,d0

_loc_17CA0:
		bra.s	_loc_17CBE
; ---------------------------------------------------------------------------

_loc_17CA2:
		tst.b	flip_type(a0)
		bmi.s	_loc_17C8A
		move.b	flip_speed(a0),d1
		sub.b	d1,d0
		bhs.s	_loc_17CBE
		subq.b	#1,flips_remaining(a0)
		bhs.s	_loc_17CBE
		move.b	#0,flips_remaining(a0)
		moveq	#0,d0

_loc_17CBE:
		move.b	d0,flip_angle(a0)

_locret_17CC2:
		rts
; End of function Knux_JumpAngle

; ---------------------------------------------------------------------------

_loc_17CC4:
		tst.w	(Debug_mode_flag).w
		beq.s	_loc_17CDE
		btst	#button_B,(Ctrl_1_pressed).w
		beq.s	_loc_17CDE
		move.w	#1,(Debug_placement_mode).w
		clr.b	(Ctrl_1_locked).w
		rts
; ---------------------------------------------------------------------------

_loc_17CDE:
		jsr	(MoveSprite2).l
		addi.w	#$30,y_vel(a0)
		btst	#Status_Underwater,status(a0)
		beq.s	_loc_17CF8
		subi.w	#$20,y_vel(a0)

_loc_17CF8:
		cmpi.w	#-$100,(Camera_min_Y_pos).w
		bne.s	_loc_17D08
		move.w	(Screen_Y_wrap_value).w,d0
		and.w	d0,y_pos(a0)

_loc_17D08:
		bsr.w	_sub_17D1E
		bsr.w	Player_LevelBound
		bsr.w	Sonic_RecordPos
		bsr.w	_sub_17E16
		jmp	(Draw_Sprite).l

; =============== S U B R O U T I N E =======================================


_sub_17D1E:
		tst.b	(Disable_death_plane).w
		bne.s	_loc_17D34
		move.w	(Camera_max_Y_pos).w,d0
		addi.w	#$E0,d0
		cmp.w	y_pos(a0),d0
		blt.w	_loc_17D7A

_loc_17D34:
		movem.l a4-a6,-(sp)
		bsr.w	Sonic_DoLevelCollision
		movem.l (sp)+,a4-a6
		btst	#Status_InAir,status(a0)
		bne.s	_locret_17D78
		moveq	#0,d0
		move.w	d0,y_vel(a0)
		move.w	d0,x_vel(a0)
		move.w	d0,ground_vel(a0)
		move.b	d0,object_control(a0)
		move.b	#0,anim(a0)
		move.w	#$100,priority(a0)
		move.b	#2,routine(a0)
		move.b	#$78,invulnerability_timer(a0)
		move.b	#0,spin_dash_flag(a0)

_locret_17D78:
		rts
; ---------------------------------------------------------------------------

_loc_17D7A:
		jmp	(Kill_Character).l
; End of function _sub_17D1E

; ---------------------------------------------------------------------------

_loc_17D80:
		tst.w	(Debug_mode_flag).w
		beq.s	_loc_17D9A
		btst	#button_B,(Ctrl_1_pressed).w
		beq.s	_loc_17D9A
		move.w	#1,(Debug_placement_mode).w
		clr.b	(Ctrl_1_locked).w
		rts
; ---------------------------------------------------------------------------

_loc_17D9A:
		bsr.w	sub_13230
		jsr	(MoveSprite).l
		bsr.w	Sonic_RecordPos
		bsr.w	_sub_17E16
		jmp	(Draw_Sprite).l
; ---------------------------------------------------------------------------

_loc_17DB2:
		tst.w	$3E(a0)
		beq.s	_locret_17DC4
		subq.w	#1,$3E(a0)
		bne.s	_locret_17DC4
		move.w	#1,(Restart_level_flag).w

_locret_17DC4:
		rts
; ---------------------------------------------------------------------------

_loc_17DC6:
		tst.w	(H_scroll_amount).w
		bne.s	_loc_17DD8
		tst.w	(V_scroll_amount).w
		bne.s	_loc_17DD8
		move.b	#2,routine(a0)

_loc_17DD8:
		bsr.w	_sub_17E16
		jmp	(Draw_Sprite).l
; ---------------------------------------------------------------------------

_loc_17DE2:
		tst.w	(Debug_mode_flag).w
		beq.s	_loc_17DFC
		btst	#button_B,(Ctrl_1_pressed).w
		beq.s	_loc_17DFC
		move.w	#1,(Debug_placement_mode).w
		clr.b	(Ctrl_1_locked).w
		rts
; ---------------------------------------------------------------------------

_loc_17DFC:
		jsr	(MoveSprite2).l
		addi.w	#$10,y_vel(a0)
		bsr.w	Sonic_RecordPos
		bsr.w	_sub_17E16
		jmp	(Draw_Sprite).l

; =============== S U B R O U T I N E =======================================


_sub_17E16:
		bsr.s	Animate_Knuckles
		bra.w	Knuckles_Load_PLC
; End of function _sub_17E16


; =============== S U B R O U T I N E =======================================


Animate_Knuckles:
		lea	(AniKnuckles).l,a1
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_17E2E
		lea	(AniSuperKnuckles).l,a1

_loc_17E2E:
		moveq	#0,d0
		move.b	anim(a0),d0
		cmp.b	prev_anim(a0),d0
		beq.s	_loc_17E50
		move.b	d0,prev_anim(a0)
		move.b	#0,anim_frame(a0)
		move.b	#0,anim_frame_timer(a0)
		bclr	#Status_Push,status(a0)

_loc_17E50:
		add.w	d0,d0
		adda.w	(a1,d0.w),a1
		move.b	(a1),d0
		bmi.s	_loc_17EC0
		move.b	status(a0),d1
		andi.b	#1,d1
		andi.b	#$FC,render_flags(a0)
		or.b	d1,render_flags(a0)
		subq.b	#1,anim_frame_timer(a0)
		bpl.s	_locret_17E8E
		move.b	d0,anim_frame_timer(a0)

_loc_17E76:
		moveq	#0,d1
		move.b	anim_frame(a0),d1
		move.b	1(a1,d1.w),d0
		cmpi.b	#$FC,d0
		bhs.s	_loc_17E90

_loc_17E86:
		move.b	d0,mapping_frame(a0)
		addq.b	#1,anim_frame(a0)

_locret_17E8E:
		rts
; ---------------------------------------------------------------------------

_loc_17E90:
		addq.b	#1,d0
		bne.s	_loc_17EA0
		move.b	#0,anim_frame(a0)
		move.b	1(a1),d0
		bra.s	_loc_17E86
; ---------------------------------------------------------------------------

_loc_17EA0:
		addq.b	#1,d0
		bne.s	_loc_17EB4
		move.b	2(a1,d1.w),d0
		sub.b	d0,anim_frame(a0)
		sub.b	d0,d1
		move.b	1(a1,d1.w),d0
		bra.s	_loc_17E86
; ---------------------------------------------------------------------------

_loc_17EB4:
		addq.b	#1,d0
		bne.s	_locret_17EBE
		move.b	2(a1,d1.w),anim(a0)

_locret_17EBE:
		rts
; ---------------------------------------------------------------------------

_loc_17EC0:
		addq.b	#1,d0
		bne.w	_loc_17FDC
		moveq	#0,d0
		tst.b	flip_type(a0)
		bmi.w	Anim_Tumble
		move.b	flip_angle(a0),d0
		bne.w	Anim_Tumble
		moveq	#0,d1
		move.b	angle(a0),d0
		bmi.s	_loc_17EE4
		beq.s	_loc_17EE4
		subq.b	#1,d0

_loc_17EE4:
		move.b	status(a0),d2
		andi.b	#1,d2
		bne.s	_loc_17EF0
		not.b	d0

_loc_17EF0:
		addi.b	#$10,d0
		bpl.s	_loc_17EF8
		moveq	#3,d1

_loc_17EF8:
		andi.b	#$FC,render_flags(a0)
		eor.b	d1,d2
		or.b	d2,render_flags(a0)
		btst	#Status_Push,status(a0)
		bne.w	_loc_18024
		lsr.b	#4,d0
		andi.b	#6,d0
		move.w	ground_vel(a0),d2
		bpl.s	_loc_17F1C
		neg.w	d2

_loc_17F1C:
		tst.b	status_secondary(a0)
		bpl.w	_loc_17F26
		add.w	d2,d2

_loc_17F26:
		tst.b	(Super_Sonic_Knux_flag).w
		bne.s	_loc_17F82
		lea	(AniKnuckles01).l,a1
		cmpi.w	#$600,d2
		bhs.s	_loc_17F40
		lea	(AniKnuckles00).l,a1
		add.b	d0,d0

_loc_17F40:
		add.b	d0,d0
		move.b	d0,d3
		moveq	#0,d1
		move.b	anim_frame(a0),d1
		move.b	1(a1,d1.w),d0
		cmpi.b	#-1,d0
		bne.s	_loc_17F5E
		move.b	#0,anim_frame(a0)
		move.b	1(a1),d0

_loc_17F5E:
		move.b	d0,mapping_frame(a0)
		add.b	d3,mapping_frame(a0)
		subq.b	#1,anim_frame_timer(a0)
		bpl.s	_locret_17F80
		neg.w	d2
		addi.w	#$800,d2
		bpl.s	_loc_17F76
		moveq	#0,d2

_loc_17F76:
		lsr.w	#8,d2
		move.b	d2,anim_frame_timer(a0)
		addq.b	#1,anim_frame(a0)

_locret_17F80:
		rts
; ---------------------------------------------------------------------------

_loc_17F82:
		lea	(AniSuperKnuckles01).l,a1
		cmpi.w	#$800,d2
		bhs.s	_loc_17F9A
		lea	(AniSuperKnuckles00).l,a1
		add.b	d0,d0
		add.b	d0,d0
		bra.s	_loc_17F9C
; ---------------------------------------------------------------------------

_loc_17F9A:
		add.b	d0,d0

_loc_17F9C:
		move.b	d0,d3
		moveq	#0,d1
		move.b	anim_frame(a0),d1
		move.b	1(a1,d1.w),d0
		cmpi.b	#-1,d0
		bne.s	_loc_17FB8
		move.b	#0,anim_frame(a0)
		move.b	1(a1),d0

_loc_17FB8:
		move.b	d0,mapping_frame(a0)
		add.b	d3,mapping_frame(a0)
		subq.b	#1,anim_frame_timer(a0)
		bpl.s	_locret_17FDA
		neg.w	d2
		addi.w	#$800,d2
		bpl.s	_loc_17FD0
		moveq	#0,d2

_loc_17FD0:
		lsr.w	#8,d2
		move.b	d2,anim_frame_timer(a0)
		addq.b	#1,anim_frame(a0)

_locret_17FDA:
		rts
; ---------------------------------------------------------------------------

_loc_17FDC:
		subq.b	#1,anim_frame_timer(a0)
		bpl.w	_locret_17E8E
		move.w	ground_vel(a0),d2
		bpl.s	_loc_17FEC
		neg.w	d2

_loc_17FEC:
		lea	(AniKnuckles03).l,a1
		cmpi.w	#$600,d2
		bhs.s	_loc_17FFE
		lea	(AniKnuckles02).l,a1

_loc_17FFE:
		neg.w	d2
		addi.w	#$400,d2
		bpl.s	_loc_18008
		moveq	#0,d2

_loc_18008:
		lsr.w	#8,d2
		move.b	d2,anim_frame_timer(a0)
		move.b	status(a0),d1
		andi.b	#1,d1
		andi.b	#$FC,render_flags(a0)
		or.b	d1,render_flags(a0)
		bra.w	_loc_17E76
; ---------------------------------------------------------------------------

_loc_18024:
		subq.b	#1,anim_frame_timer(a0)
		bpl.w	_locret_17E8E
		move.w	ground_vel(a0),d2
		bmi.s	_loc_18034
		neg.w	d2

_loc_18034:
		addi.w	#$800,d2
		bpl.s	_loc_1803C
		moveq	#0,d2

_loc_1803C:
		lsr.w	#6,d2
		move.b	d2,anim_frame_timer(a0)
		lea	(AniKnuckles04).l,a1
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_18054
		lea	(AniSuperKnuckles04).l,a1

_loc_18054:
		move.b	status(a0),d1
		andi.b	#1,d1
		andi.b	#$FC,render_flags(a0)
		or.b	d1,render_flags(a0)
		bra.w	_loc_17E76
; End of function Animate_Knuckles

; ---------------------------------------------------------------------------
AniKnuckles:
		include "General/Sprites/Knuckles/Anim - Knuckles S3.asm"

; =============== S U B R O U T I N E =======================================


Knuckles_Load_PLC:
		moveq	#0,d0
		move.b	mapping_frame(a0),d0

Knuckles_Load_PLC2:
		cmp.b	(Player_prev_frame).w,d0
		beq.s	_locret_18284
		move.b	d0,(Player_prev_frame).w
		lea	(PLC_Knuckles).l,a2
		tst.b	(Super_Sonic_Knux_flag).w
		beq.s	_loc_18246
		lea	(PLC_SuperSonic).l,a2

_loc_18246:
		add.w	d0,d0
		adda.w	(a2,d0.w),a2
		move.w	(a2)+,d5
		subq.w	#1,d5
		bmi.s	_locret_18284
		move.w	#tiles_to_bytes(ArtTile_Player_1),d4
		move.l	#ArtUnc_Knux,d6

_loc_1825C:
		moveq	#0,d1
		move.w	(a2)+,d1
		move.w	d1,d3
		lsr.w	#8,d3
		andi.w	#$F0,d3
		addi.w	#$10,d3
		andi.w	#$FFF,d1
		lsl.l	#5,d1
		add.l	d6,d1
		move.w	d4,d2
		add.w	d3,d4
		add.w	d3,d4
		jsr	(Add_To_DMA_Queue).l
		dbf	d5,_loc_1825C

_locret_18284:
		rts
; End of function Knuckles_Load_PLC
