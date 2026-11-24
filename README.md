# Introduction to Python Bioimage analysis

[![Binder](https://mybinder.org/badge_logo.svg)](https://github.com/MRC-LMB-Light-Microscopy-Facility/introduction-to-python-bioimage-analysis/HEAD)
[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://github.com/MRC-LMB-Light-Microscopy-Facility/introduction-to-python-bioimage-analysis)

This course introduces light microscopy image analysis using Python and Jupyter notebooks through a practical, problem-solving approach. It demonstrates how to extract quantitative data from microscopy images using modern, open-source Python packages.

Designed for researchers working with microscopy data, this course shows how to harness Python's flexible ecosystem to build reproducible workflows-from quick visual inspections to automated, scalable batch-processing pipelines.

### Learning Objectives
By the end of this course, you will be able to:
- **Foundations & I/O:** Navigate Jupyter notebooks and load multi-dimensional images and metadata with `BioIO`
- **Visualization:** Inspect images, overlays, and segmentation masks using `Matplotlib` and `napari`
- **Segmentation & Detection:** Perform blob detection, deep-learning cell segmentation with `Cellpose`, and object parenting
- **Quantitative Analysis:** Extract region measurements, track dynamic objects over time, and run statistical analyses with `SciPy`
- **Automation:** Scale workflows across large datasets using batch processing

### Case Studies
You will apply these techniques to three real-world biological problems:
1. **Stress granule characterization** (blob detection, cell segmentation, and object parenting)
2. **Cargo relocation** (compartmental segmentation and intensity/region measurements)
3. **Tracking of transcription factors** (time-lapse particle tracking and dynamics)

## Installation

Install first [miniconda](https://docs.anaconda.com/free/miniconda/miniconda-install/). On Windows, install miniconda in a folder without spaces in the path (e.g. `C:\Software\`).

Download, [Visual Code](https://code.visualstudio.com/download).

On Windows with cuda support:
```bash
conda env create -f envs/environment-windows-gpu.yml
conda activate imaging-python-course
```

On MacOS:
```bash
conda env create -f envs/environment-macos.yml
conda activate imaging-python-course
```

On Linux with cuda support:
```bash
conda env create -f envs/environment-linux-gpu.yml
conda activate imaging-python-course
```

### Running with Docker or Podman (with GPU Support)

The container image includes CUDA-enabled PyTorch (CUDA 12.4) to accelerate `Cellpose` and deep learning tasks.

**Using Podman:**
```bash
podman build -t bioimage-jupyter .
podman run --gpus all -it --rm -p 8888:8888 -v "$(pwd)":/app:Z bioimage-jupyter
```

**Using Docker:**
> Requires [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html) installed on the host.
```bash
docker build -t bioimage-jupyter .
docker run --gpus all -it --rm -p 8888:8888 -v "$(pwd)":/app bioimage-jupyter
```

*(Note: If running on a machine without an NVIDIA GPU, simply omit the `--gpus all` flag; PyTorch will automatically fall back to CPU).*

Once running, access JupyterLab in your browser at [http://localhost:8888/lab](http://localhost:8888/lab).

### Connecting with VS Code

You can develop and run the notebooks directly inside the container using VS Code:

#### Method A: Attach using Dev Containers (Recommended)
1. Install the **[Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)** extension in VS Code.
2. Start the container with a friendly name (and GPU enabled):
   ```bash
   podman run --gpus all -d --name bioimage-container -p 8888:8888 -v "$(pwd)":/app:Z bioimage-jupyter
   # or with Docker
   docker run --gpus all -d --name bioimage-container -p 8888:8888 -v "$(pwd)":/app bioimage-jupyter
   ```
3. In VS Code, open the Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`) and choose **Dev Containers: Attach to Running Container...**, then select `bioimage-container`.
4. Once connected, open `/app` in VS Code (`File > Open Folder... > /app`) and open any `.ipynb` notebook from the `nbs/` folder.

#### Method B: Connect host VS Code to the Container's Jupyter Server
If you prefer keeping VS Code running on your host machine while executing code in the container:
1. Start the container using the standard `podman run` or `docker run` command shown above.
2. Open the project folder in your local VS Code and open any notebook in `nbs/`.
3. Click the kernel picker in the top-right corner of the notebook editor, choose **Select Another Kernel... > Existing Jupyter Server...**.
4. Enter `http://localhost:8888` and select the Python kernel.


