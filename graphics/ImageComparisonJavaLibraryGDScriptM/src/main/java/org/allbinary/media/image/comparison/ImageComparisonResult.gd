# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ImageComparisonResult
extends JObject

const jinterfaces_ImageComparisonResult = " "
const jclassname_ImageComparisonResult = "org.allbinary.media.image.comparison.ImageComparisonResult"
var logUtil = null
var commonStrings = null
var bufferedImages = null
var name = null
var isSameHeight = false
var isSameWidth = false
var imageHeight = 0
var imageWidth = 0
var nonMatchingPixelVector = null
var frameOne = null
var frameTwo = null
var pixelsThatMatch = 0
var pixelsIgnored = 0
var tolerance = 0
var matchingPercent = J.jtofloat((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func jfields_ImageComparisonResult():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.bufferedImages = J.jnewarray(2, null)
    return self

func jinit_ImageComparisonResult_6(name, bufferedImage, bufferedImage2, frameOne, frameTwo, tolerance):
    super.jinit_JObject_0()
    self.jfields_ImageComparisonResult()
    self.name = name
    self.nonMatchingPixelVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.bufferedImages[0] = bufferedImage
    self.bufferedImages[1] = bufferedImage2
    self.frameOne = frameOne
    self.frameTwo = frameTwo
    setTolerance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageHeight = bufferedImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageWidth = bufferedImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(bufferedImage.getHeight_0(), bufferedImage2.getHeight_0()):
        self.isSameHeight = false
        if (imageHeight > bufferedImage2.getHeight_0()):
            imageHeight = bufferedImage2.getHeight_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.isSameHeight = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(bufferedImage.getWidth_0(), bufferedImage2.getWidth_0()):
        self.isSameWidth = false
        if (imageWidth > bufferedImage2.getWidth_0()):
            imageWidth = bufferedImage2.getWidth_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.isSameWidth = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageWidth = imageWidth
    self.imageHeight = imageHeight
    if ((not self.isSameWidth) or (not self.isSameHeight)):
        var imageUtil = ImageUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3("Images were not the same size? Most likely a resolution change.", self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("1: ") + J.jstrs(imageUtil.toString_1(bufferedImage))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("2: ") + J.jstrs(imageUtil.toString_1(bufferedImage2))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getMatchingPercent_0():
    if (self.matchingPercent == J.jtofloat((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        self.matchingPercent = J.jtofloat(J.jtofloat(self.pixelsThatMatch) / J.jtofloat(((((int(self.imageWidth * self.imageHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    return self.matchingPercent

func add_1(pixel):
    self.nonMatchingPixelVector.add_1(pixel)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNonMatchingPixelVector_0():
    return self.nonMatchingPixelVector

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("ImageComparisonInfo: ").append_1(self.name).append_1(" Number Of Matching Pixels: ").appendint_1(self.pixelsThatMatch).append_1("\nNumber Of Non-Matching Pixels: ").appendint_1(getNonMatchingPixelVector_0().size_0()).append_1("\nNumber Of Pixels Ignored: ").appendint_1(self.pixelsIgnored).append_1("\nMatching Percentage: ").appendfloat_1(getMatchingPercent_0()))

func getBufferedImages_0():
    return self.bufferedImages

func getTolerance_0():
    return self.tolerance

func setTolerance_1(tolerance):
    self.tolerance = tolerance

func getFrameOne_0():
    return self.frameOne

func getFrameTwo_0():
    return self.frameTwo

