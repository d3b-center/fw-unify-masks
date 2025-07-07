import nibabel as nib
import numpy as np

def combine_two_images(im_1, im_2):
    """
    Combine two images into a single binary image.
    
    Parameters:
    im_1 (str): Path to the first image.
    im_2 (str): Path to the second image.
    
    Returns:
    nib.Nifti1Image: Combined binary image.
    """
    img1 = nib.load(im_1)
    img2 = nib.load(im_2)

    data1 = img1.get_fdata()
    data2 = img2.get_fdata()

    combined_data = np.logical_or(data1, data2).astype(np.uint8)

    combined_img = nib.Nifti1Image(combined_data, img1.affine, img1.header)
    
    return combined_img
