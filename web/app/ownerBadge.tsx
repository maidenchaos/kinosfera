
import {tr} from './locale'
import { Crown } from "lucide-react";
export function OwnerBadge() {
  return (
    <span
      className="ownerBadge"
      role="img"
      aria-label={tr("Владелец комнаты")}
      title={tr("Владелец комнаты · управляет видео")}
    >
      <Crown size={16} fill="currentColor" strokeWidth={1.6} />
    </span>
  );
}
