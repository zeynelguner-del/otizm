"use client";

import {
  getDashedGlyphSvg,
  getVectorArtSvg,
  type PdfWorksheetItem,
} from "@/data/pdfActivities";

interface Props {
  item: PdfWorksheetItem;
  childName?: string;
}

function SvgBox({ svg, className }: { svg: string; className?: string }) {
  return (
    <div
      className={className}
      dangerouslySetInnerHTML={{ __html: svg }}
    />
  );
}

export default function PdfWorksheetPreview({ item, childName }: Props) {
  const displayName = (childName ?? "").trim() || "........................";

  const renderBody = () => {
    switch (item.kind) {
      case "coloringShape":
        return (
          <div className="flex-1 flex flex-col items-center justify-center gap-6 py-4">
            <img
              src={`/pdf_art/outline/${item.shapeKey}.png`}
              alt={item.title}
              className="w-80 h-80 object-contain"
            />
            {item.extraText && (
              <div className="px-8 py-2.5 rounded-2xl border-2 border-dashed border-pink-400 bg-pink-50 text-pink-700 text-2xl font-black tracking-widest uppercase">
                {item.extraText}
              </div>
            )}
          </div>
        );

      case "coloringLetter":
        return (
          <div className="flex-1 flex flex-col items-center justify-center gap-8 py-6">
            <div className="flex items-baseline justify-center gap-8">
              <span
                className="font-black leading-none select-none"
                style={{
                  fontSize: "210px",
                  color: "#FFFFFF",
                  WebkitTextStroke: "5px #111827",
                }}
              >
                {item.shapeKey}
              </span>
              <span
                className="font-black leading-none select-none"
                style={{
                  fontSize: "155px",
                  color: "#FFFFFF",
                  WebkitTextStroke: "4px #111827",
                }}
              >
                {item.shapeKey.toLocaleLowerCase("tr-TR")}
              </span>
            </div>
            <div className="w-full max-w-lg rounded-2xl border-2 border-pink-200 bg-pink-50/40 p-4 flex items-center justify-around">
              {Array.from({ length: 5 }).map((_, i) => (
                <div key={i} className="w-16 h-20">
                  <SvgBox svg={getDashedGlyphSvg(item.shapeKey, false)} className="w-full h-full" />
                </div>
              ))}
            </div>
          </div>
        );

      case "coloringNumber": {
        const count = item.numberValue ?? 0;
        return (
          <div className="flex-1 flex flex-col items-center justify-center gap-8 py-4">
            <span
              className="font-black leading-none select-none"
              style={{
                fontSize: "220px",
                color: "#FFFFFF",
                WebkitTextStroke: "5px #111827",
              }}
            >
              {item.shapeKey}
            </span>
            {count > 0 ? (
              <div className="flex flex-wrap items-center justify-center gap-4 max-w-md">
                {Array.from({ length: count }).map((_, i) => (
                  <div
                    key={i}
                    className="w-12 h-12 rounded-full border-4 border-zinc-800 bg-white"
                  />
                ))}
              </div>
            ) : (
              <p className="text-sm font-bold text-zinc-500">0 = Hiç nesne yok!</p>
            )}
          </div>
        );
      }

      case "dashedShape":
        return (
          <div className="flex-1 flex flex-col items-center justify-center gap-6 py-4">
            <div className="w-80 h-80">
              <SvgBox
                svg={getVectorArtSvg(item.shapeKey, { dashed: true })}
                className="w-full h-full"
              />
            </div>
            {item.extraText && (
              <div className="px-8 py-2.5 rounded-2xl border-2 border-dashed border-violet-400 bg-violet-50 text-violet-700 text-2xl font-black tracking-widest uppercase">
                {item.extraText}
              </div>
            )}
          </div>
        );

      case "dashedLetter":
      case "dashedNumber":
        return (
          <div className="flex-1 flex flex-col items-center justify-center gap-8 py-4">
            <div className="w-60 h-72">
              <SvgBox svg={getDashedGlyphSvg(item.shapeKey, true)} className="w-full h-full" />
            </div>
            <div className="w-full max-w-lg space-y-3">
              {[0, 1].map((row) => (
                <div
                  key={row}
                  className="rounded-2xl border border-slate-300 bg-slate-50/60 px-4 py-2 flex items-center justify-around"
                >
                  {Array.from({ length: 5 }).map((_, i) => (
                    <div key={i} className="w-14 h-16">
                      <SvgBox svg={getDashedGlyphSvg(item.shapeKey, false)} className="w-full h-full" />
                    </div>
                  ))}
                </div>
              ))}
            </div>
          </div>
        );

      case "basicLines": {
        const linePath =
          item.shapeKey === "wave"
            ? "M 20 35 Q 80 5, 140 35 T 260 35 T 380 35 T 500 35"
            : item.shapeKey === "zigzag"
            ? "M 20 45 L 80 12 L 140 45 L 200 12 L 260 45 L 320 12 L 380 45 L 440 12 L 500 45"
            : "M 20 30 L 500 30";
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-4 py-4">
            {[0, 1, 2, 3, 4].map((row) => (
              <div key={row} className="flex items-center gap-3 px-2">
                <div className="w-4 h-4 rounded-full bg-emerald-500 shrink-0" />
                <svg viewBox="0 0 520 60" className="w-full h-14">
                  <path
                    d={linePath}
                    fill="none"
                    stroke="#64748B"
                    strokeWidth="4"
                    strokeDasharray="10 9"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                  />
                </svg>
                <div className="w-5 h-5 rounded-full border-2 border-amber-500 bg-amber-100 shrink-0" />
              </div>
            ))}
          </div>
        );
      }

      case "shadowMatchSheet": {
        const pairs =
          item.shapeKey === "set2"
            ? [
                { left: "daisy", right: "carrot" },
                { left: "tulip", right: "daisy" },
                { left: "carrot", right: "broccoli" },
                { left: "broccoli", right: "tulip" },
              ]
            : [
                { left: "cat", right: "apple" },
                { left: "butterfly", right: "cat" },
                { left: "apple", right: "banana" },
                { left: "banana", right: "butterfly" },
              ];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-4 py-2">
            {pairs.map((pair, idx) => (
              <div key={idx} className="flex items-center justify-between px-6">
                <div className="flex items-center gap-4">
                  <img
                    src={`/pdf_art/color/${pair.left}.png`}
                    alt={pair.left}
                    className="w-24 h-24 object-contain"
                  />
                  <div className="w-4 h-4 rounded-full bg-sky-500" />
                </div>
                <div className="flex-1 border-b border-dashed border-zinc-200 mx-6" />
                <div className="flex items-center gap-4">
                  <div className="w-4 h-4 rounded-full bg-slate-700" />
                  <img
                    src={`/pdf_art/shadow/${pair.right}.png`}
                    alt={pair.right}
                    className="w-24 h-24 object-contain"
                  />
                </div>
              </div>
            ))}
          </div>
        );
      }

      case "conceptSheet": {
        if (item.shapeKey === "long_short") {
          const rows = [
            { top: "82%", bottom: "36%", borderA: "border-rose-500", borderB: "border-sky-500" },
            { top: "32%", bottom: "86%", borderA: "border-emerald-500", borderB: "border-amber-500" },
            { top: "78%", bottom: "40%", borderA: "border-violet-500", borderB: "border-orange-500" },
          ];
          return (
            <div className="flex-1 flex flex-col justify-evenly gap-6 py-4 px-4">
              {rows.map((r, i) => (
                <div key={i} className="rounded-2xl border-2 border-zinc-200 p-5 space-y-4 bg-white">
                  <div
                    className={`h-10 rounded-full bg-white border-4 ${r.borderA}`}
                    style={{ width: r.top }}
                  />
                  <div
                    className={`h-10 rounded-full bg-white border-4 ${r.borderB}`}
                    style={{ width: r.bottom }}
                  />
                </div>
              ))}
            </div>
          );
        }
        if (item.shapeKey === "many_few") {
          const rows = [
            { a: 5, b: 2, img: "apple" },
            { a: 2, b: 6, img: "butterfly" },
            { a: 4, b: 1, img: "strawberry" },
          ];
          return (
            <div className="flex-1 flex flex-col justify-evenly gap-5 py-3">
              {rows.map((r, i) => (
                <div key={i} className="grid grid-cols-2 gap-4">
                  {[r.a, r.b].map((cnt, c) => (
                    <div
                      key={c}
                      className="rounded-2xl border-2 border-sky-200 bg-sky-50/30 p-4 flex flex-wrap items-center justify-center gap-2 min-h-[115px]"
                    >
                      {Array.from({ length: cnt }).map((_, k) => (
                        <img
                          key={k}
                          src={`/pdf_art/color/${r.img}.png`}
                          alt=""
                          className="w-12 h-12 object-contain"
                        />
                      ))}
                    </div>
                  ))}
                </div>
              ))}
            </div>
          );
        }
        // big_small
        const rows = [
          { img: "elephant", bigLeft: true },
          { img: "apple", bigLeft: false },
          { img: "sunflower", bigLeft: true },
        ];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-4 py-2">
            {rows.map((r, i) => (
              <div
                key={i}
                className="rounded-2xl border-2 border-zinc-200 p-4 flex items-center justify-around bg-white"
              >
                <img
                  src={`/pdf_art/outline/${r.img}.png`}
                  alt=""
                  className={r.bigLeft ? "w-32 h-32 object-contain" : "w-16 h-16 object-contain"}
                />
                <img
                  src={`/pdf_art/outline/${r.img}.png`}
                  alt=""
                  className={!r.bigLeft ? "w-32 h-32 object-contain" : "w-16 h-16 object-contain"}
                />
              </div>
            ))}
          </div>
        );
      }

      case "patternSheet": {
        const rows = [
          ["apple", "banana", "apple", "banana"],
          ["cat", "dog", "cat", "dog"],
          ["tulip", "daisy", "tulip", "daisy"],
          ["carrot", "tomato", "carrot", "tomato"],
        ];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-4 py-3">
            {rows.map((r, i) => (
              <div key={i} className="flex items-center justify-between gap-2 px-2">
                {r.map((k, j) => (
                  <div
                    key={j}
                    className="w-20 h-20 rounded-2xl border-2 border-zinc-200 flex items-center justify-center bg-white p-2"
                  >
                    <img src={`/pdf_art/color/${k}.png`} alt="" className="w-full h-full object-contain" />
                  </div>
                ))}
                <div className="w-20 h-20 rounded-2xl border-2 border-dashed border-sky-500 bg-sky-50 flex items-center justify-center text-3xl font-black text-sky-500">
                  ?
                </div>
              </div>
            ))}
          </div>
        );
      }

      case "letterPracticeRow": {
        const letters = item.shapeKey.split(",");
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-2.5 py-2">
            {letters.map((ch) => (
              <div
                key={ch}
                className="rounded-xl border border-emerald-200 bg-emerald-50/30 px-3 py-1.5 flex items-center gap-3"
              >
                <div className="w-11 h-11 rounded-lg bg-emerald-600 text-white font-black text-2xl flex items-center justify-center shrink-0">
                  {ch}
                </div>
                <div className="flex-1 flex items-center justify-around">
                  {[0, 1, 2].map((k) => (
                    <div key={k} className="w-10 h-11">
                      <SvgBox svg={getDashedGlyphSvg(ch, false)} className="w-full h-full" />
                    </div>
                  ))}
                  {[0, 1, 2].map((k) => (
                    <div key={`b_${k}`} className="w-10 h-10 border-b-2 border-dashed border-slate-400" />
                  ))}
                </div>
              </div>
            ))}
          </div>
        );
      }

      case "syllableSheet": {
        const rows =
          item.shapeKey === "words"
            ? ["EL - MA → ELMA", "AN - NE → ANNE", "BA - BA → BABA", "A - RA - BA → ARABA", "KE - Dİ → KEDİ"]
            : ["L + A = LA", "L + E = LE", "K + A = KA", "K + E = KE", "M + A = MA", "M + E = ME"];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-3 py-3">
            {rows.map((txt, i) => (
              <div key={i} className="rounded-2xl border-2 border-emerald-200 p-4 space-y-3 bg-white">
                <p className="text-2xl font-black tracking-wider text-emerald-700">{txt}</p>
                <div className="border-b-2 border-dashed border-slate-300 h-7" />
              </div>
            ))}
          </div>
        );
      }

      case "mathNumberWrite": {
        const nums = item.shapeKey === "6-10" ? [6, 7, 8, 9, 10] : [1, 2, 3, 4, 5];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-3 py-2">
            {nums.map((n) => (
              <div
                key={n}
                className="rounded-2xl border-2 border-amber-200 bg-amber-50/30 px-4 py-2.5 flex items-center gap-4"
              >
                <div className="w-12 h-12 rounded-xl bg-amber-500 text-white font-black text-2xl flex items-center justify-center shrink-0">
                  {n}
                </div>
                <div className="flex items-center gap-1.5 flex-wrap flex-1">
                  {Array.from({ length: n }).map((_, k) => (
                    <div key={k} className="w-7 h-7 rounded-full border-2 border-amber-600 bg-white" />
                  ))}
                </div>
                <div className="flex gap-2">
                  {[0, 1].map((k) => (
                    <div
                      key={k}
                      className="w-11 h-11 rounded-lg border-2 border-dashed border-amber-400 bg-white"
                    />
                  ))}
                </div>
              </div>
            ))}
          </div>
        );
      }

      case "mathCounting": {
        const blanks = new Set([2, 4, 7, 9, 11, 14, 16, 18, 20]);
        return (
          <div className="flex-1 flex items-center justify-center py-4">
            <div className="grid grid-cols-5 gap-4 w-full">
              {Array.from({ length: 20 }, (_, i) => i + 1).map((n) => (
                <div
                  key={n}
                  className={`h-24 rounded-2xl border-2 flex items-center justify-center text-3xl font-black ${
                    blanks.has(n)
                      ? "border-dashed border-amber-500 bg-amber-50 text-amber-300"
                      : "border-amber-300 bg-white text-amber-700"
                  }`}
                >
                  {blanks.has(n) ? "" : n}
                </div>
              ))}
            </div>
          </div>
        );
      }

      case "mathAddSub": {
        const isSub = item.shapeKey === "sub";
        const probs = isSub
          ? [
              { a: 4, b: 1, img: "apple" },
              { a: 5, b: 2, img: "strawberry" },
              { a: 6, b: 3, img: "orange" },
              { a: 5, b: 1, img: "pear" },
            ]
          : [
              { a: 2, b: 1, img: "apple" },
              { a: 3, b: 2, img: "banana" },
              { a: 2, b: 3, img: "cherry" },
              { a: 4, b: 2, img: "strawberry" },
            ];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-4 py-2">
            {probs.map((p, i) => (
              <div
                key={i}
                className="rounded-2xl border-2 border-amber-200 bg-white p-4 flex items-center justify-between gap-2"
              >
                <div className="flex items-center gap-1.5 flex-wrap">
                  {Array.from({ length: p.a }).map((_, k) => (
                    <div key={k} className="relative">
                      <img src={`/pdf_art/color/${p.img}.png`} alt="" className="w-11 h-11 object-contain" />
                      {isSub && k >= p.a - p.b && (
                        <div className="absolute inset-0 flex items-center justify-center text-rose-600 font-black text-3xl">
                          ✕
                        </div>
                      )}
                    </div>
                  ))}
                </div>
                {!isSub && (
                  <>
                    <span className="text-3xl font-black text-amber-600">+</span>
                    <div className="flex items-center gap-1.5 flex-wrap">
                      {Array.from({ length: p.b }).map((_, k) => (
                        <img key={k} src={`/pdf_art/color/${p.img}.png`} alt="" className="w-11 h-11 object-contain" />
                      ))}
                    </div>
                  </>
                )}
                <span className="text-3xl font-black text-zinc-700">=</span>
                <div className="w-14 h-14 rounded-xl border-2 border-dashed border-amber-500 bg-amber-50 shrink-0" />
              </div>
            ))}
          </div>
        );
      }

      case "cutPasteSheet": {
        if (item.shapeKey === "shapes") {
          const shapes = ["apple", "butterfly", "tulip", "carrot"];
          return (
            <div className="flex-1 flex flex-col justify-between gap-6 py-3">
              <div className="space-y-2">
                <p className="text-xs font-black uppercase text-orange-600">Yapıştırma Alanı</p>
                <div className="grid grid-cols-4 gap-3">
                  {shapes.map((s) => (
                    <div
                      key={s}
                      className="h-32 rounded-2xl border-2 border-orange-300 bg-orange-50/30 flex items-center justify-center p-3"
                    >
                      <img src={`/pdf_art/shadow/${s}.png`} alt="" className="w-20 h-20 object-contain opacity-40" />
                    </div>
                  ))}
                </div>
              </div>
              <div className="border-t-2 border-dashed border-zinc-400 pt-4 space-y-2">
                <p className="text-xs font-black uppercase text-zinc-500">✂️ Buradan Kesip Yukarıya Yapıştır</p>
                <div className="grid grid-cols-4 gap-3">
                  {["tulip", "carrot", "apple", "butterfly"].map((s) => (
                    <div
                      key={s}
                      className="h-32 rounded-2xl border-2 border-dashed border-zinc-500 bg-white flex items-center justify-center p-3"
                    >
                      <img src={`/pdf_art/color/${s}.png`} alt="" className="w-20 h-20 object-contain" />
                    </div>
                  ))}
                </div>
              </div>
            </div>
          );
        }
        // First 3 scissor sheets: open empty start & end!
        const pathD =
          item.shapeKey === "zigzag"
            ? "M 30 45 L 90 12 L 150 45 L 210 12 L 270 45 L 330 12 L 390 45 L 450 12 L 490 45"
            : item.shapeKey === "wave"
            ? "M 30 30 Q 90 4, 150 30 T 270 30 T 390 30 T 490 30"
            : "M 30 30 L 490 30";
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-4 py-4">
            {[0, 1, 2, 3, 4].map((row) => (
              <svg key={row} viewBox="0 0 520 60" className="w-full h-16">
                <path
                  d={pathD}
                  fill="none"
                  stroke="#EA580C"
                  strokeWidth="4"
                  strokeDasharray="12 10"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                />
              </svg>
            ))}
          </div>
        );
      }

      case "cuttableCards": {
        const cards =
          item.shapeKey === "emotions"
            ? [
                { key: "emo_happy", label: "MUTLU", bg: "bg-amber-50 border-amber-400" },
                { key: "emo_sad", label: "ÜZGÜN", bg: "bg-sky-50 border-sky-400" },
                { key: "emo_angry", label: "KIZGIN", bg: "bg-rose-50 border-rose-400" },
                { key: "emo_surprised", label: "ŞAŞKIN", bg: "bg-violet-50 border-violet-400" },
                { key: "emo_calm", label: "SAKİN", bg: "bg-emerald-50 border-emerald-400" },
                { key: "emo_tired", label: "YORGUN", bg: "bg-orange-50 border-orange-400" },
              ]
            : [
                { key: "need_eat", label: "YEMEK", bg: "bg-amber-50 border-amber-400" },
                { key: "need_water", label: "SU", bg: "bg-sky-50 border-sky-400" },
                { key: "need_toilet", label: "TUVALET", bg: "bg-teal-50 border-teal-400" },
                { key: "need_sleep", label: "UYKU", bg: "bg-indigo-50 border-indigo-400" },
                { key: "need_play", label: "OYUN", bg: "bg-pink-50 border-pink-400" },
                { key: "need_help", label: "YARDIM", bg: "bg-rose-50 border-rose-400" },
              ];
        return (
          <div className="flex-1 grid grid-cols-2 gap-4 py-2">
            {cards.map((c) => (
              <div
                key={c.key}
                className={`rounded-2xl border-2 border-dashed ${c.bg} p-4 flex flex-col items-center justify-center gap-2`}
              >
                <div className="w-28 h-28">
                  <SvgBox svg={getVectorArtSvg(c.key, { colored: true })} className="w-full h-full" />
                </div>
                <span className="text-lg font-black tracking-wider text-zinc-900">{c.label}</span>
              </div>
            ))}
          </div>
        );
      }

      case "dailyRoutineBoard": {
        const steps = [
          "☀️ Uyandım & Yüzümü Yıkadım",
          "🥣 Kahvaltımı Yaptım",
          "🪥 Dişlerimi Fırçaladım",
          "🧩 Dikkat & Oyun Saati",
          "🍎 Öğle Yemeği & Dinlenme",
          "📖 Hikaye & Etkinlik Saati",
          "🌙 Uyku Hazırlığı",
        ];
        return (
          <div className="flex-1 flex flex-col justify-evenly gap-2.5 py-2">
            {steps.map((s, i) => (
              <div
                key={i}
                className="rounded-2xl border-2 border-teal-200 bg-teal-50/40 px-5 py-3 flex items-center justify-between"
              >
                <span className="text-base font-black text-zinc-800">{s}</span>
                <div className="w-9 h-9 rounded-xl border-2 border-teal-500 bg-white" />
              </div>
            ))}
          </div>
        );
      }

      case "specialDayPoster":
        return (
          <div className="flex-1 flex flex-col items-center justify-center gap-5 py-3">
            <img
              src={`/pdf_art/special/${item.shapeKey}.png`}
              alt={item.title}
              className="max-h-[430px] w-full object-contain rounded-xl"
            />
            {item.extraText && (
              <p className="text-center text-xl font-black text-rose-700 bg-rose-50 border-2 border-rose-200 rounded-2xl px-6 py-2.5">
                {item.extraText}
              </p>
            )}
          </div>
        );

      case "certificate":
        return (
          <div className="flex-1 flex flex-col items-center justify-center text-center border-8 border-double border-amber-400 rounded-3xl p-8 bg-gradient-to-b from-amber-50/70 to-white space-y-6">
            <div className="text-6xl">🏆</div>
            <p className="text-xs font-black tracking-[0.25em] text-indigo-600 uppercase">
              OTİZEKA BAŞARI BELGESİ
            </p>
            <h2 className="text-4xl font-black text-zinc-900">AFERİN SERTİFİKASI</h2>
            <p className="text-base font-semibold text-zinc-600">Bu belge, gösterdiği harika çaba ve başarıdan dolayı</p>
            <div className="px-10 py-3 rounded-2xl bg-indigo-50 border-2 border-indigo-300 text-3xl font-black text-indigo-700">
              {displayName}
            </div>
            <p className="text-base font-semibold text-zinc-600">
              adına sevgi ve gururla düzenlenmiştir.
            </p>
            <div className="w-full flex justify-between pt-8 px-6 text-xs font-bold text-zinc-500">
              <span>Tarih: .... / .... / 20....</span>
              <span>İmza / Yıldız: ⭐</span>
            </div>
          </div>
        );

      case "rewardChart": {
        const days = ["Pzt", "Sal", "Çar", "Per", "Cum", "Cmt", "Paz"];
        const goals = [
          "Diş fırçalama",
          "Oyuncak toplama",
          "Etkinlik yapma",
          "Kitap / Hikaye",
          "Zamanında uyku",
        ];
        return (
          <div className="flex-1 flex flex-col justify-center py-3">
            <table className="w-full border-collapse text-sm">
              <thead>
                <tr className="bg-indigo-600 text-white">
                  <th className="p-2.5 text-left rounded-tl-xl">Haftalık Hedef</th>
                  {days.map((d) => (
                    <th key={d} className="p-2.5 text-center">
                      {d}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {goals.map((g, i) => (
                  <tr key={i} className="border-b border-indigo-100">
                    <td className="p-3 font-bold text-zinc-800 bg-indigo-50/40">{g}</td>
                    {days.map((d) => (
                      <td key={d} className="p-2 text-center border-l border-indigo-100 text-amber-300 text-xl">
                        ☆
                      </td>
                    ))}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        );
      }

      default:
        return null;
    }
  };

  return (
    <div
      className="otizeka-print-sheet bg-white text-zinc-900 rounded-2xl border-2 border-zinc-200 shadow-sm mx-auto flex flex-col justify-between p-6 sm:p-8"
      style={{
        width: "100%",
        maxWidth: "740px",
        aspectRatio: "210 / 297",
      }}
    >
      {/* Top Header */}
      <div className="flex items-center justify-between gap-4 border-b-2 border-emerald-200 pb-3">
        <div>
          <span className="text-[11px] font-black uppercase tracking-widest text-emerald-600">
            OtiZeka · Özel Eğitim Çalışma Sayfası
          </span>
          <h3 className="text-lg sm:text-xl font-black text-zinc-900 leading-tight mt-0.5">
            {item.title}
          </h3>
        </div>
        <div className="text-right text-xs font-bold text-zinc-500 shrink-0">
          <div>Adı: {item.kind === "certificate" ? displayName : "..................."}</div>
          <div>Tarih: ..../..../20....</div>
        </div>
      </div>

      {/* Instruction Pill */}
      <div className="mt-3 px-4 py-2 rounded-xl bg-emerald-50 border border-emerald-200 text-xs sm:text-sm font-bold text-emerald-900">
        {item.instruction}
      </div>

      {/* Main Content */}
      <div className="flex-1 flex flex-col justify-center my-2">{renderBody()}</div>

      {/* Footer */}
      <div className="border-t border-zinc-200 pt-2 flex items-center justify-between text-[11px] font-bold text-zinc-400">
        <span>www.otizeka.com</span>
        <span>@otizeka.app · Her çocuk özeldir</span>
      </div>
    </div>
  );
}
