update_run_frame:
  mov AX, run_frame
  cmp AX, 7
  je reset_run_frame
  inc run_frame
  ret

reset_run_frame:
  mov run_frame, 1
  ret

draw_image:
  mov AX, x
  mov old_x, AX
  mov hX, AX

  mov AX, y
  mov old_y, AX
  mov hY, AX

  mov AX, run_frame
  cmp AX, 1
  je load_run1
  cmp AX, 2
  je load_run2
  cmp AX, 3
  je load_run3
  cmp AX, 4
  je load_run4
  cmp AX, 5
  je load_run5
  cmp AX, 6
  je load_run6
  cmp AX, 7
  je load_run7

load_run1:
  mov BX, offset run1
  jmp draw_icon_call
load_run2:
  mov BX, offset run2
  jmp draw_icon_call
load_run3:
  mov BX, offset run3
  jmp draw_icon_call
load_run4:
  mov BX, offset run4
  jmp draw_icon_call
load_run5:
  mov BX, offset run5
  jmp draw_icon_call
load_run6:
  mov BX, offset run6
  jmp draw_icon_call
load_run7:
  mov BX, offset run7
  jmp draw_icon_call

draw_icon_call:
  call drawIcon
  mov userinput, 0
  ret
