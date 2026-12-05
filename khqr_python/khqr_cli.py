
import sys
import time
from config import load_config
from core import KHQRService

getattr(sys.stdout, "reconfigure", lambda **_: None)(encoding="utf-8")


def main():
    cfg = load_config()

    if not cfg.merchant_id:
        print("⚠️ សូមបំពេញ BAKONG_MERCHANT_ID ក្នុង file .env ជាមុនសិន។")
        return

    if not cfg.api_token:
        print("ℹ️ កំណត់ BAKONG_API_TOKEN ទទេ៖ នឹងបង្កើត QR និងរូបភាព khqr_clean.png បាន ប៉ុន្តែមិនអាចឆែក PAID ជាមួយ Bakong API បានទេ។")

    service = KHQRService(cfg)
    payment = service.generate_qr()

    print(f"\nEnv         : {cfg.env}")
    print(f"Base URL    : {cfg.base_url}")
    print(f"Merchant    : {cfg.merchant_name} ({cfg.merchant_id})")
    print(f"Bank        : {cfg.acquiring_bank}")
    print(f"Bill Number : {payment['bill_number']}")
    print(f"MD5         : {payment['md5']}")
    print(f"Amount      : {payment['amount']} {payment['currency']}\n")

    service.save_qr_image(payment["qr_string"], "khqr_clean.png")
    print("\n✅ បានបង្កើតរូបភាព khqr_clean.png រួចរាល់។")
    print("⏳ កំពុងរង់ចាំ / តាមដានស្ថានភាព (ចុច Ctrl + C ដើម្បីបញ្ឈប់)...")

    start_time = time.time()
    timeout = 180

    while time.time() - start_time <= timeout:
        try:
            status, delay = service.check_payment_status(payment["md5"])
            status_upper = str(status).upper()

            if "PAID" in status_upper or "SUCCESS" in status_upper:
                print(f"\n🎉 ទូទាត់ជោគជ័យ (PAID): {payment['amount']} {payment['currency']}")
                break

            if "EXPIRED" in status_upper:
                print("\n❌ QR ផុតកំណត់ (EXPIRED)។")
                break

            elapsed = int(time.time() - start_time)
            print(f"  [{elapsed}s] Status: {status} ... ឆែកម្ដងទៀតក្នុង {delay or 3}s", end="\r", flush=True)
            time.sleep(delay or 3)
        except KeyboardInterrupt:
            print("\n🛑 បានបញ្ឈប់ការតាមដាន។")
            break
        except Exception as e:
            print(f"\n⚠️ Error: {e}")
            time.sleep(5)
    else:
        print("\n⌛ ផុតកំណត់ពេលរង់ចាំ (Timeout)។")


if __name__ == "__main__":
    main()