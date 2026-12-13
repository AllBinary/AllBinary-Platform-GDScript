# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
class_name AbBasicCrypt
extends JObject

const jinterfaces_AbBasicCrypt = " CryptInterface "
const jclassname_AbBasicCrypt = "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt"
var cipher = null
var secretKey = null
var algorithm = null
var key = null

func jfields_AbBasicCrypt():
    return self

func jinit_AbBasicCrypt_2(algorithm, key):
    super.jinit_JObject_0()
    self.jfields_AbBasicCrypt()
    while true:
        self.algorithm = algorithm
        self.key = J.s_getBytes_0(key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        init_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        PreLogUtil.putOE_4(commonStrings.EXCEPTION, self, "AbCrypt(alg,key)", e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    while true:
        var sunJce = SunJCE.new().jinit_SunJCE_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        Security.addProvider_1(sunJce)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keySpec = KeySpecFactory.getInstance_0().getInstance_2(self.algorithm, self.key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyFactory = SecretKeyFactory.getInstance_1(self.algorithm)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.secretKey = keyFactory.generateSecret_1(keySpec)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.cipher = Cipher.getInstance_1(self.algorithm)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.putOE_4("init Failed", self, commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func encrypt_1(array):
    while true:
        self.cipher.init_2(Cipher.ENCRYPT_MODE, self.secretKey)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ivArray = self.secretKey.getEncoded_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var encrypted = self.cipher.doFinal_1(array)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = J.jnewarray((((int(J.jlen(ivArray) + J.jlen(encrypted)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        PreLogUtil.put_3((J.jstrs("ivArray Length: ") + J.jstr(J.jlen(ivArray))), self, "encrypt")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(ivArray)):
                result[index] = ivArray[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index < J.jlen(encrypted)):
                result[(((int(index + J.jlen(ivArray)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = encrypted[index]
                index = J.jint(index + 1)
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putOE_4("Encrypt Failed", self, "encrypt", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func decrypt_1(array):
    while true:
        self.cipher.init_2(Cipher.DECRYPT_MODE, self.secretKey)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ivArray = J.jnewarray(8, 0)
        if true:
            var index = 0
            while (index < 8):
                ivArray[index] = array[index]
                index = J.jint(index + 1)
        PreLogUtil.put_3((J.jstrs("ivArray Length: ") + J.jstr(J.jlen(ivArray))), self, "encrypt")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = J.jnewarray((((int(J.jlen(array) - J.jlen(ivArray)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if true:
            var index = J.jlen(ivArray)
            while (index < J.jlen(array)):
                result[(((int(index - J.jlen(ivArray)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = array[index]
                index = J.jint(index + 1)
        var decrypted = self.cipher.doFinal_1(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putOE_4("decrypt Failed", self, "decrypt", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

