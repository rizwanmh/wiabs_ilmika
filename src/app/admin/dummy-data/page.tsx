"use client";

import React from "react";
import GlobalDummyDataManager from "@/components/admin/GlobalDummyDataManager";
import { TestTube, ChevronRight } from "lucide-react";
import Link from "next/link";

export default function AdminDummyDataPage() {
  return (
    <div className="space-y-6 text-left pb-10">
      {/* Top Breadcrumb */}
      <div className="flex items-center gap-1.5 text-xs text-slate-400 font-medium">
        <Link href="/admin/analytics" className="hover:text-slate-600">Dashboard</Link>
        <ChevronRight className="w-3 h-3" />
        <Link href="/admin/database" className="hover:text-slate-600">Platform Configuration</Link>
        <ChevronRight className="w-3 h-3" />
        <span className="text-[#D4AF37] font-semibold">Global Dummy Data</span>
      </div>

      <GlobalDummyDataManager />
    </div>
  );
}
