donnees segment public
include GFX.inc

extrn run1:byte
extrn run2:byte
extrn run3:byte
extrn run4:byte
extrn run5:byte
extrn run6:byte
extrn run7:byte
extrn floor:byte
extrn fenemy1:byte
extrn senemy1:byte

x dw 10
y dw 100
old_x dw 10
old_y dw 100
icon_width dw 32
icon_height dw 32
player_speed dw 4
game_floor dw 120
jump_value dw 0
jump_velocity dw 40
is_jump dw 0
jump_state dw 0
right_limit dw 290
left_limit dw 0
run_frame dw 1
enemy_x dw 270
enemy_y dw 121
bullet_x dw 270
bullet_y dw 10
is_shooting dw 0
shoot_interval dw 300
bullet_active dw 0
shoot_timer dw 0
bullet_speed dw 3
bullet_counter dw 0
enemy_type dw 0
enemy_shoot_speed dw 3
score dw 0
progress_bar_width dw 0

donnees ends
