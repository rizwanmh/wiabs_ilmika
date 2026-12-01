"use client";

import React, { useState, useEffect } from "react";
import { ExternalLink, Megaphone, Sparkles, TestTube } from "lucide-react";

export interface AdItem {
  id: string;
  name: string;
  imageUrl: string;
  targetUrl: string;
  placement?: string;
  format?: "FULL_WIDTH" | "HALF_WIDTH" | "QUAD_GRID";
  isExclusive?: boolean;
  isDummy?: boolean;
}

interface AdSidebarColumnProps {
  page?: "home" | "colleges" | "college_detail" | "scholarships" | "exams" | "inner";
  className?: string;
  title?: string;
  providedAds?: AdItem[];
  onAllAdsFailed?: () => void;
}

export default function AdSidebarColumn({
  page = "home",
  className = "",
  title = "Featured Buzz",
  providedAds,
  onAllAdsFailed,
}: AdSidebarColumnProps) {
  const [ads, setAds] = useState<AdItem[]>(providedAds || []);
  const [loading, setLoading] = useState(!providedAds);
  const [failedImageIds, setFailedImageIds] = useState<Set<string>>(new Set());

  useEffect(() => {
    if (providedAds !== undefined) {
      setAds(providedAds);
      setLoading(false);
      return;
    }

    async function loadAds() {
      try {
        const res = await fetch(`/api/ads?page=${page}`);
        if (res.ok) {
          const data = await res.json();
          setAds(data.ads || []);
        }
      } catch (err) {
        console.error("Ad loading error:", err);
      } finally {
        setLoading(false);
      }
    }
    loadAds();
  }, [page, providedAds]);

  const handleImageError = (adId: string) => {
    setFailedImageIds((prev) => {
      const updated = new Set(prev);
      updated.add(adId);
      // If all ad images have failed to load, notify parent to release ad space
      if (ads.length > 0 && updated.size >= ads.length) {
        onAllAdsFailed?.();
      }
      return updated;
    });
  };

  const handleAdClick = (ad: AdItem) => {
    if (ad.id) {
      fetch("/api/ads", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ id: ad.id }),
      }).catch(() => {});
    }
    if (ad.targetUrl) {
      window.open(ad.targetUrl, "_blank", "noopener,noreferrer");
    }
  };

  const visibleAds = ads.filter((a) => !failedImageIds.has(a.id));

  if (loading || visibleAds.length === 0) {
    return null;
  }

  // Check for Exclusive Solo Ad Takeover
  const exclusiveAd = visibleAds.find((a) => a.isExclusive);

  if (exclusiveAd) {
    return (
      <aside className={`w-full lg:w-[300px] xl:w-[320px] shrink-0 font-sans text-left sticky top-24 self-start ${className}`}>
        {/* Sidebar Header Badge */}
        <div className="flex items-center justify-between border-b border-line pb-2.5 mb-3 px-1">
          <div className="flex items-center gap-2 text-xs font-mono font-bold uppercase tracking-wider text-primary">
            <Megaphone className="w-4 h-4 text-accent" />
            <span>{title}</span>
          </div>
          <div className="flex items-center gap-1.5">
            {exclusiveAd.isDummy && (
              <span className="text-[9px] font-mono font-bold bg-amber-500/20 text-amber-300 border border-amber-500/40 px-2 py-0.5 rounded-full flex items-center gap-1">
                <TestTube className="w-2.5 h-2.5" /> TEST
              </span>
            )}
            <span className="text-[9px] font-mono font-bold bg-amber-400 text-slate-950 px-2.5 py-0.5 rounded-full flex items-center gap-1 shadow-xs">
              <Sparkles className="w-3 h-3 fill-slate-950" />
              EXCLUSIVE
            </span>
          </div>
        </div>

        {/* Full-Height Vertical Takeover Poster Card */}
        <div
          onClick={() => handleAdClick(exclusiveAd)}
          className="group relative w-full min-h-[calc(100vh-10rem)] max-h-[780px] rounded-3xl overflow-hidden border border-slate-800 shadow-xl hover:shadow-2xl transition-all duration-500 bg-slate-950 cursor-pointer flex flex-col justify-between"
        >
          {/* Full Height Background Image */}
          <img
            src={exclusiveAd.imageUrl}
            alt={exclusiveAd.name}
            onError={() => handleImageError(exclusiveAd.id)}
            className="absolute inset-0 w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 ease-out brightness-90 group-hover:brightness-100"
          />

          {/* Rich Multi-Stop Dark Gradient Overlay */}
          <div className="absolute inset-0 bg-gradient-to-t from-slate-950 via-slate-950/60 to-slate-950/20 z-10 p-6 flex flex-col justify-between pointer-events-none" />

          {/* Top Floating Badge */}
          <div className="relative z-20 flex justify-between items-center p-5">
            <span className="bg-amber-400/90 backdrop-blur-md text-slate-950 text-[10px] font-mono font-bold uppercase tracking-widest px-3 py-1 rounded-full shadow-md flex items-center gap-1.5 border border-amber-300">
              <Sparkles className="w-3 h-3 fill-slate-950" />
              Official Partner
            </span>
            <div className="w-8 h-8 rounded-full bg-accent text-primary flex items-center justify-center shrink-0 shadow-lg group-hover:scale-110 transition duration-300">
              <ExternalLink className="w-4 h-4 font-bold" />
            </div>
          </div>

          {/* Bottom Prominent Title & Call To Action Button */}
          <div className="relative z-20 p-6 space-y-4">
            <div className="space-y-2">
              <div className="flex items-center gap-2">
                <span className="text-[10px] font-mono font-bold text-amber-300 uppercase tracking-widest bg-slate-900/80 px-2.5 py-1 rounded-md border border-amber-500/30 inline-block">
                  Exclusive Promotion
                </span>
                {exclusiveAd.isDummy && (
                  <span className="text-[9px] font-mono font-bold text-amber-400 bg-amber-950/80 px-2 py-0.5 rounded border border-amber-500/50">
                    TEST
                  </span>
                )}
              </div>
              <h3 className="font-serif text-xl sm:text-2xl font-bold text-white leading-snug group-hover:text-amber-300 transition-colors drop-shadow-md">
                {exclusiveAd.name}
              </h3>
            </div>

            <button className="w-full bg-accent hover:bg-accent-hover text-primary font-bold text-xs uppercase tracking-wider py-3.5 px-4 rounded-2xl transition duration-300 shadow-lg group-hover:shadow-amber-500/20 flex items-center justify-center gap-2 cursor-pointer">
              <span>Visit Official Site</span>
              <ExternalLink className="w-4 h-4" />
            </button>
          </div>
        </div>
      </aside>
    );
  }

  const effectiveAds = visibleAds;

  // Group ads for sidebar layout:
  // - FULL_WIDTH: 100% full width banner
  // - HALF_WIDTH: Pair 2 side-by-side (2 columns)
  // - QUAD_GRID: Group up to 4 items into a 2x2 combined 4-column block inside sidebar
  const adRows: { type: "FULL" | "HALF_PAIR" | "QUAD"; items: AdItem[] }[] = [];
  let i = 0;
  while (i < effectiveAds.length) {
    const current = effectiveAds[i];
    if (current.format === "QUAD_GRID") {
      const quadItems: AdItem[] = [current];
      let count = 1;
      while (count < 4 && i + count < effectiveAds.length && effectiveAds[i + count].format === "QUAD_GRID") {
        quadItems.push(effectiveAds[i + count]);
        count++;
      }
      adRows.push({ type: "QUAD", items: quadItems });
      i += count;
    } else if (current.format === "HALF_WIDTH") {
      const pair: AdItem[] = [current];
      if (i + 1 < effectiveAds.length && effectiveAds[i + 1].format === "HALF_WIDTH") {
        pair.push(effectiveAds[i + 1]);
        i += 2;
      } else {
        i += 1;
      }
      adRows.push({ type: "HALF_PAIR", items: pair });
    } else {
      adRows.push({ type: "FULL", items: [current] });
      i += 1;
    }
  }

  return (
    <aside className={`w-full lg:w-[300px] xl:w-[320px] shrink-0 space-y-4 font-sans text-left sticky top-24 self-start ${className}`}>
      {/* Sidebar Header Badge */}
      <div className="flex items-center justify-between border-b border-line pb-2.5 px-1">
        <div className="flex items-center gap-2 text-xs font-mono font-bold uppercase tracking-wider text-primary">
          <Megaphone className="w-4 h-4 text-accent" />
          <span>{title}</span>
        </div>
        <div className="flex items-center gap-1.5">
          {effectiveAds.some((a) => a.isDummy) && (
            <span className="text-[9px] font-mono font-bold bg-amber-500/10 text-[#D4AF37] border border-[#D4AF37]/30 px-2 py-0.5 rounded-full flex items-center gap-1">
              <TestTube className="w-2.5 h-2.5" /> TEST
            </span>
          )}
          <span className="text-[9px] font-mono font-bold bg-accent/10 text-accent border border-accent/20 px-2.5 py-0.5 rounded-full flex items-center gap-1">
            <span className="w-1.5 h-1.5 rounded-full bg-accent animate-pulse" />
            SPONSORED
          </span>
        </div>
      </div>

      {/* Ad Rows Layout Stack - Flows naturally along with page scroll */}
      <div className="flex flex-col gap-3.5">
        {adRows.map((row, rowIdx) => {
          if (row.type === "FULL") {
            const ad = row.items[0];
            return (
              <div
                key={ad.id || rowIdx}
                onClick={() => handleAdClick(ad)}
                className="group relative overflow-hidden rounded-2xl border border-line shadow-xs hover:shadow-md hover:border-accent/50 transition-all duration-300 bg-white cursor-pointer"
              >
                {/* Full Width Banner Image */}
                <div className="relative aspect-[3.2/1] w-full overflow-hidden bg-slate-100">
                  <img
                    src={ad.imageUrl}
                    alt={ad.name}
                    onError={() => handleImageError(ad.id)}
                    className="w-full h-full object-cover group-hover:scale-105 transition duration-500"
                  />

                  {/* Gradient Overlay & Hover Title */}
                  <div className="absolute inset-0 bg-gradient-to-t from-black/85 via-black/30 to-transparent flex flex-col justify-end p-3.5">
                    <div className="flex items-center justify-between gap-2">
                      <div className="flex items-center gap-1.5 min-w-0">
                        {ad.isDummy && (
                          <span className="text-[8px] font-mono font-bold bg-[#D4AF37] text-slate-950 px-1 rounded shrink-0">
                            TEST
                          </span>
                        )}
                        <p className="text-xs font-bold text-white leading-tight font-serif truncate group-hover:text-accent transition-colors">
                          {ad.name}
                        </p>
                      </div>
                      <div className="w-6 h-6 rounded-full bg-accent text-primary flex items-center justify-center shrink-0 group-hover:scale-110 transition shadow-xs">
                        <ExternalLink className="w-3 h-3 font-bold" />
                      </div>
                    </div>
                    <span className="text-[9px] text-accent font-mono font-medium mt-0.5 flex items-center gap-1">
                      <span>Featured Banner</span> • <span>Visit Site →</span>
                    </span>
                  </div>
                </div>
              </div>
            );
          }

          if (row.type === "QUAD") {
            return (
              <div key={rowIdx} className="grid grid-cols-2 gap-2.5">
                {row.items.map((ad, idx) => {
                  const isFullSpan = row.items.length === 1 || (row.items.length === 3 && idx === 0);
                  return (
                    <div
                      key={ad.id}
                      onClick={() => handleAdClick(ad)}
                      className={`group relative overflow-hidden rounded-2xl border border-line hover:border-accent/60 shadow-xs hover:shadow-md transition-all duration-300 bg-white cursor-pointer flex flex-col ${
                        isFullSpan ? "col-span-2" : ""
                      }`}
                    >
                      <div className={`relative w-full overflow-hidden bg-slate-100 ${isFullSpan ? "aspect-[2.8/1]" : "aspect-[1.5/1]"}`}>
                        <img
                          src={ad.imageUrl}
                          alt={ad.name}
                          onError={() => handleImageError(ad.id)}
                          className="w-full h-full object-cover group-hover:scale-105 transition duration-500"
                        />
                        <div className="absolute top-2 right-2 z-10 w-5 h-5 rounded-full bg-accent text-primary flex items-center justify-center shrink-0 shadow-xs group-hover:scale-110 transition">
                          <ExternalLink className="w-2.5 h-2.5 font-bold" />
                        </div>
                        {ad.isDummy && (
                          <div className="absolute top-2 left-2 z-10">
                            <span className="text-[7.5px] font-mono font-bold bg-[#D4AF37] text-slate-950 px-1 py-0.5 rounded shadow-xs">
                              TEST
                            </span>
                          </div>
                        )}
                      </div>
                      <div className="p-2.5 bg-white text-primary flex-1 flex flex-col justify-between space-y-1">
                        <p className="text-[11px] font-bold text-primary leading-snug font-serif line-clamp-2 group-hover:text-accent transition-colors">
                          {ad.name}
                        </p>
                        <span className="text-[8.5px] text-accent font-mono font-bold flex items-center gap-1 pt-0.5">
                          Featured Ad →
                        </span>
                      </div>
                    </div>
                  );
                })}
              </div>
            );
          }

          // HALF_PAIR: Render 2-column side-by-side grid cards (or full width if single)
          return (
            <div key={rowIdx} className="grid grid-cols-2 gap-2.5">
              {row.items.map((ad) => {
                const isSingle = row.items.length === 1;
                return (
                  <div
                    key={ad.id}
                    onClick={() => handleAdClick(ad)}
                    className={`group relative overflow-hidden rounded-2xl border border-line shadow-xs hover:shadow-md hover:border-accent/60 transition-all duration-300 bg-white cursor-pointer flex flex-col ${
                      isSingle ? "col-span-2" : ""
                    }`}
                  >
                    <div className={`relative w-full overflow-hidden bg-slate-100 ${isSingle ? "aspect-[3.2/1]" : "aspect-[1.6/1]"}`}>
                      <img
                        src={ad.imageUrl}
                        alt={ad.name}
                        onError={() => handleImageError(ad.id)}
                        className="w-full h-full object-cover group-hover:scale-105 transition duration-500"
                      />
                      <div className="absolute top-1.5 right-1.5 z-10 w-5 h-5 rounded-full bg-accent text-primary flex items-center justify-center shrink-0 group-hover:scale-110 transition shadow-xs">
                        <ExternalLink className="w-2.5 h-2.5 font-bold" />
                      </div>
                      {ad.isDummy && (
                        <div className="absolute top-1.5 left-1.5 z-10">
                          <span className="text-[7.5px] font-mono font-bold bg-[#D4AF37] text-slate-950 px-1 py-0.5 rounded shadow-xs">
                            TEST
                          </span>
                        </div>
                      )}
                    </div>
                    <div className="p-2.5 bg-white text-primary flex-1 flex flex-col justify-between space-y-1">
                      <p className="text-[11px] font-bold text-primary leading-snug font-serif line-clamp-2 group-hover:text-accent transition-colors">
                        {ad.name}
                      </p>
                      <span className="text-[8.5px] text-accent font-mono font-bold mt-1">
                        Featured Ad • Visit →
                      </span>
                    </div>
                  </div>
                );
              })}
            </div>
          );
        })}
      </div>
    </aside>
  );
}
