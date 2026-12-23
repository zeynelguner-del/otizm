"use client";

import { useState } from "react";
import Link from "next/link";
import { ArrowLeft, Printer, FileText, X, Sparkles } from "lucide-react";
import {
  PDF_CATEGORIES,
  PDF_SUBGROUP_LABELS,
  getPdfItems,
  type PdfCategoryId,
  type PdfSubGroup,
  type PdfWorksheetItem,
} from "@/data/pdfActivities";
import PdfWorksheetPreview from "@/components/PdfWorksheetPreview";

const COLORING_SUBGROUPS: PdfSubGroup[] = [
  "all",
  "letters",
  "numbers",
  "animals",
  "flowers",
  "fruits",
  "vegetables",
];

const TRACE_SUBGROUPS: PdfSubGroup[] = [
  "all",
  "basicLines",
  "letters",
  "numbers",
  "animals",
  "flowers",
  "fruits",
  "vegetables",
];

export default function PdfActivitiesPage() {
  const [selectedCategory, setSelectedCategory] = useState<PdfCategoryId | null>(null);
  const [subGroup, setSubGroup] = useState<PdfSubGroup>("all");
  const [activeItem, setActiveItem] = useState<PdfWorksheetItem | null>(null);
  const [childName, setChildName] = useState("");

  const activeCategoryMeta = selectedCategory
    ? PDF_CATEGORIES.find((c) => c.id === selectedCategory) ?? null
    : null;

  const items = selectedCategory ? getPdfItems(selectedCategory, subGroup) : [];
  const subGroups =
    selectedCategory === "coloring"
      ? COLORING_SUBGROUPS
      : selectedCategory === "dashedTrace"
      ? TRACE_SUBGROUPS
      : [];

  return (
    <div className="min-h-screen bg-zinc-50 p-5 sm:p-10">
      <style jsx global>{`
        @media print {
          @page {
            size: A4 portrait;
            margin: 6mm;
          }
          body * {
            visibility: hidden !important;
          }
          .otizeka-print-sheet,
          .otizeka-print-sheet * {
            visibility: visible !important;
            -webkit-print-color-adjust: exact !important;
            print-color-adjust: exact !important;
          }
          .otizeka-print-sheet {
            position: fixed !important;
            left: 0 !important;
            top: 0 !important;
            width: 100% !important;
            max-width: none !important;
            height: 100% !important;
            margin: 0 !important;
            border: none !important;
            box-shadow: none !important;
            border-radius: 0 !important;
          }
        }
      `}</style>

      <div className="max-w-5xl mx-auto space-y-8">
        <header className="flex items-center gap-4">
          {selectedCategory ? (
            <button
              type="button"
              onClick={() => {
                setSelectedCategory(null);
                setSubGroup("all");
              }}
              className="p-3.5 rounded-2xl bg-white border border-zinc-200 text-zinc-600 shadow-sm hover:bg-zinc-100 transition"
            >
              <ArrowLeft size={24} />
            </button>
          ) : (
            <Link
              href="/"
              className="p-3.5 rounded-2xl bg-white border border-zinc-200 text-zinc-600 shadow-sm hover:bg-zinc-100 transition"
            >
              <ArrowLeft size={24} />
            </Link>
          )}
          <div>
            <h1 className="text-2xl sm:text-3xl font-black text-zinc-900 tracking-tight">
              {activeCategoryMeta ? activeCategoryMeta.title : "PDF Etkinlikleri"}
            </h1>
            <p className="text-sm font-semibold text-zinc-500">
              {activeCategoryMeta
                ? activeCategoryMeta.subtitle
                : "9 kategoride 160+ yazdırılabilir A4 boyama, kesik çizgi, matematik ve özel gün etkinliği"}
            </p>
          </div>
        </header>

        {!selectedCategory ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
            {PDF_CATEGORIES.map((cat) => {
              const count = getPdfItems(cat.id).length;
              return (
                <button
                  key={cat.id}
                  type="button"
                  onClick={() => {
                    setSelectedCategory(cat.id);
                    setSubGroup("all");
                  }}
                  className="group text-left bg-white rounded-3xl border border-zinc-200 p-6 shadow-sm hover:shadow-md hover:border-emerald-400 transition-all active:scale-[0.98] flex flex-col justify-between gap-4"
                >
                  <div className="flex items-center justify-between">
                    <div
                      className={`w-14 h-14 rounded-2xl bg-gradient-to-br ${cat.gradient} text-white flex items-center justify-center text-2xl shadow-sm group-hover:scale-105 transition-transform`}
                    >
                      {cat.emoji}
                    </div>
                    <span className="text-xs font-black text-emerald-700 bg-emerald-50 px-3 py-1 rounded-full">
                      {count} Sayfa
                    </span>
                  </div>
                  <div>
                    <h2 className="text-lg font-black text-zinc-900">{cat.title}</h2>
                    <p className="text-xs font-semibold text-zinc-500 mt-1 leading-relaxed">
                      {cat.subtitle}
                    </p>
                  </div>
                </button>
              );
            })}
          </div>
        ) : (
          <div className="space-y-6">
            {subGroups.length > 0 && (
              <div className="flex flex-wrap gap-2">
                {subGroups.map((sg) => {
                  const active = subGroup === sg;
                  return (
                    <button
                      key={sg}
                      type="button"
                      onClick={() => setSubGroup(sg)}
                      className={`px-4 py-2 rounded-2xl text-xs font-black transition ${
                        active
                          ? "bg-emerald-600 text-white shadow-sm"
                          : "bg-white border border-zinc-200 text-zinc-700 hover:bg-zinc-100"
                      }`}
                    >
                      {PDF_SUBGROUP_LABELS[sg]}
                    </button>
                  );
                })}
              </div>
            )}

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
              {items.map((item) => (
                <button
                  key={item.id}
                  type="button"
                  onClick={() => setActiveItem(item)}
                  className="group text-left bg-white rounded-2xl border border-zinc-200 p-4 shadow-sm hover:shadow-md hover:border-emerald-400 transition flex items-start gap-3.5"
                >
                  <div className="w-11 h-11 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center shrink-0">
                    <FileText size={20} />
                  </div>
                  <div className="min-w-0 flex-1">
                    <h3 className="font-black text-zinc-900 text-sm leading-snug group-hover:text-emerald-700">
                      {item.title}
                    </h3>
                    <p className="text-xs font-medium text-zinc-500 mt-1 line-clamp-2">
                      {item.instruction}
                    </p>
                  </div>
                </button>
              ))}
            </div>
          </div>
        )}
      </div>

      {/* Live A4 Preview & Print Modal */}
      {activeItem && (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-sm overflow-y-auto p-3 sm:p-6">
          <div className="max-w-4xl mx-auto bg-zinc-100 rounded-3xl p-4 sm:p-6 space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2">
                <Sparkles size={18} className="text-emerald-600" />
                <span className="font-black text-zinc-900 text-sm sm:text-base">
                  A4 Yazdırma Önizlemesi
                </span>
              </div>
              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={() => window.print()}
                  className="inline-flex items-center gap-2 px-5 py-2.5 rounded-2xl bg-emerald-600 text-white font-black text-sm hover:bg-emerald-700 transition shadow-sm"
                >
                  <Printer size={16} /> Yazdır / PDF Kaydet
                </button>
                <button
                  type="button"
                  onClick={() => setActiveItem(null)}
                  className="p-2.5 rounded-2xl bg-white border border-zinc-200 text-zinc-700 hover:bg-zinc-200 transition"
                >
                  <X size={18} />
                </button>
              </div>
            </div>

            {activeItem.kind === "certificate" && (
              <div className="bg-white rounded-2xl border border-indigo-200 p-4 flex flex-col sm:flex-row items-start sm:items-center gap-3">
                <label className="text-xs font-black text-indigo-700 shrink-0">
                  Çocuğunuzun Adı:
                </label>
                <input
                  type="text"
                  value={childName}
                  onChange={(e) => setChildName(e.target.value)}
                  placeholder="Örn: Zeynep Yılmaz"
                  className="flex-1 w-full rounded-xl border border-zinc-300 px-3.5 py-2 text-sm font-bold text-zinc-900 focus:outline-none focus:border-indigo-500"
                />
              </div>
            )}

            <PdfWorksheetPreview item={activeItem} childName={childName} />
          </div>
        </div>
      )}
    </div>
  );
}
