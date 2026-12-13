# Generated Code Do Not Modify
# package org.allbinary.opengles
class_name GLUtil
extends JObject

const jinterfaces_GLUtil = " "
const jclassname_GLUtil = "org.allbinary.opengles.GLUtil"
var BYTES_PER_FLOAT = 4
var NULL_FLOAT_BUFFER = null
static var instance = null
static func jget_instance():
    jclinit_GLUtil()
    return instance
static func jset_instance(value):
    jclinit_GLUtil()
    instance = value
    return value

static var jclinitstate_GLUtil = false
static func jclinit_GLUtil():
    if jclinitstate_GLUtil:
        return
    jclinitstate_GLUtil = true
    instance = GLUtil.new().jinit_GLUtil_0()

func jfields_GLUtil():
    self.NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect_1(0).asFloatBuffer_0()
    return self

func jinit_GLUtil_0():
    jclinit_GLUtil()
    super.jinit_JObject_0()
    self.jfields_GLUtil()
    return self

static func getInstance_0():
    jclinit_GLUtil()
    return GLUtil.instance

func makeFloatBuffer3_3(p_a, p_b, p_c):
    var b = ByteBuffer.allocateDirect_1((((int(3 * self.BYTES_PER_FLOAT) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    b.order_1(ByteOrder.nativeOrder_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var buffer = b.asFloatBuffer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_a)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_b)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_c)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    position_2(buffer, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return buffer

func makeFloatBuffer4_4(p_a, p_b, p_c, p_d):
    var b = ByteBuffer.allocateDirect_1((((int(4 * self.BYTES_PER_FLOAT) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    b.order_1(ByteOrder.nativeOrder_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var buffer = b.asFloatBuffer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_a)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_b)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_c)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buffer.put_1(p_d)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    position_2(buffer, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return buffer

func makeFloatBuffer_1(byteBuffer):
    var b = ByteBuffer.allocateDirect_1((byteBuffer.limit_0() * self.BYTES_PER_FLOAT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    b.order_1(ByteOrder.nativeOrder_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var buffer = b.asFloatBuffer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var unsigned = 0
    var v = 0.0
    while byteBuffer.hasRemaining_0():
        unsigned = ((J.jd2i(byteBuffer.get_0())) & 0xFF)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        v = J.jtofloat((J.jtofloat(unsigned)) / 255.0)
        buffer.put_1(v)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    position_2(buffer, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return buffer

func position_2(buffer, newPosition):
    return buffer.position_1(newPosition)

func rotateUVs_4(uvs, angleDegrees, pivotU, pivotV):
    var angleRad = Math.toRadians_1(float(angleDegrees))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cosA = Math.cos_1(angleRad)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var sinA = Math.sin_1(angleRad)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var i = 0
        while (i < J.jlen(uvs)):
            var u = uvs[i]
            var v = uvs[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var du = J.jtofloat(u - pivotU)
            var dv = J.jtofloat(v - pivotV)
            var ru = J.jtofloat(J.jtofloat((((float(du) * cosA) - (float(dv) * sinA)))) + pivotU)
            var rv = J.jtofloat(J.jtofloat((((float(du) * sinA) + (float(dv) * cosA)))) + pivotV)
            uvs[i] = ru
            uvs[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = rv
            i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

