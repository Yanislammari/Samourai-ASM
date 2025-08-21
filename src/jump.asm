jump:
  mov is_jump, 1
  mov jump_state, 1
  sub y, 1
  inc jump_value

  mov DX, jump_velocity
  cmp DX, jump_value
  jne update_image

  mov jump_state, 0
  mov jump_value, 0
  jmp update_image

update_image:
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

  call draw_image

  cmp jump_state, 1
  je jump

  jmp main
