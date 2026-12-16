# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital
class_name HudCapital
extends Capital

const jinterfaces_HudCapital = " "
const jclassname_HudCapital = "org.allbinary.game.layer.capital.HudCapital"
var capitalGraphic_pHudCapital = null

func jfields_HudCapital():
    return self

func jinit_HudCapital_1(moneyGraphic):
    super.jinit_Capital_0()
    self.jfields_HudCapital()
    self.capitalGraphic_pHudCapital = moneyGraphic
    return self

func removeMoney_1(points):
    super.removeMoney_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capitalGraphic_pHudCapital.reduce_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTotalMoney_0():
    return self.capitalGraphic_pHudCapital.get_0()

func addMoney_1(points):
    super.addMoney_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capitalGraphic_pHudCapital.add_1(points)
    if JThrowable.any_pending and JThrowable.pending != null: return

