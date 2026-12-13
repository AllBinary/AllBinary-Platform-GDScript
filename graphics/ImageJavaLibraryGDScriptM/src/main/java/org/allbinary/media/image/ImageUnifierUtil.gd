# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageUnifierUtil
extends JObject

const jinterfaces_ImageUnifierUtil = " "
const jclassname_ImageUnifierUtil = "org.allbinary.media.image.ImageUnifierUtil"
var logUtil = null
var imageUtil = null
static var instance = null
static func jget_instance():
    jclinit_ImageUnifierUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageUnifierUtil()
    instance = value
    return value

static var jclinitstate_ImageUnifierUtil = false
static func jclinit_ImageUnifierUtil():
    if jclinitstate_ImageUnifierUtil:
        return
    jclinitstate_ImageUnifierUtil = true
    instance = ImageUnifierUtil.new().jinit_ImageUnifierUtil_0()

func jfields_ImageUnifierUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.imageUtil = ImageUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageUnifierUtil()
    return ImageUnifierUtil.instance

func jinit_ImageUnifierUtil_0():
    jclinit_ImageUnifierUtil()
    super.jinit_JObject_0()
    self.jfields_ImageUnifierUtil()
    pass
    return self

func getDefaultConfiguration_0():
    var ge = GraphicsEnvironment.getLocalGraphicsEnvironment_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gd = ge.getDefaultScreenDevice_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return gd.getDefaultConfiguration_0()

func getImage_2(bufferedImageArray, imageUnifierProperties):
    var newBufferedImage = self.imageUtil.create_2(imageUnifierProperties.getWidth_0(), imageUnifierProperties.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Setting Image - ") + J.jstrs(commonLabels.WIDTH_LABEL))) + J.jstr(newBufferedImage.getWidth_0()))) + J.jstrs(commonLabels.HEIGHT_LABEL))) + J.jstr(newBufferedImage.getHeight_0())), self, "getImage")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var g = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var columnIndex = 0
    var rowIndex = 0
    if true:
        var index = 0
        while (index < J.jlen(bufferedImageArray)):
            var jtemp3 = columnIndex
            columnIndex = J.jint(columnIndex + 1)
            var x = (J.d_intValue_0(imageUnifierProperties.getImageUnifierCell_0().getWidth_0()) * jtemp3)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var y = (J.d_intValue_0(imageUnifierProperties.getImageUnifierCell_0().getHeight_0()) * rowIndex)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Adding Image: ") + J.jstr(index))) + J.jstrs(" x: "))) + J.jstr(x))) + J.jstrs(" y: "))) + J.jstr(y)), self, "getImage")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            g.drawImage_6(bufferedImageArray[index], x, y, J.d_intValue_0(imageUnifierProperties.getImageUnifierCell_0().getWidth_0()), J.d_intValue_0(imageUnifierProperties.getImageUnifierCell_0().getHeight_0()), null)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var totalColumnsMinusOne = ((J.d_intValue_0(imageUnifierProperties.getColumns_0()) - 1))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (columnIndex > totalColumnsMinusOne):
                rowIndex = J.jint(rowIndex + 1)
                columnIndex = 0
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

