"use client";

import React, { useState, useEffect } from "react";
import Link from "next/link";
import { useRouter, usePathname } from "next/navigation";
import {
  ShieldAlert,
  ShieldCheck,
  Database,
  GraduationCap,
  AlertTriangle,
  Flag,
  Users,
  BarChart3,
  LayoutDashboard,
  Mail,
  Sparkles,
  ChevronRight,
  BookOpen,
  Megaphone,
  TestTube,
  Power,
  RotateCcw,
} from "lucide-react";
import Navbar from "@/components/layout/Navbar";

export default function AdminLayout({ children }: { children: React.ReactNode }) {
  const router = useRouter();
  const pathname = usePathname();
  const [loading, setLoading] = useState(true);
  const [dummyActive, setDummyActive] = useState(false);
  const [togglingDummy, setTogglingDummy] = useState(false);

  const fetchDummyStatus = async () => {
    try {
      const res = await fetch("/api/admin/dummy-data");
      if (res.ok) {
        const data = await res.json();
        setDummyActive(Boolean(data.isEnabled));
      }
    } catch (err) {
      console.error("Fetch dummy status error:", err);
    }
  };

  useEffect(() => {
    fetchDummyStatus();

    // Listen for custom toggle events dispatched from child pages or quick toggles
    const handleToggleEvent = (e: any) => {
      if (typeof e?.detail?.enabled === "boolean") {
        setDummyActive(e.detail.enabled);
      } else {
        fetchDummyStatus();
      }
    };

    window.addEventListener("dummy-data-toggled", handleToggleEvent);
    return () => window.removeEventListener("dummy-data-toggled", handleToggleEvent);
  }, [pathname]);

  const handleGlobalToggle = async () => {
    setTogglingDummy(true);
    try {
      const nextState = !dummyActive;
      const res = await fetch("/api/admin/dummy-data", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "toggle", enabled: nextState }),
      });
      if (res.ok) {
        const data = await res.json();
        setDummyActive(Boolean(data.isEnabled));
        // Notify all open views
        window.dispatchEvent(new CustomEvent("dummy-data-toggled", { detail: { enabled: Boolean(data.isEnabled) } }));
      }
    } catch (err) {
      console.error("Toggle dummy error:", err);
    } finally {
      setTogglingDummy(false);
    }
  };

  useEffect(() => {
    async function verifyAdmin() {
      try {
        const res = await fetch("/api/auth/me");
        if (res.ok) {
          const data = await res.json();
          if (data.user.role !== "ADMIN") {
            router.push("/dashboard");
          }
        } else {
          router.push("/auth/login?callbackUrl=" + pathname);
        }
      } catch (err) {
        console.error(err);
        router.push("/dashboard");
      } finally {
        setLoading(false);
      }
    }
    verifyAdmin();
  }, [pathname, router]);

  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-slate-900 text-white">
        <div className="flex flex-col items-center gap-4">
          <div className="w-12 h-12 border-4 border-accent border-t-transparent rounded-full animate-spin"></div>
          <p className="font-serif text-lg text-slate-200">Verifying Admin Privileges...</p>
        </div>
      </div>
    );
  }

  const menuItems = [
    { name: "Dashboard", path: "/admin/analytics", icon: LayoutDashboard },
    { name: "Verification Queue", path: "/admin/verify", icon: ShieldCheck },
    { name: "Enquiries & Applications", path: "/admin/inquiries", icon: Mail },
    { name: "User Directory", path: "/admin/users", icon: Users },
    { name: "Listed Colleges", path: "/admin/properties", icon: GraduationCap },
    { name: "Course Management", path: "/admin/courses", icon: BookOpen },
    { name: "Ads Buzz", path: "/admin/ads", icon: Megaphone },
    { name: "Global Dummy Data", path: "/admin/dummy-data", icon: TestTube, highlight: true },
    { name: "Platform Configuration", path: "/admin/database", icon: Database },
    { name: "Flagged Colleges", path: "/admin/reports", icon: Flag },
  ];

  return (
    <div className="min-h-screen flex flex-col bg-slate-50 font-sans">
      <Navbar />

      <div className="flex-1 flex flex-col md:flex-row w-full max-w-[1440px] mx-auto px-4 md:px-8 py-6 gap-6 items-stretch">
        
        {/* Admin Navigation Sidebar */}
        <aside className="w-full md:w-[280px] bg-[#0F172A] text-slate-200 border border-slate-800 rounded-3xl p-5 shadow-xl shrink-0 flex flex-col justify-between min-h-[620px]">
          {/* Header */}
          <div>
            <div className="flex items-center gap-3 mb-4 px-1 pb-4 border-b border-slate-800">
              <div className="w-9.5 h-9.5 rounded-2xl bg-[#D4AF37]/20 border border-[#D4AF37]/40 grid place-items-center text-[#D4AF37] shadow-xs shrink-0">
                <ShieldAlert className="w-5 h-5 text-[#D4AF37]" />
              </div>
              <div>
                <h3 className="font-serif font-bold text-white text-base tracking-tight flex items-center gap-1.5">
                  Admin Portal
                </h3>
                <p className="text-[10px] font-mono font-bold text-[#D4AF37] uppercase tracking-widest flex items-center gap-1 mt-0.5">
                  <Sparkles className="w-3 h-3 text-[#D4AF37]" /> ILMIKA OPS
                </p>
              </div>
            </div>

            {/* 🧪 PROMINENT GLOBAL DUMMY DATA ON/OFF CONTROL CARD */}
            <div className="mb-4 p-3.5 rounded-2xl bg-gradient-to-br from-slate-800/90 via-slate-850 to-slate-900 border border-slate-700/80 shadow-md">
              <div className="flex items-center justify-between gap-2 mb-2">
                <div className="flex items-center gap-2">
                  <div className={`w-7 h-7 rounded-xl grid place-items-center ${dummyActive ? "bg-amber-400/20 text-[#D4AF37]" : "bg-slate-700/60 text-slate-400"}`}>
                    <TestTube className="w-4 h-4" />
                  </div>
                  <div>
                    <p className="text-xs font-bold text-white leading-tight">Global Dummy Data</p>
                    <p className="text-[9px] font-mono text-slate-400">Testing Mode</p>
                  </div>
                </div>

                {/* ON/OFF Switch Button */}
                <button
                  type="button"
                  onClick={handleGlobalToggle}
                  disabled={togglingDummy}
                  className={`relative inline-flex h-6 w-11 shrink-0 cursor-pointer rounded-full border-2 border-transparent transition-colors duration-200 ease-in-out focus:outline-none ${
                    dummyActive ? "bg-[#D4AF37]" : "bg-slate-700 hover:bg-slate-600"
                  }`}
                  aria-label="Toggle Global Dummy Data"
                  title={`Click to turn Global Dummy Data ${dummyActive ? "OFF" : "ON"}`}
                >
                  <span
                    className={`pointer-events-none inline-block h-5 w-5 transform rounded-full bg-[#0F172A] shadow-md ring-0 transition duration-200 ease-in-out ${
                      dummyActive ? "translate-x-5" : "translate-x-0"
                    }`}
                  />
                </button>
              </div>

              <div className="flex items-center justify-between pt-2 border-t border-slate-800/80 text-[10px]">
                <span className={`inline-flex items-center gap-1.5 font-bold font-mono ${dummyActive ? "text-amber-400" : "text-slate-400"}`}>
                  <span className={`h-1.5 w-1.5 rounded-full ${dummyActive ? "bg-amber-400 animate-ping" : "bg-slate-500"}`} />
                  {dummyActive ? "STATUS: ON" : "STATUS: OFF"}
                </span>
                <Link
                  href="/admin/dummy-data"
                  className="text-[11px] font-bold text-[#D4AF37] hover:underline"
                >
                  Manage →
                </Link>
              </div>
            </div>

            {/* Navigation Links */}
            <nav className="space-y-1.5 mb-5">
              {menuItems.map((item) => {
                const isCurrent = pathname === item.path;
                const Icon = item.icon;
                return (
                  <Link
                    key={item.path}
                    href={item.path}
                    className={`relative flex items-center justify-between px-4 py-3 rounded-2xl transition-all duration-300 text-xs font-semibold group ${
                      isCurrent 
                        ? "bg-[#D4AF37] text-[#0F172A] font-bold shadow-md shadow-[#D4AF37]/20 scale-[1.01]" 
                        : item.highlight && dummyActive
                        ? "bg-amber-500/10 text-amber-300 border border-amber-500/30 hover:bg-amber-500/20"
                        : "text-slate-300 hover:bg-slate-800/80 hover:text-white"
                    }`}
                  >
                    <div className="flex items-center gap-3">
                      <Icon className={`w-4 h-4 transition-colors ${
                        isCurrent 
                          ? "text-[#0F172A]" 
                          : item.highlight && dummyActive 
                          ? "text-amber-400" 
                          : "text-slate-400 group-hover:text-[#D4AF37]"
                      }`} />
                      <span>{item.name}</span>
                    </div>

                    <div className="flex items-center gap-1.5">
                      {item.highlight && (
                        <span className={`text-[9px] font-mono font-black px-1.5 py-0.5 rounded ${
                          dummyActive 
                            ? "bg-amber-400 text-slate-950" 
                            : "bg-slate-800 text-slate-400 border border-slate-700"
                        }`}>
                          {dummyActive ? "ON" : "OFF"}
                        </span>
                      )}
                      {isCurrent && <ChevronRight className="w-3.5 h-3.5 text-[#0F172A]" />}
                    </div>
                  </Link>
                );
              })}
            </nav>
          </div>

          {/* Bottom Return Button */}
          <div className="pt-4 border-t border-slate-800">
            <Link
              href="/dashboard"
              className="flex items-center gap-2 px-4 py-3 w-full rounded-2xl bg-white/5 hover:bg-white/10 text-slate-300 hover:text-white transition-all duration-200 text-xs font-bold border border-slate-700/60"
            >
              <LayoutDashboard className="w-4 h-4 text-accent" />
              <span>Return to Dashboard</span>
            </Link>
          </div>
        </aside>

        {/* Main Content Viewport */}
        <main className="flex-1 min-w-0 w-full bg-white border border-slate-200/80 rounded-3xl p-6 sm:p-8 shadow-sm text-left flex flex-col">
          
          {/* Universal Admin Top Header Banner with Global Dummy Data ON/OFF status */}
          <div className="mb-6 pb-4 border-b border-slate-100 flex flex-wrap items-center justify-between gap-3">
            <div className="flex items-center gap-2 text-xs font-semibold text-slate-500">
              <span className="font-mono text-slate-400 uppercase tracking-wider text-[10px]">ILMIKA Admin Portal</span>
              <span className="text-slate-300">•</span>
              <span className="text-slate-700 font-bold">
                {menuItems.find(m => m.path === pathname)?.name || "Operational Console"}
              </span>
            </div>

            {/* Top Quick Control for Global Dummy Data */}
            <div className="flex items-center gap-2.5">
              <div className={`flex items-center gap-2 px-3 py-1.5 rounded-xl border text-xs font-semibold transition ${
                dummyActive 
                  ? "bg-amber-50 border-amber-300/80 text-amber-950 shadow-2xs" 
                  : "bg-slate-50 border-slate-200 text-slate-600"
              }`}>
                <TestTube className={`w-3.5 h-3.5 ${dummyActive ? "text-amber-600 animate-pulse" : "text-slate-400"}`} />
                <span className="text-[11px] font-bold">Global Dummy Data:</span>
                
                {/* 1-Click Toggle Pill Button */}
                <button
                  type="button"
                  onClick={handleGlobalToggle}
                  disabled={togglingDummy}
                  className={`px-2.5 py-0.5 rounded-md font-mono text-[10px] font-black uppercase cursor-pointer transition shadow-2xs ${
                    dummyActive
                      ? "bg-[#D4AF37] text-slate-950 hover:bg-[#c29f2e]"
                      : "bg-slate-200 text-slate-700 hover:bg-slate-300"
                  }`}
                  title="Click to toggle Global Dummy Data ON/OFF"
                >
                  {dummyActive ? "ON (ACTIVE)" : "OFF"}
                </button>

                <Link
                  href="/admin/dummy-data"
                  className="text-[11px] font-bold text-[#D4AF37] hover:underline pl-1 border-l border-slate-200/80"
                >
                  Configure
                </Link>
              </div>

              {dummyActive && (
                <Link
                  href="/?preview_dummy=true"
                  target="_blank"
                  className="hidden sm:inline-flex items-center gap-1.5 bg-[#0F172A] hover:bg-slate-800 text-[#D4AF37] font-bold text-[11px] px-3 py-1.5 rounded-xl transition shadow-2xs"
                >
                  <span>Home Preview</span>
                </Link>
              )}
            </div>
          </div>

          <div className="flex-1">
            {children}
          </div>
        </main>

      </div>
    </div>
  );
}
