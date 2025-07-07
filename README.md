# SDK gear to combine 2 mask images

This gear takes the unity of two mask images to produce
a combined, binary mask. Assumes masks are spatially aligned.

Saves to a 'processed' acquisition in the same session as the input files.

## Usage

Run at the file-level.

### Inputs

* input-file-1: Input file to process (nifti)
* input-file-2: Input file to process (nifti)

### Configuration

* __debug__ (boolean, default False): Include debug statements in output.

### Limitations
