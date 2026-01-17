from fastapi import FastAPI
from pydantic import BaseModel
import torch
import torch.nn.functional as F
from transformers import AutoTokenizer, AutoModelForSequenceClassification
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

MODEL_PATH = "model/indobert_lite_chatbot"

tokenizer = AutoTokenizer.from_pretrained(MODEL_PATH)
model = AutoModelForSequenceClassification.from_pretrained(MODEL_PATH)

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
# device = torch.device("cpu")
model.to(device)
model.eval()

# ⚠️ HARUS SESUAI URUTAN TRAINING
LABELS = [
    # contoh, GANTI SESUAI DATASET KAMU
    "ATM Centre",
    "Agama",
    "AlfaX",
    "Aplikasi Produktif",
    "Badan Semi Otonom",
    "Bahasa Indonesia",
    "Bale Santika",
    "Belajar Efektif",
    "Berpikir Komputasional",
    "Berpikir Kritis",
    "Cuti Akademik",
    "Diskusi",
    "Drop Out",
    "E-Journal UNPAD",
    "Ekoriparian",
    "Email Unpad",
    "Etika Akademik",
    "FAPERTA",
    "FAPET",
    "FEB",
    "FH",
    "FIB",
    "FIKOM",
    "FISIP",
    "FK",
    "FKEP",
    "FKG",
    "FMIPA",
    "FPIK",
    "FTG",
    "FTIP",
    "Fakultas Psikologi",
    "Farmasi",
    "Fasilitas",
    "Gerbang A",
    "Gerbang B",
    "Gerbang C",
    "Gerbang D",
    "Graha Kandaga",
    "Indomaret Point",
    "Informasi Akademik",
    "Integritas Akademik",
    "KHS",
    "KRS",
    "Kalender Akademik",
    "Kerja Tim",
    "Kesehatan mental",
    "Keseimbangan Hidup",
    "Klinik Padjadjaran",
    "Komunikasi Efektif",
    "Kontrak Belajar",
    "LMS",
    "Laboratorium Central",
    "Lapangan Merah",
    "Laporan Kegiatan",
    "Lawson",
    "Layanan Konseling",
    "Leadership",
    "Masjid Raya Unpad",
    "Metode Kolaborasi",
    "Misi",
    "Networking",
    "Nilai Inti",
    "OKK",
    "Organisasi",
    "Pancasila",
    "Peminjaman",
    "Pendidikan Kewarganegaraan",
    "Penulisan Karya Ilmiah",
    "Perpustakaan Digital",
    "Plagiarisme",
    "Presentasi",
    "Problem Solving",
    "Public Speaking",
    "RPS",
    "Rektorat",
    "Rumah Sakit Unpad",
    "SKS",
    "Sejarah",
    "Sekolah Vokasi",
    "Strategi ujian",
    "Student Centre",
    "TPB",
    "Time Management",
    "Tridharma Perguruan Tinggi",
    "Turnitin",
    "UKM",
    "UKM Barat",
    "UKM Timur",
    "Visi",
    "Visi dan Misi"
]

class ChatRequest(BaseModel):
    message: str

# @app.get("/")
# def root():
#     return {"status": "Chatbot backend is running"}

@app.post("/chat")
def chat(req: ChatRequest):
    inputs = tokenizer(
        req.message,
        truncation=True,
        padding="max_length",
        max_length=64,
        return_tensors="pt"
    )

    inputs = {k: v.to(device) for k, v in inputs.items()}

    with torch.no_grad():
        outputs = model(**inputs)

    probs = F.softmax(outputs.logits, dim=1)
    conf, pred = torch.max(probs, dim=1)

    return {
        "tag": LABELS[pred.item()],
        "confidence": float(conf.item())
    }

@app.get("/ping")
def ping():
    return {"status": "ok", "message": "Backend dapat diakses"}