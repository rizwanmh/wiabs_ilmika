"use client";

import React, { useState, useEffect } from "react";
import Link from "next/link";
import {
  TestTube,
  Power,
  RotateCcw,
  Trash2,
  CheckCircle2,
  AlertTriangle,
  Layers,
  Users,
  GraduationCap,
  BookOpen,
  Mail,
  Megaphone,
  Award,
  Sparkles,
  ExternalLink,
  ShieldCheck,
  Flag,
  FileCheck,
  Clock,
  RefreshCw,
} from "lucide-react";

interface DummySummary {
  isEnabled: boolean;
  lastGeneratedAt: string | null;
  counts: {
    users: number;
    colleges: number;
    courses: number;
    applications: number;
    enquiries: number;
    ads: number;
    activeAds: number;
    inactiveAds: number;
    scholarships: number;
    exams: number;
    reports: number;
    prodAds: number;
  };
  modules: {
    id: string;
    name: string;
    available: boolean;
    count: number;
    status: string;
  }[];
}

interface GlobalDummyDataManagerProps {
  onStatusChange?: (enabled: boolean) => void;
}

export default function GlobalDummyDataManager({ onStatusChange }: GlobalDummyDataManagerProps) {
  const [summary, setSummary] = useState<DummySummary | null>(null);
  const [loading, setLoading] = useState(true);
  const [toggling, setToggling] = useState(false);
  const [actionLoading, setActionLoading] = useState<string | null>(null);
  const [toast, setToast] = useState<{ message: string; type: "success" | "error" } | null>(null);

  const showToast = (message: string, type: "success" | "error" = "success") => {
    setToast({ message, type });
    setTimeout(() => setToast(null), 3500);
  };

  const fetchSummary = async () => {
    try {
      const res = await fetch("/api/admin/dummy-data");
      if (res.ok) {
        const data = await res.json();
        setSummary(data);
        onStatusChange?.(data.isEnabled);
      }
    } catch (err) {
      console.error("Fetch dummy data error:", err);
      showToast("Failed to fetch dummy data status.", "error");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchSummary();
  }, []);

  const handleToggle = async () => {
    if (!summary) return;
    setToggling(true);
    try {
      const nextState = !summary.isEnabled;
      const res = await fetch("/api/admin/dummy-data", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "toggle", enabled: nextState }),
      });
      const data = await res.json();
      if (res.ok) {
        setSummary(data.summary);
        onStatusChange?.(data.summary.isEnabled);
        window.dispatchEvent(new CustomEvent("dummy-data-toggled", { detail: { enabled: data.summary.isEnabled } }));
        showToast(data.message, "success");
      } else {
        throw new Error(data.error);
      }
    } catch (err: any) {
      showToast(err.message || "Failed to toggle dummy data.", "error");
    } finally {
      setToggling(false);
    }
  };

  const handleGenerate = async () => {
    if (!confirm("Regenerate comprehensive dummy datasets across all modules? This will safely recreate sample records for testing.")) {
      return;
    }
    setActionLoading("generate");
    try {
      const res = await fetch("/api/admin/dummy-data", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "generate" }),
      });
      const data = await res.json();
      if (res.ok) {
        setSummary(data.summary);
        window.dispatchEvent(new CustomEvent("dummy-data-toggled", { detail: { enabled: data.summary.isEnabled } }));
        showToast("✓ Dummy datasets regenerated successfully!", "success");
      } else {
        throw new Error(data.error);
      }
    } catch (err: any) {
      showToast(err.message || "Failed to generate dummy data.", "error");
    } finally {
      setActionLoading(null);
    }
  };

  const handleReset = async () => {
    if (!confirm("Are you sure you want to reset and clear all dummy data? Only dummy test records will be deleted. Genuine production data is 100% safe.")) {
      return;
    }
    setActionLoading("reset");
    try {
      const res = await fetch("/api/admin/dummy-data", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "reset" }),
      });
      const data = await res.json();
      if (res.ok) {
        setSummary(data.summary);
        window.dispatchEvent(new CustomEvent("dummy-data-toggled", { detail: { enabled: data.summary.isEnabled } }));
        showToast("✓ All dummy records safely purged.", "success");
      } else {
        throw new Error(data.error);
      }
    } catch (err: any) {
      showToast(err.message || "Failed to reset dummy data.", "error");
    } finally {
      setActionLoading(null);
    }
  };

  if (loading || !summary) {
    return (
      <div className="flex flex-col items-center justify-center py-16 gap-3">
        <div className="w-8 h-8 border-3 border-[#D4AF37] border-t-transparent rounded-full animate-spin"></div>
        <p className="text-xs text-slate-500 font-mono">Loading Dummy Data Management System...</p>
      </div>
    );
  }

  const isEnabled = summary.isEnabled;
  const totalDummyRecords =
    summary.counts.users +
    summary.counts.colleges +
    summary.counts.courses +
    summary.counts.applications +
    summary.counts.enquiries +
    summary.counts.ads +
    summary.counts.scholarships +
    summary.counts.exams +
    summary.counts.reports;

  return (
    <div className="space-y-6 text-left">
      {/* Toast Notice */}
      {toast && (
        <div
          className={`fixed top-5 right-5 z-50 flex items-center gap-2.5 px-4.5 py-3 rounded-2xl shadow-xl text-xs font-semibold text-white animate-in fade-in duration-200 ${
            toast.type === "success"
              ? "bg-[#0F172A] border border-[#D4AF37]/50"
              : "bg-red-900 border border-red-500"
          }`}
        >
          {toast.type === "success" ? (
            <CheckCircle2 className="w-4 h-4 text-[#D4AF37]" />
          ) : (
            <AlertTriangle className="w-4 h-4 text-red-400" />
          )}
          <span>{toast.message}</span>
        </div>
      )}

      {/* ── 1. MASTER CONTROL & STATUS HERO CARD ── */}
      <div
        className={`relative overflow-hidden rounded-3xl p-6 sm:p-8 border transition-all duration-300 shadow-sm ${
          isEnabled
            ? "bg-gradient-to-br from-[#0F172A] via-[#1E293B] to-[#0F172A] text-white border-[#D4AF37]/50 ring-2 ring-[#D4AF37]/20"
            : "bg-white text-slate-900 border-slate-200 shadow-2xs"
        }`}
      >
        {/* Ambient mesh when enabled */}
        {isEnabled && (
          <div
            className="absolute inset-0 opacity-20 pointer-events-none"
            style={{
              backgroundImage:
                "radial-gradient(circle at 10% 20%, rgba(212,175,55,0.3) 0%, transparent 40%), radial-gradient(circle at 90% 80%, rgba(16,185,129,0.2) 0%, transparent 50%)",
            }}
          />
        )}

        <div className="relative z-10 flex flex-col lg:flex-row lg:items-center justify-between gap-6">
          {/* Status info */}
          <div className="space-y-3 max-w-xl">
            <div className="flex items-center gap-2.5">
              <span
                className={`inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-mono font-bold uppercase tracking-wider ${
                  isEnabled
                    ? "bg-[#D4AF37]/20 text-[#D4AF37] border border-[#D4AF37]/40 shadow-xs"
                    : "bg-slate-100 text-slate-500 border border-slate-200"
                }`}
              >
                <span
                  className={`w-2 h-2 rounded-full ${
                    isEnabled ? "bg-[#D4AF37] animate-ping" : "bg-slate-400"
                  }`}
                />
                {isEnabled ? "Global Testing Mode Active" : "Production Mode Active"}
              </span>

              {summary.lastGeneratedAt && (
                <span
                  className={`text-[10px] font-mono flex items-center gap-1 ${
                    isEnabled ? "text-slate-400" : "text-slate-500"
                  }`}
                >
                  <Clock className="w-3 h-3" />
                  Synced: {new Date(summary.lastGeneratedAt).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })}
                </span>
              )}
            </div>

            <h3
              className={`font-serif text-2xl sm:text-3xl font-bold tracking-tight ${
                isEnabled ? "text-white" : "text-[#0F172A]"
              }`}
            >
              Global Dummy Data Management
            </h3>

            <p
              className={`text-xs leading-relaxed ${
                isEnabled ? "text-slate-300" : "text-slate-600"
              }`}
            >
              Centralized orchestration for sample datasets. When enabled, dummy data is
              active for admin testing across the User Directory, Colleges, Courses, Applications,
              and Ads Buzz without affecting production data.
            </p>
          </div>

          {/* Master Toggle & Action Controls */}
          <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-3 shrink-0">
            {/* Main Centralized ON / OFF Toggle Switch */}
            <div className={`flex items-center gap-3 px-5 py-3 rounded-2xl border transition-all ${
              isEnabled
                ? "bg-slate-900/90 border-[#D4AF37]/50 shadow-md"
                : "bg-slate-100 border-slate-300 shadow-2xs"
            }`}>
              <div className="flex flex-col text-left">
                <span className={`text-[10px] font-mono font-bold uppercase tracking-wider ${
                  isEnabled ? "text-amber-400" : "text-slate-500"
                }`}>
                  Centralized Toggle
                </span>
                <span className={`text-xs font-bold ${
                  isEnabled ? "text-white" : "text-slate-800"
                }`}>
                  {isEnabled ? "Global Dummy: ON" : "Global Dummy: OFF"}
                </span>
              </div>

              <button
                type="button"
                onClick={handleToggle}
                disabled={toggling}
                className={`relative inline-flex h-8 w-15 shrink-0 cursor-pointer rounded-full border-2 border-transparent transition-colors duration-200 ease-in-out focus:outline-none ${
                  isEnabled ? "bg-[#D4AF37]" : "bg-slate-400 hover:bg-slate-500"
                }`}
                title={`Click to turn Global Dummy Data ${isEnabled ? "OFF" : "ON"}`}
              >
                <span
                  className={`pointer-events-none inline-block h-7 w-7 transform rounded-full bg-[#0F172A] shadow-md ring-0 transition duration-200 ease-in-out ${
                    isEnabled ? "translate-x-7" : "translate-x-0"
                  }`}
                />
              </button>
            </div>

            {/* Regenerate Button */}
            <button
              onClick={handleGenerate}
              disabled={actionLoading !== null}
              className={`flex items-center justify-center gap-1.5 px-4 py-3 rounded-2xl font-bold text-xs transition duration-200 cursor-pointer border ${
                isEnabled
                  ? "bg-white/10 hover:bg-white/15 text-white border-white/20"
                  : "bg-white hover:bg-slate-50 text-slate-700 border-slate-200 shadow-2xs"
              }`}
              title="Regenerate all sample test records across modules"
            >
              <RotateCcw className={`w-3.5 h-3.5 ${actionLoading === "generate" ? "animate-spin" : ""}`} />
              <span>Regenerate</span>
            </button>

            {/* Reset Button */}
            <button
              onClick={handleReset}
              disabled={actionLoading !== null}
              className={`flex items-center justify-center gap-1.5 px-4 py-3 rounded-2xl font-bold text-xs transition duration-200 cursor-pointer border ${
                isEnabled
                  ? "bg-red-500/10 hover:bg-red-500/20 text-red-300 border-red-500/30"
                  : "bg-red-50 hover:bg-red-100 text-red-700 border-red-200 shadow-2xs"
              }`}
              title="Safely delete all dummy test records"
            >
              <Trash2 className="w-3.5 h-3.5" />
              <span>Reset Data</span>
            </button>
          </div>
        </div>

        {/* Bottom Metrics Bar */}
        <div
          className={`mt-6 pt-5 grid grid-cols-2 sm:grid-cols-4 gap-4 border-t ${
            isEnabled ? "border-slate-800" : "border-slate-100"
          }`}
        >
          <div>
            <p className="text-[10px] font-mono uppercase font-bold text-slate-400">Total Dummy Records</p>
            <p className="font-serif text-2xl font-bold mt-0.5">{totalDummyRecords}</p>
          </div>
          <div>
            <p className="text-[10px] font-mono uppercase font-bold text-slate-400">Test Ad Banners</p>
            <p className="font-serif text-2xl font-bold mt-0.5">{summary.counts.ads} Ads</p>
          </div>
          <div>
            <p className="text-[10px] font-mono uppercase font-bold text-slate-400">Test Colleges &amp; Courses</p>
            <p className="font-serif text-2xl font-bold mt-0.5">
              {summary.counts.colleges} / {summary.counts.courses}
            </p>
          </div>
          <div>
            <p className="text-[10px] font-mono uppercase font-bold text-slate-400">Applications &amp; Enquiries</p>
            <p className="font-serif text-2xl font-bold mt-0.5">
              {summary.counts.applications + summary.counts.enquiries}
            </p>
          </div>
        </div>
      </div>

      {/* ── 2. MODULE-WISE DUMMY DATA MATRIX ── */}
      <div className="space-y-4">
        <div className="flex items-center justify-between">
          <div>
            <h4 className="font-serif text-lg font-bold text-[#0F172A]">Module-Wise Dummy Data Availability</h4>
            <p className="text-xs text-slate-500">
              Coverage status and available test datasets for individual application modules.
            </p>
          </div>
          <button
            onClick={fetchSummary}
            className="text-xs font-mono font-bold text-slate-500 hover:text-[#0F172A] flex items-center gap-1 cursor-pointer"
          >
            <RefreshCw className="w-3 h-3" /> Refresh Status
          </button>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {/* Card 1: Ads Buzz Manager */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4.5 space-y-3 shadow-2xs hover:shadow-xs transition duration-200 flex flex-col justify-between">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="w-8 h-8 rounded-xl bg-amber-50 text-[#D4AF37] border border-amber-200 flex items-center justify-center">
                  <Megaphone className="w-4 h-4" />
                </div>
                <span className="text-[10px] font-mono font-bold px-2 py-0.5 rounded-full bg-amber-50 text-[#D4AF37] border border-amber-200">
                  {summary.counts.ads} Test Ads
                </span>
              </div>
              <h5 className="font-serif text-sm font-bold text-[#0F172A]">Ads Buzz Manager</h5>
              <p className="text-[11px] text-slate-500 leading-relaxed">
                Full-width, half-width pair, and quad-grid sample campaigns for Home &amp; Inner pages.
              </p>
            </div>
            <div className="pt-2 border-t border-slate-100 flex items-center justify-between text-xs">
              <span className="text-[10px] font-mono text-emerald-600 font-bold">● Active in Test Mode</span>
              <Link href="/admin/ads" className="text-[#D4AF37] hover:underline font-bold text-[11px] flex items-center gap-1">
                Open Ads <ExternalLink className="w-3 h-3" />
              </Link>
            </div>
          </div>

          {/* Card 2: User Directory */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4.5 space-y-3 shadow-2xs hover:shadow-xs transition duration-200 flex flex-col justify-between">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="w-8 h-8 rounded-xl bg-blue-50 text-blue-600 border border-blue-200 flex items-center justify-center">
                  <Users className="w-4 h-4" />
                </div>
                <span className="text-[10px] font-mono font-bold px-2 py-0.5 rounded-full bg-blue-50 text-blue-600 border border-blue-200">
                  {summary.counts.users} Users
                </span>
              </div>
              <h5 className="font-serif text-sm font-bold text-[#0F172A]">User Directory</h5>
              <p className="text-[11px] text-slate-500 leading-relaxed">
                Student, college admin, counselor/agent, and suspended account testing records.
              </p>
            </div>
            <div className="pt-2 border-t border-slate-100 flex items-center justify-between text-xs">
              <span className="text-[10px] font-mono text-emerald-600 font-bold">● Multi-Role Sampled</span>
              <Link href="/admin/users" className="text-blue-600 hover:underline font-bold text-[11px] flex items-center gap-1">
                Open Users <ExternalLink className="w-3 h-3" />
              </Link>
            </div>
          </div>

          {/* Card 3: Listed Colleges & Verification */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4.5 space-y-3 shadow-2xs hover:shadow-xs transition duration-200 flex flex-col justify-between">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="w-8 h-8 rounded-xl bg-emerald-50 text-emerald-600 border border-emerald-200 flex items-center justify-center">
                  <GraduationCap className="w-4 h-4" />
                </div>
                <span className="text-[10px] font-mono font-bold px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-600 border border-emerald-200">
                  {summary.counts.colleges} Colleges
                </span>
              </div>
              <h5 className="font-serif text-sm font-bold text-[#0F172A]">Listed Colleges &amp; Queue</h5>
              <p className="text-[11px] text-slate-500 leading-relaxed">
                Autonomous, verified, and pending verification institutions for approval workflows.
              </p>
            </div>
            <div className="pt-2 border-t border-slate-100 flex items-center justify-between text-xs">
              <span className="text-[10px] font-mono text-emerald-600 font-bold">● Verification Ready</span>
              <Link href="/admin/properties" className="text-emerald-600 hover:underline font-bold text-[11px] flex items-center gap-1">
                Open Colleges <ExternalLink className="w-3 h-3" />
              </Link>
            </div>
          </div>

          {/* Card 4: Course Management */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4.5 space-y-3 shadow-2xs hover:shadow-xs transition duration-200 flex flex-col justify-between">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="w-8 h-8 rounded-xl bg-purple-50 text-purple-600 border border-purple-200 flex items-center justify-center">
                  <BookOpen className="w-4 h-4" />
                </div>
                <span className="text-[10px] font-mono font-bold px-2 py-0.5 rounded-full bg-purple-50 text-purple-600 border border-purple-200">
                  {summary.counts.courses} Programmes
                </span>
              </div>
              <h5 className="font-serif text-sm font-bold text-[#0F172A]">Course Management</h5>
              <p className="text-[11px] text-slate-500 leading-relaxed">
                B.Tech AI, M.Tech Quantum, and Executive MBA courses with fee &amp; entrance criteria.
              </p>
            </div>
            <div className="pt-2 border-t border-slate-100 flex items-center justify-between text-xs">
              <span className="text-[10px] font-mono text-emerald-600 font-bold">● UG &amp; PG Programmes</span>
              <Link href="/admin/courses" className="text-purple-600 hover:underline font-bold text-[11px] flex items-center gap-1">
                Open Courses <ExternalLink className="w-3 h-3" />
              </Link>
            </div>
          </div>

          {/* Card 5: Enquiries & Applications */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4.5 space-y-3 shadow-2xs hover:shadow-xs transition duration-200 flex flex-col justify-between">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="w-8 h-8 rounded-xl bg-rose-50 text-rose-600 border border-rose-200 flex items-center justify-center">
                  <Mail className="w-4 h-4" />
                </div>
                <span className="text-[10px] font-mono font-bold px-2 py-0.5 rounded-full bg-rose-50 text-rose-600 border border-rose-200">
                  {summary.counts.applications + summary.counts.enquiries} Entries
                </span>
              </div>
              <h5 className="font-serif text-sm font-bold text-[#0F172A]">Enquiries &amp; Applications</h5>
              <p className="text-[11px] text-slate-500 leading-relaxed">
                NEW, SHORTLISTED, and RESPONDED student application and inquiry workflows.
              </p>
            </div>
            <div className="pt-2 border-t border-slate-100 flex items-center justify-between text-xs">
              <span className="text-[10px] font-mono text-emerald-600 font-bold">● Status Workflows</span>
              <Link href="/admin/inquiries" className="text-rose-600 hover:underline font-bold text-[11px] flex items-center gap-1">
                Open Inquiries <ExternalLink className="w-3 h-3" />
              </Link>
            </div>
          </div>

          {/* Card 6: Scholarships & Entrance Exams */}
          <div className="bg-white border border-slate-200 rounded-2xl p-4.5 space-y-3 shadow-2xs hover:shadow-xs transition duration-200 flex flex-col justify-between">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="w-8 h-8 rounded-xl bg-teal-50 text-teal-600 border border-teal-200 flex items-center justify-center">
                  <Award className="w-4 h-4" />
                </div>
                <span className="text-[10px] font-mono font-bold px-2 py-0.5 rounded-full bg-teal-50 text-teal-600 border border-teal-200">
                  {summary.counts.scholarships + summary.counts.exams} Items
                </span>
              </div>
              <h5 className="font-serif text-sm font-bold text-[#0F172A]">Scholarships &amp; Exams</h5>
              <p className="text-[11px] text-slate-500 leading-relaxed">
                Sample STEM scholarships and mock entrance exams for financial aid directories.
              </p>
            </div>
            <div className="pt-2 border-t border-slate-100 flex items-center justify-between text-xs">
              <span className="text-[10px] font-mono text-emerald-600 font-bold">● Directory Populated</span>
              <Link href="/scholarships" target="_blank" className="text-teal-600 hover:underline font-bold text-[11px] flex items-center gap-1">
                View Grants <ExternalLink className="w-3 h-3" />
              </Link>
            </div>
          </div>
        </div>
      </div>

      {/* ── 3. DATA SAFETY & PRODUCTION ISOLATION GUARANTEES (Section 1.6) ── */}
      <div className="bg-slate-50 border border-slate-200 rounded-2xl p-5 space-y-3 text-xs">
        <div className="flex items-center gap-2 text-slate-800 font-serif font-bold text-sm">
          <ShieldCheck className="w-4.5 h-4.5 text-emerald-600" />
          <span>Dummy Data Safety &amp; Production Isolation Guarantees</span>
        </div>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-3 text-slate-600 leading-relaxed">
          <div className="bg-white p-3.5 rounded-xl border border-slate-200/80 space-y-1">
            <p className="font-bold text-slate-900 flex items-center gap-1.5">
              <span className="w-1.5 h-1.5 rounded-full bg-emerald-500"></span> Tagged &amp; Segregated
            </p>
            <p className="text-[11px]">
              Every dummy record is tagged with an immutable <code className="bg-slate-100 px-1 py-0.5 rounded font-mono text-slate-800">isDummy: true</code> flag in PostgreSQL.
            </p>
          </div>
          <div className="bg-white p-3.5 rounded-xl border border-slate-200/80 space-y-1">
            <p className="font-bold text-slate-900 flex items-center gap-1.5">
              <span className="w-1.5 h-1.5 rounded-full bg-emerald-500"></span> Zero External Triggers
            </p>
            <p className="text-[11px]">
              Automated safeguards prevent dummy entities from triggering real SMS, email, WhatsApp, or financial gateway actions.
            </p>
          </div>
          <div className="bg-white p-3.5 rounded-xl border border-slate-200/80 space-y-1">
            <p className="font-bold text-slate-900 flex items-center gap-1.5">
              <span className="w-1.5 h-1.5 rounded-full bg-emerald-500"></span> Non-Destructive Reset
            </p>
            <p className="text-[11px]">
              Clicking "Reset Data" purges only records marked as dummy. Your real colleges, users, and ads remain untouched.
            </p>
          </div>
        </div>
      </div>
    </div>
  );
}
