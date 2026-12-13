# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color
class_name ColorsView
extends JObject

const jinterfaces_ColorsView = " DomNodeInterface "
const jclassname_ColorsView = "org.allbinary.logic.visual.dhtml.style.color.ColorsView"
var commonPhoneStrings = null
var HEXRADIX = 16
var MAX = 255
var delta = 20

func jfields_ColorsView():
    self.commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    return self

func jinit_ColorsView_0():
    super.jinit_JObject_0()
    self.jfields_ColorsView()
    pass
    return self

func getColorNode_4(document, redIndex, greenIndex, blueIndex):
    var hexColorStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (redIndex < self.HEXRADIX):
        hexColorStringBuffer.append_1(self.commonPhoneStrings.ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hexColorStringBuffer.append_1(Integer.toString_2(redIndex, self.HEXRADIX))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (greenIndex < self.HEXRADIX):
        hexColorStringBuffer.append_1(self.commonPhoneStrings.ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hexColorStringBuffer.append_1(Integer.toString_2(greenIndex, self.HEXRADIX))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (blueIndex < self.HEXRADIX):
        hexColorStringBuffer.append_1(self.commonPhoneStrings.ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hexColorStringBuffer.append_1(Integer.toString_2(blueIndex, self.HEXRADIX))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var colorNode = ModDomHelper.createNameValueNodes_3(document, ColorData.getInstance_0().NAME, J.d_toString_0(hexColorStringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return colorNode

func toXmlNode_1(document):
    var node = ModDomHelper.createNameValueNodes_3(document, ColorsData.getInstance_0().NAME, "RGB Colors In Hex")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var blackNode = ModDomHelper.createNameValueNodes_3(document, ColorData.getInstance_0().NAME, "000000")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(blackNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < self.MAX):
            var hexColorStringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < self.HEXRADIX):
                hexColorStringBuffer.append_1(self.commonPhoneStrings.ZERO)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hexColorStringBuffer.append_1(Integer.toString_2(index, self.HEXRADIX))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < self.HEXRADIX):
                hexColorStringBuffer.append_1(self.commonPhoneStrings.ZERO)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hexColorStringBuffer.append_1(Integer.toString_2(index, self.HEXRADIX))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < self.HEXRADIX):
                hexColorStringBuffer.append_1(self.commonPhoneStrings.ZERO)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hexColorStringBuffer.append_1(Integer.toString_2(index, self.HEXRADIX))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var colorNode = ModDomHelper.createNameValueNodes_3(document, ColorData.getInstance_0().NAME, J.d_toString_0(hexColorStringBuffer))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(colorNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = (((int(index + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var whiteNode = ModDomHelper.createNameValueNodes_3(document, ColorData.getInstance_0().NAME, "FFFFFF")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(whiteNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var blueIndex = J.jdiv(self.MAX, 2)
        while (blueIndex < self.MAX):
            if true:
                var greenIndex = 0
                while (greenIndex < J.jdiv(self.MAX, 2)):
                    if true:
                        var redIndex = 0
                        while (redIndex < J.jdiv(self.MAX, 2)):
                            node.appendChild_1(getColorNode_4(document, redIndex, greenIndex, blueIndex))
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            redIndex = (((int(redIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    greenIndex = (((int(greenIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            blueIndex = (((int(blueIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var redIndex = J.jdiv(self.MAX, 2)
        while (redIndex < self.MAX):
            if true:
                var greenIndex = 0
                while (greenIndex < J.jdiv(self.MAX, 2)):
                    if true:
                        var blueIndex = 0
                        while (blueIndex < J.jdiv(self.MAX, 2)):
                            node.appendChild_1(getColorNode_4(document, redIndex, greenIndex, blueIndex))
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            blueIndex = (((int(blueIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    greenIndex = (((int(greenIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            redIndex = (((int(redIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var greenIndex = J.jdiv(self.MAX, 2)
        while (greenIndex < self.MAX):
            if true:
                var redIndex = 0
                while (redIndex < J.jdiv(self.MAX, 2)):
                    if true:
                        var blueIndex = 0
                        while (blueIndex < J.jdiv(self.MAX, 2)):
                            node.appendChild_1(getColorNode_4(document, redIndex, greenIndex, blueIndex))
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            blueIndex = (((int(blueIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    redIndex = (((int(redIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            greenIndex = (((int(greenIndex + self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var greenIndex = 0
        while (greenIndex < self.MAX):
            if true:
                var redIndex = 0
                while (redIndex < self.MAX):
                    if true:
                        var blueIndex = 0
                        while (blueIndex < self.MAX):
                            node.appendChild_1(getColorNode_4(document, redIndex, greenIndex, blueIndex))
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            blueIndex = (((int(blueIndex + (((int(2 * self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    redIndex = (((int(redIndex + (((int(2 * self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            greenIndex = (((int(greenIndex + (((int(2 * self.delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

