"use client";

import { useEffect, useState } from "react";

const APP_STORE_URL = "https://apps.apple.com/tr/app/otizeka/id6779704594";
const PLAY_STORE_URL =
  "https://play.google.com/store/apps/details?id=com.otizmdestekapp.otizmfarkindalik";

export default function IndirRedirect() {
  const [status, setStatus] = useState("Mağazaya yönlendiriliyorsunuz...");

  useEffect(() => {
    const ua = navigator.userAgent || "";
    const isIOS =
      /iPad|iPhone|iPod/i.test(ua) ||
      (navigator.platform === "MacIntel" && navigator.maxTouchPoints > 1);
    const isAndroid = /android/i.test(ua);

    if (isIOS) {
      setStatus("App Store açılıyor...");
      window.location.replace(APP_STORE_URL);
    } else if (isAndroid) {
      setStatus("Google Play açılıyor...");
      window.location.replace(PLAY_STORE_URL);
    } else {
      setStatus("Cihazınıza uygun mağazayı seçin:");
    }
  }, []);

  return (
    <main className="min-h-screen flex items-center justify-center bg-gradient-to-br from-[#3D25A8] via-[#4E34C2] to-[#341D96] px-6 py-12 text-white">
      <div className="w-full max-w-md rounded-3xl bg-white/10 backdrop-blur-md border border-white/20 p-8 text-center shadow-2xl">
        <img
          src="/icon-192.png"
          alt="OtiZeka"
          className="w-20 h-20 mx-auto rounded-2xl shadow-lg mb-4"
        />
        <h1 className="text-3xl font-extrabold tracking-tight">OtiZeka</h1>
        <p className="text-sm text-purple-100/90 mt-1">
          Otizm Destek &amp; Gelişim Uygulaması
        </p>

        <p className="mt-6 text-base font-medium text-[#FFE055]">{status}</p>

        <div className="mt-6 flex flex-col gap-3">
          <a
            href={APP_STORE_URL}
            className="flex items-center justify-center gap-3 w-full rounded-2xl bg-black border border-white/60 py-3.5 px-5 font-bold text-white hover:bg-neutral-900 transition"
          >
            <span>App Store&apos;dan İndir (iPhone / iPad)</span>
          </a>
          <a
            href={PLAY_STORE_URL}
            className="flex items-center justify-center gap-3 w-full rounded-2xl bg-black border border-white/60 py-3.5 px-5 font-bold text-white hover:bg-neutral-900 transition"
          >
            <span>Google Play&apos;den İndir (Android)</span>
          </a>
        </div>

        <a
          href="/"
          className="inline-block mt-6 text-sm text-purple-100/80 underline underline-offset-4 hover:text-white"
        >
          www.otizeka.com ana sayfasına git
        </a>
      </div>
    </main>
  );
}
