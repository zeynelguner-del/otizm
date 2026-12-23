import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Dikkat Atölyesi (1., 2. ve 3. Aşama) | OtiZeka",
  description:
    "2-6 yaş çocuklar için 3 aşamalı görsel dikkat, gölge eşleştirme, örüntü, temel kavramlar, sesli yönerge ve parmakla yol takibi egzersizleri.",
};

export default function AttentionWorkshopLayout({ children }: { children: React.ReactNode }) {
  return children;
}
