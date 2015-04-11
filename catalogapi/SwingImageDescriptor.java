/* This file is part of the GeoWidgets project.
 * (C) 2005, Matthias Basler
 * This library is distributed under the GNU Lesser General Public License.
 * See http://www.opensource.org/licenses/lgpl-license.php or read
 * the license file for details.
 */
package org.geowidgets.framework.swtadapters;

import java.awt.Graphics2D;
import java.awt.Image;
import java.awt.image.BufferedImage;

import javax.swing.Icon;

import org.eclipse.jface.resource.ImageDescriptor;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.PaletteData;
import org.geowidgets.framework.Res;

/** Provides an SWT <code>ImageDescriptor</code> (and from that an SWT image)
 * based on AWT/Swing objects such as <code>Icon</code>, <code>Image</code> or
 * <code>BufferedImage</code>. <p/>
 * This class is intended for small graphics such as icons. It will probably
 * work with larger images as well, but might not not have a good performance.
 * (Not yet tested.) <p/>
 * This class contains some code from Graphics2DRenderer: <br/>
 * <a href="http://www-106.ibm.com/developerworks/java/library/j-2dswt/">
 * http://www-106.ibm.com/developerworks/java/library/j-2dswt/</a>
 * 
 * @author Matthias Basler
 * @author Yannick Saillet for the parts from Graphics2DRenderer
 * */
public class SwingImageDescriptor extends ImageDescriptor{
    Icon icon;
    Image img;
    BufferedImage awtImage;
    
//Fields take from Graphics2DRenderer
    private static final PaletteData PALETTE_DATA = new PaletteData(0xFF0000, 0xFF00, 0xFF);
    /** RGB value to use as transparent color */
    private static final int TRANSPARENT_COLOR = 0x123456;
    
    
    /** Creates an SWT image descriptor for an <code>Icon</code>. 
     * @param icon the icon to be wrapped as an image descriptor*/
    public SwingImageDescriptor(Icon icon){
        if (icon == null) throw new NullPointerException(
                Res.get("err.NullPointerIcon")); //$NON-NLS-1$
        this.icon = icon;
    }
    
    /** Creates an SWT image descriptor for an <code>Image</code>.
     * @param img the image to be wrapped as an image descriptor */
    public SwingImageDescriptor(Image img){
        if (icon == null) throw new NullPointerException(
                Res.get("err.NullPointerImage")); //$NON-NLS-1$
        this.img = img;
    }
    
    /** Creates an SWT image descriptor for a <code>BufferedImage</code>.
     * @param img the image to be wrapped as an image descriptor */
    public SwingImageDescriptor(BufferedImage img){
        if (icon == null) throw new NullPointerException(
                Res.get("err.NullPointerImage")); //$NON-NLS-1$
        this.awtImage = img;
    }

    public ImageData getImageData() {
        int width = this.icon.getIconWidth();
        int height = this.icon.getIconHeight();
        
        if (this.awtImage == null){
            //Draw the BufferedImage
            awtImage = new BufferedImage(width, height, BufferedImage.TYPE_INT_ARGB);
            Graphics2D awtGraphics = (Graphics2D) awtImage.getGraphics();
            awtGraphics.setColor(new java.awt.Color(TRANSPARENT_COLOR));
            awtGraphics.fillRect(0, 0, width, height);
            //Paint the image onto the BufferedImage
            if (this.icon != null)
                this.icon.paintIcon(null, awtGraphics, 0, 0);
            else if (this.img != null)
                awtGraphics.drawImage(this.img, 0, 0, null);
        }
        //Convert 
        return transferPixels(awtImage);
    }
    
    /** Transfers the data from an AWT BufferedImage to an SWT ImageData.
     * @param awtImage the input image whose pixel values are to be copied.
     * @return An ImageData object, which can f.e. be use to create an ImageDescriptor.
     */
    public static ImageData transferPixels(BufferedImage awtImage) {
        int width = awtImage.getWidth();
        int height = awtImage.getHeight();
        int[] awtPixels = new int[width * height];        
        ImageData swtImageData = new ImageData(width, height, 24, PALETTE_DATA);
        swtImageData.transparentPixel = TRANSPARENT_COLOR;
        
        byte[] data = swtImageData.data;
        awtImage.getRGB(0, 0, width, height, awtPixels, 0, width);
        for( int i = 0; i < height; i++ ) {
            int idx = i * swtImageData.bytesPerLine;
            for( int j = 0; j < width; j++ ) {
                int rgb = awtPixels[j + i * width];
                for( int k = swtImageData.depth - 8; k >= 0; k -= 8 ) {
                    data[idx++] = (byte) ((rgb >> k) & 0xFF);
                }
            }
        }
        return swtImageData;
    }    

    /** Disposes the resources used in the object. Called when the object is
     * no longer needed. */
    public void dispose(){
        //Probably not really necessary.
        this.icon = null;
        this.img = null;
        this.awtImage = null;
        System.gc();
    }
}
