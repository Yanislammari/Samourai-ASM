move_left:
  mov DX, left_limit
  cmp x, DX
  jl main

  mov DX, player_speed
  sub x, DX

  call update_run_frame
  jmp update_image

move_right:
  mov DX, right_limit
  cmp x, DX
  jg main

  mov DX, player_speed
  add x, DX

  call update_run_frame
  jmp update_image

inputs:
  cmp userinput, 75 ; ARROW LEFT
  je move_left
  cmp userinput, 77 ; ARROW RIGHT
  je move_right
  cmp userinput, 32 ; SPACEBAR
  je check_jump

  mov DX, game_floor
  cmp y, DX
  jne load_gravity

  mov is_jump, 0
  jmp main

check_jump:
  cmp is_jump, 1
  je main

  jmp jump

load_gravity:
  add y, 1
  jmp update_image
