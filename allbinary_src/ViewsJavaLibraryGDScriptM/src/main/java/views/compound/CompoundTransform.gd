# Generated Code Do Not Modify
# package views.compound
class_name CompoundTransform
extends AbTransformer

const jinterfaces_CompoundTransform = " "
const jclassname_CompoundTransform = "views.compound.CompoundTransform"
var logUtil = null
var abeClientInformation = null

func jfields_CompoundTransform():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_CompoundTransform_1(transformInfoInterface):
    super.jinit_AbTransformer_1(transformInfoInterface)
    self.jfields_CompoundTransform()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setURIResolver_1(StoreUriResolver.new().jinit_StoreUriResolver_2(getTransformInfoInterface_0(), getURIResolver_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var objectConfig = CompoundContextTransformInfoObjectConfig.new().jinit_CompoundContextTransformInfoObjectConfig_3(self.abeClientInformation, getTransformInfoInterface_0(), getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("\nObjectConfig: \n") + J.jstrs(J.d_toString_0(objectConfig))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var templateInputStream = objectConfig.createInputStream_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setInputStream_1(templateInputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

