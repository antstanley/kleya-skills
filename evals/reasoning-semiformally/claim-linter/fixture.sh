cat > settings.ts <<'X'
export type Settings = { font?: { px: number } };

export function load(saved: Settings): Settings {
  return { ...saved, font: saved.font ?? { px: 16 } };
}
X
cat > size.ts <<'X'
import type { Settings } from "./settings";

export function size(settings: Settings): string {
  return settings.font!.px + "px";
}
X
cat > main.ts <<'X'
import { load } from "./settings";
import { size } from "./size";

export const start = (saved: string) => size(load(JSON.parse(saved)));
X
