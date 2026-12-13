# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
class_name MeteredGameObject
extends JObject

const jinterfaces_MeteredGameObject = " MeteredGameObjectInterface "
const jclassname_MeteredGameObject = "org.allbinary.input.automation.module.game.MeteredGameObject"
var ratios = null
var good = false
var dropping = false
var minX = null
var maxX = null
var y = null
var size = null
var RATIOS_LABEL = "Ratios: "
var IS_GOOD_LABEL = "isGood: "
var IS_DROPPPING_LABEL = "isDropping: "

func jfields_MeteredGameObject():
    return self

func jinit_MeteredGameObject_4(bufferedImage, minX, maxX, y):
    super.jinit_JObject_0()
    self.jfields_MeteredGameObject()
    setRatios_1(J.jnewarray(J.jlen(bufferedImage), null))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMinX_1(minX)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxX_1(maxX)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setY_1(y)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSize_1((maxX - minX))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < J.jlen(bufferedImage)):
            var nominator = GraphicsAnalysisUtil.getNominator_4(bufferedImage[index], getMinX_0(), getMaxX_0(), getY_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            getRatios_0()[index] = float((float(nominator) / getSize_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (J.d_doubleValue_0(getRatios_0()[(((int(J.jlen(bufferedImage) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) > 0.93):
        setGood_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        setGood_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (J.d_doubleValue_0(getRatios_0()[(((int(J.jlen(bufferedImage) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) < J.d_doubleValue_0(getRatios_0()[0])):
        setDropping_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        setDropping_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isGood_0():
    return self.good

func setGood_1(good):
    self.good = good

func isDropping_0():
    return self.dropping

func setDropping_1(dropping):
    self.dropping = dropping

func getRatios_0():
    return self.ratios

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.RATIOS_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(getRatios_0())):
            stringBuffer.append_1(J.d_toString_0(getRatios_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < (((int(J.jlen(getRatios_0()) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                stringBuffer.append_1(commonSeps.COMMA_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.IS_GOOD_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isGood_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.IS_DROPPPING_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isDropping_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func setRatios_1(ratios):
    self.ratios = ratios

func getMinX_0():
    return self.minX

func setMinX_1(minX):
    self.minX = minX

func getMaxX_0():
    return self.maxX

func setMaxX_1(maxX):
    self.maxX = maxX

func getY_0():
    return self.y

func setY_1(y):
    self.y = y

func getSize_0():
    return self.size

func setSize_1(size):
    self.size = size

