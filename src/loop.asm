main:
  call check_shoot_timer
  mov BX, enemy_shoot_speed
  mov tempo, BX
  call sleep
  call move_bullet
  call check_collision
  call check_enemy_collision

  mov userinput, 0
  call PeekKey
  cmp userinput, 27 ; ESC
  jne inputs
  jmp end
