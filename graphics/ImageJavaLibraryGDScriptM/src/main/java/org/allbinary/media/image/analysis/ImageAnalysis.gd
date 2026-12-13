# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
class_name ImageAnalysis
extends JObject

const jinterfaces_ImageAnalysis = " "
const jclassname_ImageAnalysis = "org.allbinary.media.image.analysis.ImageAnalysis"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_ImageAnalysis()
    return instance
static func jset_instance(value):
    jclinit_ImageAnalysis()
    instance = value
    return value

static var jclinitstate_ImageAnalysis = false
static func jclinit_ImageAnalysis():
    if jclinitstate_ImageAnalysis:
        return
    jclinitstate_ImageAnalysis = true
    instance = ImageAnalysis.new().jinit_ImageAnalysis_0()

func jfields_ImageAnalysis():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageAnalysis()
    return ImageAnalysis.instance

func jinit_ImageAnalysis_0():
    jclinit_ImageAnalysis()
    super.jinit_JObject_0()
    self.jfields_ImageAnalysis()
    pass
    return self

func process_2_BufferedImageArr_ColorRangeInterface(bufferedImageArray, colorRangeInterface):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstrs(J.d_toString_0(colorRangeInterface))), self, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var imageAnalysisResultsArray = J.jnewarray(J.jlen(bufferedImageArray), null)
    if true:
        var index = 0
        while (index < J.jlen(bufferedImageArray)):
            imageAnalysisResultsArray[index] = ImageAnalysis.process_2_BufferedImageArr_ColorRangeInterface(bufferedImageArray[index], colorRangeInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return imageAnalysisResultsArray

static func process_2_BufferedImage_ColorRangeInterface(bufferedImage, colorRangeInterface):
    jclinit_ImageAnalysis()
    var imageAnalysisResults = ImageAnalysisResults.new().jinit_ImageAnalysisResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var redTotal = 0
    var greenTotal = 0
    var blueTotal = 0
    if true:
        var indexY = 0
        while (indexY < bufferedImage.getHeight_0()):
            if true:
                var indexX = 0
                while (indexX < bufferedImage.getWidth_0()):
                    var keyInteger = Integer.valueOf_1(bufferedImage.getRGB_2(indexX, indexY))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var colorCacheable = ColorCacheFactory.getInstance_0().get_1(keyInteger)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var color = colorCacheable.getColor_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    ImageAnalysis.processColorRangeResults_3(imageAnalysisResults, colorRangeInterface, color)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    ImageAnalysis.processImageColorResults_3(imageAnalysisResults.getImageColorResults_0(), colorRangeInterface, color)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    redTotal = (redTotal + color.getRed_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    greenTotal = (greenTotal + color.getGreen_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    blueTotal = (blueTotal + color.getBlue_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    indexX = J.jint(indexX + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            indexY = J.jint(indexY + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var totalPixels = imageAnalysisResults.getImageColorRangeResults_0().getTotalPixelsChecked_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var colorAverage = imageAnalysisResults.getImageColorResults_0().getColorAverage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorAverage.setAvgRed_1(J.jtofloat(J.jtofloat(redTotal) / J.jtofloat(totalPixels)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorAverage.setAvgGreen_1(J.jtofloat(J.jtofloat(greenTotal) / J.jtofloat(totalPixels)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorAverage.setAvgBlue_1(J.jtofloat(J.jtofloat(blueTotal) / J.jtofloat(totalPixels)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return imageAnalysisResults

static func processColorRangeResults_3(imageAnalysisResults, colorRangeInterface, color):
    jclinit_ImageAnalysis()
    if colorRangeInterface.isInRange_1(color):
        imageAnalysisResults.getImageColorRangeResults_0().addMatchingPixelsChecked_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return
    imageAnalysisResults.getImageColorRangeResults_0().addTotalPixelsChecked_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

static func processImageColorResults_3(imageColorResults, colorRangeInterface, color):
    jclinit_ImageAnalysis()
    if (color.getRed_0() < imageColorResults.getColorRange_0().getMinRed_0()):
        imageColorResults.getColorRange_0().setMinRed_1(color.getRed_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (color.getGreen_0() < imageColorResults.getColorRange_0().getMinGreen_0()):
        imageColorResults.getColorRange_0().setMinGreen_1(color.getGreen_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (color.getBlue_0() < imageColorResults.getColorRange_0().getMinBlue_0()):
        imageColorResults.getColorRange_0().setMinBlue_1(color.getBlue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (color.getRed_0() > imageColorResults.getColorRange_0().getMaxRed_0()):
        imageColorResults.getColorRange_0().setMaxRed_1(color.getRed_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (color.getGreen_0() > imageColorResults.getColorRange_0().getMaxGreen_0()):
        imageColorResults.getColorRange_0().setMaxGreen_1(color.getGreen_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (color.getBlue_0() > imageColorResults.getColorRange_0().getMaxBlue_0()):
        imageColorResults.getColorRange_0().setMaxBlue_1(color.getBlue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

