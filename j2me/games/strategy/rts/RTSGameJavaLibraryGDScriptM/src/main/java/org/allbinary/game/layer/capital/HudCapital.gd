# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital
class_name HudCapital
extends Capital

const jinterfaces_HudCapital = " "
const jclassname_HudCapital = "org.allbinary.game.layer.capital.HudCapital"
var capitalGraphic = null

func jfields_HudCapital():
    return self

func jinit_HudCapital_1(moneyGraphic):
    super.jinit_Capital_0()
    self.jfields_HudCapital()
    self.capitalGraphic = moneyGraphic
    return self

func removeMoney_1(points):
    super.removeMoney_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capitalGraphic.reduce_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTotalMoney_0():
    return self.capitalGraphic.get_0()

func addMoney_1(points):
    super.addMoney_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capitalGraphic.add_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return

