export async function uploadMedia(file: File): Promise<{ url: string }> {
  const form = new FormData();
  form.append("file", file);
  const res = await fetch("/api/local-upload", { method: "POST", body: form });
  const data = (await res.json().catch(() => null)) as { url?: unknown; error?: unknown } | null;
  if (!res.ok || typeof data?.url !== "string") {
    throw new Error(typeof data?.error === "string" ? data.error : "Falha no upload local");
  }
  return { url: data.url };
}
