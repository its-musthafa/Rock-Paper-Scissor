from ultralytics import YOLO
model = YOLO('training_results/rps_model/weights/best.pt')
model.export(format='tflite')