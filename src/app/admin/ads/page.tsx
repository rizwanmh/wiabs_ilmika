"use client";

import React, { useState, useEffect } from "react";
import Link from "next/link";
import { 
  Megaphone, Plus, Trash2, Edit3, ExternalLink, Eye, CheckCircle2, XCircle, 
  Sparkles, Layers, Image as ImageIcon, MousePointerClick, RefreshCw, Filter, LayoutGrid, X, Search,
  TestTube, EyeOff, RotateCcw
} from "lucide-react";

interface Advertisement {
  id: string;
  name: string;
  imageUrl: string;
  targetUrl: string;
  placement: "HOME_ONLY" | "INNER_ONLY" | "BOTH" | "COLLEGES_ONLY" | "COLLEGE_DETAIL_ONLY" | "SCHOLARSHIPS_ONLY" | "EXAMS_ONLY";
  format: "FULL_WIDTH" | "HALF_WIDTH" | "QUAD_GRID";
  isExclusive: boolean;
  isActive: boolean;
  displayOrder: number;
  clickCount: number;
  isDummy?: boolean;
  createdAt: string;
}

const getPlacementLabel = (p: string) => {
  switch (p) {
    case "HOME_ONLY": return "Home Page Only";
    case "INNER_ONLY": return "All Inner Pages";
    case "COLLEGES_ONLY": return "Colleges Page";
    case "COLLEGE_DETAIL_ONLY": return "College Profiles";
    case "SCHOLARSHIPS_ONLY": return "Scholarships Page";
    case "EXAMS_ONLY": return "Exams Directory";
    case "BOTH": default: return "All Pages";
  }
};

const PRESET_SAMPLE_ADS = [
  {
    name: "Oxford Millennium Global Admissions 2026 [TEST]",
    imageUrl: "https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=800&q=80",
    targetUrl: "https://apply.oxfordmillennium-test.edu",
    placement: "HOME_ONLY",
    format: "FULL_WIDTH",
    isDummy: true,
  },
  {
    name: "Silicon Valley Tech Scholarship Drive [TEST]",
    imageUrl: "https://images.unsplash.com/photo-1541829070764-84a7d30dd3f3?auto=format&fit=crop&w=800&q=80",
    targetUrl: "https://scholarships.sv-test.org",
    placement: "INNER_ONLY",
    format: "FULL_WIDTH",
    isDummy: true,
  },
  {
    name: "Cambridge Global Fellowship 2026 [TEST]",
    imageUrl: "https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=800&q=80",
    targetUrl: "https://cambridge-fellowship-test.edu",
    placement: "BOTH",
    format: "HALF_WIDTH",
    isDummy: true,
  },
  {
    name: "MIT AI Summer School 2026 [TEST]",
    imageUrl: "https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=800&q=80",
    targetUrl: "https://ai-summerschool-test.mit.edu",
    placement: "BOTH",
    format: "HALF_WIDTH",
    isDummy: true,
  },
];

export default function AdminAdsBuzzPage() {
  const [ads, setAds] = useState<Advertisement[]>([]);
  const [loading, setLoading] = useState(true);
  const [filterPlacement, setFilterPlacement] = useState<string>("ALL");
  const [searchQuery, setSearchQuery] = useState("");
  const [testingModeActive, setTestingModeActive] = useState(false);
  const [seedingLoading, setSeedingLoading] = useState(false);

  // Modal State
  const [modalOpen, setModalOpen] = useState(false);
  const [editingAd, setEditingAd] = useState<Advertisement | null>(null);
  const [saving, setSaving] = useState(false);

  // Form State
  const [form, setForm] = useState({
    name: "",
    imageUrl: "",
    targetUrl: "",
    placement: "BOTH" as "HOME_ONLY" | "INNER_ONLY" | "BOTH" | "COLLEGES_ONLY" | "COLLEGE_DETAIL_ONLY" | "SCHOLARSHIPS_ONLY" | "EXAMS_ONLY",
    format: "FULL_WIDTH" as "FULL_WIDTH" | "HALF_WIDTH" | "QUAD_GRID",
    isExclusive: false,
    displayOrder: "1" as string | number,
    isActive: true,
    isDummy: false,
  });

  const [uploadingImage, setUploadingImage] = useState(false);

  const fetchAds = async () => {
    setLoading(true);
    try {
      const res = await fetch("/api/admin/ads");
      if (res.ok) {
        const data = await res.json();
        setAds(data.ads || []);
        if (data.stats) {
          setTestingModeActive(Boolean(data.stats.dummyGloballyEnabled));
        }
      }
    } catch (err) {
      console.error("Fetch ads error:", err);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchAds();

    const handleToggled = () => {
      fetchAds();
    };
    window.addEventListener("dummy-data-toggled", handleToggled);
    return () => window.removeEventListener("dummy-data-toggled", handleToggled);
  }, []);

  const handleToggleGlobalDummy = async () => {
    try {
      const nextState = !testingModeActive;
      const res = await fetch("/api/admin/dummy-data", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "toggle", enabled: nextState }),
      });
      if (res.ok) {
        setTestingModeActive(nextState);
        window.dispatchEvent(new CustomEvent("dummy-data-toggled", { detail: { enabled: nextState } }));
        if (nextState && ads.length === 0) {
          await handleSeedSampleAds();
        } else {
          await fetchAds();
        }
      }
    } catch (err) {
      console.error("Toggle dummy error:", err);
    }
  };

  const openCreateModal = () => {
    setEditingAd(null);
    setForm({
      name: "",
      imageUrl: "",
      targetUrl: "",
      placement: "BOTH",
      format: "FULL_WIDTH",
      isExclusive: false,
      displayOrder: String(ads.length + 1),
      isActive: true,
      isDummy: testingModeActive,
    });
    setModalOpen(true);
  };

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;

    setUploadingImage(true);
    try {
      const formData = new FormData();
      formData.append("file", file);

      const res = await fetch("/api/upload", {
        method: "POST",
        body: formData,
      });

      if (res.ok) {
        const data = await res.json();
        setForm(prev => ({ ...prev, imageUrl: data.url }));
      } else {
        const err = await res.json();
        alert(err.error || "Failed to upload image file");
      }
    } catch (err) {
      console.error("Upload error:", err);
      alert("Error uploading image file");
    } finally {
      setUploadingImage(false);
    }
  };

  const openEditModal = (ad: Advertisement) => {
    setEditingAd(ad);
    setForm({
      name: ad.name,
      imageUrl: ad.imageUrl,
      targetUrl: ad.targetUrl,
      placement: ad.placement,
      format: ad.format,
      isExclusive: Boolean(ad.isExclusive),
      displayOrder: String(ad.displayOrder || 1),
      isActive: ad.isActive,
      isDummy: Boolean(ad.isDummy),
    });
    setModalOpen(true);
  };

  const handleSaveAd = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!form.name || !form.imageUrl || !form.targetUrl) {
      alert("Please fill in Name, Image URL, and Target URL.");
      return;
    }

    // Clean target URL if missing protocol
    let cleanedTargetUrl = form.targetUrl.trim();
    if (!cleanedTargetUrl.startsWith("http://") && !cleanedTargetUrl.startsWith("https://") && !cleanedTargetUrl.startsWith("/")) {
      cleanedTargetUrl = `https://${cleanedTargetUrl}`;
    }

    const parsedOrder = parseInt(String(form.displayOrder).trim(), 10);
    const finalDisplayOrder = isNaN(parsedOrder) || parsedOrder < 1 ? 1 : parsedOrder;

    setSaving(true);
    try {
      const url = "/api/admin/ads";
      const method = editingAd ? "PUT" : "POST";
      const payload = {
        ...form,
        isExclusive: Boolean(form.isExclusive),
        displayOrder: finalDisplayOrder,
        targetUrl: cleanedTargetUrl,
        isDummy: Boolean(form.isDummy),
      };
      const body = editingAd ? { ...payload, id: editingAd.id } : payload;

      const res = await fetch(url, {
        method,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(body),
      });

      if (res.ok) {
        setModalOpen(false);
        fetchAds();
      } else {
        const err = await res.json();
        alert(err.error || "Failed to save ad");
      }
    } catch (err) {
      console.error("Save ad error:", err);
      alert("Error saving advertisement");
    } finally {
      setSaving(false);
    }
  };

  const handleToggleActive = async (ad: Advertisement) => {
    try {
      const res = await fetch("/api/admin/ads", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ id: ad.id, isActive: !ad.isActive }),
      });
      if (res.ok) {
        setAds(prev => prev.map(item => item.id === ad.id ? { ...item, isActive: !ad.isActive } : item));
      }
    } catch (err) {
      console.error("Toggle active error:", err);
    }
  };

  const handleDeleteAd = async (id: string) => {
    if (!confirm("Are you sure you want to delete this ad banner?")) return;
    try {
      const res = await fetch(`/api/admin/ads?id=${id}`, { method: "DELETE" });
      if (res.ok) {
        setAds(prev => prev.filter(item => item.id !== id));
      }
    } catch (err) {
      console.error("Delete ad error:", err);
    }
  };

  const handleSeedSampleAds = async () => {
    setSeedingLoading(true);
    try {
      for (const sample of PRESET_SAMPLE_ADS) {
        await fetch("/api/admin/ads", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            ...sample,
            displayOrder: 1,
            isActive: true,
            isExclusive: false,
            isDummy: true,
          }),
        });
      }
      await fetchAds();
    } catch (err) {
      console.error("Seed ads error:", err);
    } finally {
      setSeedingLoading(false);
    }
  };

  // Filtered list
  const filteredAds = ads
    .filter(ad => {
      const q = searchQuery.trim().toLowerCase();
      const matchesSearch = !q || ad.name.toLowerCase().includes(q) || ad.targetUrl.toLowerCase().includes(q);
      if (!matchesSearch) return false;

      if (filterPlacement === "HOME") return ad.placement === "HOME_ONLY" || ad.placement === "BOTH";
      if (filterPlacement === "INNER") return ad.placement === "INNER_ONLY" || ad.placement === "BOTH";
      if (filterPlacement === "ACTIVE") return ad.isActive;
      if (filterPlacement === "INACTIVE") return !ad.isActive;
      if (filterPlacement === "DUMMY") return Boolean(ad.isDummy);
      return true;
    })
    .sort((a, b) => {
      if (a.isExclusive && !b.isExclusive) return -1;
      if (!a.isExclusive && b.isExclusive) return 1;
      return a.displayOrder - b.displayOrder;
    });

  // Aggregated Counters
  const activeCount = ads.filter(a => a.isActive).length;
  const inactiveCount = ads.filter(a => !a.isActive).length;
  const homeCount = ads.filter(a => a.placement === "HOME_ONLY" || a.placement === "BOTH").length;
  const innerCount = ads.filter(a => a.placement === "INNER_ONLY" || a.placement === "BOTH").length;
  const dummyCount = ads.filter(a => a.isDummy).length;
  const totalClicks = ads.reduce((sum, a) => sum + (a.clickCount || 0), 0);
  const prodClicks = ads.filter(a => !a.isDummy).reduce((sum, a) => sum + (a.clickCount || 0), 0);

  return (
    <div className="space-y-6 text-left pb-12 font-sans">
      
      {/* Testing Mode Banner Notice if Global Testing Mode is ON */}
      {testingModeActive ? (
        <div className="bg-gradient-to-r from-amber-500/15 via-amber-500/5 to-transparent border border-amber-500/30 rounded-2xl p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3 text-xs">
          <div className="flex items-center gap-2.5">
            <span className="flex h-2.5 w-2.5 relative shrink-0">
              <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-amber-400 opacity-75"></span>
              <span className="relative inline-flex rounded-full h-2.5 w-2.5 bg-amber-400"></span>
            </span>
            <span className="font-bold text-amber-950 font-mono">GLOBAL DUMMY DATA ON:</span>
            <span className="text-slate-700">Test advertisements are active for E2E testing without contaminating genuine business analytics.</span>
          </div>
          <div className="flex items-center gap-2 shrink-0">
            <Link
              href="/?preview_dummy=true"
              target="_blank"
              className="inline-flex items-center gap-1.5 bg-[#0F172A] hover:bg-slate-800 text-[#D4AF37] font-bold px-3 py-1.5 rounded-xl transition text-[11px] shadow-xs"
            >
              <Eye className="w-3.5 h-3.5" /> Preview Home Page
            </Link>
            <button
              onClick={handleToggleGlobalDummy}
              className="text-slate-600 hover:text-slate-900 border border-slate-300 bg-white hover:bg-slate-50 px-2.5 py-1.5 rounded-xl font-bold text-[11px] transition"
            >
              Turn OFF
            </button>
            <Link
              href="/admin/dummy-data"
              className="text-amber-800 hover:underline font-bold text-[11px]"
            >
              Manage Datasets
            </Link>
          </div>
        </div>
      ) : (
        <div className="bg-slate-100/90 border border-slate-200 rounded-2xl p-3.5 flex flex-col sm:flex-row sm:items-center justify-between gap-3 text-xs">
          <div className="flex items-center gap-2.5">
            <TestTube className="w-4 h-4 text-slate-500 shrink-0" />
            <span className="font-bold text-slate-800">Global Dummy Data is currently OFF:</span>
            <span className="text-slate-600">Showing production advertisements only. Turn ON to load realistic sample test ads and verify dynamic layouts.</span>
          </div>
          <button
            onClick={handleToggleGlobalDummy}
            className="inline-flex items-center gap-1.5 bg-[#0F172A] hover:bg-slate-800 text-[#D4AF37] font-bold px-3 py-1.5 rounded-xl transition text-[11px] shadow-xs cursor-pointer self-start sm:self-auto shrink-0"
          >
            <TestTube className="w-3.5 h-3.5 text-[#D4AF37]" />
            <span>Turn ON Global Dummy Data</span>
          </button>
        </div>
      )}

      {/* Top Header & Actions */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pb-1">
        <div>
          <h1 className="font-serif text-2xl sm:text-3xl text-[#0F172A] font-bold tracking-tight flex items-center gap-3">
            <div className="w-10 h-10 rounded-2xl bg-amber-50 border border-amber-200/80 flex items-center justify-center text-[#D4AF37] shadow-2xs">
              <Megaphone className="w-5 h-5 text-[#D4AF37]" />
            </div>
            <span>Ads Buzz Manager</span>
          </h1>
          <p className="text-xs text-slate-500 mt-1.5 font-medium">
            Manage right-side ad banner promotions, target link destinations, formats, and page placements.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2.5">
          {/* Prominent Global Dummy Data ON/OFF Toggle Button */}
          <button
            type="button"
            onClick={handleToggleGlobalDummy}
            className={`inline-flex items-center gap-2 px-3.5 py-2.5 rounded-2xl font-bold text-xs border transition shadow-xs cursor-pointer ${
              testingModeActive 
                ? "bg-amber-500/15 border-amber-400 text-amber-950 hover:bg-amber-500/25 ring-2 ring-amber-400/20" 
                : "bg-slate-100 hover:bg-slate-200 border-slate-300 text-slate-700"
            }`}
            title="Toggle centralized dummy data for end-to-end testing"
          >
            <TestTube className={`w-4 h-4 ${testingModeActive ? "text-amber-600 animate-pulse" : "text-slate-500"}`} />
            <span>Global Dummy Data:</span>
            <span className={`px-2 py-0.5 rounded-full text-[10px] font-mono font-black uppercase tracking-wider ${
              testingModeActive ? "bg-amber-400 text-slate-950 font-black shadow-2xs" : "bg-slate-300 text-slate-800"
            }`}>
              {testingModeActive ? "ON" : "OFF"}
            </span>
          </button>

          <button
            onClick={openCreateModal}
            className="flex items-center gap-2 bg-[#0F172A] hover:bg-slate-800 text-[#D4AF37] font-bold text-xs px-5 py-2.5 rounded-2xl shadow-sm hover:shadow-md transition duration-200 cursor-pointer border border-[#D4AF37]/40"
          >
            <Plus className="w-4 h-4 text-[#D4AF37]" />
            <span>Add New Ad Banner</span>
          </button>
        </div>
      </div>

      {/* Executive Stat Cards Dashboard */}
      <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-3.5">
        
        {/* Card 1: Total Ads */}
        <button
          onClick={() => setFilterPlacement("ALL")}
          className={`p-4 rounded-2xl border text-left transition-all duration-200 cursor-pointer relative overflow-hidden flex flex-col justify-between ${
            filterPlacement === "ALL"
              ? "bg-[#0F172A] text-white border-[#0F172A] shadow-md ring-2 ring-[#D4AF37]"
              : "bg-white hover:bg-slate-50 border-slate-200 text-slate-900 shadow-2xs"
          }`}
        >
          <div className="flex items-center justify-between">
            <span className={`text-[10px] font-mono uppercase font-bold tracking-wider ${filterPlacement === "ALL" ? "text-[#D4AF37]" : "text-slate-500"}`}>
              Total Ads
            </span>
            <Layers className={`w-4 h-4 ${filterPlacement === "ALL" ? "text-[#D4AF37]" : "text-slate-400"}`} />
          </div>
          <div className="mt-3">
            <p className="text-2xl md:text-3xl font-serif font-bold">{ads.length}</p>
            <p className={`text-[10px] font-medium mt-0.5 ${filterPlacement === "ALL" ? "text-slate-300" : "text-slate-500"}`}>All Banner Campaigns</p>
          </div>
        </button>

        {/* Card 2: Active Ads */}
        <button
          onClick={() => setFilterPlacement("ACTIVE")}
          className={`p-4 rounded-2xl border text-left transition-all duration-200 cursor-pointer relative overflow-hidden flex flex-col justify-between ${
            filterPlacement === "ACTIVE"
              ? "bg-emerald-900 text-white border-emerald-900 shadow-md ring-2 ring-emerald-400"
              : "bg-emerald-50/50 hover:bg-emerald-100/60 border-emerald-200/80 text-emerald-950 shadow-2xs"
          }`}
        >
          <div className="flex items-center justify-between">
            <span className={`text-[10px] font-mono uppercase font-bold tracking-wider ${filterPlacement === "ACTIVE" ? "text-emerald-300" : "text-emerald-700"}`}>
              Active Live
            </span>
            <CheckCircle2 className={`w-4 h-4 ${filterPlacement === "ACTIVE" ? "text-emerald-300" : "text-emerald-600"}`} />
          </div>
          <div className="mt-3">
            <p className="text-2xl md:text-3xl font-serif font-bold">{activeCount}</p>
            <p className={`text-[10px] font-medium mt-0.5 ${filterPlacement === "ACTIVE" ? "text-emerald-200" : "text-emerald-700"}`}>Currently Displayed</p>
          </div>
        </button>

        {/* Card 3: Inactive Ads */}
        <button
          onClick={() => setFilterPlacement("INACTIVE")}
          className={`p-4 rounded-2xl border text-left transition-all duration-200 cursor-pointer relative overflow-hidden flex flex-col justify-between ${
            filterPlacement === "INACTIVE"
              ? "bg-rose-900 text-white border-rose-900 shadow-md ring-2 ring-rose-400"
              : "bg-rose-50/50 hover:bg-rose-100/60 border-rose-200/80 text-rose-950 shadow-2xs"
          }`}
        >
          <div className="flex items-center justify-between">
            <span className={`text-[10px] font-mono uppercase font-bold tracking-wider ${filterPlacement === "INACTIVE" ? "text-rose-300" : "text-rose-700"}`}>
              Inactive Ads
            </span>
            <XCircle className={`w-4 h-4 ${filterPlacement === "INACTIVE" ? "text-rose-300" : "text-rose-600"}`} />
          </div>
          <div className="mt-3">
            <p className="text-2xl md:text-3xl font-serif font-bold">{inactiveCount}</p>
            <p className={`text-[10px] font-medium mt-0.5 ${filterPlacement === "INACTIVE" ? "text-rose-200" : "text-rose-700"}`}>Paused / Hidden</p>
          </div>
        </button>

        {/* Card 4: Home Page Ads */}
        <button
          onClick={() => setFilterPlacement("HOME")}
          className={`p-4 rounded-2xl border text-left transition-all duration-200 cursor-pointer relative overflow-hidden flex flex-col justify-between ${
            filterPlacement === "HOME"
              ? "bg-amber-900 text-white border-amber-900 shadow-md ring-2 ring-amber-400"
              : "bg-amber-50/50 hover:bg-amber-100/60 border-amber-200/80 text-amber-950 shadow-2xs"
          }`}
        >
          <div className="flex items-center justify-between">
            <span className={`text-[10px] font-mono uppercase font-bold tracking-wider ${filterPlacement === "HOME" ? "text-amber-300" : "text-amber-800"}`}>
              Home Page
            </span>
            <LayoutGrid className={`w-4 h-4 ${filterPlacement === "HOME" ? "text-amber-300" : "text-amber-700"}`} />
          </div>
          <div className="mt-3">
            <p className="text-2xl md:text-3xl font-serif font-bold">{homeCount}</p>
            <p className={`text-[10px] font-medium mt-0.5 ${filterPlacement === "HOME" ? "text-amber-200" : "text-amber-800"}`}>Targeted on Home</p>
          </div>
        </button>

        {/* Card 5: Total Link Clicks */}
        <div className="p-4 rounded-2xl border border-purple-200/80 bg-purple-50/50 text-left shadow-2xs flex flex-col justify-between">
          <div className="flex items-center justify-between">
            <span className="text-[10px] font-mono uppercase font-bold tracking-wider text-purple-700">
              Total Clicks
            </span>
            <MousePointerClick className="w-4 h-4 text-purple-600" />
          </div>
          <div className="mt-3">
            <p className="text-2xl md:text-3xl font-serif font-bold text-purple-950">{totalClicks.toLocaleString()}</p>
            <p className="text-[10px] font-medium text-purple-700 mt-0.5">
              Live Engagement {dummyCount > 0 && <span className="font-mono text-[9px]">({prodClicks} prod)</span>}
            </p>
          </div>
        </div>

      </div>

      {/* Professional Segmented Control Filter Bar & Search Input */}
      <div className="bg-slate-100/80 border border-slate-200/80 p-2 rounded-2xl flex flex-wrap items-center justify-between gap-3">
        {/* Placement Filter Tabs */}
        <div className="flex items-center gap-1.5 overflow-x-auto no-scrollbar py-0.5">
          {[
            { id: "ALL", label: "All Ads", count: ads.length },
            { id: "HOME", label: "Home Page", count: homeCount },
            { id: "INNER", label: "Inner Pages", count: innerCount },
            { id: "ACTIVE", label: "Active", count: activeCount },
            { id: "INACTIVE", label: "Inactive", count: inactiveCount },
            ...(dummyCount > 0 ? [{ id: "DUMMY", label: "Dummy Ads", count: dummyCount }] : []),
          ].map(tab => (
            <button
              key={tab.id}
              onClick={() => setFilterPlacement(tab.id)}
              className={`px-3.5 py-2 rounded-xl text-xs font-bold transition-all cursor-pointer flex items-center gap-2 ${
                filterPlacement === tab.id
                  ? "bg-white text-[#0F172A] shadow-xs border border-slate-200/90"
                  : "text-slate-500 hover:text-slate-900 hover:bg-slate-200/50"
              }`}
            >
              <span>{tab.label}</span>
              <span className={`px-2 py-0.5 rounded-full text-[10px] font-mono font-bold ${
                filterPlacement === tab.id
                  ? tab.id === "DUMMY" ? "bg-amber-400 text-slate-950" : "bg-[#0F172A] text-[#D4AF37]"
                  : "bg-slate-200 text-slate-600"
              }`}>
                {tab.count}
              </span>
            </button>
          ))}
        </div>

        {/* Right Actions: Search Bar & Refresh */}
        <div className="flex items-center gap-2.5 flex-1 max-w-md min-w-[240px] justify-end">
          {/* Ad Name Search Input */}
          <div className="relative flex-1">
            <Search className="w-3.5 h-3.5 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none" />
            <input
              type="text"
              placeholder="Search ad by name or target URL..."
              value={searchQuery}
              onChange={e => setSearchQuery(e.target.value)}
              className="w-full bg-white border border-slate-200 focus:border-[#D4AF37] pl-8 pr-7 py-2 rounded-xl text-xs text-slate-900 font-medium placeholder-slate-400 focus:outline-none transition shadow-2xs"
            />
            {searchQuery && (
              <button
                onClick={() => setSearchQuery("")}
                className="absolute right-2.5 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-700 p-0.5 rounded-md"
                title="Clear search"
              >
                <X className="w-3 h-3" />
              </button>
            )}
          </div>

          <button
            onClick={fetchAds}
            className="text-xs font-bold text-slate-600 hover:text-[#0F172A] flex items-center gap-1.5 cursor-pointer px-3 py-2 rounded-xl bg-white border border-slate-200 hover:bg-slate-50 transition shadow-2xs shrink-0"
            title="Refresh Ad List"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${loading ? "animate-spin" : ""}`} />
            <span className="hidden sm:inline">Refresh</span>
          </button>
        </div>
      </div>

      {/* Ad List Grid */}
      {loading ? (
        <div className="py-16 text-center text-slate-400 font-mono text-xs">
          Loading Adds Buzz database...
        </div>
      ) : filteredAds.length === 0 ? (
        <div className="border border-dashed border-slate-300 rounded-3xl p-10 sm:p-12 text-center max-w-lg mx-auto my-8 bg-slate-50/50 space-y-4">
          <div className="w-14 h-14 rounded-2xl bg-amber-100 text-amber-800 flex items-center justify-center mx-auto font-bold text-xl shadow-2xs">
            📢
          </div>
          <div>
            <h3 className="font-serif text-base font-bold text-[#0F172A]">No Ad Banners Found</h3>
            <p className="text-xs text-slate-500 mt-1">
              {testingModeActive 
                ? "Global Dummy Data is ON. Generate sample banners or add custom campaigns to test layouts." 
                : "Create your first ad banner or turn ON Global Dummy Data to test dynamic right-side ad layouts!"}
            </p>
          </div>
          <div className="flex flex-col sm:flex-row items-center justify-center gap-2.5 pt-1">
            <button
              onClick={openCreateModal}
              className="w-full sm:w-auto bg-[#0F172A] text-white font-bold text-xs px-5 py-2.5 rounded-xl hover:bg-slate-800 transition cursor-pointer"
            >
              Create Banner
            </button>
            {!testingModeActive ? (
              <button
                onClick={handleToggleGlobalDummy}
                className="w-full sm:w-auto bg-[#D4AF37] hover:bg-[#c29f2e] text-slate-950 font-bold text-xs px-4 py-2.5 rounded-xl transition cursor-pointer flex items-center justify-center gap-1.5 shadow-xs"
              >
                <TestTube className="w-3.5 h-3.5 text-slate-950" />
                <span>Turn ON Dummy Data & Populate Test Ads</span>
              </button>
            ) : (
              <button
                onClick={handleSeedSampleAds}
                disabled={seedingLoading}
                className="w-full sm:w-auto bg-amber-500/20 hover:bg-amber-500/30 text-amber-950 border border-amber-500/30 font-bold text-xs px-4 py-2.5 rounded-xl transition cursor-pointer flex items-center justify-center gap-1.5"
              >
                <Sparkles className="w-3.5 h-3.5 text-amber-700" />
                <span>{seedingLoading ? "Seeding..." : "Seed Sample Test Ads"}</span>
              </button>
            )}
          </div>
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {filteredAds.map((ad) => (
            <div
              key={ad.id}
              className={`bg-white border rounded-2xl p-4 shadow-xs space-y-3 transition flex flex-col justify-between ${
                ad.isActive ? "border-slate-200" : "border-slate-200 opacity-60 bg-slate-50/50"
              }`}
            >
              <div className="space-y-3">
                {/* Banner Preview Image */}
                <div className="aspect-[3.2/1] rounded-xl overflow-hidden bg-slate-100 relative border border-slate-200">
                  <img src={ad.imageUrl} alt={ad.name} className="w-full h-full object-cover" />
                  <div className="absolute top-2 left-2 flex items-center gap-1.5">
                    <span className="text-[9px] font-mono font-bold bg-[#0F172A] text-white px-2 py-0.5 rounded uppercase shadow-xs">
                      Order #{ad.displayOrder}
                    </span>
                    {ad.isDummy && (
                      <span className="text-[9px] font-mono font-bold bg-[#D4AF37] text-slate-950 px-1.5 py-0.5 rounded uppercase shadow-xs flex items-center gap-1">
                        <TestTube className="w-2.5 h-2.5" /> TEST
                      </span>
                    )}
                  </div>
                </div>

                {/* Info */}
                <div>
                  <h4 className="font-serif font-bold text-sm text-[#0F172A] truncate" title={ad.name}>
                    {ad.name}
                  </h4>
                  <a
                    href={ad.targetUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="text-[11px] text-amber-700 hover:underline flex items-center gap-1 mt-0.5 font-mono truncate"
                  >
                    <span>{ad.targetUrl}</span>
                    <ExternalLink className="w-3 h-3 shrink-0" />
                  </a>
                </div>

                {/* Placement & Format Badges */}
                <div className="flex flex-wrap items-center gap-2 text-[10px] font-mono font-bold">
                  {ad.isExclusive && (
                    <span className="bg-amber-400 text-slate-950 px-2.5 py-0.5 rounded-md border border-amber-500 shadow-xs flex items-center gap-1 font-bold">
                      👑 EXCLUSIVE SOLO AD
                    </span>
                  )}
                  <span className="bg-slate-100 text-slate-700 px-2 py-0.5 rounded-md border border-slate-200">
                    📍 {getPlacementLabel(ad.placement)}
                  </span>
                  <span className="bg-amber-50 text-amber-900 px-2 py-0.5 rounded-md border border-amber-200">
                    📐 {ad.format === "FULL_WIDTH" ? "Sidebar Banner" : ad.format === "HALF_WIDTH" ? "Dual Half Grid" : "4-Card Combined Grid"}
                  </span>
                </div>
              </div>

              {/* Card Footer Actions */}
              <div className="pt-3 border-t border-slate-100 flex items-center justify-between gap-2 text-xs">
                <span className="text-[10px] text-slate-500 font-mono font-semibold flex items-center gap-1">
                  <MousePointerClick className="w-3 h-3 text-purple-600" />
                  <span>{ad.clickCount} clicks</span>
                </span>

                <div className="flex items-center gap-1.5">
                  {/* Live preview link button */}
                  <a
                    href={ad.placement === "HOME_ONLY" || ad.placement === "BOTH" ? "/?preview_dummy=true" : "/scholarships?preview_dummy=true"}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="p-1.5 text-slate-400 hover:text-[#0F172A] hover:bg-slate-100 rounded-lg transition cursor-pointer"
                    title="Preview on public page"
                  >
                    <Eye className="w-3.5 h-3.5" />
                  </a>

                  <button
                    onClick={() => handleToggleActive(ad)}
                    className={`px-2.5 py-1 rounded-lg text-[10px] font-bold transition cursor-pointer ${
                      ad.isActive
                        ? "bg-amber-50 hover:bg-amber-100 text-amber-800 border border-amber-200"
                        : "bg-emerald-50 hover:bg-emerald-100 text-emerald-700 border border-emerald-200"
                    }`}
                  >
                    {ad.isActive ? "Pause" : "Enable"}
                  </button>
                  <button
                    onClick={() => openEditModal(ad)}
                    className="p-1.5 text-slate-600 hover:bg-slate-100 rounded-lg transition cursor-pointer"
                    title="Edit Banner"
                  >
                    <Edit3 className="w-3.5 h-3.5" />
                  </button>
                  <button
                    onClick={() => handleDeleteAd(ad.id)}
                    className="p-1.5 text-red-600 hover:bg-red-50 rounded-lg transition cursor-pointer"
                    title="Delete Banner"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </div>
              </div>

            </div>
          ))}
        </div>
      )}

      {/* Add / Edit Ad Modal */}
      {modalOpen && (
        <div className="fixed inset-0 z-50 bg-slate-950/60 backdrop-blur-xs flex items-center justify-center p-4">
          <div className="bg-white border border-slate-200 rounded-3xl w-full max-w-lg shadow-2xl p-6 space-y-5 animate-fadeIn max-h-[90vh] overflow-y-auto">
            
            <div className="flex items-center justify-between border-b border-slate-100 pb-3">
              <h3 className="font-serif font-bold text-lg text-[#0F172A] flex items-center gap-2">
                <Megaphone className="w-5 h-5 text-[#D4AF37]" />
                <span>{editingAd ? "Edit Ad Banner" : "Create New Ad Banner"}</span>
              </h3>
              <button
                onClick={() => setModalOpen(false)}
                className="p-1 text-slate-400 hover:text-slate-700 rounded-lg"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <form onSubmit={handleSaveAd} className="space-y-4 text-xs font-sans">
              <div>
                <label className="block font-bold text-slate-700 mb-1">Ad Name / Title *</label>
                <input
                  type="text"
                  required
                  placeholder="e.g. NITTE Admissions Open 2026"
                  value={form.name}
                  onChange={e => setForm({ ...form, name: e.target.value })}
                  className="w-full bg-slate-50 border border-slate-200 focus:bg-white focus:border-[#D4AF37] p-2.5 rounded-xl text-slate-900 focus:outline-none transition font-medium"
                />
              </div>

              <div>
                <div className="flex items-center justify-between mb-1">
                  <label className="font-bold text-slate-700">Banner Image URL *</label>
                  <label className="text-[10px] text-amber-700 hover:underline cursor-pointer font-bold flex items-center gap-1">
                    <ImageIcon className="w-3 h-3" />
                    <span>{uploadingImage ? "Uploading..." : "Upload Local Image"}</span>
                    <input
                      type="file"
                      accept="image/*"
                      className="hidden"
                      onChange={handleFileUpload}
                      disabled={uploadingImage}
                    />
                  </label>
                </div>
                <input
                  type="text"
                  required
                  placeholder="https://images.unsplash.com/photo-..."
                  value={form.imageUrl}
                  onChange={e => setForm({ ...form, imageUrl: e.target.value })}
                  className="w-full bg-slate-50 border border-slate-200 focus:bg-white focus:border-[#D4AF37] p-2.5 rounded-xl text-slate-900 focus:outline-none transition font-mono text-[11px]"
                />
              </div>

              <div>
                <label className="block font-bold text-slate-700 mb-1">Target Click URL (Destination) *</label>
                <input
                  type="text"
                  required
                  placeholder="https://apply.college.edu/2026"
                  value={form.targetUrl}
                  onChange={e => setForm({ ...form, targetUrl: e.target.value })}
                  className="w-full bg-slate-50 border border-slate-200 focus:bg-white focus:border-[#D4AF37] p-2.5 rounded-xl text-slate-900 focus:outline-none transition font-mono text-[11px]"
                />
              </div>

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block font-bold text-slate-700 mb-1">Page Placement *</label>
                  <select
                    value={form.placement}
                    onChange={e => setForm({ ...form, placement: e.target.value as any })}
                    className="w-full bg-slate-50 border border-slate-200 focus:bg-white focus:border-[#D4AF37] p-2.5 rounded-xl text-slate-900 focus:outline-none transition font-medium text-xs"
                  >
                    <option value="BOTH">🌐 All Pages (Home &amp; Inner)</option>
                    <option value="HOME_ONLY">🏠 Home Page Only</option>
                    <option value="INNER_ONLY">📄 All Inner Pages</option>
                    <option value="COLLEGES_ONLY">🎓 Colleges Search Page</option>
                    <option value="COLLEGE_DETAIL_ONLY">🏛️ College Profile Pages</option>
                    <option value="SCHOLARSHIPS_ONLY">💰 Scholarships Page</option>
                    <option value="EXAMS_ONLY">📝 Entrance Exams Page</option>
                  </select>
                </div>

                <div>
                  <label className="block font-bold text-slate-700 mb-1">Banner Layout Format *</label>
                  <select
                    value={form.format}
                    onChange={e => setForm({ ...form, format: e.target.value as any })}
                    className="w-full bg-slate-50 border border-slate-200 focus:bg-white focus:border-[#D4AF37] p-2.5 rounded-xl text-slate-900 focus:outline-none transition font-medium text-xs"
                  >
                    <option value="FULL_WIDTH">🖼️ Full Width Sidebar Banner</option>
                    <option value="HALF_WIDTH">📐 Dual Half Width Sidebar Grid</option>
                    <option value="QUAD_GRID">🧩 4-Card Combined Grid Block</option>
                  </select>
                </div>
              </div>

              {/* Exclusive Solo Ad Banner Option */}
              <div className="bg-amber-50/80 border border-amber-200 rounded-2xl p-3.5 space-y-1.5">
                <div className="flex items-center gap-2">
                  <input
                    type="checkbox"
                    id="isExclusiveCheck"
                    checked={form.isExclusive}
                    onChange={e => setForm({ ...form, isExclusive: e.target.checked })}
                    className="w-4 h-4 text-[#D4AF37] accent-[#0F172A] rounded cursor-pointer"
                  />
                  <label htmlFor="isExclusiveCheck" className="font-bold text-amber-950 cursor-pointer text-xs flex items-center gap-1">
                    👑 Exclusive Solo Banner Takeover (Hide All Other Ads)
                  </label>
                </div>
                <p className="text-[10.5px] text-amber-800 leading-relaxed font-medium pl-6">
                  Check this if the advertiser purchased an exclusive package. When active, ONLY this single ad will appear in the sidebar, hiding secondary ads on that placement.
                </p>
              </div>

              {/* Dummy Testing Ad Option (Section 1.6 & 3.3) */}
              <div className="bg-slate-50 border border-slate-200 rounded-2xl p-3 flex items-center justify-between">
                <div>
                  <label htmlFor="isDummyCheck" className="font-bold text-slate-800 text-xs flex items-center gap-1.5 cursor-pointer">
                    <TestTube className="w-3.5 h-3.5 text-[#D4AF37]" />
                    <span>Flag as Test / Dummy Ad</span>
                  </label>
                  <p className="text-[10px] text-slate-500 mt-0.5">
                    Excluded from genuine business analytics. Visible when testing mode is active.
                  </p>
                </div>
                <input
                  type="checkbox"
                  id="isDummyCheck"
                  checked={form.isDummy}
                  onChange={e => setForm({ ...form, isDummy: e.target.checked })}
                  className="w-4 h-4 text-[#D4AF37] accent-[#0F172A] rounded cursor-pointer"
                />
              </div>

              <div className="grid grid-cols-2 gap-4 items-center pt-1">
                <div>
                  <label className="block font-bold text-slate-700 mb-1">Sort Display Order (Priority #) *</label>
                  <input
                    type="number"
                    min={1}
                    step={1}
                    required
                    value={form.displayOrder}
                    onChange={e => setForm({ ...form, displayOrder: e.target.value })}
                    className="w-full bg-slate-50 border border-slate-200 focus:bg-white focus:border-[#D4AF37] p-2.5 rounded-xl text-slate-900 focus:outline-none transition font-bold text-xs"
                  />
                </div>

                <div className="pt-5 flex items-center gap-2">
                  <input
                    type="checkbox"
                    id="isActiveCheck"
                    checked={form.isActive}
                    onChange={e => setForm({ ...form, isActive: e.target.checked })}
                    className="w-4 h-4 text-[#D4AF37] accent-[#0F172A] rounded cursor-pointer"
                  />
                  <label htmlFor="isActiveCheck" className="font-bold text-slate-700 cursor-pointer">
                    Enable Ad Banner
                  </label>
                </div>
              </div>

              <div className="pt-4 border-t border-slate-100 flex items-center justify-end gap-3">
                <button
                  type="button"
                  onClick={() => setModalOpen(false)}
                  className="px-4 py-2 rounded-xl text-slate-600 hover:bg-slate-100 font-bold transition"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  disabled={saving}
                  className="bg-[#0F172A] text-[#D4AF37] hover:bg-slate-800 font-bold px-5 py-2 rounded-xl transition duration-200 shadow-md"
                >
                  {saving ? "Saving..." : editingAd ? "Update Banner" : "Create Banner"}
                </button>
              </div>
            </form>

          </div>
        </div>
      )}
    </div>
  );
}
