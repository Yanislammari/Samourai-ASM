check_enemy_collision:
  mov DX, 5
  mov AX, x
  add AX, icon_width
  cmp AX, enemy_x
  jl return_enemy_collision

  mov BX, enemy_x
  add BX, icon_width
  cmp x, BX
  jg return_enemy_collision

  mov AX, y
  add AX, icon_height
  cmp AX, enemy_y
  jl return_enemy_collision

  mov BX, enemy_y
  add BX, icon_height
  cmp y, BX
  jg return_enemy_collision

  jmp enemy_touched
  
return_enemy_collision:
  ret

enemy_touched:
  add score, 10
  add progress_bar_width, 10

  cmp progress_bar_width, 320
  jle update_progress_bar
  mov progress_bar_width, 320

update_progress_bar:
  call draw_progress_bar

  mov AX, progress_bar_width
  cmp AX, right_limit
  jg blackout_screen_bridge

  cmp enemy_type, 0
  je switch_to_senemy1
  jmp switch_to_fenemy1

switch_to_senemy1:
  sub enemy_shoot_speed, 2
  mov enemy_type, 1
  jmp restart_game

switch_to_fenemy1:
  mov enemy_shoot_speed, 3
  mov enemy_type, 0
  jmp restart_game

restart_game:
  call erase_old_position
  call reset_game
  call draw_progress_bar
  jmp main

blackout_screen_bridge:
  jmp blackout_screen

reset_game:
  mov x, 10
  mov y, 100
  mov old_x, 10
  mov old_y, 100
  mov enemy_x, 270
  mov enemy_y, 121
  mov bullet_active, 0
  mov shoot_timer, 0

  mov hX, 20
  mov hY, 152
  mov BX, offset floor
  call drawIcon

  cmp enemy_type, 0
  je load_fenemy1

  mov BX, offset senemy1
  jmp draw_enemy_icon

load_fenemy1:
  mov BX, offset fenemy1

draw_enemy_icon:
  mov DX, enemy_x
  mov hX, DX
  mov DX, enemy_y
  mov hY, DX
  call drawIcon
  ret

draw_progress_bar:
  mov Rx, 0
  mov Ry, 0
  mov BX, progress_bar_width
  mov Rw, BX
  mov Rh, 5
  mov col, 2
  call fillRect
  ret

erase_old_position:
  mov AX, old_x
  mov Rx, AX
  mov AX, old_y
  mov Ry, AX
  mov AX, icon_width
  mov Rw, AX
  mov AX, icon_height
  mov Rh, AX
  mov col, 39
  call fillRect
  ret
