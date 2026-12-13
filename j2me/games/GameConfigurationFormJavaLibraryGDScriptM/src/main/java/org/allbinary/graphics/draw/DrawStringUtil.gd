# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
class_name DrawStringUtil
extends JObject

const jinterfaces_DrawStringUtil = " "
const jclassname_DrawStringUtil = "org.allbinary.graphics.draw.DrawStringUtil"
var EMPTY_STRING = null
var anchor = 0
static var instance = null
static func jget_instance():
    jclinit_DrawStringUtil()
    return instance
static func jset_instance(value):
    jclinit_DrawStringUtil()
    instance = value
    return value

static var jclinitstate_DrawStringUtil = false
static func jclinit_DrawStringUtil():
    if jclinitstate_DrawStringUtil:
        return
    jclinitstate_DrawStringUtil = true
    instance = DrawStringUtil.new().jinit_DrawStringUtil_0()

func jfields_DrawStringUtil():
    self.EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    self.anchor = Anchor.jget_TOP_LEFT()
    return self

func jinit_DrawStringUtil_0():
    jclinit_DrawStringUtil()
    super.jinit_JObject_0()
    self.jfields_DrawStringUtil()
    return self

static func getInstance_0():
    jclinit_DrawStringUtil()
    return DrawStringUtil.instance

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

func drawCenterStrings_6(graphics, stringArray, maxWidth, charHeight, x, y):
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
                    var jtemp11 = extraLines
                    extraLines = J.jint(extraLines + 1)
                    drawCenterString_6(graphics, string, offset, currentLength, x, (((int(y + ((((int(((((int(index + jtemp11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * charHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    offset = (((int(offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    currentLength = linePortion
                if JThrowable.any_pending and JThrowable.pending != null: return
                extraLines = J.jint(extraLines - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

