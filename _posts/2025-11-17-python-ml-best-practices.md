---
title: Python 머신러닝 프로젝트 모범 사례
date: 2025-11-17 16:00:00 +0900
categories: [Machine Learning, Best Practices]
tags: [python, machine-learning, pytorch, best-practices, mlops]
author: jhk
math: true
mermaid: true
image:
  path: /assets/img/posts/ml-best-practices.jpg
  alt: Machine Learning Best Practices
description: 실전 머신러닝 프로젝트에서 꼭 지켜야 할 Python 코딩 원칙과 프로젝트 구조에 대해 알아봅니다.
---

## 개요

머신러닝 프로젝트를 진행하면서 겪었던 시행착오를 바탕으로, 효율적인 프로젝트 구조와 코딩 모범 사례를 정리했습니다.

## 1. 프로젝트 구조

### 권장 디렉토리 구조

```
ml-project/
├── data/
│   ├── raw/              # 원본 데이터
│   ├── processed/        # 전처리된 데이터
│   └── external/         # 외부 데이터
├── notebooks/            # Jupyter 노트북
│   ├── 01-exploration.ipynb
│   └── 02-modeling.ipynb
├── src/
│   ├── __init__.py
│   ├── data/
│   │   ├── __init__.py
│   │   └── dataset.py   # 데이터셋 클래스
│   ├── models/
│   │   ├── __init__.py
│   │   └── model.py     # 모델 정의
│   ├── training/
│   │   ├── __init__.py
│   │   └── trainer.py   # 학습 로직
│   └── utils/
│       ├── __init__.py
│       └── helpers.py   # 유틸리티 함수
├── configs/
│   └── config.yaml      # 설정 파일
├── tests/               # 단위 테스트
├── requirements.txt
└── README.md
```

## 2. 설정 관리

### YAML 기반 설정 파일

```yaml
# configs/config.yaml
model:
  name: "ResNet50"
  num_classes: 10
  pretrained: true

training:
  batch_size: 32
  epochs: 100
  learning_rate: 0.001
  optimizer: "Adam"

data:
  train_path: "data/processed/train"
  val_path: "data/processed/val"
  num_workers: 4
```

### Python에서 설정 로드

```python
import yaml
from pathlib import Path

class Config:
    def __init__(self, config_path: str):
        self.config_path = Path(config_path)
        self.config = self._load_config()
    
    def _load_config(self) -> dict:
        with open(self.config_path, 'r') as f:
            return yaml.safe_load(f)
    
    def __getitem__(self, key):
        return self.config[key]

# 사용 예시
config = Config('configs/config.yaml')
batch_size = config['training']['batch_size']
```

## 3. 데이터셋 클래스 작성

### PyTorch Dataset 예시

```python
from torch.utils.data import Dataset
from PIL import Image
from pathlib import Path
from typing import Tuple, Callable, Optional
import torch

class CustomImageDataset(Dataset):
    """
    커스텀 이미지 데이터셋 클래스
    
    Args:
        data_dir: 데이터 디렉토리 경로
        transform: 이미지 변환 함수
        split: 'train', 'val', 'test' 중 하나
    """
    def __init__(
        self, 
        data_dir: str,
        transform: Optional[Callable] = None,
        split: str = 'train'
    ):
        self.data_dir = Path(data_dir)
        self.transform = transform
        self.split = split
        
        # 이미지 경로와 레이블 로드
        self.image_paths, self.labels = self._load_data()
        
    def _load_data(self) -> Tuple[list, list]:
        """데이터 경로와 레이블 로드"""
        image_paths = []
        labels = []
        
        # 실제 구현 로직
        # ...
        
        return image_paths, labels
    
    def __len__(self) -> int:
        return len(self.image_paths)
    
    def __getitem__(self, idx: int) -> Tuple[torch.Tensor, int]:
        # 이미지 로드
        image = Image.open(self.image_paths[idx]).convert('RGB')
        label = self.labels[idx]
        
        # 변환 적용
        if self.transform:
            image = self.transform(image)
            
        return image, label
```

## 4. 모델 정의

### 모듈화된 모델 클래스

```python
import torch
import torch.nn as nn
from typing import Dict, Any

class BaseModel(nn.Module):
    """기본 모델 클래스"""
    def __init__(self, config: Dict[str, Any]):
        super().__init__()
        self.config = config
        
    def forward(self, x: torch.Tensor) -> torch.Tensor:
        raise NotImplementedError
        
    def get_num_params(self) -> int:
        """모델 파라미터 수 반환"""
        return sum(p.numel() for p in self.parameters())
    
    def freeze_layers(self, layer_names: list):
        """특정 레이어 동결"""
        for name, param in self.named_parameters():
            if any(layer in name for layer in layer_names):
                param.requires_grad = False

class CustomCNN(BaseModel):
    def __init__(self, config: Dict[str, Any]):
        super().__init__(config)
        
        self.features = nn.Sequential(
            nn.Conv2d(3, 64, kernel_size=3, padding=1),
            nn.ReLU(inplace=True),
            nn.MaxPool2d(2, 2),
            # ... more layers
        )
        
        self.classifier = nn.Linear(64 * 16 * 16, config['num_classes'])
        
    def forward(self, x: torch.Tensor) -> torch.Tensor:
        x = self.features(x)
        x = x.view(x.size(0), -1)
        x = self.classifier(x)
        return x
```

## 5. 학습 루프

### Trainer 클래스

```python
from torch.utils.data import DataLoader
from torch.optim import Optimizer
from torch.nn import Module
import torch
from tqdm import tqdm

class Trainer:
    def __init__(
        self,
        model: Module,
        train_loader: DataLoader,
        val_loader: DataLoader,
        optimizer: Optimizer,
        criterion: Module,
        device: str = 'cuda'
    ):
        self.model = model.to(device)
        self.train_loader = train_loader
        self.val_loader = val_loader
        self.optimizer = optimizer
        self.criterion = criterion
        self.device = device
        
        # 메트릭 저장
        self.history = {
            'train_loss': [],
            'val_loss': [],
            'val_acc': []
        }
    
    def train_epoch(self) -> float:
        """한 에폭 학습"""
        self.model.train()
        total_loss = 0.0
        
        pbar = tqdm(self.train_loader, desc='Training')
        for batch_idx, (images, labels) in enumerate(pbar):
            images = images.to(self.device)
            labels = labels.to(self.device)
            
            # Forward pass
            self.optimizer.zero_grad()
            outputs = self.model(images)
            loss = self.criterion(outputs, labels)
            
            # Backward pass
            loss.backward()
            self.optimizer.step()
            
            total_loss += loss.item()
            pbar.set_postfix({'loss': loss.item()})
        
        return total_loss / len(self.train_loader)
    
    @torch.no_grad()
    def validate(self) -> tuple:
        """검증"""
        self.model.eval()
        total_loss = 0.0
        correct = 0
        total = 0
        
        for images, labels in tqdm(self.val_loader, desc='Validation'):
            images = images.to(self.device)
            labels = labels.to(self.device)
            
            outputs = self.model(images)
            loss = self.criterion(outputs, labels)
            
            total_loss += loss.item()
            _, predicted = outputs.max(1)
            total += labels.size(0)
            correct += predicted.eq(labels).sum().item()
        
        avg_loss = total_loss / len(self.val_loader)
        accuracy = 100. * correct / total
        
        return avg_loss, accuracy
    
    def fit(self, epochs: int):
        """전체 학습 프로세스"""
        best_acc = 0.0
        
        for epoch in range(epochs):
            print(f'\nEpoch {epoch+1}/{epochs}')
            
            # 학습
            train_loss = self.train_epoch()
            
            # 검증
            val_loss, val_acc = self.validate()
            
            # 히스토리 저장
            self.history['train_loss'].append(train_loss)
            self.history['val_loss'].append(val_loss)
            self.history['val_acc'].append(val_acc)
            
            print(f'Train Loss: {train_loss:.4f}')
            print(f'Val Loss: {val_loss:.4f}, Val Acc: {val_acc:.2f}%')
            
            # 베스트 모델 저장
            if val_acc > best_acc:
                best_acc = val_acc
                self.save_checkpoint(f'best_model.pth', epoch, val_acc)
    
    def save_checkpoint(self, filename: str, epoch: int, accuracy: float):
        """체크포인트 저장"""
        checkpoint = {
            'epoch': epoch,
            'model_state_dict': self.model.state_dict(),
            'optimizer_state_dict': self.optimizer.state_dict(),
            'accuracy': accuracy,
            'history': self.history
        }
        torch.save(checkpoint, filename)
```

## 6. 로깅과 실험 추적

### WandB를 활용한 실험 관리

```python
import wandb

# 실험 시작
wandb.init(
    project="my-ml-project",
    config={
        "learning_rate": 0.001,
        "batch_size": 32,
        "epochs": 100
    }
)

# 학습 중 로깅
wandb.log({
    "train_loss": train_loss,
    "val_loss": val_loss,
    "val_accuracy": val_acc
})

# 모델 아티팩트 저장
wandb.save('best_model.pth')
```

## 7. 유용한 팁

### 1) 재현성 보장

```python
import random
import numpy as np
import torch

def set_seed(seed: int = 42):
    """랜덤 시드 고정"""
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)
    torch.backends.cudnn.deterministic = True
    torch.backends.cudnn.benchmark = False
```

### 2) GPU 메모리 관리

```python
# 사용하지 않는 변수 삭제
del large_tensor
torch.cuda.empty_cache()

# Gradient Checkpointing 사용
from torch.utils.checkpoint import checkpoint

def forward(self, x):
    x = checkpoint(self.layer1, x)
    x = checkpoint(self.layer2, x)
    return x
```

### 3) 학습률 스케줄링

```python
from torch.optim.lr_scheduler import CosineAnnealingLR, ReduceLROnPlateau

# Cosine Annealing
scheduler = CosineAnnealingLR(optimizer, T_max=epochs)

# ReduceLROnPlateau
scheduler = ReduceLROnPlateau(optimizer, mode='min', factor=0.5, patience=5)

# 학습 루프에서
for epoch in range(epochs):
    train_loss = train_epoch()
    val_loss = validate()
    scheduler.step(val_loss)  # or scheduler.step() for CosineAnnealing
```

## 결론

위의 모범 사례들을 따르면 다음과 같은 이점을 얻을 수 있습니다:

- ✅ **유지보수성**: 모듈화된 코드로 수정이 용이
- ✅ **재현성**: 실험 결과를 정확히 재현 가능
- ✅ **확장성**: 새로운 기능 추가가 쉬움
- ✅ **협업**: 팀원들과 원활한 협업 가능

다음 포스트에서는 MLOps와 모델 배포에 대해 다루겠습니다!

## 참고 자료

- [PyTorch Documentation](https://pytorch.org/docs/stable/index.html)
- [Papers with Code](https://paperswithcode.com/)
- [Weights & Biases Tutorials](https://wandb.ai/site/tutorials)

---

> **Question**: 여러분은 어떤 프로젝트 구조를 선호하시나요? 댓글로 공유해주세요!
