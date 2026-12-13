# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
class_name DrawVerticalStringUtil
extends JObject

const jinterfaces_DrawVerticalStringUtil = " "
const jclassname_DrawVerticalStringUtil = "org.allbinary.graphics.draw.DrawVerticalStringUtil"
var EMPTY_STRING = null
var anchor = 0
var charHeight = 0
var offsetY = 0
var offsetXArray = null
static var instance = null
static func jget_instance():
    jclinit_DrawVerticalStringUtil()
    return instance
static func jset_instance(value):
    jclinit_DrawVerticalStringUtil()
    instance = value
    return value

static var jclinitstate_DrawVerticalStringUtil = false
static func jclinit_DrawVerticalStringUtil():
    if jclinitstate_DrawVerticalStringUtil:
        return
    jclinitstate_DrawVerticalStringUtil = true
    instance = DrawVerticalStringUtil.new().jinit_DrawVerticalStringUtil_0()

func jfields_DrawVerticalStringUtil():
    self.EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    self.anchor = Anchor.jget_TOP_LEFT()
    self.offsetXArray = NullUtil.getInstance_0().NULL_INT_ARRAY
    return self

func jinit_DrawVerticalStringUtil_0():
    jclinit_DrawVerticalStringUtil()
    super.jinit_JObject_0()
    self.jfields_DrawVerticalStringUtil()
    return self

static func getInstance_0():
    jclinit_DrawVerticalStringUtil()
    return DrawVerticalStringUtil.instance

func updateMeasurement_2(graphics, string):
    var openGLFeatureUtil = OpenGLFeatureUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charHeight = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.offsetY = 0
    if J2MEUtil.isHTML_0():
        self.charHeight = (((int(self.charHeight + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    elif openGLFeatureUtil.isAnyThreed_0():
        self.charHeight = (((int(self.charHeight + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if AndroidUtil.isAndroid_0():
            pass
        else:
            self.offsetY = (((int(2 + (J.jdiv((((int(self.charHeight * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.s_length_0(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aChar = 0
    var offsetXArray = J.jnewarray(size, 0)
    if true:
        var index = (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            aChar = J.s_charAt_1(string, index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if openGLFeatureUtil.isAnyThreed_0():
                offsetXArray[index] = J.jdiv(font.charWidth_1(aChar), 2)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.offsetXArray = offsetXArray

func paintVerticle_5(graphics, string, x, y, anchor):
    var size = J.s_length_0(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aChar = 0
    if true:
        var index = (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            aChar = J.s_charAt_1(string, index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            graphics.drawChar_4(aChar, (((int(x + self.offsetXArray[index]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + ((((int(self.charHeight * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), anchor)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func drawCenterString_6(graphics, string, offset, length, x, y):
    var width = ((graphics.getFont_0().substringWidth_3(string, offset, length) >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        graphics.drawSubstring_6(string, offset, length, (((int(x - width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, self.anchor)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Exception: stringLength: ").appendint_1(J.s_length_0(string)).append_1(" offset: ").appendint_1(offset).append_1(" currentLength: ").appendint_1(length)), self, "drawCenterString")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func drawCenterStrings_5(graphics, stringArray, maxWidth, x, y):
    var extraLines = 0
    if true:
        var index = 0
        while (index < J.jlen(stringArray)):
            var string = stringArray[index]
            if not J.jsame(string, self.EMPTY_STRING):
                var width = graphics.getFont_0().stringWidth_1(string)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var minTotalLines = 1
                if (width > maxWidth):
                    minTotalLines = (((int((J.jdiv(width, maxWidth)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var linePortion = J.jdiv(J.s_length_0(string), minTotalLines)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var offset = 0
                var currentLength = linePortion
                var size = J.s_length_0(string)
                if JThrowable.any_pending and JThrowable.pending != null: return
                while (offset < size):
                    if ((((int(offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > size):
                        currentLength = (((int(size - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if ((((int(offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != size):
                        while ((currentLength > 0) and (J.s_charAt_1(stringArray[index], (((int(offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) != 32)):
                            currentLength = J.jint(currentLength - 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        if (currentLength <= 4):
                            currentLength = linePortion
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var jtemp12 = extraLines
                    extraLines = J.jint(extraLines + 1)
                    drawCenterString_6(graphics, string, offset, currentLength, x, (((int(y + ((((int(((((int(index + jtemp12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.charHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    offset = (((int(offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    currentLength = linePortion
                if JThrowable.any_pending and JThrowable.pending != null: return
                extraLines = J.jint(extraLines - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

