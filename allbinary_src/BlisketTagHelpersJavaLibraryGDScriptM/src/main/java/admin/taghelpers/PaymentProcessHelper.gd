# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentProcessHelper
extends TagHelper

const jinterfaces_PaymentProcessHelper = " "
const jclassname_PaymentProcessHelper = "admin.taghelpers.PaymentProcessHelper"
var paymentProcessorComponent = null

func jfields_PaymentProcessHelper():
    return self

func jinit_PaymentProcessHelper_2(propertiesHashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_PaymentProcessHelper()
    var transformInfoInterface = TransformInfoHttpFactory.getInstance_2(propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.paymentProcessorComponent = PaymentProcessorComponent.new().jinit_PaymentProcessorComponent_1(transformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_0():
    return self.paymentProcessorComponent.view_0()

