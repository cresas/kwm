import {
  Atom,
  FlaskConical,
  MapPinned,
  Gamepad2,
  Zap,
  Waves,
  BatteryCharging,
  ArrowDownUp,
  CircuitBoard,
  Droplets,
  Magnet,
  Ruler,
  Timer,
  Wind,
  Globe2,
  ScrollText,
  Puzzle,
  MessagesSquare,
  Lightbulb,
  Rocket,
  type LucideIcon,
} from 'lucide-react';

const MAP: Record<string, LucideIcon> = {
  atom: Atom,
  flask: FlaskConical,
  kimya: FlaskConical,
  map: MapPinned,
  harita: MapPinned,
  gamepad: Gamepad2,
  oyun: Gamepad2,
  zap: Zap,
  waves: Waves,
  battery: BatteryCharging,
  circuit: CircuitBoard,
  droplets: Droplets,
  magnet: Magnet,
  ruler: Ruler,
  timer: Timer,
  wind: Wind,
  globe: Globe2,
  scroll: ScrollText,
  puzzle: Puzzle,
  chat: MessagesSquare,
  bulb: Lightbulb,
  rocket: Rocket,
};

export function SiteIcon({ name, className }: { name?: string | null; className?: string }) {
  if (!name) return <Atom className={className} />;
  const key = String(name).toLowerCase().replace(/^fa-|^lucide-/, '').replace(/[_\s]/g, '-');
  const Cmp = MAP[key] || MAP[key.split('-')[0]] || Atom;
  return <Cmp className={className} />;
}
