import { Crown } from "lucide-react";
export function OwnerBadge() {
  return (
    <span
      className="ownerBadge"
      role="img"
      aria-label="Владелец комнаты"
      title="Владелец комнаты · управляет видео"
    >
      <Crown size={16} fill="currentColor" strokeWidth={1.6} />
    </span>
  );
}
