import time
import qrcode
import requests
from bakong_khqr import KHQR
from config import BakongConfig


class KHQRService:
    def __init__(self, cfg: BakongConfig):
        self.cfg = cfg
        # ដាក់ fallback token បើមិនទាន់មាន ដើម្បីកុំឱ្យ object KHQR ដួលពេលបង្កើត QR
        token_for_client = cfg.api_token if cfg.api_token else "NO_TOKEN_YET"
        self.khqr = KHQR(token_for_client)

    def generate_qr(self, amount: float | None = None, currency: str | None = None):
        use_amount = amount if amount is not None else self.cfg.amount
        use_currency = (currency or self.cfg.currency).upper()
        bill_number = f"TRX{time.strftime('%y%m%d%H%M%S')}"

        try:
            qr_data = self.khqr.create_qr(
                account_id=self.cfg.merchant_id,
                merchant_name=self.cfg.merchant_name,
                merchant_city=self.cfg.merchant_city,
                amount=use_amount,
                currency=use_currency,
                bill_number=bill_number,
                acquiring_bank=self.cfg.acquiring_bank,
                static=False,
            )
        except TypeError:
            qr_data = self.khqr.create_qr(
                account_id=self.cfg.merchant_id,
                merchant_name=self.cfg.merchant_name,
                merchant_city=self.cfg.merchant_city,
                amount=use_amount,
                currency=use_currency,
                bill_number=bill_number,
                static=False,
            )

        qr_string = str(qr_data)
        md5_hash = getattr(qr_data, "md5", None) or self.khqr.generate_md5(qr_string)
        return {
            "bill_number": bill_number,
            "qr_string": qr_string,
            "md5": md5_hash,
            "amount": use_amount,
            "currency": use_currency,
            "acquiring_bank": self.cfg.acquiring_bank,
            "env": self.cfg.env,
            "base_url": self.cfg.base_url,
        }

    def save_qr_image(self, qr_string: str, filename: str = "khqr_clean.png"):
        qr = qrcode.QRCode(border=2)
        qr.add_data(qr_string)
        qr.make(fit=True)
        img = qr.make_image(fill_color="black", back_color="white")
        img.save(filename)
        qr.print_ascii(invert=True)
        return filename

    def check_payment_status(self, md5_hash: str):
        if not self.cfg.api_token:
            return "NO_TOKEN (QR Generated Only)", 5

        try:
            result = self.khqr.check_payment(md5_hash)
            if isinstance(result, tuple):
                return result[0], result[1]
            if isinstance(result, dict):
                status = (
                    result.get("status")
                    or result.get("responseMessage")
                    or ("PAID" if result.get("responseCode") == 0 else "PENDING")
                )
                return status, 3
            return str(result), 3
        except Exception:
            url = f"{self.cfg.base_url}/v1/check_transaction_by_md5"
            headers = {
                "Authorization": f"Bearer {self.cfg.api_token}",
                "Content-Type": "application/json",
            }
            resp = requests.post(url, json={"md5": md5_hash}, headers=headers, timeout=10)
            resp.raise_for_status()
            data = resp.json()
            if data.get("responseCode") == 0 and data.get("data"):
                return "PAID", 3
            return data.get("responseMessage") or "PENDING", 3