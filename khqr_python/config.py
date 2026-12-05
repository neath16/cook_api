import os
from dataclasses import dataclass
from dotenv import load_dotenv

load_dotenv()


@dataclass
class BakongConfig:
    env: str
    base_url: str
    api_token: str
    merchant_name: str
    merchant_city: str
    currency: str
    amount: float
    merchant_id: str
    acquiring_bank: str


def load_config() -> BakongConfig:
    raw_amount = os.getenv("BAKONG_AMOUNT", "100").strip()
    try:
        amount_val = float(raw_amount)
    except ValueError:
        amount_val = 100.0

    return BakongConfig(
        env=os.getenv("BAKONG_ENV", "development").strip(),
        base_url=os.getenv("BAKONG_BASE_URL", "https://sit-api-bakong.nbc.gov.kh").strip().rstrip("/"),
        api_token=os.getenv("BAKONG_API_TOKEN", "").strip(),
        merchant_name=os.getenv("BAKONG_MERCHANT_NAME", "Chroek sreyneath").strip(),
        merchant_city=os.getenv("BAKONG_MERCHANT_CITY", "Phnom Penh").strip(),
        currency=os.getenv("BAKONG_CURRENCY", "KHR").strip().upper(),
        amount=amount_val,
        merchant_id=os.getenv("BAKONG_MERCHANT_ID", "sreyneath_chroek@bkrt").strip(),
        acquiring_bank=os.getenv("BAKONG_ACQUIRING_BANK", "Bakong").strip(),
    )