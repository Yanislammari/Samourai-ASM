check_shoot_timer:
  cmp shoot_timer, 0
  jle enemy_shoot

  dec shoot_timer
  ret

enemy_shoot:
  cmp bullet_active, 1
  je return_shoot

  mov bullet_active, 1
  mov AX, enemy_x
  mov bullet_x, AX
  mov AX, enemy_y
  add AX, 20
  mov bullet_y, AX
  mov shoot_timer, 0

return_shoot:
  ret

move_bullet:
  cmp bullet_active, 0
  je return_move

  mov AX, left_limit
  cmp bullet_x, AX
  jle reset_bullet

  mov DX, bullet_x
  mov cCX, DX
  mov DX, bullet_y
  mov cDX, DX
  mov col, 39
  call BigPixl

  dec bullet_x

  mov CX, bullet_x
  mov cCX, CX
  mov CX, bullet_y
  mov cDX, CX
  mov col, 1
  call BigPixl
  
return_move:
    ret

reset_bullet:
  mov bullet_active, 0
  ret
