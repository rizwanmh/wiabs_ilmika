"use client";

import React, { useState, useEffect, useCallback } from "react";
import AdSidebarColumn from "@/components/ads/AdSidebarColumn";
import { Sparkles, Eye, EyeOff } from "lucide-react";

interface AdItem {
  id: string;
  name: string;
  imageUrl: string;
  targetUrl: string;
  placement?: string;
  format?: "FULL_WIDTH" | "HALF_WIDTH" | "QUAD_GRID";
  isExclusive?: boolean;
  isDummy?: boolean;
}

interface DynamicAdLayoutProps {
  page: "home" | "colleges" | "college_detail" | "scholarships" | "exams" | "inner";
  sidebarTitle?: string;
  children: React.ReactNode;
  className?: string;
  contentClassName?: string;
  initialAds?: AdItem[];
}

export default function DynamicAdLayout({
  page = "home",
  sidebarTitle = "Featured Buzz",
  children,
  className = "",
  contentClassName = "",
  initialAds,
}: DynamicAdLayoutProps) {
  const [ads, setAds] = useState<AdItem[]>(initialAds || []);
  const [loading, setLoading] = useState(initialAds === undefined);
  const [adminPreview, setAdminPreview] = useState(false);
  const [hasCheckedAuth, setHasCheckedAuth] = useState(false);
  const [isAdmin, setIsAdmin] = useState(false);
  const [dummyGlobalEnabled, setDummyGlobalEnabled] = useState(false);

  // Check URL query param for explicit preview
  const checkUrlPreview = useCallback(() => {
    if (typeof window !== "undefined") {
      const params = new URLSearchParams(window.location.search);
      return params.get("preview_dummy") === "true";
    }
    return false;
  }, []);

  const fetchAds = useCallback(async (preview = false) => {
    try {
      const url = `/api/ads?page=${page}${preview ? "&preview=true" : ""}`;
      const res = await fetch(url);
      if (res.ok) {
        const data = await res.json();
        setAds(data.ads || []);
        if (data.meta) {
          setDummyGlobalEnabled(Boolean(data.meta.dummyDataActive));
        }
      } else {
        setAds([]);
      }
    } catch (err) {
      console.error("Dynamic layout ads fetch error:", err);
      setAds([]);
    } finally {
      setLoading(false);
    }
  }, [page]);

  useEffect(() => {
    // Check if current user is logged-in Admin to offer test preview
    async function init() {
      const isUrlPreview = checkUrlPreview();
      let userIsAdmin = false;
      try {
        const meRes = await fetch("/api/auth/me");
        if (meRes.ok) {
          const meData = await meRes.json();
          if (meData.user?.role === "ADMIN") {
            userIsAdmin = true;
            setIsAdmin(true);
          }
        }
      } catch {
        // Not logged in or guest
      }

      setHasCheckedAuth(true);
      const shouldPreview = isUrlPreview || userIsAdmin;
      setAdminPreview(shouldPreview);
      await fetchAds(shouldPreview);
    }

    init();

    const handleToggled = () => {
      fetchAds();
    };
    window.addEventListener("dummy-data-toggled", handleToggled);
    return () => window.removeEventListener("dummy-data-toggled", handleToggled);
  }, [checkUrlPreview, fetchAds]);

  const togglePreview = async () => {
    const next = !adminPreview;
    setAdminPreview(next);
    setLoading(true);
    await fetchAds(next);
  };

  const handleAllAdsFailed = useCallback(() => {
    // If all ads fail to load images or errors occur, release the sidebar
    setAds([]);
  }, []);

  const hasEligibleAds = !loading && ads.length > 0;

  return (
    <div className={`w-full relative transition-all duration-300 ${className}`}>
      {/* Floating Admin Testing Mode Indicator (Only visible to verified Administrators) */}
      {isAdmin && dummyGlobalEnabled && (
        <div className="fixed bottom-4 left-4 z-50 flex items-center gap-2 bg-[#0F172A]/90 backdrop-blur-md text-white border border-[#D4AF37]/50 px-3 py-1.5 rounded-full shadow-2xl text-[11px] font-sans">
          <span className="flex h-2 w-2 relative shrink-0">
            <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-[#D4AF37] opacity-75"></span>
            <span className="relative inline-flex rounded-full h-2 w-2 bg-[#D4AF37]"></span>
          </span>
          <span className="text-[#D4AF37] font-bold font-mono">DUMMY TEST MODE</span>
          <button
            onClick={togglePreview}
            className="flex items-center gap-1 bg-[#D4AF37]/20 hover:bg-[#D4AF37]/30 text-white font-medium px-2 py-0.5 rounded-full transition ml-1 cursor-pointer border border-[#D4AF37]/30"
            title="Toggle dummy test advertisements preview on public page"
          >
            {adminPreview ? (
              <>
                <Eye className="w-3 h-3 text-[#D4AF37]" />
                <span>Previewing Dummy ({ads.filter(a => a.isDummy).length})</span>
              </>
            ) : (
              <>
                <EyeOff className="w-3 h-3 text-slate-400" />
                <span>Live Only</span>
              </>
            )}
          </button>
        </div>
      )}

      {/* Dynamic Content Grid */}
      {hasEligibleAds ? (
        /* ── SCENARIO B: ADVERTISEMENTS AVAILABLE ── */
        /* Allocates the right-side advertisement column and adapts main content */
        <div className="grid grid-cols-1 lg:grid-cols-[1fr_300px] xl:grid-cols-[1fr_320px] gap-8 items-start w-full">
          {/* Main Left Content Container */}
          <div className={`min-w-0 w-full transition-all duration-300 ${contentClassName}`}>
            {children}
          </div>

          {/* Right Ads Buzz Sidebar Column (Desktop right sidebar, mobile/tablet bottom section) */}
          <div className="block shrink-0 mt-8 lg:mt-0">
            <AdSidebarColumn
              page={page}
              title={sidebarTitle}
              providedAds={ads}
              onAllAdsFailed={handleAllAdsFailed}
            />
          </div>
        </div>
      ) : (
        /* ── SCENARIO A: NO ADVERTISEMENTS AVAILABLE ── */
        /* Releases the sidebar space and expands main content to 100% full width */
        <div className={`w-full min-w-0 transition-all duration-300 ${contentClassName}`}>
          {children}
        </div>
      )}
    </div>
  );
}
