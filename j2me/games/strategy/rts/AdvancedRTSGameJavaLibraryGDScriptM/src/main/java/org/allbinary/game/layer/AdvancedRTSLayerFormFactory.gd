# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AdvancedRTSLayerFormFactory
extends RTSLayerFormFactory

const jinterfaces_AdvancedRTSLayerFormFactory = " "
const jclassname_AdvancedRTSLayerFormFactory = "org.allbinary.game.layer.AdvancedRTSLayerFormFactory"
var logUtil = null
var scrollSelectionForm_pAdvancedRTSLayerFormFactory = null

func jfields_AdvancedRTSLayerFormFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AdvancedRTSLayerFormFactory_2(label, itemArrayFactoryInterface):
    super.jinit_RTSLayerFormFactory_0()
    self.jfields_AdvancedRTSLayerFormFactory()
    var scrollSelectionForm = ScrollSelectionForm.getNullScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        var items = itemArrayFactoryInterface.getItems_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        scrollSelectionForm = RTSScrollSelectionFormFactory.getInstance_2(label, items)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.scrollSelectionForm_pAdvancedRTSLayerFormFactory = scrollSelectionForm
    return self

func getInstance_1(rtsLayer):
    return self.scrollSelectionForm_pAdvancedRTSLayerFormFactory

