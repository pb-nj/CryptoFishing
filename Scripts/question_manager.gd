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

func generate_level_2():
	var a = randi_range(2,6)
	var b = randi_range(2,6)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		while a%b != 0:
			a = randi_range(10,30)
		question = str(a)+ " ÷ " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_5():
	var random = randi_range(1,3)
	var answer: int
	var question: String
	if random == 1:
		var a = randi_range(1,12)
		var b = randi_range(2,12)
		var c = randi_range(4,12)
		while (a+b+c)%3 != 0:
			c = randi_range(4,12)
		question = "What is the average of:  " + str(a) + ", " + str(b) + ", " + str(c) 
		answer = (a+b+c)/3
	else:
		var a = randi_range(1,7)
		var b = randi_range(1,9)
		var c = randi_range(1,9)
		if random == 2:
			question = "f(x) = " + str(a) +"x + " + str(b) +",   f(" + str(c)+") = ?"
			answer = a*c + b
		else:
			question = "f(x) = " + str(a) +"x - " + str(b) +",   f(" + str(c)+") = ?"
			answer = a*c - b
		
	return [question,answer]

func generate_level_3():
	var a = randi_range(7,12)
	var b = randi_range(7,12)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		while a%b != 0 or a/b ==1 or a/b > 12:
			a = randi_range(49,144)
		question = str(a)+ " ÷ " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_4():
	var random = randi_range(1,100)
	var question: String
	var answer: int
	
	if random <= 33:
		var a =  randi_range(3,12)
		var b =  randi_range(3,12)
		var c =  randi_range(3,12)
		
		question = str(a)+" + "+str(b)+" + "+str(c)
		answer = a+b+c
	elif random <= 66:
		var a =  randi_range(2,7)
		var b =  randi_range(2,7)
		var c =  randi_range(2,7)
		var d =  randi_range(2,7)
		
		question = str(a)+" + "+str(b)+" + "+str(c)+" + "+str(d)
		answer = a+b+c+d
	elif random <= 100:
		
		var a = randi_range(10,99)
		var b = randi_range(10,99)
		question = str(a) + " + " + str(b)
		
		if randi_range(1,2) == 1:
			# ensures that we never go into negatives
			if b > a:
				var c = b 
				b = a
				a = c
			question = str(a) + " - " + str(b)
			b = -b
		answer = a + b
	
	return [question, answer]

func generate_level_6():
	var random = randi_range(1,3)
	var question: String
	var answer: int
	
	if random == 1:
		
		var a = randi_range(11,15)
		var b = randi_range(11,15)
		question = str(a) + " x " + str(b)
		answer = a*b
	
	elif random == 2:
		# division instead
		var a = randi_range(100,225)
		var b = randi_range(11,15)
		while a%b != 0:
			a = randi_range(100,225)
		question = str(a)+ " ÷ " + str(b)
		answer = a/b
	
	else:
		var sum = randi_range(16,19)
		var a = randi_range(2,9)
		var b = randi_range(2,9)
		var c = sum - a - b
		if c <= 1:
			c = 2
		question = str(a) + " x " + str(b) + " x " + str(c)
		answer = a*b*c
	
	return [question, answer]

func generate_level_7():
	var random = randi_range(1,3)
	
	
	var question: String
	var answer: int
	
	if random == 1:
		var max = randi_range(7,9)
		var b = randi_range(3,max-2)
		var a = max - b
		
		question = str(a)+ "^" + str(b) 
		answer = a**b
	elif random == 2:
		var a = randi_range(13,20)
		question = "sqrt("+str(a**2) + ")"
		answer = a
	else:
		var max = randi_range(7,9)
		var b = randi_range(2,max-2)
		var a = max - b
		var c = a**b
		question = "log(" + str(a)+")" + str(c)
		answer = b
	
	return [question, int(answer)]

func generate_level_8():
	var question: String
	var answer: int
	var random = randi_range(1,100)
	
	if random <= 40:
		var a = randi_range(99,300)
		var b = randi_range(5,10)
		question = str(a)+ " % " + str(b) + " (remainder)"
		answer = a%b
	
	elif random <= 50:
		var a = randi_range(3,6)
		question = str(a)+ "!"
		answer = a
		for i in range(2, a):
			answer = answer * i
	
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

func _ready():
	#for i in range(10):
	#	print(generate_question(2))
	pass
