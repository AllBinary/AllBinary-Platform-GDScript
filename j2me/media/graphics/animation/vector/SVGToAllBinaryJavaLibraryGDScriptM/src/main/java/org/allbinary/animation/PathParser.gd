# Generated Code Do Not Modify
# package org.allbinary.animation
class_name PathParser
extends JObject

const jinterfaces_PathParser = " "
const jclassname_PathParser = "org.allbinary.animation.PathParser"

func jfields_PathParser():
    return self

func jinit_PathParser_0():
    super.jinit_JObject_0()
    self.jfields_PathParser()
    return self

static func tokenize_1(d):
    var tokens = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var sb = StringBuffer.new().jinit_StringBuffer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < J.s_length_0(d)):
            var c = J.s_charAt_1(d, i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (((((c == 32) or (c == 44)) or (c == 9)) or (c == 10)) or (c == 13)):
                if (sb.length_0() > 0):
                    tokens.add_1(J.d_toString_0(sb))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    sb.setLength_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif ((((((((((c == 77) or (c == 109)) or (c == 76)) or (c == 108)) or (c == 86)) or (c == 118)) or (c == 67)) or (c == 99)) or (c == 90)) or (c == 122)):
                if (sb.length_0() > 0):
                    tokens.add_1(J.d_toString_0(sb))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    sb.setLength_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                tokens.add_1(J.jstr(c))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                sb.append_1(J.jcharstr(c))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (sb.length_0() > 0):
        tokens.add_1(J.d_toString_0(sb))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var res = J.jnewarray(tokens.size_0(), null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    tokens.toArrayType_1(res)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return res

static func parsePath_4(d, outX, outY, maxPoints):
    var tokens = PathParser.tokenize_1(d)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var count = [0]
    var fixedPoint = FixedPoint.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var curX = 0
    var curY = 0
    var startX = 0
    var startY = 0
    var idx = 0
    while (idx < J.jlen(tokens)):
        var jtemp1 = idx
        idx = J.jint(idx + 1)
        var tok = tokens[jtemp1]
        var cmd = J.s_charAt_1(tok, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        if ((cmd == 77) or (cmd == 109)):
            var jtemp12 = idx
            idx = J.jint(idx + 1)
            var x = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp12]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp13 = idx
            idx = J.jint(idx + 1)
            var y = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp13]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            if (cmd == 109):
                x = (((int(x + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y = (((int(y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            curX = x
            curY = y
            startX = x
            startY = y
            outX[count[0]] = curX
            outY[count[0]] = curY
            count[0] = J.jint(count[0] + 1)
        elif ((cmd == 76) or (cmd == 108)):
            var jtemp10 = idx
            idx = J.jint(idx + 1)
            var x = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp10]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp11 = idx
            idx = J.jint(idx + 1)
            var y = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp11]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            if (cmd == 108):
                x = (((int(x + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y = (((int(y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            curX = x
            curY = y
            outX[count[0]] = curX
            outY[count[0]] = curY
            count[0] = J.jint(count[0] + 1)
        elif ((cmd == 86) or (cmd == 118)):
            var jtemp9 = idx
            idx = J.jint(idx + 1)
            var y = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp9]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            if (cmd == 118):
                y = (((int(y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            curY = y
            outX[count[0]] = curX
            outY[count[0]] = curY
            count[0] = J.jint(count[0] + 1)
        elif ((cmd == 67) or (cmd == 99)):
            var jtemp2 = idx
            idx = J.jint(idx + 1)
            var x1 = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp2]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp3 = idx
            idx = J.jint(idx + 1)
            var y1 = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp3]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp4 = idx
            idx = J.jint(idx + 1)
            var x2 = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp4]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp5 = idx
            idx = J.jint(idx + 1)
            var y2 = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp5]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp6 = idx
            idx = J.jint(idx + 1)
            var x3 = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp6]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            var jtemp7 = idx
            idx = J.jint(idx + 1)
            var y3 = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp7]))
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            if (cmd == 99):
                x1 = (((int(x1 + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y1 = (((int(y1 + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                x2 = (((int(x2 + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y2 = (((int(y2 + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                x3 = (((int(x3 + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y3 = (((int(y3 + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            PGUtil.getInstance_0().flattenCubicBezier_12(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            curX = x3
            curY = y3
        elif ((cmd == 90) or (cmd == 122)):
            curX = startX
            curY = startY
            outX[count[0]] = curX
            outY[count[0]] = curY
            count[0] = J.jint(count[0] + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        while ((idx < J.jlen(tokens)) and (not PathParser.isCommand_1(tokens[idx]))):
            if ((((cmd == 77) or (cmd == 109)) or (cmd == 76)) or (cmd == 108)):
                var jtemp15 = idx
                idx = J.jint(idx + 1)
                var x = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp15]))
                if JThrowable.any_pending and JThrowable.pending != null: return 0
                var jtemp16 = idx
                idx = J.jint(idx + 1)
                var y = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp16]))
                if JThrowable.any_pending and JThrowable.pending != null: return 0
                if ((cmd == 109) or (cmd == 108)):
                    x = (((int(x + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y = (((int(y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                curX = x
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = J.jint(count[0] + 1)
            elif ((cmd == 86) or (cmd == 118)):
                var jtemp14 = idx
                idx = J.jint(idx + 1)
                var y = fixedPoint.toFixed_1(Double.parseDouble_1(tokens[jtemp14]))
                if JThrowable.any_pending and JThrowable.pending != null: return 0
                if (cmd == 118):
                    y = (((int(y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = J.jint(count[0] + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return count[0]

static func isCommand_1(tok):
    var c = J.s_charAt_1(tok, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return (J.s_indexOf_1("MmLlVvCcZz", c) >= 0)

