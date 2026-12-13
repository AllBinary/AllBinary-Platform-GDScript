# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoInterfaceView
extends JObject

const jinterfaces_TransformInfoInterfaceView = " DomNodeInterface "
const jclassname_TransformInfoInterfaceView = "org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView"
var transformInfoInterface = null

func jfields_TransformInfoInterfaceView():
    return self

func jinit_TransformInfoInterfaceView_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_TransformInfoInterfaceView()
    self.transformInfoInterface = transformInfoInterface
    return self

func toXmlNode_1(document):
    return ModDomHelper.createNameValueNodes_3(document, TransformInfoData.getInstance_0().NAME, self.transformInfoInterface.toHashMap_0())

