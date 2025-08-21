check_collision:
  cmp bullet_active, 0
  je return_collision

  mov DX, 5  ; 5 pixel margin, otherwise it's too hard

  mov AX, bullet_x
  add AX, DX
  cmp AX, x
  jl return_collision

  mov BX, x
  add BX, icon_width
  sub BX, DX
  cmp AX, BX
  jg return_collision

  mov AX, bullet_y
  add AX, DX
  cmp AX, y
  jl return_collision

  mov BX, y
  add BX, icon_height
  sub BX, DX
  cmp AX, BX
  jg return_collision

  jmp collision_detected

check_x_end:
  mov BX, x
  add BX, icon_width
  cmp AX, BX
  jg return_collision

check_y_collision:
  mov AX, bullet_y
  cmp AX, y
  jl return_collision
  cmp AX, y
  jg check_y_end
  jmp collision_detected

check_y_end:
  mov BX, y
  add BX, icon_height
  cmp AX, BX
  jg return_collision

return_collision:
  ret

collision_detected:
  call blackout_screen
  jmp end

blackout_screen:
  mov Rx, 0
  mov Ry, 0
  mov Rw, 320
  mov Rh, 200
  mov col, 0
  call fillRect
  ret
