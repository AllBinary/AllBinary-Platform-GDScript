# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
class_name TransactionResult
extends JObject

const jinterfaces_TransactionResult = " TransactionResultInterface "
const jclassname_TransactionResult = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult"
var logUtil = null
var commonStrings = null
var keyValuePairs = null
var result = null

func jfields_TransactionResult():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TransactionResult_1_String(result):
    super.jinit_JObject_0()
    self.jfields_TransactionResult()
    while true:
        self.result = result
        var tokenizer = Tokenizer.new().jinit_Tokenizer_1(CommonSeps.getInstance_0().AMPERSAND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tokens = tokenizer.getTokensFromString_2(result, BasicArrayListD.new().jinit_BasicArrayListD_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tokenizer2 = Tokenizer.new().jinit_Tokenizer_1(CommonSeps.getInstance_0().EQUALS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashtable = tokenizer2.getTokens_1(tokens)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.keyValuePairs.putAll_1(hashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var exceptionMessage = "TransactionResult Constructor Failed"
        self.logUtil.putF_3(exceptionMessage, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransactionResult_1_HashMap(keyValuePairs):
    super.jinit_JObject_0()
    self.jfields_TransactionResult()
    keyValuePairs = keyValuePairs
    self.result = "Needs to have the hashmap converted to string for other constructor"
    return self

func toString_0():
    return self.result

func toHashMap_0():
    return self.keyValuePairs

func getAllPossibleKeys_0():
    var paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var verisignResponseKeys = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.RESULT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.PNREF))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.RESPMSG))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.AUTHCODE))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.AVSADDR))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.AVSZIP))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.ORIGRESULT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.STATUS))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.FRAUDCODE))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.FRAUDMSG))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.ERRCODE))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.SCORE))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.REASON1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.REASON2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.REASON3))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION3))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION4))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION5))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION6))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    verisignResponseKeys.add_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION7))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return verisignResponseKeys

func getValues_0():
    var keyVector = getAllPossibleKeys_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var valueVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = keyVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var key = keyVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if self.keyValuePairs.containsKey_1(key):
                valueVector.add_1(self.keyValuePairs.get_1(key))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                var stringUtil = StringUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                valueVector.add_1(stringUtil.EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return valueVector

func getPnRef_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().PNREF))

func getRespMsg_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().RESPMSG))

func getResult_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().RESULT))

func getScore_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().SCORE))

func getStatus_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().STATUS))

func getFraudCode_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().FRAUDCODE))

func getFraudMsg_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().FRAUDMSG))

func getOrigResult_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().ORIGRESULT))

func getAvsAddr_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().AVSADDR))

func getAvsZip_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().AVSZIP))

func getErrCode_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().ERRCODE))

func getException1_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION1))

func getException2_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION2))

func getException3_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION3))

func getException4_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION4))

func getException5_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION5))

func getException6_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION6))

func getException7_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().EXCEPTION7))

func getReason1_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().REASON1))

func getReason2_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().REASON2))

func getReason3_0():
    return self.keyValuePairs.get_1(J.d_toString_0(PaymentTransactionKeysFactory.getInstance_0().REASON3))

