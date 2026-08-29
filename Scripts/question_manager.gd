extends Node

# Math questions generator

func generate_question(difficulty):
	var question_answer = []
	if difficulty == 1:
		question_answer = generate_level_1()
	elif difficulty == 2:
		question_answer = generate_level_2()
	elif difficulty == 3:
		question_answer = generate_level_3()
	elif difficulty == 4:
		question_answer = generate_level_4()
	elif difficulty == 5:
		question_answer = generate_level_5()
	elif difficulty == 6:
		question_answer = generate_level_6()
	elif difficulty == 7:
		question_answer = generate_level_7()
	elif difficulty >= 8:
		question_answer = generate_level_8()
	return question_answer

func generate_level_1():
	var a = 1
	var b = 1
	a = randi_range(1,9)
	b = randi_range(1,9)
	var question = str(a) + " + " + str(b)
	
	if randi_range(1,2) == 1:
		if b > a:
			var c = b 
			b = a
			a = c
		
		question = str(a) + " - " + str(b)
		b = -b

	return [question, a+b]

func generate_level_3():
	var random = randi_range(1,100)
	var question: String
	var answer: int
	
	if random <= 33:
		var a =  randi_range(1,15)
		var b =  randi_range(1,15)
		var c =  randi_range(1,15)
		if a+b+c >30:
			c =  randi_range(1,5)
		question = str(a)+" + "+str(b)+" + "+str(c)
		answer = a+b+c
	elif random <= 66:
		var a =  randi_range(1,10)
		var b =  randi_range(1,10)
		var c =  randi_range(1,10)
		var d =  randi_range(1,10)
		if a+b+c+d >25:
			d =  randi_range(1,3)
		question = str(a)+" + "+str(b)+" + "+str(c)+" + "+str(d)
		answer = a+b+c+d
	elif random <= 100:
		var a =  randi_range(1,6)
		var b =  randi_range(1,6)
		var c =  randi_range(1,6)
		var d =  randi_range(1,6)
		var e =  randi_range(1,6)
		question = str(a)+" + "+str(b)+" + "+str(c)+" + "+str(d)+" + "+str(e)
		answer = a+b+c+d+e
	
	return [question, answer]

func generate_two_digit_add_sub():
	var a = 1
	var b = 1
	a = randi_range(10,99)
	b = randi_range(10,99)
	var question = str(a) + " + " + str(b)
	
	if randi_range(1,2) == 1:
		
		# ensures that we never go into negatives
		if b > a:
			var c = b 
			b = a
			a = c
			
		question = str(a) + " - " + str(b)
		b = -b
	
	if randi_range(1,100) == 1:
		question = "6" 
		a = 7
		b = 0
	if randi_range(1,100) == 1:
		question = "2"
		a = 4
		b = 0

	return [question, a+b]

func generate_level_2():
	var a = randi_range(3,9)
	var b = randi_range(3,9)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		while a%b != 0:
			a = randi_range(10,81)
		question = str(a)+ " / " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_4():
	var a = randi_range(10,15)
	var b = randi_range(10,15)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		while a%b != 0 or a/b ==1:
			a = randi_range(100,225)
		question = str(a)+ " / " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_5():
	var a = randi_range(7,20)
	var b = randi_range(7,20)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		a = randi_range(99,300)
		b = randi_range(3,6)
		while a%b != 0:
			a = randi_range(99,300)
		question = str(a)+ " / " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_6():
	var random = randi_range(1,3)
	var a = randi_range(5,9)
	var b = randi_range(5,9)
	var c = randi_range(5,9)
	var question = str(a) + " x " + str(b) + " x " + str(c)
	var answer = a*b*c
	
	if random == 1:
		a = randi_range(1,99)
		b = randi_range(50,200)
		c = randi_range(80,999)
		question = str(a) + " + " + str(b) + " + " + str(c)
		answer = a + b + c
	elif random == 2:
		a = randi_range(99,300)
		b = randi_range(5,10)
		question = str(a)+ " % " + str(b) + " (remainder)"
		answer = a%b
	
	return [question, answer]

func generate_level_7():
	var random = randi_range(1,100)
	
	var a
	var b
	
	var question = ""
	var answer = ""
	
	if random == 1:
		a = randi_range(1000,9999)
		b = randi_range(1000,9999)
		answer = a * b 
		question = str(a) + " x " + str(b) + " (the answer is "+ str(answer)  +")"
		
	elif random <=34:
		a = randi_range(3,6)
		question = str(a)+ "!"
		answer = a
		for i in range(2, a):
			answer = answer * i
			
	elif random <=67:
		var max = randi_range(7,9)
		b = randi_range(3,max-2)
		a = max - b
		
		question = str(a)+ "^" + str(b) 
		answer = a**b
	else:
		if randi_range(1,2) == 1:
			# sine
			
			var deg = 90 * randi_range(0,10)
			question = "sin(" + str(deg)+ ")"
			answer = sin(deg_to_rad(deg)) 
		else:
			var deg = 90 * randi_range(0,10)
			question = "cos(" + str(deg)+ ")"
			answer = cos(deg_to_rad(deg)) 
	
	return [question, int(answer)]

func generate_level_8():
	var question: String
	var answer: int
	return [question, answer]

func _ready():
	for i in range(10):
		print(generate_question(4))
