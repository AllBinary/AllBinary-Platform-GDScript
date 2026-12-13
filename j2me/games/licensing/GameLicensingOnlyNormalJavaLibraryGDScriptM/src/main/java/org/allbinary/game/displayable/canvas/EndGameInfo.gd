# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
class_name EndGameInfo
extends JObject

const jinterfaces_EndGameInfo = " "
const jclassname_EndGameInfo = "org.allbinary.game.displayable.canvas.EndGameInfo"
var NORMAL_GAME_OVER = "Game Over"
var NORMAL_GAME_OVER_WIN = "You Won"
var gameOverStr = null
var winStr = null

func jfields_EndGameInfo():
    self.gameOverStr = StringUtil.getInstance_0().EMPTY_STRING
    self.winStr = self.gameOverStr
    return self

func jinit_EndGameInfo_0():
    super.jinit_JObject_0()
    self.jfields_EndGameInfo()
    pass
    return self

func update_2(gameInfo, myCanvas):
    setGameOverStr_1(self.NORMAL_GAME_OVER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setWinStr_1(self.NORMAL_GAME_OVER_WIN)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGameOverStr_0():
    return self.gameOverStr

func setGameOverStr_1(gameOverStr):
    self.gameOverStr = gameOverStr

func getWinStr_0():
    return self.winStr

func setWinStr_1(winStr):
    self.winStr = winStr

