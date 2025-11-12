# Rock Paper Scissors - AI Model Training 🧠

This directory contains all the necessary tools and scripts to train the custom object detection model used in the Rock Paper Scissors AI application.

The goal of this process is to create a lightweight, high-performance `.tflite` model capable of recognizing 'rock', 'paper', and 'scissors' hand gestures in real-time. The training is done using the YOLOv8 architecture via the `ultralytics` library.

---

## 🚀 Training Procedure

You can train the model either on your local machine (if you have a compatible NVIDIA GPU) or, more conveniently, using Google Colab for free access to powerful GPUs.

### Step 1: Get the Dataset

A high-quality, annotated dataset is required for training.

1.  Navigate to a public dataset repository like [Roboflow Universe](https://universe.roboflow.com).
2.  Search for a "Rock Paper Scissors Object Detection" dataset.
3.  Download your chosen dataset in **YOLOv8 format**. This will provide you with `train`, `valid`, and `test` folders, along with a `data.yaml` configuration file.
4.  Unzip the dataset and place the contents into this directory.

### Step 2: Set Up Your Environment

Before running the scripts, you need to install the required Python libraries.

1.  **Create and activate a virtual environment (Recommended):**

    ```bash
    # Create a new virtual environment
    python -m venv venv

    # Activate it
    # On macOS/Linux:
    source venv/bin/activate
    # On Windows:
    venv\Scripts\activate
    ```

2.  **Install dependencies:**
    Run the following command to install the necessary libraries from PyPI:
    ```bash
    pip install ultralytics tensorflow
    ```

### Step 3: Run the Training Script

The `train.py` script will take the pre-trained YOLOv8 model and fine-tune it on our custom Rock-Paper-Scissors dataset.

1.  Open the `train.py` script and ensure the `data` parameter in the `model.train()` function points to the correct location of your `data.yaml` file.

    ```python
    # Example line in train.py to check:
    # data='Rock-Paper-Scissors-Dataset/data.yaml',
    ```

2.  Execute the training script from your terminal:
    ```bash
    python train.py
    ```
    The process will take some time and will save the best-performing model weights (`best.pt`) in a `runs/detect/train/` directory.

### Step 4: Convert the Model to TFLite

The `convert.py` script takes the trained PyTorch model (`.pt`) and converts it into the TensorFlow Lite (`.tflite`) format, which is optimized for mobile deployment.

1.  Make sure the path in the `convert.py` script correctly points to the `best.pt` file generated in the previous step.

2.  Execute the conversion script:
    ```bash
    python convert.py
    ```
    This will generate a `best_float32.tflite` file in the same directory. **This is your final model.**

### Step 5: Using the Model in the App

1.  Rename the generated `.tflite` file as needed (e.g., `yolov8n_rps.tflite`).
2.  Copy this file to the Flutter application's `assets/models/` directory.
3.  If required by the app, ensure you have a `labels.txt` file that corresponds to the class names and order specified in your `data.yaml` file.

---

## ☁️ Using Google Colab

For users without a powerful local GPU, Google Colab is the recommended alternative.

1.  **Open a new Colab notebook** and change the runtime to use a `T4 GPU`.
2.  **Upload your dataset `.zip` file** to the Colab session storage and unzip it using `!unzip your-dataset.zip`.
3.  **Install the required libraries** in a cell: `!pip install ultralytics tensorflow`.
4.  **Copy the contents of `train.py` and `convert.py`** into separate Colab cells and run them in order.
5.  **Download the final `.tflite` file** from the Colab file browser once the process is complete.

---

## 👨‍💻 Developed By

**Muhammed Musthafa S**

- **Email:** its.musthafa.s@gmail.com
