// OpenCode plugin: adds this package's skills/ directory to OpenCode's skill paths.
import { fileURLToPath } from "node:url";

const skills = fileURLToPath(new URL("./skills", import.meta.url));

export default {
  id: "kleya",
  server: async () => ({
    config: async (config) => {
      config.skills ??= {};
      config.skills.paths = [...(config.skills.paths ?? []), skills];
    },
  }),
};
