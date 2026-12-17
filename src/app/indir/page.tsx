import type { Metadata } from "next";
import IndirRedirect from "./IndirRedirect";

export const metadata: Metadata = {
  title: "OtiZeka'yı Ücretsiz İndir",
  description:
    "OtiZeka Otizm Destek ve Gelişim Uygulamasını iPhone (App Store) veya Android (Google Play) cihazınıza ücretsiz indirin.",
  robots: {
    index: false,
    follow: true,
  },
};

export default function IndirPage() {
  return <IndirRedirect />;
}
