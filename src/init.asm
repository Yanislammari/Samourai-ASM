init:
  call Video13h
  mov AX, donnees
  mov DS, AX

  mov Rx, 0
  mov Ry, 0
  mov Rw, 320
  mov Rh, 200
  mov col, 39
  call fillRect

  mov hX, 20
  mov hY, 152
  mov BX, offset floor
  call drawIcon

  mov hX, 270
  mov hY, 121
  mov BX, offset fenemy1
  call drawIcon

  call draw_image
