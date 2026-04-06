export type Profile = { id: string; full_name: string; email: string | null; role: "member" | "owner" };
export type Note = { id: string; user_id: string; title: string; body: string; created_at: string };
