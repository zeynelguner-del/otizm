"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  ArrowLeft,
  Volume2,
  Star,
  Sparkles,
  RotateCcw,
  CheckCircle2,
  Lightbulb,
  Play,
  Trophy,
} from "lucide-react";
import {
  ATTENTION_STAGES,
  EXERCISE_TYPES,
  buildDailyMixedSession,
  questionsFor,
  type AttentionExerciseType,
  type AttentionQuestion,
  type AttentionStage,
  type TracePathShape,
} from "@/data/attentionWorkshop";

function speakTurkish(text: string) {
  if (typeof window === "undefined" || !("speechSynthesis" in window)) return;
  try {
    window.speechSynthesis.cancel();
    const utter = new SpeechSynthesisUtterance(text);
    utter.lang = "tr-TR";
    utter.rate = 0.9;
    window.speechSynthesis.speak(utter);
  } catch {}
}

function getPathPoints(shape: TracePathShape): Array<{ x: number; y: number }> {
  const pts: Array<{ x: number; y: number }> = [];
  const steps = 28;
  for (let i = 0; i <= steps; i++) {
    const t = i / steps;
    const x = 60 + t * 480;
    let y = 130;
    if (shape === "arc") {
      y = 175 - Math.sin(t * Math.PI) * 115;
    } else if (shape === "gentleWave") {
      y = 130 - Math.sin(t * Math.PI * 2) * 58;
    } else if (shape === "zigzag") {
      const seg = t * 4;
      const idx = Math.floor(seg);
      const frac = seg - idx;
      if (idx === 0) y = 130 - frac * 70;
      else if (idx === 1) y = 60 + frac * 140;
      else if (idx === 2) y = 200 - frac * 140;
      else y = 60 + frac * 70;
    } else if (shape === "loopCurve") {
      y = 130 - Math.sin(t * Math.PI * 3) * 62;
    }
    pts.push({ x, y });
  }
  return pts;
}

function PathTracingExercise({
  question,
  onComplete,
}: {
  question: AttentionQuestion;
  onComplete: () => void;
}) {
  const svgRef = useRef<SVGSVGElement | null>(null);
  const shape = question.pathShape ?? "straight";
  const checkpoints = useMemo(() => getPathPoints(shape), [shape]);
  const [visited, setVisited] = useState<Set<number>>(() => new Set([0]));
  const [trail, setTrail] = useState<Array<{ x: number; y: number }>>([]);
  const [drawing, setDrawing] = useState(false);
  const [done, setDone] = useState(false);

  useEffect(() => {
    setVisited(new Set([0]));
    setTrail([]);
    setDrawing(false);
    setDone(false);
  }, [question.id]);

  const pathD = useMemo(() => {
    return checkpoints.map((p, i) => `${i === 0 ? "M" : "L"} ${p.x.toFixed(1)} ${p.y.toFixed(1)}`).join(" ");
  }, [checkpoints]);

  const trailD = useMemo(() => {
    if (trail.length < 2) return "";
    return trail.map((p, i) => `${i === 0 ? "M" : "L"} ${p.x.toFixed(1)} ${p.y.toFixed(1)}`).join(" ");
  }, [trail]);

  const handlePointer = (clientX: number, clientY: number) => {
    if (done || !svgRef.current) return;
    const rect = svgRef.current.getBoundingClientRect();
    const x = ((clientX - rect.left) / rect.width) * 600;
    const y = ((clientY - rect.top) / rect.height) * 260;
    setTrail((prev) => [...prev, { x, y }]);

    let reachedEnd = false;
    setVisited((prev) => {
      const next = new Set(prev);
      for (let i = 0; i < checkpoints.length; i++) {
        const dx = x - checkpoints[i].x;
        const dy = y - checkpoints[i].y;
        if (Math.hypot(dx, dy) <= 46) {
          next.add(i);
        }
      }
      const last = checkpoints[checkpoints.length - 1];
      const nearEnd = Math.hypot(x - last.x, y - last.y) <= 48;
      if (nearEnd && next.size >= Math.floor(checkpoints.length * 0.8)) {
        reachedEnd = true;
      }
      return next;
    });

    if (reachedEnd) {
      setDone(true);
      setDrawing(false);
      onComplete();
    }
  };

  const progressPct = Math.min(100, Math.round((visited.size / checkpoints.length) * 100));

  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between text-xs font-bold text-zinc-500 px-1">
        <span>İlerleme: %{done ? 100 : progressPct}</span>
        <button
          type="button"
          onClick={() => {
            setVisited(new Set([0]));
            setTrail([]);
            setDone(false);
          }}
          className="inline-flex items-center gap-1 text-orange-600 hover:underline"
        >
          <RotateCcw size={14} /> Temizle
        </button>
      </div>

      <div className="rounded-3xl bg-amber-50/70 border-2 border-amber-200 p-3 select-none touch-none">
        <svg
          ref={svgRef}
          viewBox="0 0 600 260"
          className="w-full h-56 sm:h-64 cursor-crosshair"
          onPointerDown={(e) => {
            e.currentTarget.setPointerCapture(e.pointerId);
            setDrawing(true);
            handlePointer(e.clientX, e.clientY);
          }}
          onPointerMove={(e) => {
            if (!drawing) return;
            handlePointer(e.clientX, e.clientY);
          }}
          onPointerUp={() => setDrawing(false)}
          onPointerCancel={() => setDrawing(false)}
        >
          <path
            d={pathD}
            fill="none"
            stroke="#FED7AA"
            strokeWidth="36"
            strokeLinecap="round"
            strokeLinejoin="round"
          />
          <path
            d={pathD}
            fill="none"
            stroke="#EA580C"
            strokeWidth="5"
            strokeDasharray="12 10"
            strokeLinecap="round"
            strokeLinejoin="round"
          />
          {trailD && (
            <path
              d={trailD}
              fill="none"
              stroke={done ? "#10B981" : "#2563EB"}
              strokeWidth="12"
              strokeLinecap="round"
              strokeLinejoin="round"
              opacity={0.85}
            />
          )}
          <g transform={`translate(${checkpoints[0].x}, ${checkpoints[0].y})`}>
            <circle r="26" fill="#FFFFFF" stroke="#10B981" strokeWidth="4" />
            <text textAnchor="middle" dominantBaseline="central" fontSize="28">
              {question.startEmoji ?? "🐝"}
            </text>
          </g>
          <g
            transform={`translate(${checkpoints[checkpoints.length - 1].x}, ${
              checkpoints[checkpoints.length - 1].y
            })`}
          >
            <circle
              r="28"
              fill={done ? "#D1FAE5" : "#FFFFFF"}
              stroke={done ? "#10B981" : "#F59E0B"}
              strokeWidth="4"
            />
            <text textAnchor="middle" dominantBaseline="central" fontSize="28">
              {question.endEmoji ?? "🌸"}
            </text>
          </g>
        </svg>
      </div>
      <p className="text-center text-xs font-bold text-zinc-500">
        Başlangıç noktasından hedefe kadar çizgiyi parmağınızla veya fareyle takip edin.
      </p>
    </div>
  );
}

export default function AttentionWorkshopPage() {
  const [stage, setStage] = useState<AttentionStage>("stage1");
  const [activeQuestions, setActiveQuestions] = useState<AttentionQuestion[] | null>(null);
  const [sessionTitle, setSessionTitle] = useState("");
  const [qIndex, setQIndex] = useState(0);
  const [stars, setStars] = useState(0);
  const [feedback, setFeedback] = useState<"idle" | "correct" | "wrong">("idle");
  const [orderedStep, setOrderedStep] = useState(0);
  const [showTip, setShowTip] = useState(false);
  const [finished, setFinished] = useState(false);

  const currentQuestion = activeQuestions ? activeQuestions[qIndex] : null;

  useEffect(() => {
    if (currentQuestion && !finished) {
      speakTurkish(currentQuestion.spokenPrompt);
    }
  }, [currentQuestion, finished]);

  const startSession = (title: string, questions: AttentionQuestion[]) => {
    setSessionTitle(title);
    setActiveQuestions(questions);
    setQIndex(0);
    setStars(0);
    setFeedback("idle");
    setOrderedStep(0);
    setShowTip(false);
    setFinished(false);
  };

  const handleCorrect = () => {
    setFeedback("correct");
    setStars((s) => s + 1);
    speakTurkish("Aferin! Harika yaptın!");
    setTimeout(() => {
      if (!activeQuestions) return;
      if (qIndex + 1 < activeQuestions.length) {
        setQIndex((i) => i + 1);
        setFeedback("idle");
        setOrderedStep(0);
        setShowTip(false);
      } else {
        setFinished(true);
        speakTurkish("Tebrikler! Tüm dikkat egzersizlerini tamamladın!");
      }
    }, 1150);
  };

  const handleOptionClick = (idx: number) => {
    if (!currentQuestion || feedback === "correct") return;

    if (currentQuestion.orderedTargetIndices && currentQuestion.orderedTargetIndices.length > 0) {
      const expected = currentQuestion.orderedTargetIndices[orderedStep];
      if (idx === expected) {
        if (orderedStep + 1 >= currentQuestion.orderedTargetIndices.length) {
          handleCorrect();
        } else {
          setOrderedStep((s) => s + 1);
          speakTurkish("Harika! Şimdi sıradakine dokun.");
        }
      } else {
        setFeedback("wrong");
        speakTurkish("Tekrar dene, yapabilirsin.");
        setTimeout(() => setFeedback("idle"), 750);
      }
      return;
    }

    if (idx === currentQuestion.correctIndex) {
      handleCorrect();
    } else {
      setFeedback("wrong");
      speakTurkish("Tekrar dene, yapabilirsin.");
      setTimeout(() => setFeedback("idle"), 750);
    }
  };

  if (activeQuestions) {
    if (finished) {
      return (
        <div className="min-h-screen bg-gradient-to-b from-emerald-50 to-white p-6 flex items-center justify-center">
          <div className="max-w-md w-full bg-white rounded-[2rem] border-2 border-emerald-200 shadow-xl p-8 text-center space-y-5">
            <div className="w-20 h-20 mx-auto rounded-3xl bg-amber-100 text-amber-500 flex items-center justify-center">
              <Trophy size={44} />
            </div>
            <h1 className="text-3xl font-black text-zinc-900">Aferin! Harikasın!</h1>
            <p className="text-zinc-600 font-semibold">
              {sessionTitle} oturumunu başarıyla tamamladın ve{" "}
              <span className="text-amber-600 font-black">{stars} yıldız</span> kazandın!
            </p>
            <div className="flex justify-center gap-1.5 flex-wrap">
              {Array.from({ length: stars }).map((_, i) => (
                <Star key={i} size={28} className="fill-amber-400 text-amber-500" />
              ))}
            </div>
            <div className="flex flex-col sm:flex-row gap-3 pt-2">
              <button
                type="button"
                onClick={() => startSession(sessionTitle, activeQuestions)}
                className="flex-1 py-3.5 px-5 rounded-2xl bg-emerald-600 text-white font-black hover:bg-emerald-700 transition"
              >
                Tekrar Oyna
              </button>
              <button
                type="button"
                onClick={() => setActiveQuestions(null)}
                className="flex-1 py-3.5 px-5 rounded-2xl bg-zinc-100 text-zinc-800 font-black hover:bg-zinc-200 transition"
              >
                Atölyeye Dön
              </button>
            </div>
          </div>
        </div>
      );
    }

    const q = currentQuestion!;
    const isShadow = q.type === "shadowMatch";

    return (
      <div className="min-h-screen bg-zinc-50 p-4 sm:p-8">
        <div className="max-w-3xl mx-auto space-y-6">
          <header className="flex items-center justify-between gap-4">
            <button
              type="button"
              onClick={() => setActiveQuestions(null)}
              className="p-3 rounded-2xl bg-white border border-zinc-200 text-zinc-700 hover:bg-zinc-100 transition"
            >
              <ArrowLeft size={22} />
            </button>
            <div className="text-center">
              <p className="text-xs font-extrabold uppercase tracking-wider text-emerald-600">
                {ATTENTION_STAGES[stage].title} · {sessionTitle}
              </p>
              <p className="text-sm font-black text-zinc-800">
                Soru {qIndex + 1} / {activeQuestions.length}
              </p>
            </div>
            <div className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-2xl bg-amber-100 text-amber-700 font-black text-sm">
              <Star size={16} className="fill-amber-500 text-amber-500" />
              {stars}
            </div>
          </header>

          <div className="h-2.5 w-full rounded-full bg-zinc-200 overflow-hidden">
            <div
              className="h-full bg-emerald-500 transition-all duration-300"
              style={{ width: `${((qIndex + (feedback === "correct" ? 1 : 0)) / activeQuestions.length) * 100}%` }}
            />
          </div>

          <div className="bg-white rounded-[2rem] border border-zinc-200 shadow-sm p-6 sm:p-8 space-y-6">
            <div className="flex items-start justify-between gap-4">
              <h2 className="text-xl sm:text-2xl font-black text-zinc-900 leading-snug">{q.prompt}</h2>
              <button
                type="button"
                onClick={() => speakTurkish(q.spokenPrompt)}
                className="shrink-0 p-3 rounded-2xl bg-emerald-50 text-emerald-700 hover:bg-emerald-100 transition"
                title="Yönergeyi Sesli Dinle"
              >
                <Volume2 size={22} />
              </button>
            </div>

            {q.targetEmoji && (
              <div className="flex flex-col items-center justify-center py-5 rounded-3xl bg-zinc-50 border border-zinc-200">
                <span
                  className={`text-7xl select-none ${
                    isShadow ? "brightness-0 contrast-200 opacity-90" : ""
                  }`}
                >
                  {q.targetEmoji}
                </span>
                {q.targetLabel && (
                  <span className="mt-2 text-xs font-extrabold uppercase tracking-wider text-zinc-500">
                    {q.targetLabel}
                  </span>
                )}
              </div>
            )}

            {q.sequenceItems && (
              <div className="flex items-center justify-center gap-2 sm:gap-3 flex-wrap py-4 px-3 rounded-3xl bg-violet-50 border border-violet-200">
                {q.sequenceItems.map((item, i) => (
                  <div
                    key={i}
                    className={`w-14 h-14 sm:w-16 sm:h-16 rounded-2xl flex items-center justify-center text-3xl font-black ${
                      item === "?"
                        ? "bg-white border-2 border-dashed border-violet-500 text-violet-600"
                        : "bg-white shadow-sm"
                    }`}
                  >
                    {item}
                  </div>
                ))}
              </div>
            )}

            {q.type === "pathTracing" ? (
              <PathTracingExercise question={q} onComplete={handleCorrect} />
            ) : (
              <div
                className={`grid gap-4 ${
                  (q.options?.length ?? 2) === 2
                    ? "grid-cols-2"
                    : (q.options?.length ?? 3) === 3
                    ? "grid-cols-1 sm:grid-cols-3"
                    : "grid-cols-2"
                }`}
              >
                {(q.options ?? []).map((opt, idx) => {
                  const isMultiDone =
                    q.orderedTargetIndices &&
                    orderedStep > 0 &&
                    q.orderedTargetIndices.slice(0, orderedStep).includes(idx);

                  return (
                    <button
                      key={idx}
                      type="button"
                      onClick={() => handleOptionClick(idx)}
                      className={`group rounded-3xl border-2 p-5 flex flex-col items-center justify-center gap-3 transition-all active:scale-95 min-h-[140px] ${
                        isMultiDone
                          ? "bg-emerald-50 border-emerald-500"
                          : "bg-white border-zinc-200 hover:border-emerald-400 hover:bg-emerald-50/40"
                      }`}
                    >
                      {opt.barFraction ? (
                        <div className="w-full py-4 flex items-center justify-center">
                          <div
                            className="h-8 rounded-full bg-gradient-to-r from-emerald-500 to-teal-400 shadow-sm"
                            style={{ width: `${Math.round(opt.barFraction * 100)}%` }}
                          />
                        </div>
                      ) : opt.spatialTag ? (
                        <div className="w-full flex flex-col items-center gap-2 py-2">
                          {opt.spatialTag === "top" && <span className="text-4xl">{opt.emoji}</span>}
                          <div className="w-28 h-2 rounded-full bg-zinc-700" />
                          {opt.spatialTag === "bottom" && <span className="text-4xl">{opt.emoji}</span>}
                        </div>
                      ) : opt.repeatCount && opt.repeatCount > 1 ? (
                        <div className="flex flex-wrap items-center justify-center gap-1.5 max-w-[140px]">
                          {Array.from({ length: opt.repeatCount }).map((_, r) => (
                            <span key={r} className="text-3xl">
                              {opt.emoji}
                            </span>
                          ))}
                        </div>
                      ) : (
                        <span
                          className="select-none transition-transform group-hover:scale-110"
                          style={{ fontSize: `${Math.round(52 * (opt.scale ?? 1))}px`, lineHeight: 1.1 }}
                        >
                          {opt.emoji}
                        </span>
                      )}
                      <span className="text-sm font-black text-zinc-700">{opt.label}</span>
                    </button>
                  );
                })}
              </div>
            )}

            {feedback === "correct" && (
              <div className="flex items-center justify-center gap-2 py-3 px-4 rounded-2xl bg-emerald-100 text-emerald-800 font-black">
                <CheckCircle2 size={20} /> Aferin! Doğru bildin!
              </div>
            )}
            {feedback === "wrong" && (
              <div className="text-center py-3 px-4 rounded-2xl bg-rose-100 text-rose-700 font-black">
                Tekrar dene, yapabilirsin!
              </div>
            )}

            <div className="pt-2 border-t border-zinc-100">
              <button
                type="button"
                onClick={() => setShowTip((v) => !v)}
                className="inline-flex items-center gap-2 text-xs font-extrabold text-amber-700 hover:underline"
              >
                <Lightbulb size={15} /> {showTip ? "Ebeveyn İpucunu Gizle" : "Ebeveyn İpucu"}
              </button>
              {showTip && (
                <p className="mt-2 text-sm font-medium text-amber-900 bg-amber-50 border border-amber-200 rounded-2xl p-3.5">
                  {q.parentTip}
                </p>
              )}
            </div>
          </div>
        </div>
      </div>
    );
  }

  const stageMeta = ATTENTION_STAGES[stage];

  return (
    <div className="min-h-screen bg-zinc-50 p-5 sm:p-10">
      <div className="max-w-5xl mx-auto space-y-8">
        <header className="flex items-center gap-4">
          <Link
            href="/"
            className="p-3.5 rounded-2xl bg-white border border-zinc-200 text-zinc-600 shadow-sm hover:bg-zinc-100 transition"
          >
            <ArrowLeft size={24} />
          </Link>
          <div>
            <h1 className="text-2xl sm:text-3xl font-black text-zinc-900 tracking-tight">
              Dikkat Atölyesi
            </h1>
            <p className="text-sm font-semibold text-zinc-500">
              1., 2. ve 3. Aşama · 8 etkileşimli dikkat, odak ve el–göz egzersizi
            </p>
          </div>
        </header>

        {/* Stage Selector */}
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
          {(["stage1", "stage2", "stage3"] as AttentionStage[]).map((s) => {
            const meta = ATTENTION_STAGES[s];
            const active = stage === s;
            return (
              <button
                key={s}
                type="button"
                onClick={() => setStage(s)}
                className={`text-left p-4 rounded-3xl border-2 transition-all ${
                  active
                    ? "bg-white border-emerald-500 shadow-md"
                    : "bg-white/70 border-zinc-200 hover:border-zinc-300"
                }`}
              >
                <div className="flex items-center justify-between mb-1">
                  <span className="font-black text-zinc-900">{meta.title}</span>
                  <span className={`text-[11px] font-black px-2.5 py-1 rounded-full ${meta.badgeClass}`}>
                    {meta.ageRange}
                  </span>
                </div>
                <p className="text-xs font-semibold text-zinc-500 leading-relaxed">{meta.subtitle}</p>
              </button>
            );
          })}
        </div>

        {/* Daily Mixed Session Hero */}
        <div className="rounded-[2rem] bg-gradient-to-r from-emerald-600 to-teal-500 p-6 sm:p-8 text-white shadow-lg flex flex-col sm:flex-row items-start sm:items-center justify-between gap-5">
          <div className="space-y-1.5">
            <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/20 text-xs font-black">
              <Sparkles size={14} /> {stageMeta.title} · Günün Karma Seansı
            </div>
            <h2 className="text-2xl font-black">8 Soruluk Dengeli Dikkat Seansı</h2>
            <p className="text-sm text-emerald-50 font-medium max-w-xl">
              Kolay ve zor egzersizleri sırayla harmanlayan günlük mini odak oturumu. Her kategoriden 1 soru içerir.
            </p>
          </div>
          <button
            type="button"
            onClick={() => startSession("Günün Karma Seansı", buildDailyMixedSession(stage))}
            className="shrink-0 inline-flex items-center gap-2 px-6 py-4 rounded-2xl bg-white text-emerald-700 font-black shadow-md hover:bg-emerald-50 transition active:scale-95"
          >
            <Play size={18} className="fill-emerald-700" /> Seansı Başlat
          </button>
        </div>

        {/* 8 Exercise Categories */}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
          {EXERCISE_TYPES.map((ex) => {
            const count = questionsFor(stage, ex.type).length;
            return (
              <button
                key={ex.type}
                type="button"
                onClick={() => startSession(ex.title, questionsFor(stage, ex.type))}
                className="group text-left bg-white rounded-3xl border border-zinc-200 p-5 shadow-sm hover:shadow-md hover:border-emerald-400 transition-all active:scale-[0.98] flex flex-col justify-between gap-4"
              >
                <div
                  className={`w-14 h-14 rounded-2xl bg-gradient-to-br ${ex.gradient} text-white flex items-center justify-center text-2xl shadow-sm group-hover:scale-105 transition-transform`}
                >
                  {ex.emoji}
                </div>
                <div>
                  <h3 className="font-black text-zinc-900 text-base">{ex.title}</h3>
                  <p className="text-xs font-semibold text-zinc-500 mt-1">{ex.shortDesc}</p>
                </div>
                <span className="text-[11px] font-black text-emerald-700 bg-emerald-50 self-start px-2.5 py-1 rounded-full">
                  {count} Etkinlik →
                </span>
              </button>
            );
          })}
        </div>
      </div>
    </div>
  );
}
