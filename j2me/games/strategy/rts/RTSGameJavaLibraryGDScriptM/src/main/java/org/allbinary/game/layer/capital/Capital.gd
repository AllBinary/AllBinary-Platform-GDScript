# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital
class_name Capital
extends JObject

const jinterfaces_Capital = " "
const jclassname_Capital = "org.allbinary.game.layer.capital.Capital"
var value_pCapital = 0

func jfields_Capital():
    return self

func jinit_Capital_0():
    super.jinit_JObject_0()
    self.jfields_Capital()
    pass
    return self

func getTotalMoney_0():
    return self.value_pCapital

func removeMoney_1(points):
    self.value_pCapital = (((int(self.value_pCapital - points) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func addMoney_1(points):
    self.value_pCapital = (((int(self.value_pCapital + points) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

