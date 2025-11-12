from ultralytics import YOLO
model = YOLO("yolov8n.pt")

results = model.train(
    data="Dataset/data.yaml",
    epochs=50,
    imgsz=416,
    project="training_results",
    name="rps_model",
)
