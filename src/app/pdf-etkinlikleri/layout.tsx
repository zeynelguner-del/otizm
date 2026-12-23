import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "PDF Etkinlikleri — Yazdırılabilir A4 Çalışma Sayfaları | OtiZeka",
  description:
    "Boyama çalışmaları, kesik çizgi tamamlama, gölge eşleştirme, okuma-yazma, temel matematik, makas çalışmaları, iletişim kartları, özel günler ve başarı sertifikası.",
};

export default function PdfActivitiesLayout({ children }: { children: React.ReactNode }) {
  return children;
}
