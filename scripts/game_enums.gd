class_name GameEnums

enum PlayerTurn {
	LEFT = 1,
	RIGHT = -1
}

enum GameState {
	WAITING,
	SERVING,
	PLAYING,
	PAUSED,
	FINISHED
}

enum GameMode {
	SINGLE_PLAYER,
	MULTIPLAYER
}
