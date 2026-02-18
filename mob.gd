extends CharacterBody3D

signal squashed

# Düşmənin saniyədə minimum hərəkət sürəti (metrlə).
@export var min_speed = 10
# Düşmənin saniyədə maksimum hərəkət sürəti (metrlə).
@export var max_speed = 18



# Vertical impulse applied to the character upon bouncing over a mob in
# meters per second.


func _physics_process(_delta):
	# Fizika mühərriki tərəfindən təyin olunan 'velocity' dəyərinə əsasən xarakteri hərəkət etdirir.
	move_and_slide()
	
func squash():
	squashed.emit()
	queue_free()

# Bu funksiya 'Main' (əsas) səhnədən çağırılacaq.
func initialize(start_position, player_position):
	# Düşməni 'start_position' nöqtəsinə yerləşdirir 
	# və üzünü 'player_position' (oyunçuya) tərəf çevirir.
	look_at_from_position(start_position, player_position, Vector3.UP)
	
	# Düşməni Y oxu ətrafında təsadüfi olaraq -45 və +45 dərəcə arası döndərir.
	# Beləliklə, düşmən birbaşa oyunçunun üzərinə deyil, bir az yayınaraq hərəkət edir.
	# (PI / 4 radian olaraq 45 dərəcəyə bərabərdir).
	rotate_y(randf_range(-PI / 4, PI / 4))
	
	# Minimum və maksimum sürət aralığında təsadüfi bir sürət seçilir.
	var random_speed = randi_range(min_speed, max_speed)
	
	# İrəli doğru baxan bir sürət vektoru yaradılır.
	velocity = Vector3.FORWARD * random_speed
	
	# Sürət vektoru düşmənin hal-hazırkı dönmə bucağına (rotation.y) əsasən fırladılır.
	# Bu, düşmənin baxdığı istiqamətə doğru hərəkət etməsini təmin edir.
	velocity = velocity.rotated(Vector3.UP, rotation.y)
	
	$AnimationPlayer.speed_scale = random_speed / min_speed*4
	
	

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
