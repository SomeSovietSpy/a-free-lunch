extends Label

func _process(_delta):
	text = "Day " + str(Whyjoboverfun.day) + "\nMoney: $" + str(Whyjoboverfun.cashcow) + "\nEnergy: " + str(Whyjoboverfun.monsterjuiced)
