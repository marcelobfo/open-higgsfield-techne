import { NextResponse } from "next/server";
export async function POST() {
  return NextResponse.json({ error: "Upload local ativo; Vercel Blob desativado" }, { status: 410 });
}
