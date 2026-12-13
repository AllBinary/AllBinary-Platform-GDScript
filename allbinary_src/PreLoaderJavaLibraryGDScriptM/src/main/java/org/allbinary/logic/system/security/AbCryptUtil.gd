# Generated Code Do Not Modify
# package org.allbinary.logic.system.security
class_name AbCryptUtil
extends JObject

const jinterfaces_AbCryptUtil = " "
const jclassname_AbCryptUtil = "org.allbinary.logic.system.security.AbCryptUtil"
var streamUtil = null
static var instance = null
static func jget_instance():
    jclinit_AbCryptUtil()
    return instance
static func jset_instance(value):
    jclinit_AbCryptUtil()
    instance = value
    return value

static var jclinitstate_AbCryptUtil = false
static func jclinit_AbCryptUtil():
    if jclinitstate_AbCryptUtil:
        return
    jclinitstate_AbCryptUtil = true
    instance = AbCryptUtil.new().jinit_AbCryptUtil_0()

func jfields_AbCryptUtil():
    self.streamUtil = StreamUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AbCryptUtil()
    return AbCryptUtil.instance

func jinit_AbCryptUtil_0():
    jclinit_AbCryptUtil()
    super.jinit_JObject_0()
    self.jfields_AbCryptUtil()
    pass
    return self

func decrypt_2(inputStream, key):
    var outputStream = null
    while true:
        outputStream = self.streamUtil.get_3(inputStream, ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0(), J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abCrypt = AbCrypt.new().jinit_AbCrypt_1(KeySpecFactory.getInstance_0().DESEDE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        abCrypt.init_1(key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67506 = abCrypt.decrypt_1(outputStream.toByteArray_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67506
        break
    if true:
        self.streamUtil.close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.streamUtil.close_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

